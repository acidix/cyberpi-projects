#== start
import event
import cyberpi
import mbuild
import random

@event.start
def on_start():
    tore = 0
    cyberpi.timer.reset()
    cyberpi.console.clear()
    cyberpi.console.println("Tore: 0")
#== -
    while True:
    #== ball
        if mbuild.ultrasonic2.get(1) < 8:
            tore = tore + 1
            cyberpi.console.clear()
            cyberpi.display.show_label("TOOOR!", 24, "center", index=0)
            cyberpi.led.play("rainbow")
            cyberpi.audio.play_tone(523, 0.15)
            cyberpi.audio.play_tone(659, 0.15)
            cyberpi.audio.play_tone(784, 0.4)
            while not mbuild.ultrasonic2.get(1) > 8:
                pass
            cyberpi.console.clear()
            cyberpi.console.println("Tore: " + str(tore))
    #== torwart
        if cyberpi.timer.get() > 0.8:
            winkel = random.randint(45, 135)
            cyberpi.pocket.servo_set(winkel, "S1")
            cyberpi.timer.reset()
