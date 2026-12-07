/**
 * ExtensionMapper.java
 *
 * This file was auto-generated from WSDL
 * by the Apache Axis2 version: 1.6.4  Built on : Dec 28, 2015 (10:04:10 GMT)
 */
package org.w3.www._2000._09.xmldsig;


/**
 *  ExtensionMapper class
 */
public class ExtensionMapper {

    public static java.lang.Object getTypeObject(
        java.lang.String namespaceURI, java.lang.String typeName,
        javax.xml.stream.XMLStreamReader reader) throws java.lang.Exception {

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "TransformsType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.TransformsType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "DSAKeyValueType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.DSAKeyValueType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "KeyValueType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.KeyValueType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "SPKIDataType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.SPKIDataType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "CanonicalizationMethodType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.CanonicalizationMethodType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "X509DataType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.X509DataType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "ManifestType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.ManifestType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "ObjectType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.ObjectType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "X509IssuerSerialType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.X509IssuerSerialType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "DigestMethodType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.DigestMethodType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "RetrievalMethodType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.RetrievalMethodType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "SignaturePropertiesType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.SignaturePropertiesType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "SignatureValueType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.SignatureValueType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "SignatureType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.SignatureType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "KeyInfoType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.KeyInfoType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "RSAKeyValueType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.RSAKeyValueType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "SignatureMethodType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.SignatureMethodType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "SignaturePropertyType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.SignaturePropertyType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "SignedInfoType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.SignedInfoType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "PGPDataType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.PGPDataType.Factory.parse(reader);
        }

        if ("http://www.w3.org/2000/09/xmldsig#".equals(namespaceURI) &&
                "TransformType".equals(typeName)) {
            return org.w3.www._2000._09.xmldsig.TransformType.Factory.parse(reader);
        }

        throw new org.apache.axis2.databinding.ADBException("Unsupported type " +
            namespaceURI + " " + typeName);
    }
}
