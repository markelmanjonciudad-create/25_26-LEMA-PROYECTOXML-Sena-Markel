<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:variable name="tienda" select="document('../tienda_original.xml')"/>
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
                <xsl:for-each select="$tienda//producto">
                  <tr>
                    <td><xsl:value-of select="nombre"/></td>
                    <td><xsl:value-of select="precio"/> €</td>
                    <td><xsl:value-of select="format-number(precio * 1.21, '0.00')"/> €</td>
                    <td style="font-weight: bold;">
                      <xsl:value-of select="cantidad"/>
                    </td>
                    <td>
                      <img width="50">
                        <xsl:attribute name="src">../img/<xsl:value-of select="imagen"/></xsl:attribute>
                      </img>
                    </td>
                    <td>
                      <a class="button special small" target="_blank">
                        <xsl:attribute name="href"><xsl:value-of select="@url"/></xsl:attribute>
                        Ver más
                      </a>
                    </td>
                  </tr>
                </xsl:for-each>  
              </tbody>
            </table>
          </div>
          
          <hr />
          <hr />
          
          <div class="box">
            <h3>Resumen de Inventario</h3>
            <p>Hay un total de <strong><xsl:value-of select="count($tienda//producto)"/></strong> productos en el catálogo.</p>
            
            <xsl:choose>
              <xsl:when test="count($tienda//producto[cantidad &lt; 10]) &gt; 0">
                <p class="stock bajo" style="color: #e74c3c;">
                  <strong> Alerta:</strong> Tienes <xsl:value-of select="count($tienda//producto[cantidad &lt; 10])"/> productos con stock bajo (menos de 10 unidades).
                </p>
              </xsl:when>
              <xsl:otherwise>
                <p class="stock alto" style="color: #27ae60;"> El inventario está actualizado y completo.</p>
              </xsl:otherwise>
            </xsl:choose>
          </div>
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