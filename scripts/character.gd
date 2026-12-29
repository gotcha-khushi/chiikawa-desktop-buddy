extends Node2D
@export var walk_speed: float = 120.

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D

var is_walking:= true
func _ready() -> void:
    animation.play("walk")

func _process(delta: float) -> void:
    if not is_walking:
        return

    position.x -= walk_speed * delta

    var sprite_width =animation.getrect().size.x*animation.scale.x
    var left_limit = sprite_width / 2.0

    if position.x <= left_limit:
        position.x = left_limit
        is_walking = false
        animation.stop()


func _input(event: InputEvent) -> void:
    if event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
            if animation.get_rect().has_point(
                animation.to_local(get_global_mouse_position())
            ):
                is_walking =false
                animation.stop()

