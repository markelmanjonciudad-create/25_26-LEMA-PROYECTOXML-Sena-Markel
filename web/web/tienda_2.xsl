<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:variable name="tienda" select="document('../tienda_original.xml')"/>
  
  <xsl:template match="/">
    <html lang="es">
      <head>
        <title>Esponjita Sport - Catálogo 2</title>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=no" />
        <link rel="stylesheet" href="../assets/css/main.css" />
      </head>
      <body>
        <header id="header">
          <div class="inner">
            <a href="../index.html" class="logo">Esponjita Sport</a>
            <nav id="nav">
              <a href="../index.html">Página Principal</a>
              <a href="tienda_futbol.xml">Catálogo 1</a>
              <a href="tienda_futbol_1.xml">Catálogo 2</a>
              <a href="contacto.html">Contacto</a>
            </nav>
          </div>
        </header>
        <a href="#menu" class="navPanelToggle"><span class="fa fa-bars"></span></a>
        
        <section id="main" class="inner">
          <header class="major special">
            <h1>Productos por Categoría</h1>
          </header>
          
          <xsl:for-each select="$tienda//categoria">
            <h2 style="border-bottom: 2px solid #5385c1; margin-top: 30px;">
              <xsl:value-of select="@nombre"/>
            </h2>
            
            <div class="flex flex-3">
              <xsl:for-each select="producto">
                <article class="box">
                  <div class="image fit" style="overflow: hidden; height: 200px;">
                    <img style="width: 100%; height: 100%; object-fit: contain;">
                      <xsl:attribute name="src">../img/<xsl:value-of select="imagen"/></xsl:attribute>
                      <xsl:attribute name="alt">Foto de <xsl:value-of select="nombre"/></xsl:attribute>
                    </img>
                  </div>
                  
                  <div class="content">
                    <header class="align-center">
                      <p><xsl:value-of select="modelo"/></p>
                      <h3><xsl:value-of select="nombre"/></h3>
                    </header>
                    
                    <p class="align-center">
                      <strong>Precio: <xsl:value-of select="precio"/> €</strong>
                    </p>
                    
                    <p class="align-center">
                      <xsl:choose>
                        <xsl:when test="cantidad &lt; 10">
                          <span style="color: #e74c3c;"> Stock Bajo: <xsl:value-of select="cantidad"/></span>
                        </xsl:when>
                        <xsl:otherwise>
                          <span style="color: #27ae60;">Stock OK: <xsl:value-of select="cantidad"/></span>
                        </xsl:otherwise>
                      </xsl:choose>
                    </p>
                    
                    <footer class="align-center">
                      <a class="button fit" target="_blank">
                        <xsl:attribute name="href"><xsl:value-of select="@url"/></xsl:attribute>
                        Más información
                      </a>
                    </footer>
                  </div>
                </article>
              </xsl:for-each>
            </div>
          </xsl:for-each>
        </section>
        
        <footer id="footer" class="inner" style="text-align: center;">
          <p>© 2026 Esponjita Sport - Catálogo por Categorías</p>
        </footer>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>