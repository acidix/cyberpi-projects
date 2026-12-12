#== start
import event
import cyberpi
import time

@event.start
def on_start():
    rekord = 0
#== -
    while True:
    #== messen
        laut = cyberpi.get_loudness("maximum")
        cyberpi.console.clear()
        cyberpi.console.println("Laut: " + str(laut))
        cyberpi.console.println("Rekord: " + str(rekord))
    #== rekord
        if laut > rekord:
            rekord = laut
    #== balken
        cyberpi.led.off()
        if laut > 10:
            cyberpi.led.on(0, 255, 0, 1)
        if laut > 30:
            cyberpi.led.on(0, 255, 0, 2)
        if laut > 50:
            cyberpi.led.on(255, 200, 0, 3)
        if laut > 70:
            cyberpi.led.on(255, 100, 0, 4)
        if laut > 90:
            cyberpi.led.on(255, 0, 0, 5)
        time.sleep(0.1)
