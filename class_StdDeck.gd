extends "res://class_CardPile.gd"

class_name StdDeck

func _init() -> void:
	fill_normal_deck()

func fill_normal_deck():
	reset_pile()

	for row in range(0, 3+1):
		for card in range(0, 12+1):
			my_pile.push_back( PlayingCard.new(card, row) )
