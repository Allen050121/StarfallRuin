extends Parallax2D

var stars: Array[Vector3] = []
var elapsed := 0.0

func _ready() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 4182026
	for index in range(125):
		stars.append(Vector3(rng.randf_range(12.0, 1140.0), rng.randf_range(32.0, 555.0), rng.randf_range(0.5, 1.8)))

func _process(delta: float) -> void:
	elapsed += delta
	queue_redraw()

func _draw() -> void:
	draw_circle(Vector2(320, 205), 190, Color(0.12, 0.07, 0.34, 0.10))
	draw_circle(Vector2(890, 260), 250, Color(0.02, 0.33, 0.48, 0.07))
	for index in range(stars.size()):
		var star := stars[index]
		var pulse := 0.55 + 0.45 * sin(elapsed * (1.0 + star.z) + float(index))
		var color := Color(0.55, 0.78, 1.0, 0.3 + pulse * 0.65)
		draw_circle(Vector2(star.x, star.y), star.z * (0.8 + pulse * 0.3), color)
	# Silhouettes are kept low and dim so the playable platforms stay easy to read.
	draw_colored_polygon(PackedVector2Array([Vector2(0, 506), Vector2(110, 466), Vector2(186, 490), Vector2(262, 448), Vector2(330, 506), Vector2(0, 548)]), Color(0.08, 0.09, 0.22, 0.6))
	draw_colored_polygon(PackedVector2Array([Vector2(760, 508), Vector2(850, 460), Vector2(914, 485), Vector2(1010, 432), Vector2(1152, 487), Vector2(1152, 548)]), Color(0.08, 0.09, 0.22, 0.6))
