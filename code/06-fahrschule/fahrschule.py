#== motoren
import event
import cyberpi
import time

def motoren(links, rechts):
    cyberpi.pocket.motor_drive(links, -rechts)

#== start
@event.start
def on_start():
    cyberpi.console.clear()
    cyberpi.console.println("A = Los!")
    while not cyberpi.controller.is_press("a"):
        pass
#== route
    motoren(50, 50)     # geradeaus
    time.sleep(2)
    motoren(50, -50)    # rechts drehen
    time.sleep(0.8)
    motoren(50, 50)     # geradeaus
    time.sleep(1)
    motoren(0, 0)       # anhalten
    cyberpi.audio.play_tone(784, 0.3)
