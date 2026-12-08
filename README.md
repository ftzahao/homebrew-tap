# homebrew-tap

> [!IMPORTANT]
> **本仓库为个人自用（personal use only）。**
> 这里只记录我自己在用的 Homebrew Cask，没有发布流程、没有版本策略，也不提供任何支持或保证。
> 请仅将它当作一份方便自己安装的清单使用；请勿依赖它搭建生产环境或对外分发其中打包的文件。

一个自用的 [Homebrew](https://brew.sh) Tap，收录了 macOS 应用与中英文字体的 Cask 定义。

## 使用方法

先把 Tap 加进来：

```sh
brew tap ftzahao/tap
```

之后即可用 `brew install --cask <name>` 安装下列任一项（`brew install ftzahao/tap/<name>` 同样可用）。

## 应用

| Cask | 说明 | 备注 |
| --- | --- | --- |
| `brewdesk` | [BrewDesk](https://github.com/ftzahao/BrewDesk)，Homebrew 的原生 macOS 图形界面客户端 | 需要已安装 Homebrew；仅 Apple Silicon |
| `container-desktop` | [Container Desktop](https://github.com/sembsa/ContainerDesktop)，Apple `container` 命令行的图形界面 | 需要先安装 `container` formula；仅 Apple Silicon |

```sh
brew install --cask ftzahao/tap/brewdesk
brew install --cask ftzahao/tap/container-desktop
```

> 两个应用均要求 macOS 26.5（Tahoe）或更高版本，且仅在 Apple Silicon 上可用。

## 字体

| Cask | 字体 | 版本 | 来源 |
| --- | --- | --- | --- |
| `font-microsoft-yahei` | 微软雅黑 | 1.0 | 本仓库 Release |
| `font-simhei` | 黑体 | 5.05 | 本仓库 Release |
| `font-calibri` | Calibri | 6.27 | 本仓库 Release |
| `font-cambria` | Cambria | 6.99 | 本仓库 Release |
| `font-deng` | 等线 | 1.22 | 本仓库 Release |
| `font-mi-sans` | MiSans 简体中文 | 4.009 | [小米 HyperOS 字体中心](https://hyperos.mi.com/font/details/sc) |
| `font-mi-sans-l3` | MiSans L3 生僻字 | 1.000 | [小米 HyperOS 字体中心](https://hyperos.mi.com/font/rare-word) |
| `font-mi-sans-tc` | MiSans TC 繁体中文 | 4.009 | [小米 HyperOS 字体中心](https://hyperos.mi.com/font/details/tc) |
| `font-mi-sans-latin` | MiSans Latin 拉丁文 | 4.007 | [小米 HyperOS 字体中心](https://hyperos.mi.com/font/details/latin) |
| `font-openmono` | OpenMono 等宽字体，含编程连字 | 1.001 | [openmono.com](https://openmono.com/) |
| `font-openmono-nerd` | OpenMono Nerd，含 Nerd Font 图标 | 1.001 | [openmono.com](https://openmono.com/) |
| `font-openmono-kinky` | OpenMono Kinky，字母异形字形版本 | 1.001 | [openmono.com](https://openmono.com/) |
| `font-openmono-all` | OpenMono 三个家族合集（Nerd + Kinky + 常规） | 1.001 | [openmono.com](https://openmono.com/) |

```sh
# 中文字体
brew install --cask ftzahao/tap/font-microsoft-yahei
brew install --cask ftzahao/tap/font-simhei
brew install --cask ftzahao/tap/font-deng

# 微软 Office 字体
brew install --cask ftzahao/tap/font-calibri
brew install --cask ftzahao/tap/font-cambria

# MiSans 系列
brew install --cask ftzahao/tap/font-mi-sans
brew install --cask ftzahao/tap/font-mi-sans-l3
brew install --cask ftzahao/tap/font-mi-sans-tc
brew install --cask ftzahao/tap/font-mi-sans-latin

# OpenMono 系列（三选一，见下方说明）
brew install --cask ftzahao/tap/font-openmono
brew install --cask ftzahao/tap/font-openmono-nerd
brew install --cask ftzahao/tap/font-openmono-kinky
# 或者一次装齐三个家族：
brew install --cask ftzahao/tap/font-openmono-all
```

### 关于 OpenMono 的互斥关系

`font-openmono-all` 与 `font-openmono`、`font-openmono-nerd`、`font-openmono-kinky` 相互冲突，不能同时安装。
选合集就只装 `font-openmono-all`，选单个就只装对应的那个 Cask。

## 卸载与清理

```sh
# 卸载某个 cask
brew uninstall --cask font-openmono

# 移除 Tap（不会卸载已安装的软件）
brew untap ftzahao/tap

# 连同配置与缓存一起清理
brew uninstall --cask --zap ftzahao/tap/brewdesk
```

## 说明与免责

- 字体文件仅在本机安装使用，著作权归各自权利人所有（微软雅黑、黑体、Calibri、Cambria、等线 © Microsoft；MiSans © 小米；OpenMono 见 <https://openmono.com/>）。请自行确认使用范围是否符合相应许可，本仓库不对此作任何承诺。
- 应用安装包均取自其各自的 GitHub Release，Tap 只负责下载、安装与校验。
- 内容可能随时变更或失效，不保证长期可用。
