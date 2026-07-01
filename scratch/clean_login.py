import sys

file_path = r'c:\Users\Daniel\Desktop\pokemongo\Juego_QR\lib\features\auth\screens\login_screen.dart'
with open(file_path, 'r', encoding='utf-8') as f:
    lines = f.readlines()

# We want to remove lines from 839 to 860 (1-indexed)
# 0-indexed: lines[838:860]
start = 838
end = 860

del lines[start:end]

with open(file_path, 'w', encoding='utf-8') as f:
    f.writelines(lines)
print("Successfully cleaned the file.")
