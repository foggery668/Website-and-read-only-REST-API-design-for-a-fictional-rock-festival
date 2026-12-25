<?xml version="1.0" encoding="UTF-8"?>
<!--
  get-events.xslt
  Transformation:  festival.xml  →  events.json
  Endpoint:        GET /api/events
  Parameters:
    day          (string, optional, ISO date e.g. "2026-07-24")
    venueId      (string, optional, e.g. "V1")
    performerId  (string, optional, e.g. "P01")
    page         (integer, default 1)
    pageSize     (integer, default 20)
  Usage:
    xsltproc - -stringparam day 2026-07-24 - -param page 1 - -param pageSize 20 \
             get-events.xslt festival.xml
  Notes:
    XSLT 1.0 does not support dynamic node-set filtering with multiple independent
    predicates on intermediate results. This stylesheet applies all active filters
    as combined predicates in a single select expression, using empty-string
    sentinels to mean "no filter applied".
-->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="text" encoding="UTF-8" indent="no"/>
    <xsl:strip-space elements="*"/>

    <!-- Query parameters — empty string means "no filter" -->
    <xsl:param name="day"         select="''"/>
    <xsl:param name="venueId"     select="''"/>
    <xsl:param name="performerId" select="''"/>
    <xsl:param name="page"        select="1"/>
    <xsl:param name="pageSize"    select="20"/>

    <!-- Named template: emit one event as a JSON object -->
    <xsl:template name="event-object">
        <xsl:param name="e"/>
        <xsl:text>    {&#10;</xsl:text>
        <xsl:text>      "id": "</xsl:text><xsl:value-of select="$e/@id"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>      "day": "</xsl:text><xsl:value-of select="$e/@day"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>      "venueId": "</xsl:text><xsl:value-of select="$e/@venue"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>      "venueName": "</xsl:text>
        <xsl:value-of select="/festival/venues/venue[@id = $e/@venue]/name"/>
        <xsl:text>",&#10;</xsl:text>
        <xsl:text>      "performerId": "</xsl:text><xsl:value-of select="$e/@performer"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>      "performerName": "</xsl:text>
        <xsl:value-of select="/festival/performers/performer[@id = $e/@performer]/name"/>
        <xsl:text>",&#10;</xsl:text>
        <xsl:text>      "start": "</xsl:text><xsl:value-of select="$e/@start"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>      "end": "</xsl:text><xsl:value-of select="$e/@end"/><xsl:text>",&#10;</xsl:text>
        <xsl:text>      "links": { "self": "/api/events/</xsl:text><xsl:value-of select="$e/@id"/><xsl:text>" }&#10;</xsl:text>
        <xsl:text>    }</xsl:text>
    </xsl:template>

    <xsl:template match="/">
        <!-- Select events matching all supplied filters.
             Each condition uses: (param = '') or (@attr = param)
             so that a blank parameter is treated as a wildcard. -->
        <xsl:variable name="filtered"
            select="festival/programme/event[
                ($day         = '' or @day       = $day)         and
                ($venueId     = '' or @venue      = $venueId)     and
                ($performerId = '' or @performer  = $performerId)
            ]"/>

        <xsl:variable name="total"   select="count($filtered)"/>
        <xsl:variable name="start"   select="($page - 1) * $pageSize + 1"/>
        <xsl:variable name="end"     select="$page * $pageSize"/>

        <xsl:text>{&#10;</xsl:text>

        <!-- Pagination metadata -->
        <xsl:text>  "total": </xsl:text><xsl:value-of select="$total"/><xsl:text>,&#10;</xsl:text>
        <xsl:text>  "page": </xsl:text><xsl:value-of select="$page"/><xsl:text>,&#10;</xsl:text>
        <xsl:text>  "pageSize": </xsl:text><xsl:value-of select="$pageSize"/><xsl:text>,&#10;</xsl:text>

        <!-- Active filter echo (omitted when empty) -->
        <xsl:text>  "filters": {&#10;</xsl:text>
        <xsl:text>    "day": </xsl:text>
        <xsl:choose>
            <xsl:when test="$day != ''"><xsl:text>"</xsl:text><xsl:value-of select="$day"/><xsl:text>"</xsl:text></xsl:when>
            <xsl:otherwise><xsl:text>null</xsl:text></xsl:otherwise>
        </xsl:choose>
        <xsl:text>,&#10;    "venueId": </xsl:text>
        <xsl:choose>
            <xsl:when test="$venueId != ''"><xsl:text>"</xsl:text><xsl:value-of select="$venueId"/><xsl:text>"</xsl:text></xsl:when>
            <xsl:otherwise><xsl:text>null</xsl:text></xsl:otherwise>
        </xsl:choose>
        <xsl:text>,&#10;    "performerId": </xsl:text>
        <xsl:choose>
            <xsl:when test="$performerId != ''"><xsl:text>"</xsl:text><xsl:value-of select="$performerId"/><xsl:text>"</xsl:text></xsl:when>
            <xsl:otherwise><xsl:text>null</xsl:text></xsl:otherwise>
        </xsl:choose>
        <xsl:text>&#10;  },&#10;</xsl:text>

        <xsl:text>  "items": [&#10;</xsl:text>
        <xsl:for-each select="$filtered[position() >= $start and position() &lt;= $end]">
            <xsl:if test="position() > 1"><xsl:text>,&#10;</xsl:text></xsl:if>
            <xsl:call-template name="event-object">
                <xsl:with-param name="e" select="."/>
            </xsl:call-template>
        </xsl:for-each>
        <xsl:text>&#10;  ]&#10;</xsl:text>
        <xsl:text>}&#10;</xsl:text>
    </xsl:template>

</xsl:stylesheet>
