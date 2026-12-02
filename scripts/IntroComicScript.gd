
extends Control

@onready var comic_image: TextureRect = $ComicImage

# All five comic images, in order.
var comic_frames: Array[Texture2D] = [
	preload("res://assets/art/IntroComic/IntroComic1.png"),
	preload("res://assets/art/IntroComic/IntroComic2.png"),
	preload("res://assets/art/IntroComic/IntroComic3.png"),
	preload("res://assets/art/IntroComic/IntroComic4.png"),
	preload("res://assets/art/IntroComic/IntroComic5.png")
]

# Tracks which image is currently displayed.
var current_frame: int = 0


func _ready() -> void:
	# Display the first image when the scene starts.
	comic_image.texture = comic_frames[current_frame]


func _on_click_area_pressed() -> void:
	# Advance to the next image.
	current_frame += 1

	# If we've gone past the last image, go to the menu.
	if current_frame >= comic_frames.size():
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
		return

	# Display the next image.
	comic_image.texture = comic_frames[current_frame]
