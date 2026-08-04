extends Node
#352

#Booleans used to see which direction 'Player' and 'Enemy' are facing
#p1 = $Player; p2 = $Enemy
var p1_facicngRight = true
var p2_facingRight = true

var controls = {"left": [KEY_LEFT, KEY_A],
				"right": [KEY_RIGHT, KEY_D],
				"Single Jump": [KEY_U, KEY_S],
				"Double Jump": [KEY_P, KEY_W],
				"Basic Attack": [KEY_SPACE], 
				"pause": [KEY_ESCAPE], 
				"settings": [KEY_TAB]}


var isDown = false
var frame = 0

var upSound = soundEffect.new("res://Sound/Effects/sound_up_copyright.wav")
var downSound = soundEffect.new("res://Sound/Effects/sound_down_copyright.wav")
var bgm = music.new("res://Sound/Music/Green Hills Zone (Sonic 2 GG)/Full.wav", 6.4)

var p1downframe = 0
var p1upframe = 1
var p2downframe = 0
var p2upframe = 1
var stopMusic = false

class music:
	var sound
	var midpoint: float
	
	func _init(path, midpoint = 0.0):
		self.midpoint = midpoint
		self.sound = load(path)
		
	func playSound(channel, sound, time = 0.0):
		#Plays a sound(.wav) through the chosen sound channel (AudioStreamPlayer2D)
		if not channel.is_playing():
			channel.stream = sound
			channel.play(time)
	
	func loop(channel, musicOff = false):
	#Checks if you can loop entire track
		var timesLooped = 0
		if not musicOff and not channel.is_playing() and timesLooped == 0:
			timesLooped += 1
			playSound(channel, self.sound)
		elif not musicOff and not channel.is_playing() and timesLooped > 1:
			timesLooped += 1
			playSound(channel, self.sound, self.midpoint)
		
		return timesLooped
	func play(channel, musicOff = false):
		if not musicOff:
			playSound(channel, self.sound, 0)

class soundEffect:
	var sound
	func _init(path):
		self.sound = load(path)

	func play(channel, time = 0.0):
		#Plays a sound(.wav) through the chosen sound channel (AudioStreamPlayer2D)
		channel.stream = self.sound
		channel.play(time)

class player:
	var number: int
	var character: String
	var dir
	
	func _init(name = "MissingNa", num = -1):
		self.character = name
		self.number = num
		self.dir = load("res://Sprites/" + num)
	
func playSound(channel, sound, time = 0.0):
		#Plays a sound(.wav) through the chosen sound channel (AudioStreamPlayer2D)
		channel.stream = sound
		channel.play(time)
		
#Contain variables for the players' damage collision
var p1_damage
var p2_damage

#Conatainer variables for the players' moving sprites
var p1_anim
var p2_anim

#Ensures that the sprite within the Player and Enemy Classes face the correct direction
#If node.flip_h == true the sprites are facing left (Assuming the original sprites are facing right)
#Also changes the position of the damage hitbox within the container so that things stay centered
func faceLeft(anim, damage, boolean):
	anim.flip_h = true
	damage.position.x = 130
	if boolean == true:
		boolean = false
	
func faceRight(anim, damage, boolean):
	anim.flip_h = false
	damage.position.x = 140
	if boolean == false:
		boolean = true

# Called when the node enters the scene tree for the first time.
func _ready():
	pause_menu.hide()
	main_menu.hide()
	add_inputs()
	self.global_position = Vector2(115, 96)
	p1_damage = $Player/DamageShape2D
	p2_damage = $Enemy/DamageShape2D
	
	p1_anim = $Player/AnimatedSprite2D
	p2_anim = $Enemy/AnimatedSprite2D
	
	faceLeft(p2_anim, p2_damage, p2_facingRight)

var paused = false	
var open = false
var settings_open = false
@onready var pause_menu = $PauseMenu
@onready var main_menu = $MainMenu
@onready var settings_menu = $Settings

func add_inputs():
	var ev = null
	for action in controls:
		if not InputMap.has_action(action):
			InputMap.add_action(action)
		for key in controls[action]:
			ev = InputEventKey.new()
			ev.keycode = key
			InputMap.action_add_event(action, ev)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#bgm.loop($BGM00)
	if $Player.position.x > $Enemy.position.x:
		faceLeft(p1_anim, p1_damage, p1_facicngRight)
		faceRight(p2_anim, p2_damage, p2_facingRight)
		#pass
	else:
		faceRight(p1_anim, p1_damage, p1_facicngRight)
		faceLeft(p2_anim, p2_damage, p2_facingRight)
	frame += 1
	if Input.is_action_just_pressed("pause") and !settings_menu.is_visible():
		pauseMenu()
	if Input.is_action_just_pressed("settings") and !settings_menu.is_visible():
		mainMenu()
	
func pauseMenu():
	if paused:
		pause_menu.hide()
		Engine.time_scale = 1
		get_tree().paused = false

	else:
		pause_menu.show()
		Engine.time_scale = 0
		get_tree().paused = true

	paused = !paused

func mainMenu():
	if open:
		main_menu.hide()
		Engine.time_scale = 1
		get_tree().paused = false

	else:
		main_menu.show()
		Engine.time_scale = 0
		get_tree().paused = true

	open = !open

