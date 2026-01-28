<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:template match="/">
    <html lang="es">
      <xsl:variable name="iva" select="21"/> 
      
      <head>
        <title>Esponjita Sport - Catálogo</title>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=no" />
        <link rel="stylesheet" href="../assets/css/main.css" />
      </head>
      
      <body>
        <header id="header">
          <div class="inner">
            <a href="index.html" class="logo">Esponjita Sport</a>
            <nav id="nav">
              <a href="../index.html">Página Principal</a>
              <a href="#">Catálogo 1</a>
              <a href="tienda_futbol_1.xml">Catálogo 2</a>
              <a href="contacto.html">Contacto</a>                
            </nav>
          </div>
        </header>
        <a href="#menu" class="navPanelToggle"><span class="fa fa-bars"></span></a>
        
        <section id="main" class="inner">
          <header class="major special">
            <h1>Catálogo de la tienda</h1>
            <p>IVA aplicado: <xsl:value-of select="$iva"/>%</p>
          </header>
          
          <div class="table-wrapper">
            <table>
              <thead>
                <tr> 
                  <th>Nombre</th>
                  <th>Modelo</th>
                  <th>Cantidad</th>
                  <th>Precio base</th>
                  <th>Imagen</th>
                  <th>Acción</th>
                </tr>
              </thead>
              <tbody>
                <xsl:for-each select="//producto"> 
                  <tr>
                    <td>
                      <strong><xsl:value-of select="nombre"/></strong>
                      <xsl:if test="cantidad &lt;= 10">  
                        <p style="color: red; font-size: 0.8em; margin: 0;">¡Últimas unidades!</p>
                      </xsl:if>  
                    </td>        
                    <td><xsl:value-of select="modelo"/></td> 
                    <td><xsl:value-of select="cantidad"/></td>   
                    <td><xsl:value-of select="precio"/>€</td> 
                    <td>
                      <img height="100">
                        <xsl:attribute name="src">
                          ../img/<xsl:value-of select="imagen"/>
                        </xsl:attribute>
                        <xsl:attribute name="alt">Producto deportivo</xsl:attribute>
                      </img> 
                    </td> 
                    <td>
                      <a class="button special small" target="_blank">          
                        <xsl:attribute name="href"> 
                          <xsl:value-of select="@url"/>
                        </xsl:attribute>  
                        Ver más          
                      </a>          
                    </td>
                  </tr>   
                </xsl:for-each>
              </tbody>
            </table>
          </div>
          
          <hr />
          
          <xsl:choose>
            <xsl:when test="count(//producto[cantidad &lt; 10]) &gt; 0">
              <p class="stock bajo" style="color: orange;"><strong>Aviso:</strong> Hay productos con stock bajo en el inventario.</p>
            </xsl:when>
            <xsl:otherwise>
              <p class="stock alto" style="color: green;">Inventario saludable.</p>
            </xsl:otherwise>
          </xsl:choose>
        </section>
        
        <footer id="footer" class="inner">
          <p>© 2026 Esponjita Sport - Catálogo de productos</p>
        </footer>
        
        <script src="../../assets/js/jquery.min.js"></script>
        <script src="../../assets/js/skel.min.js"></script>
        <script src="../../assets/js/util.js"></script>
        <script src="../../assets/js/main.js"></script>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>