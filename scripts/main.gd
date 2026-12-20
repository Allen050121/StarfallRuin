extends Node2D

var defeated := 0
var boss_spawned := false
var boss_defeated := false
var exit_unlocked := false
var player_inside_exit := false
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
	elif boss_spawned and not is_instance_valid(boss) and not boss_defeated:
		boss_defeated = true
		exit_unlocked = true
		$Exit.visible = true
		$Exit/CollisionShape2D.set_deferred("disabled", false)
		status.text = "星门开启了！向右移动至出口。"
	if boss_defeated and player_inside_exit and Input.is_action_just_pressed("move_right"):
		status.text = "星门已开启  ·  Demo 完成！"
		$CanvasLayer/NextStep.text = "恭喜完成星坠遗迹小 Demo！"
		$CanvasLayer/NextStep.visible = true

func _on_health_changed(current: int, maximum: int) -> void:
	health_label.text = "生命  " + "✦ ".repeat(current) + "· ".repeat(maximum - current)

func _on_exit_body_entered(body: Node2D) -> void:
	if body == player and exit_unlocked:
		player_inside_exit = true

func _on_exit_body_exited(body: Node2D) -> void:
	if body == player:
		player_inside_exit = false
