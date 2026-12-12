#== motoren
import event
import cyberpi
import mbuild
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
#== -
    while True:
    #== messen
        abstand = mbuild.ultrasonic2.get(1)
        cyberpi.console.clear()
        cyberpi.console.println(str(round(abstand)) + " cm")
    #== fahren
        if abstand < 15:
            motoren(0, 0)
            cyberpi.led.on(255, 0, 0)
        else:
            motoren(40, 40)
            cyberpi.led.on(0, 255, 0)
    #== piepen
        if abstand < 40:
            cyberpi.audio.play_tone(1000, 0.05)
            time.sleep(abstand / 100)
