<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
            
    <xsl:key name="by-teacher" match="courses/course/teachers/teacher" use="."/>
    <xsl:key name="by-theme" match="courses/course/keywords/keyword" use="."/>

    <xsl:template match="/">
        <html>
            <title>Списки курсов</title>
            <body>
                <h1>Список курсов которые преподает преподаватель "Борисов И.О."</h1>
                <xsl:apply-templates select="key('by-teacher', 'Борисов И.О.')/../.."/>

                <h1>Список курсов в которых рассматривается тема XML</h1>
                <xsl:apply-templates select="key('by-theme', 'XML')/../.."/>

                <h1>Список курсов которые преподает преподаватель "Борисов И.О." и содержат XSLT</h1>
                <xsl:apply-templates select="key('by-theme', 'XSLT')/../..[teachers/teacher = 'Борисов И.О.']"/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="course">
        <h2><xsl:value-of select="title"/></h2>
    </xsl:template>

</xsl:stylesheet>