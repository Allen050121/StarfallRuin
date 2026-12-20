extends CharacterBody2D
class_name StarWisp

@export var health := 2
@export var patrol_distance := 95.0
var origin_x := 0.0
var direction := 1.0
var hit_flash := 0.0

func _ready() -> void:
	origin_x = global_position.x
	add_to_group("wisps")

func _physics_process(delta: float) -> void:
	velocity.y += 900.0 * delta
	if absf(global_position.x - origin_x) > patrol_distance:
		direction *= -1.0
	velocity.x = direction * 48.0
	move_and_slide()
	hit_flash = maxf(0.0, hit_flash - delta)
	$Art.modulate = Color(3.0, 2.3, 2.0) if hit_flash > 0.0 else Color.WHITE

func take_damage(amount: int, knockback: Vector2) -> void:
	health -= amount
	hit_flash = 0.11
	velocity = knockback
	if health <= 0:
		if is_in_group("wisps"):
			remove_from_group("wisps")
		queue_free()

func _on_contact_area_body_entered(body: Node2D) -> void:
	if body is Player:
		var push_direction := signf(body.global_position.x - global_position.x)
		body.hit(1, Vector2(push_direction * 260.0, -210.0))
