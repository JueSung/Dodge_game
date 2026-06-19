extends CharacterBody2D
class_name Player


const SPEED = 1000 # idk

func _ready():
    pass



func _process(_delta: float) -> void:
    var direction = Vector2.ZERO

    if Input.is_action_pressed("up"):
        direction.y -= 1
    if Input.is_action_pressed("down"):
        direction.y += 1
    if Input.is_action_pressed("left"):
        direction.x -= 1
    if Input.is_action_pressed("right"):
        direction.x += 1
    

    velocity = direction.normalized() * SPEED
    
    move_and_slide()