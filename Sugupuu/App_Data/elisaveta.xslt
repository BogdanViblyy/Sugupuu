<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<!-- Praegune aasta (asendatakse ASP.NET-is DateTime.Now.Year-iga) -->
	<xsl:param name="currentYear" select="2025"/>

	<!-- Nime otsingu parameetrid (täht + minimaalne pikkus) -->
	<xsl:param name="searchText" select="''"/>
	<xsl:param name="minLength" select="0"/>

	<xsl:template match="/">
		<html>
			<head>
				<meta charset="UTF-8"/>
				<title>Elizabeth II sugupuu</title>
			</head>
			<body>

				<!-- Kõik sünniaastad -->
				<h2>Kõik sünniaastad</h2>
				<ul>
					<xsl:for-each select="//person">
						<li>
							<xsl:value-of select="@birthYear"/>
						</li>
					</xsl:for-each>
				</ul>

				<!-- Inimesed, kellel on vähemalt kaks last -->
				<h2>Inimesed, kellel on vähemalt kaks last</h2>
				<ul>
					<xsl:for-each select="//person[count(person) &gt;= 2]">
						<li>
							<xsl:value-of select="@name"/>
						</li>
					</xsl:for-each>
				</ul>

				<!-- Sugupuu tabelina -->
				<h2>Sugupuu tabelina</h2>
				<table border="1" cellpadding="4">
					<tr>
						<th>Nimi</th>
						<th>Sünniaasta</th>
						<th>Vanus</th>
						<th>Vanema nimi</th>
						<th>Vanema vanus lapse sünnil</th>
						<th>Vanavanema nimi</th>
						<th>Laste arv</th>
					</tr>
					<xsl:apply-templates select="//person"/>
				</table>

				<!-- Nimeotsing pikkuse järgi -->
				<h2>Nimeotsing pikkuse järgi</h2>
				<p>
					Otsime nimesid, mis sisaldavad teksti
					'<xsl:value-of select="$searchText"/>' ja mille pikkus on vähemalt
					<xsl:value-of select="$minLength"/> märki.
				</p>
				<ul>
					<xsl:for-each
					  select="//person[contains(@name, $searchText) and string-length(@name) &gt;= $minLength]">
						<li>
							<xsl:value-of select="@name"/>
						</li>
					</xsl:for-each>
				</ul>

			</body>
		</html>
	</xsl:template>

	<!-- Ühe inimese tabelirida -->
	<xsl:template match="person">
		<tr>
			<!-- Nimed pikkusega < 7 – roheline taust -->
			<xsl:attribute name="style">
				<xsl:text>background-color:</xsl:text>
				<xsl:choose>
					<xsl:when test="string-length(@name) &lt; 7">lightgreen</xsl:when>
					<xsl:otherwise>white</xsl:otherwise>
				</xsl:choose>
				<xsl:text>;</xsl:text>
			</xsl:attribute>

			<!-- Nimi -->
			<td>
				<xsl:value-of select="@name"/>
			</td>

			<!-- Sünniaasta -->
			<td>
				<xsl:value-of select="@birthYear"/>
			</td>

			<!-- Vanus = currentYear - birthYear -->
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

			<!-- Vanema vanus lapse sünnil -->
			<td>
				<xsl:choose>
					<xsl:when test="../@birthYear">
						<xsl:value-of select="@birthYear - ../@birthYear"/>
					</xsl:when>
					<xsl:otherwise>—</xsl:otherwise>
				</xsl:choose>
			</td>

			<!-- Vanavanema nimi -->
			<td>
				<xsl:choose>
					<xsl:when test="../../self::person">
						<xsl:value-of select="../../@name"/>
					</xsl:when>
					<xsl:otherwise>—</xsl:otherwise>
				</xsl:choose>
			</td>

			<!-- Laste arv -->
			<td>
				<xsl:value-of select="count(person)"/>
			</td>
		</tr>
	</xsl:template>

</xsl:stylesheet>
