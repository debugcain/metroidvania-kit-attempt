@icon("res://player/states/state.svg")
class_name PlayerState extends Node

var player : Player #always use Player with capital OR IT WONT WORK!!!!!!!
var next_state : PlayerState

#region /// state refrences 
# refrence to all other states
#endregion


func init() -> void: #what happens when state is initaliased
	pass

func enter() -> void: #what happens when state is entered
	pass


func exit() -> void:  #what happens when state is exited

	pass

#what happens when input (arrow key) is pressed/relessed
func handle_input( _event : InputEvent ) -> PlayerState: 
	return next_state #returns would refer back to PlayerState 
		#return null would return to nothing


func process( _delta: float) -> PlayerState: #what happens each process tick in this state
	#print("p", name, _delta)
	return next_state



func physics_process( _delta: float) -> PlayerState:  #what happens each physics_process tick in this state  
	return next_state
