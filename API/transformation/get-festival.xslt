<?xml version="1.0" encoding="UTF-8"?>
<!--
  get-festival.xslt
  Transformation:  festival.xml  →  festival.json
  Endpoint:        GET /api/festival
  Parameters:      none
  Processor:       XSLT 1.0 (xsltproc, Saxon, Xalan)
  Usage:           xsltproc get-festival.xslt festival.xml
-->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="text" encoding="UTF-8" indent="no"/>
    <xsl:strip-space elements="*"/>

    <xsl:template match="/">
        <xsl:apply-templates select="festival"/>
    </xsl:template>

    <xsl:template match="festival">
        <xsl:text>{&#10;</xsl:text>
        <xsl:text>  "id": "</xsl:text><xsl:value-of select="@id"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>  "name": "</xsl:text><xsl:value-of select="@name"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>  "edition": </xsl:text><xsl:value-of select="@edition"/><xsl:text>,&#10;</xsl:text>
        <xsl:text>  "year": </xsl:text><xsl:value-of select="@year"/><xsl:text>,&#10;</xsl:text>
        <xsl:text>  "description": "</xsl:text><xsl:value-of select="description"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>  "location": {&#10;</xsl:text>
        <xsl:text>    "city": "</xsl:text><xsl:value-of select="location/city"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>    "country": "</xsl:text><xsl:value-of select="location/country"/><xsl:text>"&#10;</xsl:text>
        <xsl:text>  },&#10;</xsl:text>
        <xsl:text>  "dates": {&#10;</xsl:text>
        <xsl:text>    "start": "</xsl:text><xsl:value-of select="dateRange/@start"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>    "end": "</xsl:text><xsl:value-of select="dateRange/@end"/><xsl:text>"&#10;</xsl:text>
        <xsl:text>  },&#10;</xsl:text>
        <xsl:text>  "tickets": [&#10;</xsl:text>
        <xsl:for-each select="tickets/tier">
            <xsl:if test="position() > 1"><xsl:text>,&#10;</xsl:text></xsl:if>
            <xsl:text>    {&#10;</xsl:text>
            <xsl:text>      "id": "</xsl:text><xsl:value-of select="@id"/><xsl:text>",&#10;</xsl:text>
            <xsl:text>      "name": "</xsl:text><xsl:value-of select="@name"/><xsl:text>",&#10;</xsl:text>
            <xsl:text>      "price": </xsl:text><xsl:value-of select="@price"/><xsl:text>,&#10;</xsl:text>
            <xsl:text>      "currency": "</xsl:text><xsl:value-of select="@currency"/><xsl:text>"&#10;</xsl:text>
            <xsl:text>    }</xsl:text>
        </xsl:for-each>
        <xsl:text>&#10;  ],&#10;</xsl:text>
        <xsl:text>  "links": {&#10;</xsl:text>
        <xsl:text>    "self": "/api/festival",&#10;</xsl:text>
        <xsl:text>    "venues": "/api/venues",&#10;</xsl:text>
        <xsl:text>    "performers": "/api/performers",&#10;</xsl:text>
        <xsl:text>    "events": "/api/events"&#10;</xsl:text>
        <xsl:text>  }&#10;</xsl:text>
        <xsl:text>}&#10;</xsl:text>
    </xsl:template>

</xsl:stylesheet>
