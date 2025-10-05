extends Node

class_name CardPile

var my_pile:Array[PlayingCard] = []

func _init() -> void:
	pass

func reset_pile():
	my_pile = []

func shuffle(times = 1):
	for _times in range(1,times):
		my_pile.shuffle()

func take_top() -> PlayingCard:
	return my_pile.pop_front()

func push_bottom(card:PlayingCard) -> bool:
	if card == null: return false
	my_pile.push_back(card)
	return true

func size() -> int:
	return my_pile.size()

func count() -> int:
	return my_pile.size()

func _to_string() -> String:
	var buff = []
	for pc in my_pile:
		buff.push_back(str(pc))
	return "[%s]" % ','.join(buff)

func vstr() -> String:
	var buff = []
	var s
	for pc in my_pile:
		s = pc.sval()
		buff.push_back(s)

	return "[%s]" % ','.join(buff)
