import event
import cyberpi
import mbuild
import time

def motoren(links, rechts):
    cyberpi.pocket.motor_drive(links, -rechts)

def abstand():
    return mbuild.ultrasonic2.get(1)

def schuss():
    cyberpi.pocket.servo_set(90, "S1")
    time.sleep(0.3)
    cyberpi.pocket.servo_set(25, "S1")

@event.start
def on_start():
    cyberpi.pocket.servo_set(25, "S1")
    cyberpi.console.println("A = Ball suchen")
    while not cyberpi.controller.is_press("a"):
        pass

    # 1. Suchen: langsam auf der Stelle drehen, bis etwas Nahes vor dem Sensor ist
    motoren(25, -25)
    while abstand() > 40:
        pass

    # 2. Hinfahren, bis der Ball 12 cm vor dem Sensor liegt.
    #    Näher kann der Sensor ihn nicht sehen (er sitzt höher als der Ball),
    #    darum die letzten Zentimeter "blind" weiterfahren.
    motoren(35, 35)
    while abstand() > 12:
        pass
    time.sleep(0.4)
    motoren(0, 0)

    # 3. Schießen!
    schuss()
