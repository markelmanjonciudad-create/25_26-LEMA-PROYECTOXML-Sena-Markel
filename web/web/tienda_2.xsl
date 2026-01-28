<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  
  <xsl:template match="/">
    <html lang="es">
      <xsl:variable name="iva" select="21"/> 
      
      <head>
        <title>UD6: Proyecto dirigido a la validación, formateo y transformación de documentos XML</title>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=no" />
        <link rel="stylesheet" href="../assets/css/main.css" />
      </head>
      
      <body>
        <header id="header">
          <div class="inner">
            <a href="#" class="logo">Esponjita Sport </a>
            <nav id="nav">
              <a href="../index.html">Página Principal</a>
              <a href="tienda_futbol.xml">Catálogo 1</a>
              <a href="tienda_futbol_1.xml">Catálogo 2</a>
              <a href="contacto.html">Contacto</a>								
            </nav>
          </div>
        </header>
        <a href="#menu" class="navPanelToggle"><span class="fa fa-bars"></span></a>
        
      <xsl:for-each select="//producto"> 
        <div class="box">
          <img height="200">
          <xsl:attribute name="src">
            ../img/<xsl:value-of select="imagen"/>  
          </xsl:attribute>
          <xsl:attribute name="alt" > Fotos de los distintos productos deportivos </xsl:attribute>
        </img> 
         <br/>   
          <xsl:value-of select="nombre"/>
          <br/> 
        <span>Precio: 23.45</span>
            
        <a class="button fit" target="_blank">
          <xsl:attribute name="href">
            <xsl:value-of select="@url"/> 
          </xsl:attribute> 
         Más información       
        </a>
      </div>
    </xsl:for-each> 
        
      <xsl:choose>
        <xsl:when test="cantidad &lt; 10">
          <p class="stock alto"> Stock alto </p>
        </xsl:when>
        <xsl:otherwise>
          <p class="stock bajo"> Stock bajo </p>
        </xsl:otherwise>
      </xsl:choose>
      <footer>
        <p> Catálogo de productos </p>
      </footer>
        <script src="assets/js/jquery.min.js"></script>
        <script src="assets/js/skel.min.js"></script>
        <script src="assets/js/util.js"></script>
        <script src="assets/js/main.js"></script>
    </body>
  </html>
</xsl:template>
</xsl:stylesheet>
