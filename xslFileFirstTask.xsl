<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" 
		xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	
	
	<xsl:template match="/">
    <html>
		<h1>Список курсов которые преподает преподаватель "Борисов И.О."</h1>
        <xsl:apply-templates select="courses/course[teachers/teacher = 'Борисов И.О.']"/>
    </html>
	</xsl:template>

	<xsl:template match="course">
    	<h2><xsl:value-of select="title"/></h2>
    	<xsl:apply-templates select="keywords/keyword"/>
	</xsl:template>

	<xsl:template match="keyword">
  	  <item><xsl:value-of select="."/></item>
	</xsl:template>

</xsl:stylesheet>
