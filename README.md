# Wikjxwrt 云编译固件

![build](https://github.com/wixxm/wikjxwrt/actions/workflows/wikjxwrt-builder.yml/badge.svg)
![release](https://img.shields.io/github/v/release/wixxm/wikjxwrt)
![downloads](https://img.shields.io/github/downloads/wixxm/wikjxwrt/total)

基于 OpenWrt 25.12 修改的 x86_64 固件，由 GitHub Actions 云编译。

## 特性

- **OTA 在线更新** —— 固件编译时间显示为 UTC
  - 仅支持 `wikjxwrt-x86-64-generic-ext4-combined-efi.img.gz` 镜像的版本在线升级
  - 其他版本请勿尝试，后续会继续适配
- **仅支持 x86_64**（generic-ext4-combined-efi）
- 与一键编译脚本 [WikjxWrt-Auto](https://github.com/wixxm/wikjxwrt-auto) 使用同一套编译流程

## 下载

| 来源 | 地址 |
|---|---|
| GitHub Releases（主） | https://github.com/wixxm/wikjxwrt/releases |
| Google Drive（备份） | https://drive.google.com/drive/folders/1ORaVqeKyvWItATbq0NCFNysLSOhb6Q2N?usp=sharing |

在 Release 的 **Assets** 里选择 `wikjxwrt-x86-64-generic-ext4-combined-efi.img.gz`。

## 登录信息

| 项 | 值 |
|---|---|
| 默认地址 | `192.168.88.1` |
| 用户名 | `root` |
| 密码 | 空 |

修改默认地址：

```bash
vi /etc/config/network
```

## OTA 更新

固件会读取以下接口判断是否有新版本：

```
https://raw.githubusercontent.com/wixxm/wikjxwrt/api/fw.json
```

## 附加功能

- **SSH 登录信息**：登录后显示固件运行信息

  | 信息 | 参数 | 信息 | 参数 |
  |  :---- | :---- | :---- | :---- |
  | 系统负载 | `0.00 0.06 0.03` | 运行时间 | `0 days` |
  | 内存已用 | `7% of 3936MB` | 交换内存 | `0% of 0MB` |
  | CoreMark | `58293.635974` | 存储使用 | `39% of 990.7M` |
  | IP 地址 | `192.168.88.1` | CPU 型号 | — |

- **CoreMark 测试**：首次安装固件后的第二天自动测试并显示到 SSH 登录信息；也可手动运行 `/etc/coremark.sh` 重新测试

## 集成插件

**网络代理与分流**

- passwall、OpenClash、nikki、MosDNS、lucky

**网络工具**

- iperf3、UPnP、Turbo ACC 网络加速设置、BBR、nlbwmon、MultiWAN 管理器
- DDNS-GO、Tailscale、网络共享

**系统与监控**

- netdata、CPU Load、宽带监控、statistics、DiskMan、文件助手
- 终端、Argon config、微信推送

## 源码

- 官方源码：[openwrt/openwrt (openwrt-25.12)](https://github.com/openwrt/openwrt/tree/openwrt-25.12)
- 本固件源码：[wixxm/OpenWrt-25.12](https://github.com/wixxm/OpenWrt-25.12)

## 本地编译

如需本地编译固件，可直接使用一键编译脚本，产出一致：

- [WikjxWrt-Auto](https://github.com/wixxm/wikjxwrt-auto)

## 致谢

- 工作流基于 [P3TERX/Actions-OpenWrt](https://github.com/P3TERX/Actions-OpenWrt)（MIT）
