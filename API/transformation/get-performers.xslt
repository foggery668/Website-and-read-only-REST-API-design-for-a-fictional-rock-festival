<?xml version="1.0" encoding="UTF-8"?>
<!--
  get-performers.xslt
  Transformation:  festival.xml  →  performers.json
  Endpoint:        GET /api/performers
  Parameters:      page      (integer, default 1)
                   pageSize  (integer, default 20)
  Usage:           xsltproc - -param page 1 - -param pageSize 10 get-performers.xslt festival.xml
-->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="text" encoding="UTF-8" indent="no"/>
    <xsl:strip-space elements="*"/>

    <!-- Pagination parameters -->
    <xsl:param name="page"     select="1"/>
    <xsl:param name="pageSize" select="20"/>

    <xsl:template match="/">
        <xsl:variable name="allPerformers" select="festival/performers/performer"/>
        <xsl:variable name="total"    select="count($allPerformers)"/>
        <!-- 1-based start/end indices for the current page -->
        <xsl:variable name="start"    select="($page - 1) * $pageSize + 1"/>
        <xsl:variable name="end"      select="$page * $pageSize"/>

        <xsl:text>{&#10;</xsl:text>
        <xsl:text>  "total": </xsl:text><xsl:value-of select="$total"/><xsl:text>,&#10;</xsl:text>
        <xsl:text>  "page": </xsl:text><xsl:value-of select="$page"/><xsl:text>,&#10;</xsl:text>
        <xsl:text>  "pageSize": </xsl:text><xsl:value-of select="$pageSize"/><xsl:text>,&#10;</xsl:text>
        <xsl:text>  "items": [&#10;</xsl:text>
        <xsl:for-each select="$allPerformers[position() >= $start and position() &lt;= $end]">
            <xsl:if test="position() > 1"><xsl:text>,&#10;</xsl:text></xsl:if>
            <xsl:text>    {&#10;</xsl:text>
            <xsl:text>      "id": "</xsl:text><xsl:value-of select="@id"/><xsl:text>",&#10;</xsl:text>
            <xsl:text>      "name": "</xsl:text><xsl:value-of select="name"/><xsl:text>",&#10;</xsl:text>
            <xsl:text>      "genre": "</xsl:text><xsl:value-of select="genre"/><xsl:text>",&#10;</xsl:text>
            <xsl:text>      "country": "</xsl:text><xsl:value-of select="country"/><xsl:text>",&#10;</xsl:text>
            <xsl:text>      "links": {&#10;</xsl:text>
            <xsl:text>        "self": "/api/performers/</xsl:text><xsl:value-of select="@id"/><xsl:text>",&#10;</xsl:text>
            <xsl:text>        "events": "/api/events?performerId=</xsl:text><xsl:value-of select="@id"/><xsl:text>"&#10;</xsl:text>
            <xsl:text>      }&#10;</xsl:text>
            <xsl:text>    }</xsl:text>
        </xsl:for-each>
        <xsl:text>&#10;  ]&#10;</xsl:text>
        <xsl:text>}&#10;</xsl:text>
    </xsl:template>

</xsl:stylesheet>
