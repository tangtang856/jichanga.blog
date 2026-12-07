<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html lang="zh-CN">
      <head>
        <meta charset="utf-8"/>
        <title>RSS 订阅源 - jichanga.blog</title>
        <style>
          body { font-family: system-ui, -apple-system, 'PingFang SC', sans-serif; background: #f5f6f4; color: #111827; margin: 0; padding: 2rem; }
          .wrap { max-width: 900px; margin: 0 auto; background: #fff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 1.75rem; }
          h1 { margin: 0 0 0.5rem; font-size: 1.5rem; }
          p { margin: 0 0 1.25rem; color: #4b5563; font-size: 0.92rem; }
          .item { padding: 0.9rem 0; border-bottom: 1px solid #e5e7eb; }
          .item:last-child { border-bottom: none; }
          .item a { color: #059669; font-weight: 700; text-decoration: none; font-size: 1rem; }
          .item a:hover { text-decoration: underline; }
          .item p { margin: 0.35rem 0 0; font-size: 0.88rem; }
        </style>
      </head>
      <body>
        <div class="wrap">
          <h1><xsl:value-of select="/rss/channel/title"/> RSS 订阅源</h1>
          <p>请复制当前页面地址（https://jichanga.blog/rss.xml）粘贴到您的 RSS 阅读器即可订阅最新更新。</p>
          <xsl:for-each select="/rss/channel/item">
            <div class="item">
              <a href="{link}"><xsl:value-of select="title"/></a>
              <p><xsl:value-of select="description"/></p>
            </div>
          </xsl:for-each>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
