<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<!-- Praegune aasta (asendatakse ASP.NET-is DateTime.Now.Year-iga) -->
	<xsl:param name="currentYear" select="2025"/>

	<!-- Täht, mille põhjal nimi värvitakse punaseks -->
	<xsl:param name="letter" select="'a'"/>

	<xsl:template match="/">
		<html>
			<head>
				<meta charset="UTF-8"/>
				<title>Minu sugupuu</title>
			</head>
			<body>

				<!-- Vanaema nimi; tema lapsed -->
				<h2>Vanaema ja tema lapsed</h2>
				<p>
					<xsl:variable name="grandma" select="//person[not(../person)][1]"/>
					<xsl:value-of select="$grandma/@name"/>
					<xsl:text>; </xsl:text>
					<xsl:for-each select="$grandma/person">
						<xsl:value-of select="@name"/>
						<xsl:if test="position() != last()">, </xsl:if>
					</xsl:for-each>
				</p>

				<!-- Põhitabel: kogu sugupuu -->
				<h2>Sugupuu tabelina</h2>
				<table border="1" cellpadding="4">
					<tr>
						<th>Nimi</th>
						<th>Sünniaasta</th>
						<th>Vanus</th>
						<th>Vanema nimi</th>
						<th>Laste arv</th>
						<th>Elukoht</th>
					</tr>
					<xsl:apply-templates select="//person"/>
				</table>

				<!-- Inimeste arv elukoha järgi -->
				<h2>Inimeste arv elukoha järgi</h2>
				<table border="1" cellpadding="4">
					<tr>
						<th>Elukoht</th>
						<th>Inimeste arv</th>
					</tr>
					<!-- unikaalsed elukohad -->
					<xsl:for-each select="//person[not(@elukoht = preceding::person/@elukoht)]">
						<tr>
							<td>
								<xsl:value-of select="@elukoht"/>
							</td>
							<td>
								<xsl:value-of select="count(//person[@elukoht = current()/@elukoht])"/>
							</td>
						</tr>
					</xsl:for-each>
				</table>

				<!-- Oma lisülesanne: inimesed, kes on vanemad kui 30 -->
				<h2>Inimesed, kes on vanemad kui 30</h2>
				<ul>
					<xsl:for-each select="//person[$currentYear - @birthYear &gt; 30]">
						<li>
							<xsl:value-of select="@name"/>
							<xsl:text> (</xsl:text>
							<xsl:value-of select="$currentYear - @birthYear"/>
							<xsl:text> aastat)</xsl:text>
						</li>
					</xsl:for-each>
				</ul>

			</body>
		</html>
	</xsl:template>

	<!-- Ühe inimese tabelirida -->
	<xsl:template match="person">
		<tr>
			<!-- taust kollane, kui vähemalt kaks last -->
			<xsl:attribute name="style">
				<xsl:if test="count(person) &gt;= 2">
					<xsl:text>background-color: yellow;</xsl:text>
				</xsl:if>
			</xsl:attribute>

			<!-- Nimi: punane, kui sisaldab määratud tähte -->
			<td>
				<xsl:attribute name="style">
					<xsl:if test="contains(@name, $letter)">
						<xsl:text>color: red;</xsl:text>
					</xsl:if>
				</xsl:attribute>
				<xsl:value-of select="@name"/>
			</td>

			<!-- Sünniaasta -->
			<td>
				<xsl:value-of select="@birthYear"/>
			</td>

			<!-- Vanus -->
			<td>
				<xsl:value-of select="$currentYear - @birthYear"/>
			</td>

			<!-- Vanema nimi -->
			<td>
				<xsl:choose>
					<xsl:when test="../self::person">
						<xsl:value-of select="../@name"/>
					</xsl:when>
					<xsl:otherwise>—</xsl:otherwise>
				</xsl:choose>
			</td>

			<!-- Laste arv -->
			<td>
				<xsl:value-of select="count(person)"/>
			</td>

			<!-- Elukoht -->
			<td>
				<xsl:value-of select="@elukoht"/>
			</td>
		</tr>
	</xsl:template>

</xsl:stylesheet>
