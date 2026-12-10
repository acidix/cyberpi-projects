#== start
import cyberpi
import random

tore = 0
cyberpi.timer.reset()
cyberpi.display.clear()
cyberpi.console.println("Tore: 0")
#== -
while True:
    #== ball
    if cyberpi.ultrasonic2.get(1) < 8:
        tore = tore + 1
        cyberpi.display.clear()
        cyberpi.display.show_label("TOOOR!", 32, 0, 0)
        cyberpi.led.play("rainbow")
        cyberpi.audio.play_tone(523, 0.15)
        cyberpi.audio.play_tone(659, 0.15)
        cyberpi.audio.play_tone(784, 0.4)
        while not cyberpi.ultrasonic2.get(1) > 8:
            pass
        cyberpi.display.clear()
        cyberpi.console.println("Tore: " + str(tore))
    #== torwart
    if cyberpi.timer.get() > 0.8:
        winkel = random.randint(45, 135)
        cyberpi.pocket.servo_set(winkel, "s1")
        cyberpi.timer.reset()
