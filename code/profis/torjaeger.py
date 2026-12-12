import event
import cyberpi
import mbuild
import time

def motoren(links, rechts):
    cyberpi.pocket.motor_drive(links, -rechts)

def abstand():
    return mbuild.ultrasonic2.get(1)

def schuss():
    cyberpi.pocket.servo_set(120, "S1")
    time.sleep(0.3)
    cyberpi.pocket.servo_set(0, "S1")

@event.start
def on_start():
    cyberpi.pocket.servo_set(0, "S1")
    cyberpi.console.println("A = Ball suchen")
    while not cyberpi.controller.is_press("a"):
        pass

    # 1. Suchen: langsam auf der Stelle drehen, bis etwas Nahes vor dem Sensor ist
    motoren(25, -25)
    while abstand() > 40:
        pass

    # 2. Hinfahren, bis der Ball direkt vor dem Schussarm liegt
    motoren(35, 35)
    while abstand() > 6:
        pass
    motoren(0, 0)

    # 3. Schießen!
    schuss()
