<?xml version="1.0" encoding="UTF-8"?>
<!--
  get-venues.xslt
  Transformation:  festival.xml  →  venues.json
  Endpoint:        GET /api/venues
  Parameters:      none
  Usage:           xsltproc get-venues.xslt festival.xml
-->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="text" encoding="UTF-8" indent="no"/>
    <xsl:strip-space elements="*"/>

    <xsl:template match="/">
        <xsl:text>[&#10;</xsl:text>
        <xsl:for-each select="festival/venues/venue">
            <xsl:if test="position() > 1"><xsl:text>,&#10;</xsl:text></xsl:if>
            <xsl:call-template name="venue-object"/>
        </xsl:for-each>
        <xsl:text>&#10;]&#10;</xsl:text>
    </xsl:template>

    <!-- Named template: render a single venue as a JSON object -->
    <xsl:template name="venue-object">
        <xsl:text>  {&#10;</xsl:text>
        <xsl:text>    "id": "</xsl:text><xsl:value-of select="@id"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>    "name": "</xsl:text><xsl:value-of select="name"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>    "capacity": </xsl:text><xsl:value-of select="capacity"/><xsl:text>,&#10;</xsl:text>
        <xsl:text>    "type": "</xsl:text><xsl:value-of select="type"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>    "links": {&#10;</xsl:text>
        <xsl:text>      "self": "/api/venues/</xsl:text><xsl:value-of select="@id"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>      "events": "/api/events?venueId=</xsl:text><xsl:value-of select="@id"/><xsl:text>"&#10;</xsl:text>
        <xsl:text>    }&#10;</xsl:text>
        <xsl:text>  }</xsl:text>
    </xsl:template>

</xsl:stylesheet>
