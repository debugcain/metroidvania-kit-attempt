class_name Player extends CharacterBody2D


#region /// State Machine Variables
var states : Array[ PlayerState ] #history of current and previous states
var current_state : PlayerState : #unique variable (getter function) that can request data
	get : return states.front() #refrences back to var states
var previous_state : PlayerState :  
	get : return states[ 1 ] #gets the second item via index (intiger in square brackets)
#endregion

#region /// standard variables 
#makes it so anytime i need to refrence the gravity/speed (9.80) i can js type gravity
#UPDATES ALL INSTANCES THAT HAVE 9.80
var direction : Vector2 = Vector2.ZERO 
var gravity : float = 98.0
#endregion



func _ready() -> void:
	#runs as soon as node is added to game
	initialize_states()
	pass


func _unhandled_input(event: InputEvent) -> void:
	change_state( current_state.handle_input( event ) )
	pass


func _process( _delta: float) -> void:
	update_direction()
	change_state(current_state.process( _delta ) )
	pass



func _physics_process( _delta: float) -> void:
	velocity.y += gravity * _delta
	move_and_slide()
	change_state(current_state.physics_process( _delta) )
	pass

#hello
   
func initialize_states() -> void:
	states = []
	for c in $States.get_children():
		if c is PlayerState:
			states.append( c )
			c.player = self
		pass
	
	if states.size() == 0: #FAILSAFE
		return
	
	for state in states:
		state.init()
	
	change_state( current_state )
	current_state.enter()
	pass



func change_state( new_state : PlayerState) -> void:
	if new_state == null:
		return
	elif new_state == current_state:
		return
	
	if current_state:
		current_state.exit()
	
	
	states.push_front( new_state )
	current_state.enter()
	states.resize( 3 ) # 3 for current , previous , and before previous - like game saves
	pass
	
	
func update_direction() -> void:
	var prev_direction : Vector2 = direction
	 
	direction = Input.get_vector("left", "right", "up", "down")
	pass
	
	
	
	
	
	
	
	
	
	
