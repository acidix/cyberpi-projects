import event
import cyberpi
import random
import time

@event.start
def on_start():
    zeiten = []                      # eine Liste: viele Werte in einer Variable

    for runde in range(5):
        cyberpi.console.clear()
        cyberpi.console.println("Runde " + str(runde + 1) + " von 5")
        cyberpi.led.on(255, 0, 0)
        time.sleep(random.randint(2, 5))
        cyberpi.led.on(0, 255, 0)
        cyberpi.timer.reset()
        while not cyberpi.controller.is_press("a"):
            pass
        ms = round(cyberpi.timer.get() * 1000)
        zeiten.append(ms)            # Zeit hinten an die Liste anhängen
        cyberpi.console.println(str(ms) + " ms")
        time.sleep(2)

    zeiten.sort()                    # sortieren: kleinste Zeit zuerst
    schnitt = round(sum(zeiten) / len(zeiten))
    cyberpi.console.clear()
    cyberpi.console.println("Bestzeit: " + str(zeiten[0]) + " ms")
    cyberpi.console.println("Schnitt: " + str(schnitt) + " ms")
