extends Node2D

var defeated := 0
var boss_spawned := false
var boss_defeated := false
@onready var status: Label = $CanvasLayer/Status
@onready var health_label: Label = $CanvasLayer/Health
@onready var player: Player = $Player
@onready var boss: StarWisp = $Boss

func _ready() -> void:
	player.health_changed.connect(_on_health_changed)
	_on_health_changed(player.health, player.max_health)

func _process(_delta: float) -> void:
	var wisps := get_tree().get_nodes_in_group("wisps")
	if wisps.is_empty() and not boss_spawned:
		boss_spawned = true
		boss.visible = true
		boss.process_mode = Node.PROCESS_MODE_INHERIT
		boss.add_to_group("wisps")
		status.text = "星核守卫苏醒了！"
	elif boss_spawned and wisps.is_empty() and not boss_defeated:
		boss_defeated = true
		status.text = "星门已开启  ·  Demo 完成！"

func _on_health_changed(current: int, maximum: int) -> void:
	health_label.text = "生命  " + "✦ ".repeat(current) + "· ".repeat(maximum - current)
