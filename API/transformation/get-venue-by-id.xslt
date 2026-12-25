<?xml version="1.0" encoding="UTF-8"?>
<!--
  get-venue-by-id.xslt
  Transformation:  festival.xml  →  venue-{id}.json
  Endpoint:        GET /api/venues/{id}
  Parameters:      venueId  (string, required, e.g. "V1")
  Usage:           xsltproc - -stringparam venueId V1 get-venue-by-id.xslt festival.xml
-->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="text" encoding="UTF-8" indent="no"/>
    <xsl:strip-space elements="*"/>

    <!-- Path parameter: venue ID -->
    <xsl:param name="venueId" select="'V1'"/>

    <xsl:template match="/">
        <xsl:variable name="venue" select="festival/venues/venue[@id = $venueId]"/>
        <xsl:choose>
            <xsl:when test="$venue">
                <!-- Collect events for this venue to build summary counts -->
                <xsl:variable name="events" select="festival/programme/event[@venue = $venueId]"/>
                <xsl:text>{&#10;</xsl:text>
                <xsl:text>  "id": "</xsl:text><xsl:value-of select="$venue/@id"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>  "name": "</xsl:text><xsl:value-of select="$venue/name"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>  "capacity": </xsl:text><xsl:value-of select="$venue/capacity"/><xsl:text>,&#10;</xsl:text>
                <xsl:text>  "type": "</xsl:text><xsl:value-of select="$venue/type"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>  "eventCount": </xsl:text><xsl:value-of select="count($events)"/><xsl:text>,&#10;</xsl:text>
                <xsl:text>  "links": {&#10;</xsl:text>
                <xsl:text>    "self": "/api/venues/</xsl:text><xsl:value-of select="$venue/@id"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>    "events": "/api/events?venueId=</xsl:text><xsl:value-of select="$venue/@id"/><xsl:text>"&#10;</xsl:text>
                <xsl:text>  }&#10;</xsl:text>
                <xsl:text>}&#10;</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <!-- 404-style error payload -->
                <xsl:text>{&#10;</xsl:text>
                <xsl:text>  "error": "Not Found",&#10;</xsl:text>
                <xsl:text>  "message": "Venue '</xsl:text>
                <xsl:value-of select="$venueId"/>
                <xsl:text>' does not exist.",&#10;</xsl:text>
                <xsl:text>  "status": 404&#10;</xsl:text>
                <xsl:text>}&#10;</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

</xsl:stylesheet>
