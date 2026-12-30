\version "2.22.1"

\header {
  title = "Parson's Farewell"
  subtitle = "Folk song"
  composer = "Anonymous"

  tagline = ##f
}

quarter_note_tempo = 160

\paper {
  indent = 2\cm
}

global = {
  \key f \major
  \tempo 4 = #quarter_note_tempo

  \skip 1*4 \break
  \skip 1*4 \break
  \skip 1*4 \break
  \skip 1*5 \break
}

recorder = {
  \clef "treble"
  \relative c'' {
    f4 d4 d4 e8 f8 |
    g4 c,4 c4. c8 |
    d8 e8 f4 e4 d4 |
    cis4 a4 a2 |

    f'4 d4 d4 e8 f8 |
    g4 c,4 c4. c8 |
    d8 e8 f4 e4 d4 |
    cis4 a4 a4 a'4 |

    \repeat volta 2 {
      f2 f4 a4 |
      f2 f4 a4 |
      f8 g8 a4 f8 g8 a4 |
      g4 e4 e2 |

      e8 f8 g4 e8 f8 g4 |
      f4 d4 d8 e8 f8 g8 |
      a4 g8 f8 e8 d8 e4 |

      \alternative {
        \volta 1 { d2 d4 a'4 | }
        \volta 2 { d,2 d2 | }
      }
    }
  }
}

\score {
  \new Staff \with {
    \consists "Ambitus_engraver"
    instrumentName = "Recorder"
  } {
    << \global \recorder >>
  }
}

\score {
  \unfoldRepeats
  \new Staff \with {
    midiInstrument = "recorder"
  } {
    << \global \recorder >>
  }
  \midi {
    \tempo 4 = #quarter_note_tempo
  }
}
