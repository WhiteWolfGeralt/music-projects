\version "2.22.1"

\header {
  title = "Ai vis lo lop"
  subtitle = "Folk song"

  tagline = ##f
}

quarter_note_tempo = 170

\paper {
  indent = 2\cm
}

global = {
  \key f \major
  \tempo 4 = #quarter_note_tempo

  \skip 1*4 \break
  \skip 1*4 \break
  \skip 1*4 \break
}

recorder = {
  \clef "treble^8"
  \relative c'' {
    \repeat volta 2 {
      d'4 c8 d8 bes4 bes4 |
      c4 c4 bes8 a8 g4 |
      d'4 c8 d8 bes4 bes4 |
      c8 bes8 a4 g2 |
      
      g4 a4 bes4. a8 |
      bes4 c4 a4 f4 |
      bes4 a8 bes8 g4 g4 |
      a4 a4 f2 |
      
      g4 a4 bes4. a8 |
      bes4 c4 a4 f4 |
      bes4 a8 bes8 g4 g4 |
      a8 g8 f4 g2 |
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
