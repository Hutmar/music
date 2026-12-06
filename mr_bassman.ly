\version "2.24.0"

\header {
  title = "Mr. Bass Man"
  composer = "Johnny Cymbal"
}

\language "deutsch"

global = {
  \clef treble
  \time 4/4
  \tempo 4 = 116
  \key c \major
  \override Score.VoltaBracket.color = #(x11-color 'Red)
  \override Score.VoltaBracket.thickness = #3.0
  \override Score.VoltaBracket.padding = #4.0
}

\layout {
  \context {
    \ChordNames
    \germanChords 
	\override ChordName.font-size = #-2
  }
}

akkordeon = \relative c''' {
  r1 | r1 | g8-> r r4 g8-> r r4 | g8-> r g-> r g-> r g-> r | e2. \mp ~e8 e-.| \break
  e2. ~e8 e-.| e2. ~e8 e-.| e2. ~e8 e-.|  a2. ~a8 a-.| \break
  a2. ~a8 a-.| d8 r r4 r2 | r1 | e,2. ~e8 e-. | \break
  e2. ~e8 e-. |e2. ~e8 e-. |e2. ~e8 e-. |a2. ~a8 a-. | \break
  
}

akkordeonBass = {
  \clef bass
  r1 | r1 | r1 | r1 | \repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } | \break
  \repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } |
  \repeat unfold 2 { \repeat unfold 4 { r8 <c e a>8_\markup \center-column {"am"}  } | } 
  \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | \break
  \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | 
  <d g h>8_\markup \center-column {"g"} r8 r4 r2 | r1 |  
  \repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } | \break
  \repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } |
  \repeat unfold 2 { \repeat unfold 4 { r8 <c e a>8_\markup \center-column {"am"}  } | } 
  \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | \break
}
  

bass = \relative c {
  \clef bass
   r1 | r2 r8 g a h | g8 \f g16 g16 g8 d16 g ~ g g  g8 g8 d16 d16 | g8 g16 g g8 d16 g r8 g a h |  c4 g c8 g a h | \break
   c4 g c8 g c h | a a e8. a16 ~ a a e8 e e | a a e e16 a8 a16 e8 a g | f8 f c'8. f,16~ f f f8 c' r |  \break
   f,8 f c'8. f,16~ f f f8 f fis | g r8 r4 r2 | 
   g'8_\markup {"Bee"} g16_\markup {"bi"} g_\markup {"bi"} g_\markup {"bi"} g8_\markup {"bee"} g16_\markup {"bi"} 
   g8_\markup {"bee"} g_\markup {"bom"} e_\markup {"bom"} f_\markup {"bom"} | c4 g c8 g a h | \break
   c4 g c8 g a h | a8 a e8. a16 a a e8 e e | a a e e16 a8 a16 e8 a g | f8 f c'8. f,16~ f f f8 c' r | \break
}

clarinet =  \relative c'' {
  \key d \major
  r1 | r1 | g8-> r r4 g8-> r r4 | g8-> r8 g8-> r8 g8-> r8 g8-> r8 | a2. \mp ~ a8 a-. | \break
  a2. ~ a8 a-. |d,2. ~ d8 d-. | d2. ~ d8 d-. |  d2. ~ d8 d-. | \break
  d2. ~ d8 d-. | a'8 r r4 r2 | r1 | a2. ~ a8 a-. | \break
  a2. ~ a8 a-. | d,2. ~ d8 d-. | d2. ~ d8 d-. | d2. ~ d8 d-. | \break
  
}

sax = \relative c'' {
  r1 | r1 | r1 | r1 | r4 d8 \ff e d8. c16~c4 | \break
  r8 e d c e d c h | r c h c h8. a16 ~ a4 | r8 c h a c c h a | r8 a g a g8. f16~ f4 | \break
  r8 f f a a4 c | h8 g16 g g4 g8. g16 g8 r8 | r1 | r4 d'8 e d8. c16 ~ c4 | \break
  r4 d8 c e d c h | r8 c h c h8. a16 a4 | r8 c h a c c h a | r8 a g a g8. g16~ g4 | \break
}

metronomMidi = {
  \time 4/4
  \tempo 4 = 116
  \repeat unfold 17 {
    \drummode {
      hiwoodblock4 hiwoodblock4 hiwoodblock4 hiwoodblock4
    }
  }
}

\score {
  <<
    \new PianoStaff \with {
      instrumentName = "Akk."
      shortInstrumentName = "Akk."
    } <<
      \new Staff {
	    \global
		\akkordeon
	  }
      \new Staff { 
		\akkordeonBass 
	  }
    >>
	
    \new Staff \with {
      instrumentName = "Bass"
	  shortInstrumentName = "Bass"
    } {
		\bass
	}
	
	\new Staff \with {
      instrumentName = #"Clar."
      shortInstrumentName = #"Clar."
    } {
	
	\clarinet
	}
	
	\new Staff \with {
      instrumentName = "Sax"
	  shortInstrumentName = "Sax"
    } {
		\key d \major
		\transpose c d { 
		\sax 
		}
	}
  >>
  \layout {
	indent = 2\cm       % Einzug der ersten Zeile
    short-indent = 2\cm % Einzug aller Folgesysteme (muss gleich sein!)
  }
}


\bookpart {
  \header {
    piece = "Bass"
  }
  \score {
    \new Staff { \bass }
    \layout {
		indent = 0.5\cm
		short-indent = 0.5\cm
	}
  }
}

\bookpart {
  \header {
    piece = "Clarinet"
  }
  \score {
    \new Staff { \clarinet }
    \layout {
		indent = 0.5\cm
		short-indent = 0.5\cm
	}
  }
}

\bookpart {
  \header {
    piece = "Sax"
  }
  \score {
    \new Staff { \key d \major
		\transpose c d { 
		\sax 
		}
	}
    \layout {
		indent = 0.5\cm
		short-indent = 0.5\cm
	}
  }
}

\bookpart {
  \header {
    piece = "Akkordeon"
  }
  \score {
     \new PianoStaff <<
      \new Staff {
	    \global
		\akkordeon
	  }
      \new Staff { 
		\akkordeonBass 
	  }
    >>
    \layout {
		indent = 0.5\cm
		short-indent = 0.5\cm
	}
  }
}

\score {
 \unfoldRepeats
  <<
    \new DrumStaff {
      \metronomMidi
    }

    \new Staff \with {
	  midiInstrument = #"accordion" 
	  midiMinimumVolume = #0.8
	  midiMaximumVolume = #0.9
	  midiPanPosition = #-0.2
	} {
      \akkordeon
    }
	
	\new Staff \with {
	  midiInstrument = #"accordion" 
	  midiMinimumVolume = #0.8
	  midiMaximumVolume = #0.9
	  midiPanPosition = #-0.2
	} {
	  \akkordeonBass
    }

    \new Staff \with {
	  instrumentName = "Acoustic Bass"
	  midiInstrument = #"acoustic bass"
	  midiPanPosition = #0.2
    } {
      \bass
    }
	
	\new Staff \with {
      midiInstrument = #"clarinet" 
	  midiMinimumVolume = #0.8
	  midiMaximumVolume = #0.7
      midiPanPosition = #0.3
    } {
	
	\transposition b
	\clarinet
	}
	
	\new Staff \with {
	  midiInstrument = #"tenor sax" 
	  midiMaximumVolume = #0.8
      midiPanPosition = #0.2
    } {
		\sax 
	}
  >>
  \midi { }
}