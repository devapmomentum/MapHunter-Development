const HTTP_BAD_GATEWAY = 502;
const HTTP_SERVER_ERROR = 500;
const FORWARDED_REQUEST_HEADERS = ['content-type'];

function buildHubmyAuthCallbackUrl(requestUrl) {
  const supabaseUrl = process.env.SUPABASE_URL;
  if (!supabaseUrl) return null;
  const queryStart = requestUrl.indexOf('?');
  const query = queryStart === -1 ? '' : requestUrl.slice(queryStart);
  return `${supabaseUrl.replace(/\/+$/, '')}/functions/v1/hubmy-auth/callback${query}`;
}

function readRawBody(request) {
  return new Promise((resolve, reject) => {
    const chunks = [];
    request.on('data', (chunk) => chunks.push(chunk));
    request.on('end', () => resolve(Buffer.concat(chunks)));
    request.on('error', reject);
  });
}

function pickForwardedHeaders(request) {
  const headers = {};
  for (const name of FORWARDED_REQUEST_HEADERS) {
    if (request.headers[name]) headers[name] = request.headers[name];
  }
  return headers;
}

module.exports = async function forwardHubmyAuthCallback(request, response) {
  const callbackUrl = buildHubmyAuthCallbackUrl(request.url);
  if (!callbackUrl) {
    response.status(HTTP_SERVER_ERROR).send('SUPABASE_URL no está configurada');
    return;
  }

  try {
    const hasBody = request.method !== 'GET' && request.method !== 'HEAD';
    const upstream = await fetch(callbackUrl, {
      method: request.method,
      headers: pickForwardedHeaders(request),
      body: hasBody ? await readRawBody(request) : undefined,
      redirect: 'manual',
    });
    const location = upstream.headers.get('location');
    if (location) response.setHeader('Location', location);
    response.setHeader('Cache-Control', 'no-store');
    response.status(upstream.status).send(Buffer.from(await upstream.arrayBuffer()));
  } catch (error) {
    response.status(HTTP_BAD_GATEWAY).send('No se pudo contactar el servicio de autenticación');
  }
};
