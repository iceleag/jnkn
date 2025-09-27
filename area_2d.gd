extends Area2D

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.name == "player":
		print("You won the game!")
		get_tree().paused = true
		show_win_message()

func show_win_message():
	var label = Label.new()
	label.text = "🎉 You won the game!"
	label.position = Vector2(300, 200)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.add_theme_font_size_override("font_size", 40)
	get_tree().root.add_child(label)
