extends Node2D

var playerA:Player = null
var playerB:Player = null

var cards_on_field:CardPile = null
var left_card:PlayingCard = null
var right_card:PlayingCard = null
var winner = false

signal update_counts()

var win_theme = preload("res://style_win.tres")
var tie_theme = preload("res://style_tie.tres")
var deal_count = 0

func _on_ready() -> void:
	update_counts.connect(update_pile_counts)
	init_game()

func init_game():
	winner = false
	var deck = StdDeck.new()
	print("deck after new:", deck.count())
	deck.shuffle(3)
	print("deck after shuffle:", deck.count())

	playerA = Player.new()
	playerB = Player.new()
	cards_on_field = CardPile.new()

	while deck.count() > 0:
		print("> dc=%d" % [deck.count()])
		playerA.push_hand( deck.take_top() )
		playerB.push_hand( deck.take_top() )
		print("  dc=%d" % [deck.count()])

	update_counts.emit()

func update_pile_counts():
	var a_counts = [playerA.pile_hand.count(), playerA.pile_spoils.count()]
	$Panel/debug_grid/l_stack_a_size.text = "%d/%d" % a_counts
	$Panel/debug_grid/pile_a.text  = str(playerA.pile_hand.vstr())
	$Panel/debug_grid/pile_a2.text = str(playerA.pile_spoils.vstr())

	$Panel/debug_grid/l_in_play_size.text = str( cards_on_field.count() )
	$Panel/debug_grid/pile_ip.text = str(cards_on_field.vstr())

	var b_counts = [playerB.pile_hand.count(), playerB.pile_spoils.count()]
	$Panel/debug_grid/l_stack_b_size.text = "%d/%d" % b_counts
	$Panel/debug_grid/pile_b.text  = str(playerB.pile_hand.vstr())
	$Panel/debug_grid/pile_b2.text = str(playerB.pile_spoils.vstr())

	$Panel/boxCont/a.value = a_counts[0] + a_counts[1]
	$Panel/boxCont/b.value = b_counts[0] + b_counts[1]

func set_winner(_whom):
	OS.alert("Winner: %s" % _whom, "Winner!")
	$Panel/VBoxContainer/b_deal.disabled = true
	#$Panel/VBoxContainer/b_reset.disabled = true

func _on_b_deal_pressed() -> void:
	deal_count += 1

	left_card = playerA.draw()
	if left_card == null:
		# TODO: game over, A loses
		%cardA.frame_coords = CardConsts.CARD_BLANK
		winner = "B"
		set_winner(winner)
		return

	right_card = playerB.draw()
	if right_card == null:
		# TODO: game over, B loses
		%cardB.frame_coords = CardConsts.CARD_BLANK
		winner = "A"
		set_winner(winner)
		return

	update_pile_counts()

	cards_on_field.push_bottom(left_card)
	cards_on_field.push_bottom(right_card)

	%cardA.frame_coords = left_card.vector()
	%cardB.frame_coords = right_card.vector()

	var left_i = left_card.ival()
	var right_i = right_card.ival()

	if left_i == right_i:
		# tie, each side burns a card
		var burnA = playerA.draw()
		var burnB = playerB.draw()
		update_pile_counts()

		if not burnA:
			winner = "B"
			set_winner(winner)
			return
		if not burnB:
			winner = "A"
			set_winner(winner)
			return

		cards_on_field.push_bottom(burnA)
		cards_on_field.push_bottom(burnB)

	elif left_i > right_i:
		var s = cards_on_field.size()
		for _i in range(0, s):
			playerA.push_spoils( cards_on_field.take_top() )
	elif left_i < right_i:
		var s = cards_on_field.size()
		for _i in range(0, s):
			playerB.push_spoils( cards_on_field.take_top() )

	card_comp()

	if deal_count >= 26 and not cards_on_field.size():
		print("deal_count:", deal_count)
		deal_count = 0
		#playerA_draw.shuffle()
		#playerB_draw.shuffle()

	$Panel/l_dc.text = str(deal_count)

	update_counts.emit()

func _on_b_reset_pressed() -> void:
	$Panel/VBoxContainer/b_deal.disabled = false
	$Panel/l_comp.text = "??"
	%cardA.frame_coords = CardConsts.CARD_UNKNOWN_B
	%cardB.frame_coords = CardConsts.CARD_UNKNOWN_R
	init_game()
	#update_counts.emit()


func card_comp():
	$Panel/l_comp.text = "?"
	var icardA = left_card.ival()
	var icardB = right_card.ival()

	if icardA == icardB:
		print("[%d=%d]" % [icardA, icardB])
		$Panel/l_comp.text = "="
		# TODO: set both to tie
		$Panel/groupA/cont.add_theme_stylebox_override("panel", tie_theme)
		$Panel/groupB/cont.add_theme_stylebox_override("panel", tie_theme)
		# TODO: tie stuff
	elif icardA > icardB:
		print("[%d>%d]" % [icardA, icardB])
		$Panel/l_comp.text = ">"
		# TODO: set left to win
		$Panel/groupA/cont.add_theme_stylebox_override("panel", win_theme)
		$Panel/groupB/cont.remove_theme_stylebox_override("panel")
	elif icardA < icardB:
		print("[%d<%d]" % [icardA, icardB])
		$Panel/l_comp.text = "<"
		# TODO: set right to win
		$Panel/groupA/cont.remove_theme_stylebox_override("panel")
		$Panel/groupB/cont.add_theme_stylebox_override("panel", win_theme)
