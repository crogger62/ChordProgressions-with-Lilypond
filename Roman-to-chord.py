from music21 import roman, harmony, pitch


def lilypond_note_name(p):
    name = p.step.lower()
    acc = p.accidental.alter if p.accidental else 0
    acc_map = {0: '', 1: 'is', 2: 'isis', -1: 'es', -2: 'eses'}
    return f"{name}{acc_map.get(acc, '')}"


def lilypond_octave(octave):
    if octave is None:
        return ''
    diff = octave - 3
    if diff > 0:
        return "'" * diff
    if diff < 0:
        return "," * (-diff)
    return ''


def chord_symbol_to_lilypond(chord_symbol):
    figure = chord_symbol.figure
    root = figure[0]
    rest = figure[1:]
    if rest.startswith('#') or rest.startswith('b') or rest.startswith('-'):
        accidental = rest[0]
        root += 'b' if accidental == '-' else accidental
        rest = rest[1:]

    root_lp = lilypond_note_name(pitch.Pitch(root))

    if rest == '':
        suffix = ''
    elif rest == 'm':
        suffix = ':m'
    elif rest.startswith('m') and not rest.startswith('maj'):
        suffix = ':m' + rest[1:]
    elif rest.startswith('maj'):
        suffix = ':maj' + rest[3:]
    else:
        suffix = ':' + rest

    return root_lp + suffix


def chordmode_token(chord_symbol, duration):
    token = chord_symbol_to_lilypond(chord_symbol)
    i = 0
    while i < len(token) and token[i].isalpha():
        i += 1
    return token[:i] + duration + token[i:]


target_key = 'C'
progression = ['I', 'vi', 'ii', 'V', 'I', 'vi', 'ii', 'V', 'I', 'vi', 'ii', 'V', 'I', 'vi', 'ii', 'V',
               'ii','V7','I','vi','ii','V','I','I7', 'iv', 'bVII7''bIII', 'II7','ii','V',
               'I', 'vi', 'ii', 'V', 'I', 'vi', 'ii', 'V']
duration = '2'
time_signature = '4/4'

chordmode_tokens = []
staff_tokens = []
rn_tokens = []

for rn in progression:
    rn_obj = roman.RomanNumeral(rn, target_key)
    chord_symbol = harmony.chordSymbolFromChord(rn_obj)
    chordmode_tokens.append(chordmode_token(chord_symbol, duration))
    rn_tokens.append(f"\"{rn}\"")

    chord_pitches = []
    for p in rn_obj.pitches:
        chord_pitches.append(lilypond_note_name(p) + lilypond_octave(p.octave))
    staff_tokens.append(f"< {' '.join(chord_pitches)} >{duration}")

ly = f'''\\version "2.24.4"

\\score {{
  <<
    \\new ChordNames {{
      \\time {time_signature}
      \\chordmode {{
        {' '.join(chordmode_tokens)}
      }}
    }}
    \\new Staff {{
      \\time {time_signature}
      \\new Voice = "chords" {{
        {' '.join(staff_tokens)}
      }}
    }}
    \\new Lyrics \\lyricsto "chords" {{
      {' '.join(rn_tokens)}
    }}
  >>
}}
'''

with open('progression.ly', 'w', encoding='ascii') as f:
    f.write(ly)
