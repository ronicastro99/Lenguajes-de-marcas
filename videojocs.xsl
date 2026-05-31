<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  
  <xsl:template match="/">
    <html>
      <head>
        <title>Catàleg de Videojocs</title>
        <style>
          body { 
            font-family: 'Segoe UI', Arial, sans-serif; 
            background: #1e1e24; 
            color: #f5f5f5; 
            padding: 20px; 
          }
          h1 { 
            text-align: center; 
            color: #ff9f43; 
            margin-bottom: 30px;
          }
          .contenidor { 
            display: flex; 
            flex-wrap: wrap; 
            gap: 20px; 
            justify-content: center; 
          }
          
          /* Tarjeta de videojuego */
          .targeta { 
            background: #2c2c34; 
            border-radius: 12px; 
            padding: 20px; 
            width: 220px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.3); 
            transition: transform 0.2s;
          }
          .targeta:hover {
            transform: translateY(-5px);
          }
          
          /* Campos de texto */
          .titol { 
            font-size: 1.1em; 
            font-weight: bold; 
            color: #fff; 
            margin-bottom: 8px; 
            min-height: 44px; /* Para alinear si el título ocupa 2 líneas */
          }
          .plataforma { 
            font-size: 0.9em; 
            color: #ff9f43; 
            margin-bottom: 12px; 
          }
          .info { 
            font-size: 0.85em; 
            color: #aaaaaa; 
            margin-top: 8px; 
            line-height: 1.5;
          }
          
          /* Rangos de puntuación (Tasca 4) */
          .punts { 
            font-size: 1.4em; 
            font-weight: bold; 
            margin-bottom: 10px;
          }
          .excel·lent { color: #f1c40f; text-shadow: 0 0 5px rgba(241,196,15,0.3); } /* Daurat */
          .be { color: #2ecc71; }                                                    /* Verd suau */
          .regular { color: #e67e22; }                                               /* Taronja */
          .dolent { color: #e74c3c; }                                                /* Vermell */
        </style>
      </head>
      <body>
        
        <h1>🎮 Catàleg de Videojocs</h1>
        
        <div class="contenidor">
          <xsl:for-each select="videojocs/joc">
            
            <xsl:sort select="puntuacio" data-type="number" order="descending"/>
            
            <div class="targeta">
              <div class="titol"><xsl:value-of select="titol"/></div>
              
              <div class="plataforma">
                <xsl:choose>
                  <xsl:when test="plataforma = 'Nintendo Switch'">🟥 </xsl:when>
                  <xsl:when test="plataforma = 'PlayStation 5'">🟦 </xsl:when>
                  <xsl:when test="plataforma = 'Xbox Series X'">🟩 </xsl:when>
                  <xsl:when test="plataforma = 'PC'">💻 </xsl:when>
                  <xsl:when test="plataforma = 'Mòbil'">📱 </xsl:when>
                  <xsl:otherwise>🎮 </xsl:otherwise>
                </xsl:choose>
                <xsl:value-of select="plataforma"/>
              </div>
              
              <div>
                <xsl:attribute name="class">
                  <xsl:text>punts </xsl:text>
                  <xsl:choose>
                    <xsl:when test="puntuacio &gt;= 9">excel·lent</xsl:when>
                    <xsl:when test="puntuacio &gt;= 7">be</xsl:when>
                    <xsl:when test="puntuacio &gt;= 5">regular</xsl:when>
                    <xsl:otherwise>dolent</xsl:otherwise>
                  </xsl:choose>
                </xsl:attribute>
                ⭐ <xsl:value-of select="puntuacio"/>
              </div>
              
              <div class="info">
                <strong>Gènere:</strong> <xsl:value-of select="genere"/><br/>
                <strong>Any:</strong> <xsl:value-of select="any"/><br/>
                <strong>Preu:</strong> <xsl:value-of select="preu"/> €
              </div>
              
            </div>
            
          </xsl:for-each>
        </div>
        
      </body>
    </html>
  </xsl:template>
  
</xsl:stylesheet>