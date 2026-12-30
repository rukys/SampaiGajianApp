import math
import random
import struct
import sys
import wave

RATE = 22050
PEAK = 0.72


def silence(seconds):
    return [0.0] * int(RATE * seconds)


def tone(seconds, start_hz, end_hz=None, attack=0.004, decay=6.0, harmonics=((1, 1.0),)):
    end_hz = start_hz if end_hz is None else end_hz
    samples = []
    phase = 0.0
    count = int(RATE * seconds)
    for index in range(count):
        moment = index / RATE
        share = index / count
        phase += 2 * math.pi * (start_hz + (end_hz - start_hz) * share) / RATE
        level = min(1.0, moment / attack) * math.exp(-decay * share) * (1 - share)
        samples.append(level * sum(gain * math.sin(phase * order) for order, gain in harmonics))
    return samples


def rustle(seconds, seed, smoothing=0.35, decay=3.0):
    source = random.Random(seed)
    samples = []
    held = 0.0
    count = int(RATE * seconds)
    for index in range(count):
        share = index / count
        held += smoothing * (source.uniform(-1, 1) - held)
        samples.append(held * math.sin(math.pi * share) * math.exp(-decay * share))
    return samples


def mix(*layers):
    length = max(int(RATE * start) + len(samples) for start, _, samples in layers)
    result = [0.0] * length
    for start, gain, samples in layers:
        offset = int(RATE * start)
        for index, sample in enumerate(samples):
            result[offset + index] += gain * sample
    return result


BELL = ((1, 1.0), (2, 0.35), (3, 0.12))
WOOD = ((1, 1.0), (2.8, 0.25))
REED = ((1, 1.0), (2, 0.6), (3, 0.45), (4, 0.2), (5, 0.12))
SOFT = ((1, 1.0), (2, 0.15))


def coin(seconds, hz):
    return tone(seconds, hz, decay=5, harmonics=((1, 1.0), (2.4, 0.4), (4.1, 0.15)))


def horn_note(seconds):
    return mix(*[
        (0, 1.0, tone(seconds, hz, attack=0.012, decay=0.6, harmonics=REED)) for hz in (415, 523)
    ])


SOUNDS = {
    'tap': (0.45, tone(0.06, 520, 360, attack=0.002, decay=7, harmonics=WOOD)),
    'card': (0.5, mix((0, 1.0, rustle(0.18, 7)), (0.1, 0.5, tone(0.08, 300, 220, harmonics=WOOD)))),
    'coin_in': (0.6, mix((0, 0.7, coin(0.22, 988)), (0.08, 1.0, coin(0.34, 1319)))),
    'coin_out': (0.5, mix((0, 0.9, coin(0.2, 880)), (0.08, 0.8, coin(0.28, 659)))),
    'stamp': (0.8, mix((0, 1.0, tone(0.16, 150, 70, decay=5, harmonics=WOOD)), (0, 0.6, rustle(0.07, 3, 0.8)))),
    'night': (0.55, mix(
        (0, 0.9, tone(0.9, 523, decay=3.5, harmonics=SOFT)),
        (0.22, 0.8, tone(0.9, 392, decay=3.5, harmonics=SOFT)),
        (0.44, 0.8, tone(1.1, 330, decay=3.5, harmonics=SOFT)),
    )),
    'goal': (0.8, mix(
        (0, 0.7, tone(0.5, 523, decay=4, harmonics=BELL)),
        (0.1, 0.7, tone(0.5, 659, decay=4, harmonics=BELL)),
        (0.2, 0.7, tone(0.5, 784, decay=4, harmonics=BELL)),
        (0.32, 1.0, tone(0.9, 1047, decay=3.5, harmonics=BELL)),
    )),
    'payday': (0.85, mix(
        (0, 0.8, tone(0.45, 392, decay=4, harmonics=BELL)),
        (0.14, 0.8, tone(0.45, 523, decay=4, harmonics=BELL)),
        (0.28, 0.8, tone(0.45, 659, decay=4, harmonics=BELL)),
        (0.42, 1.0, tone(1.2, 784, decay=3, harmonics=BELL)),
        (0.42, 0.6, tone(1.2, 1047, decay=3, harmonics=BELL)),
    )),
    'alert': (0.6, mix(
        (0, 1.0, tone(0.22, 294, 277, decay=3, harmonics=SOFT)),
        (0.2, 1.0, tone(0.36, 233, 208, decay=3, harmonics=SOFT)),
    )),
    'horn': (0.45, mix(
        (0, 1.0, horn_note(0.12)),
        (0.17, 1.0, horn_note(0.26)),
    )),
}


def write(folder, name, gain, samples):
    loudest = max(abs(sample) for sample in samples)
    scale = 32767 * PEAK * gain / loudest
    with wave.open(f'{folder}/{name}.wav', 'wb') as output:
        output.setnchannels(1)
        output.setsampwidth(2)
        output.setframerate(RATE)
        output.writeframes(b''.join(struct.pack('<h', int(sample * scale)) for sample in samples))


if __name__ == '__main__':
    target_folder = sys.argv[1] if len(sys.argv) > 1 else 'assets/audio'
    for sound_name, (sound_gain, sound_samples) in SOUNDS.items():
        write(target_folder, sound_name, sound_gain, sound_samples)
