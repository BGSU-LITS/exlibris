<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template name="toWhomIsConcerned">
        <xsl:for-each select="notification_data">
            <p>
                @@dear@@
                <xsl:choose>
                    <xsl:when test="receivers/receiver/user/preferred_first_name!=''">
                        <xsl:value-of select="receivers/receiver/user/preferred_first_name"/>,
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="receivers/receiver/user/first_name"/>,
                    </xsl:otherwise>
                </xsl:choose>
            </p>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="sincerely">
        <xsl:param name="questions">
            <p>If you have any questions, please reply to this email.</p>
        </xsl:param>
        <xsl:param name="sincerely"/>
        <xsl:param name="department"/>
        <xsl:if test="$questions!=''">
            <xsl:copy-of select="$questions"/>
        </xsl:if>
        <xsl:if test="$department!=''">
            <p>
                <xsl:if test="$sincerely!=''">
                    <xsl:value-of select="$sincerely"/>,<br/>
                </xsl:if>
                <xsl:value-of select="$department"/>
            </p>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>
