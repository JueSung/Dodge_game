extends Node
class_name Main

var timer: float = .01

var score = 0

var objects = []

func _ready() -> void:
	randomize()
	set_physics_process(false)

var player_pos := Vector2.ZERO

func increment_score():
	score += 1
	$HUD/Label.text = str(score)

func start_game():
	score = 0
	$HUD/Label.text = "0"
	$HUD/Button.visible = false
	$HUD/Label2.visible = false
	set_physics_process(true)

func end_game():
	set_physics_process(false)
	$Player.set_physics_process(false)
	$HUD/Label2.visible = true
	$HUD/Button.visible = true
	for i in range(len(objects)):
		if is_instance_valid(objects[i]):
			objects[i].queue_free()

func _physics_process(delta: float) -> void:
	player_pos = $Player.global_position
	timer -= delta
	if timer <= 0:
		# set timer based on score
		timer = 1. / pow(score+1, .6)
		var num_times: int = 1
		if timer < 1./(Engine.physics_ticks_per_second):
			num_times = int((1./Engine.physics_ticks_per_second) / timer)

		for i in range(num_times):
			# spawn object along top
			var obj_inst = preload("res://object.tscn").instantiate()
			var dim = Vector2(int(randf() * 150 + 10), int(randf() * 150 + 10))
			
			obj_inst.get_node("CollisionShape2D").shape = RectangleShape2D.new()
			obj_inst.get_node("CollisionShape2D").shape.size.x = dim.x
			obj_inst.get_node("CollisionShape2D").shape.size.y = dim.y
			obj_inst.get_node("TextureRect").size = dim
			obj_inst.get_node("TextureRect").position = dim / -2.
			var side = int(randf() * 4)
			var speed = randf() * 1000 + 300
			obj_inst.setUp(side)
			match side:
				# top
				0:
					obj_inst.linear_velocity = speed * Vector2(0, 1)
					obj_inst.global_position = Vector2(randf() * 1920 * 2, -200)
				1: # bottom
					obj_inst.linear_velocity = speed * Vector2(0, -1)
					obj_inst.global_position = Vector2(randf() * 1920 * 2, 1080 * 2 + 200)
				2: # left
					obj_inst.linear_velocity = speed * Vector2(1, 0)
					obj_inst.global_position = Vector2(-200, randf() * 1920 * 2)
				3: # right
					obj_inst.linear_velocity = speed * Vector2(-1, 0)
					obj_inst.global_position = Vector2(1920 * 2 + 200, randf() * 1920 * 2)
			objects.append(obj_inst)
			
			add_child(obj_inst)
