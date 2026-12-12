#== start
import event
import cyberpi
import random
import time

@event.start
def on_start():
    cyberpi.console.clear()
    cyberpi.console.println("Schuettel mich!")
#== -
    while True:
    #== warten
        while not cyberpi.get_shakeval() > 50:
            pass
    #== rollen
        for i in range(8):
            cyberpi.console.clear()
            zahl = random.randint(1, 6)
            cyberpi.display.show_label(str(zahl), 24, "center", index=0)
            cyberpi.audio.play_tone(800, 0.05)
            time.sleep(0.05)
    #== ergebnis
        wurf = random.randint(1, 6)
        cyberpi.console.clear()
        cyberpi.display.show_label(str(wurf), 24, "center", index=0)
        if wurf == 6:
            cyberpi.led.play("rainbow")
            cyberpi.audio.play_tone(523, 0.15)
            cyberpi.audio.play_tone(784, 0.4)
