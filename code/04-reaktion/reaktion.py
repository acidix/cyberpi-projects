#== start
import event
import cyberpi
import random
import time

@event.start
def on_start():
    punkte_a = 0
    punkte_b = 0
#== -
    while not (punkte_a == 5 or punkte_b == 5):
    #== achtung
        cyberpi.console.clear()
        cyberpi.console.println("Achtung ...")
        cyberpi.led.on(255, 0, 0)
        wartezeit = random.randint(2, 5)
        cyberpi.timer.reset()
        while not (cyberpi.timer.get() > wartezeit
                   or cyberpi.controller.is_press("a")
                   or cyberpi.controller.is_press("b")):
            pass
    #== auswertung
        cyberpi.console.clear()
        if cyberpi.timer.get() < wartezeit:
            if cyberpi.controller.is_press("a"):
                cyberpi.console.println("Foul von A!")
                punkte_b = punkte_b + 1
            else:
                cyberpi.console.println("Foul von B!")
                punkte_a = punkte_a + 1
            cyberpi.audio.play_tone(150, 0.5)
        else:
            cyberpi.led.on(0, 255, 0)
            cyberpi.display.show_label("JETZT!", 24, "center", index=0)
            while not (cyberpi.controller.is_press("a")
                       or cyberpi.controller.is_press("b")):
                pass
            cyberpi.console.clear()
            if cyberpi.controller.is_press("a"):
                cyberpi.console.println("A ist schneller!")
                punkte_a = punkte_a + 1
            else:
                cyberpi.console.println("B ist schneller!")
                punkte_b = punkte_b + 1
    #== -
        time.sleep(2)
#== sieger
    cyberpi.console.clear()
    if punkte_a == 5:
        cyberpi.console.println("A gewinnt das Spiel!")
    else:
        cyberpi.console.println("B gewinnt das Spiel!")
    cyberpi.led.play("rainbow")
