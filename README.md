# 星坠遗迹 / Starfall Ruin

一个用于学习 AI 辅助开发流程的 Godot 4 横版动作原型。当前重点是让项目结构清楚、每个功能能单独测试，再逐步替换为自己的美术。

## 当前可玩的内容

- 单房间移动、跳跃、攻击与冲刺
- 起跳宽限和短暂的跳跃输入缓存
- 两个巡逻星尘敌人
- 普通敌人清除后出现星核守卫
- 生命显示与死亡后重载场景

## 操作

- A / 左方向键：向左
- D / 右方向键：向右
- 空格：跳跃
- J：攻击
- K / Shift：冲刺

## 运行

安装 Godot 4.x，打开本目录中的 `project.godot`，然后运行主场景。项目使用基础 Polygon2D 占位美术，因此无需先导入额外资源。

## 代码职责

- `scripts/player.gd` 负责玩家移动、跳跃缓存、冲刺、攻击判定和生命值
- `scripts/enemy.gd` 负责敌人巡逻、受击反馈和死亡
- `scripts/main.gd` 负责敌人清场后的 Boss 流程和 HUD
- `scenes/main.tscn` 保存节点、碰撞形状和场景布局

AI 协作时建议一次只改一个系统，运行验证后再继续。避免让 AI 同时重写多个脚本和场景。重要节点和状态变化都应在对应脚本中保持单一职责。

## 美术资源

已下载 Kenney Pixel Platformer 作为可选的像素美术参考资源，保存在 `assets/third_party/kenney_pixel_platformer/`。当前场景仍使用自制的简易矢量占位图形，素材包尚未接入游戏节点。

- 来源：https://kenney.nl/assets/pixel-platformer
- 许可：CC0 1.0 Universal，素材包内附 `License.txt`
- 使用前请查看原包文件名和许可证说明。玩家可以用平板绘制自己的星空角色与环境，再逐步替换占位图形。
