import event
import cyberpi
import mbuild

def motoren(links, rechts):
    cyberpi.pocket.motor_drive(links, -rechts)

@event.start
def on_start():
    TEMPO = 40       # Grundgeschwindigkeit
    LENKUNG = 0.4    # Wie stark wird gegengelenkt? Probiere 0.2 bis 0.8

    while True:
        # Wie weit liegt die Linie neben der Mitte? (links negativ, rechts positiv)
        abweichung = mbuild.quad_rgb_sensor.get_offset_track(1)
        korrektur = abweichung * LENKUNG
        motoren(TEMPO + korrektur, TEMPO - korrektur)
