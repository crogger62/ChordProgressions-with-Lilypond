\version "2.24.0"
\include "example-header.ily"

\include "predefined-guitar-fretboards.ly"

#(set-global-staff-size 17)

global = {
  \time 4/4
  \key e \major
  \numericTimeSignature
}

harmonies = \chordmode {
  \global
  g2  c | a:m d   % 1-3
}


\score {
  <<
    \new ChordNames { \harmonies }
    \new Staff  {
      \context Voice = "vocal" { \harmonies }
    }
  >>
}
