extends Node2D

@export var idle_bob_height : float = 6.0
@export var idle_bob_speed:float=2.0

var base_position: vector2
var elasped_time = 0.0

func _ready() -> void;
    base_position = position

func _process(delta: float) -> void:
    elasped_time+= delta
    var bob_offset = sin (elasped_time* idle_bob_speed)* idle_bob_height
