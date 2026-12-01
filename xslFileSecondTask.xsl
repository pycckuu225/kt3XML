<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" 
		xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	
	
	<xsl:template match="/">
    <html>
		<h1>Список курсов в которых рассматривается тема XML</h1>
        <xsl:apply-templates select="courses/course[keywords/keyword[contains(., 'XML')]]"/>
    </html>
	</xsl:template>

	<xsl:template match="course">
    	<h2><xsl:value-of select="title"/></h2>
	</xsl:template>


</xsl:stylesheet>
