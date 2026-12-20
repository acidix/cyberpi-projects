#== motoren
import event
import cyberpi
import time

def motoren(links, rechts):
    cyberpi.pocket.motor_drive(links, -rechts)

#== start
@event.start
def on_start():
    fahrzeit = 10
    cyberpi.pocket.servo_set(25, "S1")
#== -
    while True:
    #== einstellen
        cyberpi.console.clear()
        cyberpi.console.println("Fahrzeit: " + str(fahrzeit))
        if cyberpi.controller.is_press("up"):
            fahrzeit = fahrzeit + 1
        if cyberpi.controller.is_press("down"):
            fahrzeit = fahrzeit - 1
    #== schuss
        if cyberpi.controller.is_press("a"):
            motoren(60, 60)
            time.sleep(fahrzeit / 10)
            motoren(0, 0)
            cyberpi.pocket.servo_set(90, "S1")
            time.sleep(0.3)
            cyberpi.pocket.servo_set(25, "S1")
    #== -
        time.sleep(0.2)
