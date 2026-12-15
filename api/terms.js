const HTTP_BAD_GATEWAY = 502;
const HTTP_SERVER_ERROR = 500;

function buildGetTermsUrl() {
  const supabaseUrl = process.env.SUPABASE_URL;
  if (!supabaseUrl) return null;
  return `${supabaseUrl.replace(/\/+$/, '')}/functions/v1/get-terms`;
}

module.exports = async function proxyTermsDocument(request, response) {
  const getTermsUrl = buildGetTermsUrl();
  if (!getTermsUrl) {
    response.status(HTTP_SERVER_ERROR).send('SUPABASE_URL no está configurada');
    return;
  }

  try {
    const upstream = await fetch(getTermsUrl);
    const body = Buffer.from(await upstream.arrayBuffer());
    response.status(upstream.status);
    response.setHeader('Content-Type', upstream.headers.get('content-type') || 'application/pdf');
    const disposition = upstream.headers.get('content-disposition');
    if (disposition) response.setHeader('Content-Disposition', disposition);
    response.send(body);
  } catch (error) {
    response.status(HTTP_BAD_GATEWAY).send('No se pudo obtener el documento');
  }
};
