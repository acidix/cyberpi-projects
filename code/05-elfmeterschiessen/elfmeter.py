#== anstoss
import event
import cyberpi
import random
import time

@event.start
def on_start():
    tore = 0
#== -
    for schuss in range(5):
    #== zielen
        cyberpi.console.clear()
        cyberpi.console.println("Kippen = zielen")
        cyberpi.console.println("A = Schuss!")
        while not cyberpi.controller.is_press("a"):
            pass
        if cyberpi.is_tiltleft():
            ziel = 1
        elif cyberpi.is_tiltright():
            ziel = 3
        else:
            ziel = 2
    #== torwart
        torwart = random.randint(1, 3)
    #== entscheidung
        cyberpi.console.clear()
        if ziel == torwart:
            cyberpi.console.println("Gehalten!")
            cyberpi.audio.play_tone(200, 0.5)
        else:
            tore = tore + 1
            cyberpi.console.println("TOOOR!")
            cyberpi.led.play("rainbow")
            cyberpi.audio.play_tone(523, 0.2)
            cyberpi.audio.play_tone(784, 0.4)
    #== -
        time.sleep(2)
#== abpfiff
    cyberpi.console.clear()
    cyberpi.console.println("Tore: " + str(tore))
