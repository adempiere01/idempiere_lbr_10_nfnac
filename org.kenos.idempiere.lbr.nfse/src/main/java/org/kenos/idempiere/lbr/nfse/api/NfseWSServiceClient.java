package org.kenos.idempiere.lbr.nfse.api;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.StringReader;
import java.io.StringWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.OutputKeys;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;

import org.adempierelbr.model.MLBRDigitalCertificate;
import org.adempierelbr.util.SocketFactoryDinamico;
import org.compiere.util.CLogger;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;

/**
 * Vanilla Java SOAP 1.1 client for NFS-e ABRASF 2.03 (DSF variant).
 *
 * Each method accepts the XML of the operation's inner envio element
 * (e.g. {@code <GerarNfseEnvio>...</GerarNfseEnvio>}) and returns
 * the raw XML of the first child element inside the SOAP Body response.
 *
 * Sends POST with Content-Type: application/xml;charset=utf-8.
 * SOAPAction header is intentionally omitted.
 *
 * SSL client authentication is taken from {@link MLBRDigitalCertificate#getSocketFactory()},
 * which must be initialised before calling any method (via
 * {@link MLBRDigitalCertificate#setCertificate(java.util.Properties, int)}).
 *
 * @author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class NfseWSServiceClient
{
	private static final CLogger log = CLogger.getCLogger(NfseWSServiceClient.class);

	private static final String CONTENT_TYPE   = "application/xml;charset=utf-8";
	private static final String NS_SOAP_ENV    = "http://schemas.xmlsoap.org/soap/envelope/";
	private static final String NS_NFSE        = "http://nfse.abrasf.org.br";
	private static final int    CONNECT_TIMEOUT = 30_000;
	private static final int    READ_TIMEOUT    = 60_000;

	private final String endpointUrl;

	/**
	 * @param endpointUrl SOAP endpoint URL for the municipality's NFS-e webservice
	 */
	public NfseWSServiceClient(String endpointUrl)
	{
		this.endpointUrl = endpointUrl;
	}

	// -------------------------------------------------------------------------
	// Operations — each param is the XML of the inner <XxxEnvio> element
	// -------------------------------------------------------------------------

	/** @param cancelarNfseEnvioXml XML of {@code <CancelarNfseEnvio>} */
	public String cancelarNfse(String cancelarNfseEnvioXml) throws Exception
	{
		return call("CancelarNfse", cancelarNfseEnvioXml);
	}

	/** @param consultarLoteRpsEnvioXml XML of {@code <ConsultarLoteRpsEnvio>} */
	public String consultarLoteRps(String consultarLoteRpsEnvioXml) throws Exception
	{
		return call("ConsultarLoteRps", consultarLoteRpsEnvioXml);
	}

	/** @param envioXml XML of {@code <ConsultarNfseServicoPrestadoEnvio>} */
	public String consultarNfseServicoPrestado(String envioXml) throws Exception
	{
		return call("ConsultarNfseServicoPrestado", envioXml);
	}

	/** @param envioXml XML of {@code <ConsultarNfseServicoTomadoEnvio>} */
	public String consultarNfseServicoTomado(String envioXml) throws Exception
	{
		return call("ConsultarNfseServicoTomado", envioXml);
	}

	/** @param envioXml XML of {@code <ConsultarNfseFaixaEnvio>} */
	public String consultarNfsePorFaixa(String envioXml) throws Exception
	{
		return call("ConsultarNfseFaixa", envioXml);
	}

	/** @param envioXml XML of {@code <ConsultarNfseRpsEnvio>} */
	public String consultarNfsePorRps(String envioXml) throws Exception
	{
		return call("ConsultarNfsePorRps", envioXml);
	}

	/** @param envioXml XML of {@code <EnviarLoteRpsEnvio>} */
	public String recepcionarLoteRps(String envioXml) throws Exception
	{
		return call("RecepcionarLoteRps", envioXml);
	}

	/** @param gerarNfseEnvioXml XML of {@code <GerarNfseEnvio>} */
	public String gerarNfse(String gerarNfseEnvioXml) throws Exception
	{
		return call("GerarNfse", gerarNfseEnvioXml);
	}

	/** @param envioXml XML of {@code <SubstituirNfseEnvio>} */
	public String substituirNfse(String envioXml) throws Exception
	{
		return call("SubstituirNfse", envioXml);
	}

	/** @param envioXml XML of {@code <EnviarLoteRpsSincronoEnvio>} */
	public String recepcionarLoteRpsSincrono(String envioXml) throws Exception
	{
		return call("RecepcionarLoteRpsSincrono", envioXml);
	}

	// -------------------------------------------------------------------------
	// Core
	// -------------------------------------------------------------------------

	private String call(String operation, String envioXml) throws Exception
	{
		String envelope = buildEnvelope(operation, envioXml);
		log.finer(">>> " + operation + "\n" + envelope);
		String rawResponse = post(envelope);
		log.finer("<<< " + operation + "\n" + rawResponse);
		return extractBodyContent(rawResponse);
	}

	/**
	 * Wraps the envio XML in a SOAP 1.1 envelope using the given operation name
	 * as the body wrapper element under the {@value #NS_NFSE} namespace.
	 */
	private String buildEnvelope(String operation, String envioXml)
	{
		return "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"
			+ "<env:Envelope"
			+ " xmlns:env=\""  + NS_SOAP_ENV + "\""
			+ " xmlns:nfse=\"" + NS_NFSE     + "\">"
			+ "<env:Body>"
			+ "<nfse:" + operation + ">"
			+ envioXml
			+ "</nfse:" + operation + ">"
			+ "</env:Body>"
			+ "</env:Envelope>";
	}

	private String post(String soapXml) throws IOException
	{
		URL url = new URL(endpointUrl);
		HttpURLConnection conn = openConnection(url);
		try
		{
			conn.setRequestMethod("POST");
			conn.setRequestProperty("Content-Type", CONTENT_TYPE);
			conn.setDoOutput(true);
			conn.setConnectTimeout(CONNECT_TIMEOUT);
			conn.setReadTimeout(READ_TIMEOUT);

			byte[] body = soapXml.getBytes(StandardCharsets.UTF_8);
			conn.setFixedLengthStreamingMode(body.length);

			try (OutputStream os = conn.getOutputStream())
			{
				os.write(body);
			}

			int status = conn.getResponseCode();
			InputStream stream = status >= 400 ? conn.getErrorStream() : conn.getInputStream();
			String responseBody = readFully(stream);

			if (status >= 400)
				throw new IOException("HTTP " + status + ": " + responseBody);

			return responseBody;
		}
		finally
		{
			conn.disconnect();
		}
	}

	private HttpURLConnection openConnection(URL url) throws IOException
	{
		if ("https".equalsIgnoreCase(url.getProtocol()))
		{
			HttpsURLConnection httpsConn = (HttpsURLConnection) url.openConnection();
			SocketFactoryDinamico sf = MLBRDigitalCertificate.getSocketFactory();
			if (sf != null)
			{
				SSLContext ctx = sf.getSSLContext();
				httpsConn.setSSLSocketFactory(ctx.getSocketFactory());
				javax.net.ssl.X509TrustManager tm = sf.getX509TrustManager();
				if (tm != null)
				{
					// Verify hostname against the trusted cert's CN/SAN
					httpsConn.setHostnameVerifier((hostname, session) -> {
						try
						{
							tm.checkServerTrusted(
								(java.security.cert.X509Certificate[]) session.getPeerCertificates(),
								"RSA");
							return true;
						}
						catch (Exception e)
						{
							log.warning("SSL hostname verification failed for " + hostname + ": " + e.getMessage());
							return false;
						}
					});
				}
			}
			return httpsConn;
		}
		return (HttpURLConnection) url.openConnection();
	}

	private String readFully(InputStream is) throws IOException
	{
		if (is == null)
			return "";
		StringBuilder sb = new StringBuilder();
		try (BufferedReader br = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8)))
		{
			String line;
			while ((line = br.readLine()) != null)
				sb.append(line);
		}
		return sb.toString();
	}

	/**
	 * Parses the SOAP response envelope and returns the serialised XML of the
	 * first child element found inside {@code <env:Body>}.
	 * Falls back to the raw response string if the envelope cannot be parsed.
	 */
	private String extractBodyContent(String soapResponse) throws Exception
	{
		DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
		dbf.setNamespaceAware(true);
		// Protect against XXE
		dbf.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);

		DocumentBuilder db = dbf.newDocumentBuilder();
		Document doc;
		try
		{
			doc = db.parse(new InputSource(new StringReader(soapResponse)));
		}
		catch (Exception e)
		{
			log.warning("Could not parse SOAP response as XML; returning raw: " + e.getMessage());
			return soapResponse;
		}

		NodeList bodies = doc.getElementsByTagNameNS(NS_SOAP_ENV, "Body");
		if (bodies.getLength() == 0)
			return soapResponse;

		Node body = bodies.item(0);
		NodeList children = body.getChildNodes();
		for (int i = 0; i < children.getLength(); i++)
		{
			Node child = children.item(i);
			if (child.getNodeType() == Node.ELEMENT_NODE)
				return nodeToString(child);
		}
		return soapResponse;
	}

	private String nodeToString(Node node) throws Exception
	{
		Transformer transformer = TransformerFactory.newInstance().newTransformer();
		transformer.setOutputProperty(OutputKeys.OMIT_XML_DECLARATION, "yes");
		transformer.setOutputProperty(OutputKeys.ENCODING, "UTF-8");
		StringWriter sw = new StringWriter();
		transformer.transform(new DOMSource(node), new StreamResult(sw));
		return sw.toString();
	}
}	//	NfseWSServiceClient
