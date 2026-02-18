# changying · 视频作品站

用于展示 changying 的视频作品。

## 在浏览器中打开（推荐）

**方法一：双击运行（Mac）**  
双击 `start.command`，会自动启动本地服务器并尝试打开浏览器，地址为：**http://localhost:8000**

若提示「无法打开」：在终端执行 `chmod +x start.command` 后再双击。

**方法二：终端运行**  
在项目目录下执行：

```bash
cd /Users/yingchangchang/Downloads/cursor
python3 -m http.server 8000
```

然后在浏览器地址栏输入：**http://localhost:8000** 并回车。

> 不要用「直接双击 index.html」的方式，那样是 file:// 协议，部分功能可能异常。用上面的本地服务器方式最稳定。

## 如何添加视频

1. **本地视频**：把视频文件（如 .mp4）放到项目里（可新建 `videos` 文件夹），在 `index.html` 里找到对应的 `<video>`，把 `src` 改成路径，例如 `videos/我的作品.mp4`。`poster` 可填封面图路径。
2. **B 站等外链**：用 iframe 嵌入。在「视频作品」的每个 `video-card` 里，注释里已有 B 站示例，把 `你的BV号` 换成真实 BV 号即可。

## 修改内容与样式

- 名字、关于我、联系链接：在 `index.html` 里改。
- 颜色、字体等：在 `styles.css` 顶部的 `:root` 里改变量。

## 部署到 GitHub + Vercel（获得 xxx.vercel.app 网址）

已写好分步说明，请直接看 **[DEPLOY.md](./DEPLOY.md)**，按顺序：在 GitHub 建仓 → 推送代码 → 在 Vercel 里导入仓库并部署即可。
