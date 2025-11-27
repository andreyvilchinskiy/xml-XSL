<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="UTF-8"/>

<xsl:variable name="teacherName">Борисов И.О.</xsl:variable>
<xsl:variable name="topicXML">XML</xsl:variable>
<xsl:variable name="topicXSLT">XSLT</xsl:variable>

<xsl:template match="text()"/>

<xsl:template match="/">
<html>
<head>
    <title>Наши курсы</title>
</head>
<body>
    <h1>Наши курсы</h1>
    
    <h3>Курсы, которые читает <xsl:value-of select="$teacherName"/></h3>
    <ul>
        <xsl:for-each select="courses/course[teachers/teacher = $teacherName]">
            <li><xsl:value-of select="title"/></li>
        </xsl:for-each>
    </ul>
    
    <h3>Курсы, которые используют <xsl:value-of select="$topicXML"/></h3>
    <ul>
        <xsl:for-each select="courses/course[keywords/keyword = $topicXML]">
            <li><xsl:value-of select="title"/></li>
        </xsl:for-each>
    </ul>
    
    <h3>Курсы, которые читает <xsl:value-of select="$teacherName"/>, 
        и в которых есть тема <xsl:value-of select="$topicXSLT"/>
    </h3>
    <ul>
        <xsl:for-each select="courses/course[
            teachers/teacher = $teacherName and 
            keywords/keyword = $topicXSLT]">
            <li><xsl:value-of select="title"/></li>
        </xsl:for-each>
    </ul>
</body>
</html>
</xsl:template>

</xsl:stylesheet>