# jichanga.blog — 机场节点测评与便宜机场推荐（纯 HTML + 原生 CSS 版）

基于纯静态 HTML5 与原生 CSS3 构建的轻量级博客网站，无任何前端构建器或外部 JS 框架依赖，所有站内链接与静态资源均严格使用相对路径，支持本地直接双击 `index.html`（`file://` 协议）浏览，也可直接部署至 `https://jichanga.blog`。

## 目录结构

```text
├── index.html                # 首页
├── 404.html                  # 404 页面
├── robots.txt                # 爬虫规则与 Sitemap 声明
├── sitemap.xml               # 站点地图
├── rss.xml                   # RSS 2.0 订阅源
├── css/
│   └── style.css             # 原生 CSS 样式表
├── js/
│   └── search.js             # 离线可用的站内搜索脚本（仅 search/index.html 引入）
├── images/                   # 本地 SVG 图标与封面配图
├── tuijian/                  # 机场推荐栏目及文章
├── paihang/                  # 机场排行页面
├── ceping/                   # 机场测评栏目及文章
├── zhishi/                   # 知识库栏目及文章
├── jiaocheng/                # 使用教程栏目及文章
├── blog/                     # 博客文章栏目（含分页）及文章
├── about/                    # 关于页面
├── contact/                  # 联系页面
├── privacy/                  # 隐私说明页面
└── search/                   # 站内搜索页面
```

## 本地预览与上线部署

1. **本地直接打开**：无需安装 Node.js 或任何构建工具，直接双击根目录 `index.html` 即可通过 `file://` 协议完整浏览所有页面、样式、图片与站内搜索。
2. **线上部署至 `jichanga.blog`**：将整个根目录文件直接上传至 Cloudflare Pages、GitHub Pages、Vercel、Netlify 或 Nginx 静态站点目录即可，无需执行 build 命令。
