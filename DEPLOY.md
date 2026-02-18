# 部署到 GitHub + Vercel，获得 yourname.vercel.app

按下面顺序操作即可。

---

## 第一步：在 GitHub 创建仓库

1. 打开 **https://github.com/new**
2. **Repository name** 填：`changying`（或任意英文名，例如 `my-site`）
3. 选 **Public**
4. **不要**勾选 "Add a README file"（保持空仓库）
5. 点击 **Create repository**

创建后会看到仓库地址，形如：  
`https://github.com/你的用户名/changying.git`

---

## 第二步：把本地代码推送到 GitHub

在终端里进入项目目录，执行（把 `你的用户名` 换成你的 GitHub 用户名）：

```bash
cd /Users/yingchangchang/Downloads/cursor

# 添加远程仓库（替换成你自己的仓库地址）
git remote add origin https://github.com/你的用户名/changying.git

# 推送到 GitHub
git branch -M main
git push -u origin main
```

若提示登录：GitHub 已不支持密码推送，需用 **Personal Access Token** 或 **SSH**。

- **用 Token**：在 GitHub → Settings → Developer settings → Personal access tokens 新建 token，推送时密码处粘贴 token。
- **用 SSH**：先配置 SSH key，再把上面的 `https://github.com/...` 换成 `git@github.com:你的用户名/changying.git` 再执行。

---

## 第三步：在 Vercel 关联并部署

1. 打开 **https://vercel.com**，用 GitHub 账号登录。
2. 点击 **Add New…** → **Project**。
3. 在 **Import Git Repository** 里找到刚推送的仓库（如 `你的用户名/changying`），点 **Import**。
4. **Project Name** 可改为 `changying`（或你想要的英文名），这样最终网址就是 **changying.vercel.app**。
5. 无需改 **Framework Preset**，保持默认即可；**Root Directory** 保持默认。
6. 点击 **Deploy**。

等一两分钟，部署完成后会显示 **Visit**，点进去就是你的网站。  
之后每次往 GitHub 的 `main` 分支推送，Vercel 会自动重新部署。

---

## 你的网址

- 若 Project Name 填的是 `changying`，网址为：**https://changying.vercel.app**
- 若填的是别的名字，则为：**https://你填的名字.vercel.app**

---

## 常见问题

- **推送时 403 / 认证失败**：用 Personal Access Token 或 SSH，不要用账号密码。
- **Vercel 部署报错**：静态 HTML 项目一般不会报错；若有报错，把 Vercel 里的错误信息发出来即可排查。
- **想换域名**：Vercel 项目 → Settings → Domains 可绑定自己的域名。
