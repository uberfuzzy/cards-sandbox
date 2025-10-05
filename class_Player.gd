extends Node

class_name Player

var pile_hand:CardPile = null
var pile_spoils:CardPile = null

func _init() -> void:
	pile_hand = CardPile.new()
	pile_spoils = CardPile.new()

func draw():
	# if cards in hand, use that first
	if pile_hand.count():
		return pile_hand.take_top()

	# no cards in hand, any on table?
	if not pile_hand.count() and pile_spoils.count():
		# move spoils to hand
		var card = pile_spoils.take_top()
		while card:
			pile_hand.push_bottom(card)
			card = pile_spoils.take_top()

		print("a=")
		print(pile_hand.vstr())
		pile_hand.shuffle(2)
		print("b=")
		print(pile_hand.vstr())
		print("==")

		# now draw one
		return pile_hand.take_top()

	# no hand, no spoils, we lose?
	return null

func push_hand(pc: PlayingCard):
	pile_hand.push_bottom(pc)

func push_spoils(pc: PlayingCard):
	pile_spoils.push_bottom(pc)
