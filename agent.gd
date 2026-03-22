class_name Agent

const X := 1
const O := -1
const E := 0

const GAME_NOT_OVER = 2
const DRAW = 0

const lookup := {
	X : 'X',
	O : 'O',
	E : ' '
}

static func player(board: Array[int]) -> int:
	var total := 0
	for val in board:
		total += val
	if total == 0:
		return X
	return O

static func actions(board: Array[int]) -> Array[int]:
	var acts := Array([], TYPE_INT, "", null)
	for i in 9:
		if board[i] == E:
			acts.append(i)
	return acts

static func result(board: Array[int], action: int) -> Array[int]:
	var newBoard := board.duplicate()
	newBoard[action] = player(board)
	return newBoard

static func utility(board: Array[int]) -> int:		
	# Check diagonals
	if board[4] != E:
		if board[0] == board[4] and board[4] == board[8]:
			return board[4]
		if board[2] == board[4] and board[4] == board[6]:
			return board[4]
	
	# Check rows
	for i in [0, 3, 6]:
		if board[i] != E and board[i] == board[i+1] and board[i] == board[i+2]:
			return board[i]
	
	# Check columns
	for i in [0, 1, 2]:
		if board[i] != E and board[i] == board[i+3] and board[i] == board[i+6]:
			return board[i]
	
	# Check for draw
	var emptyPresent := false
	for val in board:
		if val == E:
			emptyPresent = true
	if not emptyPresent:
		return DRAW
		
	return GAME_NOT_OVER

static func maxValue(board: Array[int], alpha: int, beta: int) -> int:
	var v := -2
	
	var utility := utility(board)
	if utility != GAME_NOT_OVER:
		return utility
	
	for action in actions(board):
		v = max(v, minValue(result(board, action), alpha, beta))
		alpha = max(alpha, v)
		
		if alpha >= beta:
			break
	
	return v

static func minValue(board: Array[int], alpha: int, beta: int) -> int:
	var v := 2
	
	var utility := utility(board)
	if utility != GAME_NOT_OVER:
		return utility
	
	for action in actions(board):
		v = min(v, maxValue(result(board, action), alpha, beta))
		beta = min(beta, v)
		
		if alpha >= beta:
			break
	
	return v 
	
static func minmax(board: Array[int]) -> int:
	var action = -1
	var alpha := -2
	var beta := 2
	
	var utility := utility(board)
	
	if utility == GAME_NOT_OVER:
		if player(board) == X:
			var v := -2
			for a in actions(board):
				var minVal = minValue(result(board, a), alpha, beta)
				if minVal > v:
					v = minVal
					action = a
					alpha = max(alpha, v)	
					if alpha >= beta:
						break
		else:
			var v := 2
			for a in actions(board):
				var maxVal = maxValue(result(board, a), alpha, beta)
				if maxVal < v:
					v = maxVal
					action = a
					beta = min(beta, v)	
					if alpha >= beta:
						break	
	
	return action		
	
