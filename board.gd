extends Polygon2D

var board := Array([], TYPE_INT, "", null)
var xCoords := [44, 172, 300, 44, 172, 300, 44, 172, 300,]
var yCoords := [16, 16, 16, 144, 144, 144, 272, 272, 272,]

var xo := preload("res://XO.tscn")
var instances := Array()

var rng := RandomNumberGenerator.new()
var computer := Agent.X

var timer : Timer

func startNewGame() -> void:
	board.clear()
	for i in 9:
		board.append(Agent.E)
	computer = rng.randi_range(0, 1) * 2 - 1
	drawBoard()
	
	if Agent.player(board) == computer:
		updateBoard(rng.randi_range(0, 8))

func drawBoard() -> void:
	for i in 9:
		instances[i].get_node("Text").text = Agent.lookup[board[i]]

func updateBoard(action : int) -> void:	
	if 0 <= action and action < 9 and board[action] == Agent.E:
		board[action] = Agent.player(board)
		drawBoard()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in 9:
		var instance = xo.instantiate()
		instance.transform.origin.x = xCoords[i]
		instance.transform.origin.y = yCoords[i]
		instances.append(instance)
		add_child(instance)
	
	timer = get_node("Timer")
	startNewGame()

func _input(event: InputEvent) -> void:
	if visible and event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
		if Agent.player(board) != computer and Agent.utility(board) == Agent.GAME_NOT_OVER:
			var x : int = event.position[0]
			var y : int = event.position[1]
			
			var action : int = floor((x - transform.origin.x) / 128) + floor((y - transform.origin.y) / 128) * 3
			
			updateBoard(action)
			timer.start(1)						

func _on_timer_timeout() -> void:
	if Agent.utility(board) == Agent.GAME_NOT_OVER:
		updateBoard(Agent.minmax(board))
		if Agent.utility(board) != Agent.GAME_NOT_OVER:
			timer.start(2)
	else:
		var utility := Agent.utility(board)
		var endScreen = get_parent().get_node("EndScreen")
		var endScreenLabel = endScreen.get_node("Label")
		
		if utility == computer:
			endScreenLabel.text = "You lost!"
		elif utility == Agent.DRAW:
			endScreenLabel.text = "It's a draw!"
		else:
			endScreenLabel.text = "You won!"
		
		startNewGame()
		hide()
		endScreen.show()
