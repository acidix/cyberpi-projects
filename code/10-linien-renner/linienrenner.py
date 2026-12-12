#== motoren
import event
import cyberpi
import mbuild

def motoren(links, rechts):
    cyberpi.pocket.motor_drive(links, -rechts)

#== start
@event.start
def on_start():
    cyberpi.console.clear()
    cyberpi.console.println("A = Start")
    while not cyberpi.controller.is_press("a"):
        pass
#== -
    while True:
    #== linie
        if mbuild.quad_rgb_sensor.is_line("L1", 1):
            motoren(10, 50)     # nach links lenken
        elif mbuild.quad_rgb_sensor.is_line("R1", 1):
            motoren(50, 10)     # nach rechts lenken
        else:
            motoren(40, 40)     # geradeaus
    #== hindernis
        if mbuild.ultrasonic2.get(1) < 15:
            motoren(0, 0)
            cyberpi.led.on(255, 0, 0)
            while not mbuild.ultrasonic2.get(1) > 15:
                pass
            cyberpi.led.off()
