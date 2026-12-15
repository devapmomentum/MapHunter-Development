import json
import os
import re
import shlex
import subprocess
import sys

PRODUCTION_SUPABASE_REF = "hyjelngckvqoanckqwep"
PROTECTED_BRANCHES = {"main", "master"}
COMMAND_SEPARATORS = {";", "&&", "||", "|", "&", "|&", ";;"}
TRANSPARENT_WRAPPERS = {"sudo", "command", "time", "nohup", "exec", "env", "nice", "xargs"}
SHELLS_WITH_INLINE_SCRIPT = {"bash", "sh", "zsh", "dash"}
PACKAGE_RUNNERS = {"npx", "bunx", "pnpx"}

SUPABASE_REMOTE_WRITE_SUBCOMMANDS = {
    ("db", "push"),
    ("migration", "repair"),
    ("migration", "up"),
    ("migration", "down"),
    ("migration", "squash"),
    ("functions", "deploy"),
    ("functions", "delete"),
    ("secrets", "set"),
    ("secrets", "unset"),
    ("storage", "rm"),
    ("storage", "cp"),
    ("storage", "mv"),
    ("config", "push"),
    ("postgres-config", "update"),
    ("postgres-config", "delete"),
    ("projects", "delete"),
    ("branches", "delete"),
    ("branches", "update"),
}
SUPABASE_SUBCOMMANDS_THAT_DEFAULT_TO_LOCAL = {("db", "reset"), ("db", "query")}
SUPABASE_MCP_WRITE_TOOLS = {
    "apply_migration",
    "deploy_edge_function",
    "create_edge_function_secret",
    "merge_branch",
    "reset_branch",
    "rebase_branch",
    "delete_branch",
    "pause_project",
    "restore_project",
}
SQL_WRITE_PATTERN = re.compile(
    r"\b(insert|update|delete|merge|upsert|create|alter|drop|truncate|grant|revoke|comment\s+on|copy|call|do|"
    r"vacuum|reindex|cluster|refresh|lock|security\s+label|reset|set|perform|execute|"
    r"cron\.schedule|cron\.unschedule|cron\.alter_job|vault\.create_secret|vault\.update_secret|"
    r"net\.http_\w+|pg_terminate_backend|pg_cancel_backend|set_config|setval|nextval)\b",
    re.IGNORECASE,
)
HTTP_WRITE_FLAGS = {"-d", "--data", "--data-raw", "--data-binary", "--data-urlencode", "--json", "-F", "--form", "-T", "--upload-file"}
HTTP_WRITE_METHODS = {"POST", "PUT", "PATCH", "DELETE"}


class ProductionGuardViolation(Exception):
    pass


def deny(reason):
    print(json.dumps({
        "hookSpecificOutput": {
            "hookEventName": "PreToolUse",
            "permissionDecision": "deny",
            "permissionDecisionReason": f"Bloqueado por .claude/hooks/guard_production.py (CLAUDE.md): {reason}",
        }
    }))
    sys.exit(0)


def tokenize_shell(command_text):
    lexer = shlex.shlex(command_text.replace("\n", " ; "), posix=True, punctuation_chars=";&|")
    lexer.whitespace_split = True
    lexer.commenters = ""
    return list(lexer)


def split_into_simple_commands(tokens):
    simple_command = []
    for token in tokens:
        if token in COMMAND_SEPARATORS or set(token) <= set(";&|"):
            if simple_command:
                yield simple_command
            simple_command = []
        else:
            simple_command.append(token)
    if simple_command:
        yield simple_command


def strip_wrappers_and_assignments(words):
    position = 0
    while position < len(words):
        word = words[position]
        if re.match(r"^[A-Za-z_][A-Za-z0-9_]*=", word):
            position += 1
        elif word in TRANSPARENT_WRAPPERS:
            position += 1
        elif word == "timeout":
            position += 1
            while position < len(words) and (words[position].startswith("-") or re.match(r"^\d", words[position])):
                position += 1
        else:
            break
    return words[position:]


def strip_package_runner(words):
    if words and words[0] in PACKAGE_RUNNERS:
        remaining = words[1:]
        while remaining and remaining[0].startswith("-"):
            remaining = remaining[1:]
        return remaining
    if len(words) >= 2 and words[0] in {"npm", "pnpm", "yarn", "bun"} and words[1] in {"dlx", "exec", "x"}:
        remaining = words[2:]
        while remaining and remaining[0].startswith("-"):
            remaining = remaining[1:]
        return remaining
    return words


def program_name(word):
    base = os.path.basename(word)
    return re.sub(r"@[^/]*$", "", base)


def option_value(words, *option_names):
    for index, word in enumerate(words):
        for option_name in option_names:
            if word == option_name and index + 1 < len(words):
                return words[index + 1]
            if word.startswith(option_name + "="):
                return word.split("=", 1)[1]
    return None


def run_git(working_directory, *git_arguments):
    try:
        return subprocess.run(
            ["git", "-C", working_directory, *git_arguments],
            capture_output=True, text=True, timeout=5,
        ).stdout.strip()
    except Exception:
        return ""


def check_git_push(git_words, working_directory):
    position = 1
    while position < len(git_words) and git_words[position] != "push":
        if git_words[position] == "-C" and position + 1 < len(git_words):
            working_directory = os.path.join(working_directory, git_words[position + 1])
            position += 2
        elif git_words[position] in {"-c", "--git-dir", "--work-tree"}:
            position += 2
        else:
            position += 1
    if position >= len(git_words):
        return
    push_arguments = git_words[position + 1:]

    options_with_values = {"--repo", "-o", "--push-option", "--receive-pack", "--exec"}
    positional_arguments = []
    skip_next = False
    for argument in push_arguments:
        if skip_next:
            skip_next = False
            continue
        if argument in options_with_values:
            skip_next = True
            continue
        if argument.startswith("-"):
            if argument in {"-f", "--force"} or argument.startswith("--force-with-lease") or argument == "--force-if-includes":
                raise ProductionGuardViolation("push forzado (prohibido en ramas compartidas)")
            if argument in {"--mirror", "--all"}:
                raise ProductionGuardViolation(f"git push {argument} también actualiza main")
            if re.match(r"^-[a-zA-Z]*f", argument) and not argument.startswith("--"):
                raise ProductionGuardViolation("push forzado (prohibido en ramas compartidas)")
            continue
        positional_arguments.append(argument)

    refspecs = positional_arguments[1:]
    current_branch = run_git(working_directory, "rev-parse", "--abbrev-ref", "HEAD")
    if not refspecs:
        if current_branch in PROTECTED_BRANCHES:
            raise ProductionGuardViolation(f"push de la rama actual '{current_branch}'")
        return
    for refspec in refspecs:
        if refspec.startswith("+"):
            raise ProductionGuardViolation(f"push forzado con '{refspec}'")
        source, _, destination = refspec.partition(":")
        target_branch = destination if ":" in refspec else source
        if target_branch in {"HEAD", "@"}:
            target_branch = current_branch
        target_branch = re.sub(r"^refs/heads/", "", target_branch)
        if target_branch in PROTECTED_BRANCHES:
            raise ProductionGuardViolation(f"push a '{target_branch}'")


def check_github_cli(gh_words):
    arguments = gh_words[1:]
    if arguments[:2] == ["pr", "merge"]:
        raise ProductionGuardViolation("gh pr merge (el merge lo hace una persona)")
    if arguments[:1] == ["api"]:
        joined_arguments = " ".join(arguments)
        method = (option_value(arguments, "-X", "--method") or "").upper()
        if re.search(r"/pulls/\d+/merge\b|/merges\b|/git/refs/heads/(main|master)\b", joined_arguments) and method in HTTP_WRITE_METHODS:
            raise ProductionGuardViolation("merge o actualización de rama protegida vía gh api")


def find_linked_supabase_ref(start_directory):
    directory = os.path.abspath(start_directory)
    while True:
        project_ref_path = os.path.join(directory, "supabase", ".temp", "project-ref")
        if os.path.isfile(project_ref_path):
            try:
                return open(project_ref_path).read().strip()
            except OSError:
                return None
        parent_directory = os.path.dirname(directory)
        if parent_directory == directory:
            return None
        directory = parent_directory


def resolve_supabase_target(supabase_words, working_directory):
    explicit_ref = option_value(supabase_words, "--project-ref")
    if explicit_ref:
        return explicit_ref
    remote_value = option_value(supabase_words, "--remote")
    if remote_value:
        return PRODUCTION_SUPABASE_REF if PRODUCTION_SUPABASE_REF in remote_value else remote_value
    database_url = option_value(supabase_words, "--db-url")
    if database_url:
        return PRODUCTION_SUPABASE_REF if PRODUCTION_SUPABASE_REF in database_url else "url-no-prod"
    if "--local" in supabase_words:
        return "local"
    workdir = option_value(supabase_words, "--workdir")
    lookup_directory = os.path.join(working_directory, workdir) if workdir else working_directory
    return find_linked_supabase_ref(lookup_directory)


def targets_remote(supabase_words):
    return any(
        word in {"--linked", "--remote"} or word.startswith(("--remote=", "--db-url", "--project-ref"))
        for word in supabase_words
    )


def read_sql_for_query(supabase_words, working_directory):
    sql_file = option_value(supabase_words, "-f", "--file")
    if sql_file:
        try:
            return open(os.path.join(working_directory, sql_file)).read()
        except OSError:
            return None
    query_index = supabase_words.index("query")
    options_with_values = {"-o", "--output", "--db-url", "--workdir", "--project-ref", "--profile", "-f", "--file"}
    skip_next = False
    for word in supabase_words[query_index + 1:]:
        if skip_next:
            skip_next = False
            continue
        if word in options_with_values:
            skip_next = True
            continue
        if word.startswith("-"):
            continue
        return word
    return None


def sql_writes(sql_text):
    without_comments = re.sub(r"--[^\n]*|/\*.*?\*/", " ", sql_text, flags=re.S)
    without_string_literals = re.sub(r"'(?:[^']|'')*'", "''", without_comments)
    return bool(SQL_WRITE_PATTERN.search(without_string_literals))


def check_supabase_cli(supabase_words, working_directory):
    subcommand_words = [word for word in supabase_words[1:] if not word.startswith("-")]
    subcommand = tuple(subcommand_words[:2])
    is_remote_write = subcommand in SUPABASE_REMOTE_WRITE_SUBCOMMANDS
    is_local_default = subcommand in SUPABASE_SUBCOMMANDS_THAT_DEFAULT_TO_LOCAL
    if not (is_remote_write or is_local_default):
        return
    if is_local_default and not targets_remote(supabase_words):
        return
    if is_remote_write and "--local" in supabase_words:
        return
    target_ref = resolve_supabase_target(supabase_words, working_directory)
    if target_ref != PRODUCTION_SUPABASE_REF:
        return
    if subcommand == ("db", "query"):
        sql_text = read_sql_for_query(supabase_words, working_directory)
        if sql_text is not None and not sql_writes(sql_text):
            return
        raise ProductionGuardViolation("SQL de escritura (o no verificable) contra Supabase de producción")
    raise ProductionGuardViolation(f"'supabase {' '.join(subcommand)}' contra Supabase de producción")


def check_http_client(http_words):
    joined_arguments = " ".join(http_words)
    if PRODUCTION_SUPABASE_REF not in joined_arguments:
        return
    method = (option_value(http_words, "-X", "--request") or "").upper()
    has_body = any(word in HTTP_WRITE_FLAGS or word.startswith(tuple(flag + "=" for flag in HTTP_WRITE_FLAGS)) for word in http_words)
    if method in HTTP_WRITE_METHODS or has_body:
        raise ProductionGuardViolation("petición HTTP de escritura contra Supabase de producción")


def check_postgres_client(postgres_words):
    if PRODUCTION_SUPABASE_REF in " ".join(postgres_words):
        raise ProductionGuardViolation("conexión psql a la base de producción (no se puede verificar que sea solo lectura)")


def check_vercel(vercel_words):
    arguments = vercel_words[1:]
    target = option_value(arguments, "--target")
    if "--prod" in arguments or "--production" in arguments or target == "production":
        raise ProductionGuardViolation("despliegue a Vercel Production")
    if arguments[:1] and arguments[0] in {"promote", "rollback", "alias"}:
        raise ProductionGuardViolation(f"vercel {arguments[0]} (afecta producción)")
    if arguments[:1] == ["env"] and len(arguments) > 1 and arguments[1] in {"add", "rm", "remove", "update"} and "production" in arguments:
        raise ProductionGuardViolation("cambio de variables de Vercel Production")


def check_simple_command(words, working_directory, nesting_depth):
    words = strip_package_runner(strip_wrappers_and_assignments(words))
    if not words:
        return working_directory
    name = program_name(words[0])
    if name == "cd":
        destination = words[1] if len(words) > 1 else os.path.expanduser("~")
        return os.path.normpath(os.path.join(working_directory, os.path.expanduser(destination)))
    if name in SHELLS_WITH_INLINE_SCRIPT and "-c" in words:
        inline_script_index = words.index("-c") + 1
        if inline_script_index < len(words):
            check_command_text(words[inline_script_index], working_directory, nesting_depth + 1)
        return working_directory
    if name == "eval":
        check_command_text(" ".join(words[1:]), working_directory, nesting_depth + 1)
        return working_directory
    if name == "git" and "push" in words:
        check_git_push(words, working_directory)
    elif name == "gh":
        check_github_cli(words)
    elif name == "supabase":
        check_supabase_cli(words, working_directory)
    elif name in {"curl", "wget", "http", "https", "xh"}:
        check_http_client(words)
    elif name == "psql":
        check_postgres_client(words)
    elif name == "vercel":
        check_vercel(words)
    return working_directory


def check_command_text(command_text, working_directory, nesting_depth=0):
    if nesting_depth > 3:
        return
    for substitution in re.findall(r"\$\(([^()]*)\)|`([^`]*)`", command_text):
        check_command_text(substitution[0] or substitution[1], working_directory, nesting_depth + 1)
    for simple_command in split_into_simple_commands(tokenize_shell(command_text)):
        working_directory = check_simple_command(simple_command, working_directory, nesting_depth)


def check_supabase_mcp_tool(tool_name, tool_input):
    if tool_input.get("project_id") != PRODUCTION_SUPABASE_REF:
        return
    short_tool_name = tool_name.rsplit("__", 1)[-1]
    if short_tool_name in SUPABASE_MCP_WRITE_TOOLS:
        raise ProductionGuardViolation(f"{short_tool_name} en Supabase de producción")
    if short_tool_name == "execute_sql" and sql_writes(tool_input.get("query", "")):
        raise ProductionGuardViolation("SQL de escritura en Supabase de producción")


def main():
    hook_input = json.load(sys.stdin)
    tool_name = hook_input.get("tool_name", "")
    tool_input = hook_input.get("tool_input", {}) or {}
    working_directory = hook_input.get("cwd") or os.getcwd()
    command_text = tool_input.get("command", "") if tool_name == "Bash" else ""
    try:
        if tool_name == "Bash":
            check_command_text(command_text, working_directory)
        elif "supabase" in tool_name.lower():
            check_supabase_mcp_tool(tool_name, tool_input)
    except ProductionGuardViolation as violation:
        deny(str(violation))
    except Exception as unexpected_error:
        if re.search(r"\b(push|supabase|vercel|psql|hyjelngckvqoanckqwep)\b", command_text + json.dumps(tool_input)):
            deny(f"no se pudo verificar el comando de forma segura ({unexpected_error.__class__.__name__})")
    sys.exit(0)


if __name__ == "__main__":
    main()
