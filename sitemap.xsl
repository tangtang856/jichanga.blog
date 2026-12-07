<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:sm="http://www.sitemaps.org/schemas/sitemap/0.9">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html lang="zh-CN">
      <head>
        <meta charset="utf-8"/>
        <title>XML 站点地图 - jichanga.blog</title>
        <style>
          body { font-family: system-ui, -apple-system, 'PingFang SC', sans-serif; background: #f5f6f4; color: #111827; margin: 0; padding: 2rem; }
          .wrap { max-width: 980px; margin: 0 auto; background: #fff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 1.75rem; }
          h1 { margin: 0 0 0.5rem; font-size: 1.5rem; }
          p { margin: 0 0 1.25rem; color: #4b5563; font-size: 0.92rem; }
          table { width: 100%; border-collapse: collapse; font-size: 0.88rem; }
          th, td { padding: 0.65rem 0.75rem; border-bottom: 1px solid #e5e7eb; text-align: left; }
          th { background: #111827; color: #fff; }
          a { color: #059669; text-decoration: none; }
          a:hover { text-decoration: underline; }
        </style>
      </head>
      <body>
        <div class="wrap">
          <h1>jichanga.blog XML 站点地图</h1>
          <p>共收录 <xsl:value-of select="count(sm:urlset/sm:url)"/> 个页面 URL，供 Google、Bing 等搜索引擎抓取使用。</p>
          <table>
            <thead>
              <tr><th>页面地址 (URL)</th><th>最近更新</th></tr>
            </thead>
            <tbody>
              <xsl:for-each select="sm:urlset/sm:url">
                <tr>
                  <td><a href="{sm:loc}"><xsl:value-of select="sm:loc"/></a></td>
                  <td><xsl:value-of select="sm:lastmod"/></td>
                </tr>
              </xsl:for-each>
            </tbody>
          </table>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
