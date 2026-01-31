Roman-to-chord workflow

Purpose
- Use music21 to turn a Roman numeral progression into a LilyPond file with:
  - Chord names above the staff
  - Block chords on a single staff
  - Roman numerals below the staff (as lyrics)

Files
- Roman-to-chord.py: generator (edits here)
- progression.ly: generated LilyPond output (do not edit by hand)
- run-lilypond.ps1: wrapper to run LilyPond with include path

How it works
1) Roman-to-chord.py computes chord symbols and pitches with music21.
2) It writes progression.ly directly (no music21 LilyPond exporter).
3) LilyPond renders progression.ly to PDF.

Quick usage
1) Generate progression.ly
   - python .\Roman-to-chord.py
2) Render PDF
   - .\run-lilypond.ps1 .\progression.ly

Key controls (in Roman-to-chord.py)
- target_key = 'C'          # change key here
- progression = [...]       # list of Roman numerals (strings)
- duration = '2'            # LilyPond duration (2 = half note)
- time_signature = '2/4'    # LilyPond time signature

Roman numeral syntax examples (music21)
- V7, V65, V43, V42
- bVII7 (flat VII dominant 7)

LilyPond output structure (progression.ly)
- \\new ChordNames with \\chordmode for chord names
- \\new Staff with block chords
- \\new Lyrics \\lyricsto "chords" for Roman numerals

Notes and fixes we applied
- LilyPond prefers chord durations between root and suffix:
  - use a2:m instead of a:m2
- music21 may return flats as '-' (e.g., B-), which must be converted to 'b' for LilyPond.
- Roman numerals in lyrics are quoted to avoid parsing as durations:
  - "V7" "bVII7"
