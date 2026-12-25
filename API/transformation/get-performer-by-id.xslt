<?xml version="1.0" encoding="UTF-8"?>
<!--
  get-performer-by-id.xslt
  Transformation:  festival.xml  →  performer-{id}.json
  Endpoint:        GET /api/performers/{id}
  Parameters:      performerId  (string, required, e.g. "P01")
  Usage:           xsltproc - -stringparam performerId P01 get-performer-by-id.xslt festival.xml
-->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="text" encoding="UTF-8" indent="no"/>
    <xsl:strip-space elements="*"/>

    <!-- Path parameter: performer ID -->
    <xsl:param name="performerId" select="'P01'"/>

    <xsl:template match="/">
        <xsl:variable name="p" select="festival/performers/performer[@id = $performerId]"/>
        <xsl:choose>
            <xsl:when test="$p">
                <xsl:variable name="events" select="festival/programme/event[@performer = $performerId]"/>
                <xsl:text>{&#10;</xsl:text>
                <xsl:text>  "id": "</xsl:text><xsl:value-of select="$p/@id"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>  "name": "</xsl:text><xsl:value-of select="$p/name"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>  "genre": "</xsl:text><xsl:value-of select="$p/genre"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>  "country": "</xsl:text><xsl:value-of select="$p/country"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>  "events": [&#10;</xsl:text>
                <xsl:for-each select="$events">
                    <xsl:if test="position() > 1"><xsl:text>,&#10;</xsl:text></xsl:if>
                    <xsl:text>    {&#10;</xsl:text>
                    <xsl:text>      "id": "</xsl:text><xsl:value-of select="@id"/><xsl:text>",&#10;</xsl:text>
                    <xsl:text>      "day": "</xsl:text><xsl:value-of select="@day"/><xsl:text>",&#10;</xsl:text>
                    <xsl:text>      "venueId": "</xsl:text><xsl:value-of select="@venue"/><xsl:text>",&#10;</xsl:text>
                    <xsl:text>      "start": "</xsl:text><xsl:value-of select="@start"/><xsl:text>",&#10;</xsl:text>
                    <xsl:text>      "end": "</xsl:text><xsl:value-of select="@end"/><xsl:text>",&#10;</xsl:text>
                    <xsl:text>      "links": { "self": "/api/events/</xsl:text><xsl:value-of select="@id"/><xsl:text>" }&#10;</xsl:text>
                    <xsl:text>    }</xsl:text>
                </xsl:for-each>
                <xsl:text>&#10;  ],&#10;</xsl:text>
                <xsl:text>  "links": {&#10;</xsl:text>
                <xsl:text>    "self": "/api/performers/</xsl:text><xsl:value-of select="$p/@id"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>    "events": "/api/events?performerId=</xsl:text><xsl:value-of select="$p/@id"/><xsl:text>"&#10;</xsl:text>
                <xsl:text>  }&#10;</xsl:text>
                <xsl:text>}&#10;</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>{&#10;</xsl:text>
                <xsl:text>  "error": "Not Found",&#10;</xsl:text>
                <xsl:text>  "message": "Performer '</xsl:text><xsl:value-of select="$performerId"/><xsl:text>' does not exist.",&#10;</xsl:text>
                <xsl:text>  "status": 404&#10;</xsl:text>
                <xsl:text>}&#10;</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

</xsl:stylesheet>
