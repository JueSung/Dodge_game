extends RigidBody2D
class_name DumDum

var main: Main = null

var direction = -1


func setUp(dir:int):
	direction = dir

func _ready() -> void:
	main = get_parent()
	connect("body_entered", body_entered)

var has_scored = false

func _physics_process(_delta):
	match direction:
		0:
			if global_position.y >= main.player_pos.y and !has_scored:
				main.increment_score()
				has_scored = true

			if global_position.y >= 1080 * 2 + 200:
				queue_free()
		1:
			if global_position.y <= main.player_pos.y and !has_scored:
				main.increment_score()
				has_scored = true

			if global_position.y >= -200:
				queue_free()
		2:
			if global_position.x >= main.player_pos.x and !has_scored:
				main.increment_score()
				has_scored = true

			if global_position.x >= 1920 * 2 + 200:
				queue_free()
		3:
			if global_position.x <= main.player_pos.x and !has_scored:
				main.increment_score()
				has_scored = true

			if global_position.x < -200:
				queue_free()


func body_entered(body):
	if body is Player:
		main.end_game()
