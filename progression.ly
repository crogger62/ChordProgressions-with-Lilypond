\version "2.24.4"

\score {
  <<
    \new ChordNames {
      \time 4/4
      \chordmode {
        c2 a2:m d2:m g2 c2 a2:m d2:m g2 c2 a2:m d2:m g2 c2 a2:m d2:m g2 d2:m g2:7 c2 a2:m d2:m g2 c2 c2:maj7 f2:m bes2:maj7 d2:7 d2:m g2 c2 a2:m d2:m g2 c2 a2:m d2:m g2
      }
    }
    \new Staff {
      \time 4/4
      \new Voice = "chords" {
        < c' e' g' >2 < a' c'' e'' >2 < d' f' a' >2 < g' b' d'' >2 < c' e' g' >2 < a' c'' e'' >2 < d' f' a' >2 < g' b' d'' >2 < c' e' g' >2 < a' c'' e'' >2 < d' f' a' >2 < g' b' d'' >2 < c' e' g' >2 < a' c'' e'' >2 < d' f' a' >2 < g' b' d'' >2 < d' f' a' >2 < g' b' d'' f'' >2 < c' e' g' >2 < a' c'' e'' >2 < d' f' a' >2 < g' b' d'' >2 < c' e' g' >2 < c' e' g' b' >2 < f' aes' c'' >2 < bes' d'' f'' a'' >2 < d' fis' a' c'' >2 < d' f' a' >2 < g' b' d'' >2 < c' e' g' >2 < a' c'' e'' >2 < d' f' a' >2 < g' b' d'' >2 < c' e' g' >2 < a' c'' e'' >2 < d' f' a' >2 < g' b' d'' >2
      }
    }
    \new Lyrics \lyricsto "chords" {
      "I" "vi" "ii" "V" "I" "vi" "ii" "V" "I" "vi" "ii" "V" "I" "vi" "ii" "V" "ii" "V7" "I" "vi" "ii" "V" "I" "I7" "iv" "bVII7bIII" "II7" "ii" "V" "I" "vi" "ii" "V" "I" "vi" "ii" "V"
    }
  >>
}
