#== start
import cyberpi
import random
import time

cyberpi.display.clear()
cyberpi.console.println("Schuettel mich!")
#== -
while True:
    #== warten
    while not cyberpi.is_shake():
        pass
    #== rollen
    for i in range(8):
        cyberpi.display.clear()
        zahl = random.randint(1, 6)
        cyberpi.display.show_label(str(zahl), 32, 0, 0)
        cyberpi.audio.play_tone(800, 0.05)
        time.sleep(0.05)
    #== ergebnis
    wurf = random.randint(1, 6)
    cyberpi.display.clear()
    cyberpi.display.show_label(str(wurf), 32, 0, 0)
    if wurf == 6:
        cyberpi.led.play("rainbow")
        cyberpi.audio.play_tone(523, 0.15)
        cyberpi.audio.play_tone(784, 0.4)
