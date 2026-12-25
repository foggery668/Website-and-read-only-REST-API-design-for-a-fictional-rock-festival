<?xml version="1.0" encoding="UTF-8"?>
<!--
  get-event-by-id.xslt
  Transformation:  festival.xml  →  event-{id}.json
  Endpoint:        GET /api/events/{id}
  Parameters:      eventId  (string, required, e.g. "E01")
  Usage:           xsltproc - -stringparam eventId E01 get-event-by-id.xslt festival.xml
-->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="text" encoding="UTF-8" indent="no"/>
    <xsl:strip-space elements="*"/>

    <!-- Path parameter: event ID -->
    <xsl:param name="eventId" select="'E01'"/>

    <xsl:template match="/">
        <xsl:variable name="e" select="festival/programme/event[@id = $eventId]"/>
        <xsl:choose>
            <xsl:when test="$e">
                <!-- Resolve related entities via key-like lookups -->
                <xsl:variable name="venue"
                    select="/festival/venues/venue[@id = $e/@venue]"/>
                <xsl:variable name="performer"
                    select="/festival/performers/performer[@id = $e/@performer]"/>

                <xsl:text>{&#10;</xsl:text>
                <xsl:text>  "id": "</xsl:text><xsl:value-of select="$e/@id"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>  "day": "</xsl:text><xsl:value-of select="$e/@day"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>  "start": "</xsl:text><xsl:value-of select="$e/@start"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>  "end": "</xsl:text><xsl:value-of select="$e/@end"/><xsl:text>",&#10;</xsl:text>

                <!-- Inline venue sub-object -->
                <xsl:text>  "venue": {&#10;</xsl:text>
                <xsl:text>    "id": "</xsl:text><xsl:value-of select="$venue/@id"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>    "name": "</xsl:text><xsl:value-of select="$venue/name"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>    "capacity": </xsl:text><xsl:value-of select="$venue/capacity"/><xsl:text>,&#10;</xsl:text>
                <xsl:text>    "type": "</xsl:text><xsl:value-of select="$venue/type"/><xsl:text>"&#10;</xsl:text>
                <xsl:text>  },&#10;</xsl:text>

                <!-- Inline performer sub-object -->
                <xsl:text>  "performer": {&#10;</xsl:text>
                <xsl:text>    "id": "</xsl:text><xsl:value-of select="$performer/@id"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>    "name": "</xsl:text><xsl:value-of select="$performer/name"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>    "genre": "</xsl:text><xsl:value-of select="$performer/genre"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>    "country": "</xsl:text><xsl:value-of select="$performer/country"/><xsl:text>"&#10;</xsl:text>
                <xsl:text>  },&#10;</xsl:text>

                <xsl:text>  "links": {&#10;</xsl:text>
                <xsl:text>    "self": "/api/events/</xsl:text><xsl:value-of select="$e/@id"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>    "venue": "/api/venues/</xsl:text><xsl:value-of select="$e/@venue"/><xsl:text>",&#10;</xsl:text>
                <xsl:text>    "performer": "/api/performers/</xsl:text><xsl:value-of select="$e/@performer"/><xsl:text>"&#10;</xsl:text>
                <xsl:text>  }&#10;</xsl:text>
                <xsl:text>}&#10;</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>{&#10;</xsl:text>
                <xsl:text>  "error": "Not Found",&#10;</xsl:text>
                <xsl:text>  "message": "Event '</xsl:text><xsl:value-of select="$eventId"/><xsl:text>' does not exist.",&#10;</xsl:text>
                <xsl:text>  "status": 404&#10;</xsl:text>
                <xsl:text>}&#10;</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

</xsl:stylesheet>
