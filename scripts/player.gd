extends CharacterBody2D
class_name Player

signal health_changed(current: int, maximum: int)

const SPEED := 310.0
const JUMP_VELOCITY := -470.0
const GRAVITY := 1250.0
const DASH_SPEED := 610.0
const DASH_TIME := 0.14
const ATTACK_TIME := 0.20

var facing := 1
var health := 5
var max_health := 5
var dash_left := 0.0
var attack_left := 0.0
var invulnerable_left := 0.0
var coyote_left := 0.0
var jump_buffer_left := 0.0
var attack_hit_ids: Dictionary = {}

@onready var art: Node2D = $Art
@onready var drawn_sprite: Sprite2D = $Art/Sprite
@onready var attack_area: Area2D = $AttackArea

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		jump_buffer_left = 0.12
	else:
		jump_buffer_left = maxf(0.0, jump_buffer_left - delta)

	if is_on_floor():
		coyote_left = 0.10
	else:
		coyote_left = maxf(0.0, coyote_left - delta)
		velocity.y += GRAVITY * delta

	if Input.is_action_just_pressed("dash") and dash_left <= 0.0:
		dash_left = DASH_TIME
		velocity = Vector2(facing * DASH_SPEED, 0.0)
		invulnerable_left = maxf(invulnerable_left, DASH_TIME)

	if jump_buffer_left > 0.0 and coyote_left > 0.0 and dash_left <= 0.0:
		velocity.y = JUMP_VELOCITY
		jump_buffer_left = 0.0
		coyote_left = 0.0

	if Input.is_action_just_released("jump") and velocity.y < -150.0:
		velocity.y *= 0.52

	if dash_left > 0.0:
		dash_left = maxf(0.0, dash_left - delta)
	else:
		var direction := Input.get_axis("move_left", "move_right")
		if direction != 0.0:
			facing = int(signf(direction))
			velocity.x = move_toward(velocity.x, direction * SPEED, 1800.0 * delta)
		else:
			velocity.x = move_toward(velocity.x, 0.0, 2200.0 * delta)

	if Input.is_action_just_pressed("attack") and attack_left <= 0.0:
		attack_left = ATTACK_TIME
		attack_hit_ids.clear()
		attack_area.position.x = facing * 35.0
		$AttackFlash.visible = true
		$AttackFlash.rotation = 0.0 if facing > 0 else PI
		$AttackFlash.scale = Vector2(0.72, 0.72)
		$HitSpark.visible = false
		$AttackTween.stop()
		$AttackTween.play("swing")

	attack_left = maxf(0.0, attack_left - delta)
	$AttackFlash.visible = attack_left > 0.0
	if attack_left > 0.0:
		_resolve_attack_hits()
	invulnerable_left = maxf(0.0, invulnerable_left - delta)
	art.scale.x = float(facing)
	art.modulate.a = 0.48 if invulnerable_left > 0.0 and int(Time.get_ticks_msec() / 65) % 2 == 0 else 1.0
	if drawn_sprite.texture != null:
		$Art/Body.visible = false
		$Art/Visor.visible = false
		$Art/Cloak.visible = false

	move_and_slide()

func hit(damage: int, knockback: Vector2) -> void:
	if invulnerable_left > 0.0:
		return
	health = maxi(0, health - damage)
	invulnerable_left = 0.8
	velocity = knockback
	health_changed.emit(health, max_health)
	if health == 0:
		get_tree().call_deferred("reload_current_scene")

func _resolve_attack_hits() -> void:
	# Query while the swing is active so already-overlapping targets are detected.
	for body in attack_area.get_overlapping_bodies():
		if not body.has_method("take_damage"):
			continue
		var instance_id := body.get_instance_id()
		if attack_hit_ids.has(instance_id):
			continue
		attack_hit_ids[instance_id] = true
		body.take_damage(1, Vector2(facing * 240.0, -120.0))
		$HitSpark.position.x = facing * 62.0
		$HitSpark.visible = true
		$HitSpark.scale = Vector2.ONE
		$HitSpark.rotation = randf_range(-0.35, 0.35)
		$HitSparkTween.stop()
		$HitSparkTween.play("hit")
		$HitSound.play()
