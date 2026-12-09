<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:include href="header.xsl"/>
    <xsl:include href="senderReceiver.xsl"/>
    <xsl:include href="mailReason.xsl"/>
    <xsl:include href="footer.xsl"/>
    <xsl:include href="style.xsl"/>
    <xsl:include href="recordTitle.xsl"/>
    <xsl:template name="formatDateTime">
        <xsl:param name="datetime"/>
        <xsl:variable name="match" select="'^([0-9]{2})/([0-9]{2})/([0-9]{4}) ([0-9]{2}):([0-9]{2})(?::([0-9]{2}))?(.*)$'"/>
        <xsl:choose>
            <xsl:when test="matches($datetime, $match)">
                <xsl:value-of select="replace($datetime, $match, '$1/$2/$3 ')"/>
                <xsl:variable name="hour" select="number(replace($datetime, $match, '$4'))"/>
                <xsl:choose>
                    <xsl:when test="$hour = 0">
                        12
                        <xsl:value-of select="replace($datetime, $match, ':$5 AM $7')"/>
                    </xsl:when>
                    <xsl:when test="$hour &lt; 12">
                        <xsl:value-of select="$hour"/>
                        <xsl:value-of select="replace($datetime, $match, ':$5 AM $7')"/>
                    </xsl:when>
                    <xsl:when test="$hour = 12">
                        12
                        <xsl:value-of select="replace($datetime, $match, ':$5 PM $7')"/>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$hour - 12"/>
                        <xsl:value-of select="replace($datetime, $match, ':$5 PM $7')"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$datetime"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    <xsl:template match="/">
        <html>
			<xsl:if test="notification_data/languages/string">
				<xsl:attribute name="lang">
					<xsl:value-of select="notification_data/languages/string"/>
				</xsl:attribute>
			</xsl:if>
            <head>
				<title>
					<xsl:value-of select="notification_data/general_data/subject"/>
				</title>
                <xsl:call-template name="generalStyle"/>
            </head>
            <body>
                <xsl:attribute name="style">
                    <xsl:call-template name="bodyStyleCss"/><!-- style.xsl -->
                </xsl:attribute>
                <xsl:call-template name="head"/><!-- header.xsl -->
                <xsl:call-template name="senderReceiver"/><!-- SenderReceiver.xsl -->
                <xsl:call-template name="toWhomIsConcerned"/><!-- mailReason.xsl -->

                <p>
					<xsl:if test="notification_data/short_loans='true'">
						<strong>@@short_loans_message@@</strong>
					</xsl:if>
					<xsl:if test="notification_data/short_loans='false'">
						<strong>@@message@@</strong>
					</xsl:if>
					<br/>
                    Please return or <a href="https://librarysearch.bgsu.edu/discovery/account?vid=01OHIOLINK_BGSU:BGSU">renew</a> materials by the due date to avoid overdue fines. Not all items may be able to be renewed.
                </p>

                <div class="indent">
                    <div class="h1">@@loans@@</div>
				</div>

               	<table>
					<tr>
						<th>@@title@@</th>
						<th>@@description@@</th>
						<th>@@author@@</th>
						<th>@@due_date@@</th>
						<th>@@library@@</th>
					</tr>
              		<xsl:for-each select="notification_data/item_loans/item_loan">
    					<tr>
    						<td><xsl:value-of select="title"/></td>
    						<td><xsl:value-of select="description"/></td>
    						<td><xsl:value-of select="author"/></td>
                            <td>
                                <xsl:call-template name="formatDateTime">
                                    <xsl:with-param name="datetime" select="new_due_date_str"/>
                                </xsl:call-template>
                            </td>
    						<td><xsl:value-of select="library_name"/></td>
    					</tr>
					</xsl:for-each>
               	</table>

				<div>@@additional_info_1@@</div>
				<div>@@additional_info_2@@</div>

                <xsl:call-template name="sincerely">
                    <xsl:with-param name="sincerely">@@sincerely@@</xsl:with-param>
                    <xsl:with-param name="department">@@department@@</xsl:with-param>
                </xsl:call-template><!-- mailReason.xsl -->
                <xsl:call-template name="lastFooter"/><!-- footer.xsl -->
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
