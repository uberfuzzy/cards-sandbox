class_name PlayingCard

var me:Vector2i

func _init(x:int = 0, y:int = 0):
	me = Vector2i(x,y)

func vector():
	return me

func ival() -> int:
	if me[0] == 0:
		return 14
	return me[0]

func isuit() -> int:
	return me[1]

func _to_string() -> String:
	return "PCard[%d,%d]" % [me[0], me[1]]

func sval() -> String:
	var s
	var i = ival()
	match i:
		0,14:
			s = "A"
		1,2,3,4,5,6,7,8:
			s = str(i+1)
		9:
			s = "🔟" # 10
		10:
			s = "J"
		11:
			s = "Q"
		12:
			s = "K"
		_:
			s = "?%s?" % str(i)

	return s
