extends CanvasLayer
signal start_game
var hue:float=.5
var color:Color

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	color=$ScoreLabel.get_theme_color("font_color")
	#pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#hue=randf_range(hue-0.01,hue+0.01)
	#if hue<1:
	#	hue+=0.1*delta
	#else:
	#	hue=0
	
	hue+=randf_range(-0.02,0.02)
	if hue > 1:
		hue=1
	if hue<0:
		hue=0
		
	$ScoreLabel.add_theme_color_override("font_color",color.lerp(Color.from_hsv(hue,1,1),delta))
	color=$ScoreLabel.get_theme_color("font_color")
	
	
func show_message(text):
	$MessageAnchor/Message.text = text
	$MessageAnchor/Message.show()
	$MessageTimer.start()

func show_game_over():
	show_message("Game Over")
	$MessageTimer.stop()
	
	#await $MessageTimer.timeout
	#await get_tree().create_timer(1.0).timeout
	#$StartButton.show()
	
func update_score(score):
	$ScoreLabel.text = str(score)


func _on_start_button_pressed() -> void:
	$StartButton.hide()
	start_game.emit()


func _on_message_timer_timeout() -> void:
	$MessageAnchor/Message.hide()
	

func _on_death_sound_finished() -> void:
	$StartButton.show()
	$MessageAnchor/Message.text = "Dodge the Creeps!"
	$MessageAnchor/Message.show()
