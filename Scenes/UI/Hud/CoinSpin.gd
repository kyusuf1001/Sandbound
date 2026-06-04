extends TextureRect


const FRAME_COUNT: int = 4
const FRAME_SIZE: int = 8
const FRAMES_PER_SECOND: float = 7.0


@export var sheet: Texture2D


var _frame: int = 0
var _time: float = 0.0
var _atlas: AtlasTexture


func _ready() -> void:
	_atlas = AtlasTexture.new()
	_atlas.atlas = sheet
	_atlas.region = Rect2(0, 0, FRAME_SIZE, FRAME_SIZE)
	texture = _atlas


func _process(delta: float) -> void:
	_time += delta
	var frame_duration: float = 1.0 / FRAMES_PER_SECOND
	if _time >= frame_duration:
		_time -= frame_duration
		_frame = (_frame + 1) % FRAME_COUNT
		_atlas.region = Rect2(_frame * FRAME_SIZE, 0, FRAME_SIZE, FRAME_SIZE)
