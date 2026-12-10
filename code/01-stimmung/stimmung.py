#== start
import cyberpi

cyberpi.display.clear()
cyberpi.console.println("Wie geht's dir?")
#== -
while True:
    #== froh
    if cyberpi.controller.is_press("up"):
        cyberpi.display.clear()
        cyberpi.display.show_label(":-)", 32, 0, 0)
        cyberpi.led.on(0, 255, 0)
        cyberpi.audio.play_tone(523, 0.15)
        cyberpi.audio.play_tone(659, 0.15)
        cyberpi.audio.play_tone(784, 0.3)
    #== traurig
    if cyberpi.controller.is_press("down"):
        cyberpi.display.clear()
        cyberpi.display.show_label(":-(", 32, 0, 0)
        cyberpi.led.on(0, 0, 255)
        cyberpi.audio.play_tone(392, 0.3)
        cyberpi.audio.play_tone(330, 0.6)
    #== wuetend
    if cyberpi.controller.is_press("left"):
        cyberpi.display.clear()
        cyberpi.display.show_label(">:-(", 32, 0, 0)
        cyberpi.led.on(255, 0, 0)
        cyberpi.audio.play_tone(150, 0.6)
    #== muede
    if cyberpi.controller.is_press("right"):
        cyberpi.display.clear()
        cyberpi.display.show_label("-_- Zzz", 32, 0, 0)
        cyberpi.led.on(128, 0, 255)
        cyberpi.audio.play_tone(262, 0.8)
