# meta-name: Effect
# meta-description: Create effects that can be applied to target(s)
extends Effect
class_name AwesomeEffect

var value := 0

func execute(_targets: Array[Node]):
	print("This effect is doing ", value, " something")
	SFXPlayer.play(sound)
