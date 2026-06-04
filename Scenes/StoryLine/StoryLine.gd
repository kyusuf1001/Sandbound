extends Control

# =====================================================================
# CUSTOMIZE HERE
# =====================================================================

# How long each line stays on screen (seconds).
@export var seconds_per_line: float = 3.0

# The lines that play, in order. Add, remove, or edit as much as you want.
@export_multiline var lines: Array[String] = [
	"You left your humble home to sell your goods.",
	"Then a sandstorm hit.",
	"You walked for days. You were lost.",
	"Then you saw a castle.",
	"You walked toward the gates.",
]

# Picture to show on each line. Index matches `lines` above.
#   pictures[0] -> shown when lines[0] is on screen
#   pictures[1] -> shown when lines[1] is on screen
#   ...etc.
# Leave an entry as `null` to keep whatever picture was already showing.
@export var pictures: Array[Texture2D] = [
	null,  # line 0: traveling
	preload("res://Assets/sprites/cammle.png"),                                         # line 1: storm hits (keep cammle)
	null,                                                                               # line 2: walked for days                                                                               # line 3: were lost
	preload("res://Assets/sprites/castle.png"),                                         # line 4: saw a castle
	null,                                                                               # line 5: nowhere else to go (keep castle)
]

# Scene to load after the last line. Leave blank to stay on this scene.
@export_file("*.tscn") var next_scene: String = "res://Scenes/Citys/Cairo/Cairo.tscn"

# =====================================================================
# INTERNAL (you probably don't need to touch anything below)
# =====================================================================

@onready var lore_label: Label = $MC/LoreLabel
@onready var lore_pic: TextureRect = $LorePic

func _ready() -> void:
	_play_lore()

func _play_lore() -> void:
	for i in lines.size():
		lore_label.text = lines[i]
		if i < pictures.size() and pictures[i] != null:
			lore_pic.texture = pictures[i]
		await get_tree().create_timer(seconds_per_line).timeout

	if next_scene != "":
		Fader.fade_out(next_scene)
