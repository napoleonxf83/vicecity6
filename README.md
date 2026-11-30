# NEON VICE 6 — 3D 霓虹开放都市（iPad / WebGL / GitHub Pages）

一款基于 **Three.js + WebGL** 打造的免安装 3D 开放世界驾驶、闭环飞跃、下车战 BOSS 与小初高全科知识闯关游戏，专为 **VS Code 开发 + GitHub Pages 发布 + iPad Safari 60FPS 流畅游玩** 优化。

## 工程目录说明
- `index.html`：完整游戏主程序（单文件零本地依赖，Three.js 通过 CDN 加载，贴图与音效全程序化生成）
- `manifest.json`：iPad / 平板全屏主屏幕应用配置（PWA）
- `.nojekyll`：告知 GitHub Pages 直接以静态站点加速托管
- `.github/workflows/deploy-pages.yml`：GitHub Actions 自动部署脚本
- `.vscode/`：VS Code 推荐插件（Live Server）配置
- `deploy.bat` / `deploy.sh`：Windows / macOS 一键推送到 GitHub 脚本

## 1. 在 VS Code 本地运行
1. 解压本工程并用 **VS Code** 打开 `neon-vice-6` 文件夹。
2. 按右下角提示安装推荐插件 **Live Server**。
3. 右键 `index.html` → 点击 **Open with Live Server** 即可本地预览和修改代码。

## 2. 发布到 GitHub Pages（30 秒上线）
### 方法 A：网页直接上传（最简单，无需装 Git）
1. 登录 GitHub，点击右上角 **+** → **New repository**，新建一个公开（Public）仓库（例如 `neon-vice-6`）。
2. 进入空仓库后点击 **uploading an existing file**，把解压后的所有文件拖进去，点击 **Commit changes**。
3. 打开仓库顶部的 **Settings → Pages**：
   - **Source** 选择 **Deploy from a branch**
   - **Branch** 选择 **main** 和 **/ (root)**，点击 **Save**。
4. 等待约 1 分钟，页面上方会出现 `https://你的用户名.github.io/neon-vice-6/` 游玩网址。

### 方法 B：VS Code 终端一键推送
- **Windows**：双击运行 `deploy.bat`，按提示粘贴你的 GitHub 仓库地址即可。
- **macOS / Linux**：在 VS Code 终端运行 `bash deploy.sh`。

## 3. 在 iPad 上全屏流畅游玩
1. 用 iPad 的 **Safari** 打开你的 GitHub Pages 网址。
2. 点击右上角 **分享图标 → 添加到主屏幕**，即可像原生 App 一样全屏运行。
3. 操控方式：
   - **iPad 触屏**：左下摇杆转向/走位，右下多点触控（油门/刹车/漂移/氮气/开火），左侧切武器，右上 `🚶 下车` 步行自动锁敌打 BOSS。
   - **电脑键盘**：`WASD`/方向键移动，`空格` 漂移/冲刺，`Shift` 氮气/跳跃，`F` 开火，`1-4` 切武器，`T` 上/下车，`V` 换车，`G` 进出房间，`C` 切视角，`P` 暂停。
