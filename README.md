# Codex Pet Juan

一个基于真人照片 Q 版化生成的 Codex 自定义桌宠。角色保留了圆框眼镜、黑发、米色开衫黑边、牛仔裤、白鞋和友好微笑，适合在 Codex Desktop 里作为本地自定义宠物使用。

![Codex Pet Juan contact sheet](assets/contact-sheet.png)

## 文件说明

```text
.
├── pet.json
├── spritesheet.webp
├── install.sh
├── assets
│   ├── contact-sheet.png
│   └── previews
│       ├── idle.gif
│       ├── running-right.gif
│       ├── running-left.gif
│       ├── waving.gif
│       ├── jumping.gif
│       ├── failed.gif
│       ├── waiting.gif
│       ├── running.gif
│       └── review.gif
└── qa
    ├── validation.json
    └── review.json
```

- `pet.json`: Codex 自定义桌宠清单文件。
- `spritesheet.webp`: Codex 实际加载的 9 行动作图集。
- `install.sh`: 一键安装脚本，会复制文件到 `~/.codex/pets/codex-pet-juan`，并把当前桌宠切换为 `custom:codex-pet-juan`。
- `assets/contact-sheet.png`: 全部动作帧总览图。
- `assets/previews/*.gif`: 每个状态的动图预览。
- `qa/validation.json`: 图集尺寸、透明通道和空白格校验结果。
- `qa/review.json`: 帧级检查结果。

## 动作状态

| 状态 | 帧数 | 用途 |
| --- | ---: | --- |
| `idle` | 6 | 默认待机、轻微呼吸和眨眼 |
| `running-right` | 8 | 向右拖动或移动 |
| `running-left` | 8 | 向左拖动或移动 |
| `waving` | 4 | 打招呼 |
| `jumping` | 5 | 跳跃或轻快反馈 |
| `failed` | 8 | 失败、阻塞或取消时的反应 |
| `waiting` | 6 | 等待用户确认、授权或输入 |
| `running` | 6 | Codex 正在处理任务 |
| `review` | 6 | 查看结果、检查输出 |

## 安装流程

安装一个 Codex 自定义桌宠，本质上就是完成 4 件事：

1. 下载或准备桌宠资源目录。
2. 把 `pet.json` 和 `spritesheet.webp` 放进 Codex 的自定义宠物目录。
3. 在 Codex 配置里选择这个自定义宠物。
4. 重启 Codex Desktop，或在应用里切换一次桌宠让配置生效。

本宠物的桌宠 ID 是：

```text
codex-pet-juan
```

Codex 需要识别的配置值是：

```text
custom:codex-pet-juan
```

## macOS / Linux 一键安装

在 macOS 或 Linux 上执行：

```bash
git clone https://github.com/wangyaruo/codex-pet-juan.git
cd codex-pet-juan
./install.sh
```

安装后如果桌宠没有立即刷新，重启 Codex Desktop，或者在应用里切换一次桌宠。

## Windows 安装

Windows 上可以手动安装，也可以在 PowerShell 里执行下面的命令。

先下载仓库：

```powershell
git clone https://github.com/wangyaruo/codex-pet-juan.git
cd codex-pet-juan
```

复制宠物资源到 Codex 目录：

```powershell
$petDir = "$env:USERPROFILE\.codex\pets\codex-pet-juan"
New-Item -ItemType Directory -Force -Path $petDir
Copy-Item .\pet.json $petDir -Force
Copy-Item .\spritesheet.webp $petDir -Force
```

然后编辑这个配置文件：

```text
C:\Users\你的用户名\.codex\config.toml
```

确保里面有：

```toml
[desktop]
selected-avatar-id = "custom:codex-pet-juan"
```

如果已经存在 `[desktop]` 段，只需要把其中的 `selected-avatar-id` 改成上面的值。保存后重启 Codex Desktop。

## 手动安装

如果不想运行脚本，也可以手动复制：

```bash
mkdir -p ~/.codex/pets/codex-pet-juan
cp pet.json spritesheet.webp ~/.codex/pets/codex-pet-juan/
```

然后把 `~/.codex/config.toml` 里的桌宠配置改成：

```toml
[desktop]
selected-avatar-id = "custom:codex-pet-juan"
```

如果文件里已经有 `[desktop]` 段，只需要修改或新增 `selected-avatar-id` 这一行。

## Codex 自定义宠物格式

本宠物使用 Codex Desktop 常见自定义宠物目录结构：

```text
~/.codex/pets/codex-pet-juan/
├── pet.json
└── spritesheet.webp
```

`pet.json` 内容：

```json
{
  "id": "codex-pet-juan",
  "displayName": "Codex Pet Juan",
  "description": "Q版动漫女孩 Codex 桌宠，戴圆框眼镜，黑发，米色开衫，友好可爱。",
  "spritesheetPath": "spritesheet.webp"
}
```

## 图集规格

- 格式：WebP
- 通道：RGBA
- 尺寸：`1536x1872`
- 单元格：`192x208`
- 列数：8
- 行数：9
- 透明像素 RGB 残留：0
- 校验结果：无 errors，无 warnings

## 备注

这个仓库只包含最终可安装资源、预览图和校验结果，不包含原始真人照片。生成过程中的中间文件保留在本机工作目录中，不需要安装到 Codex。
