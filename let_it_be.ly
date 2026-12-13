\version "2.24.0"

\header {
  title = "Let It Be"
  composer = "The Beatles"
}

\language "deutsch"

global = {
  \clef treble
  \time 4/4
  \tempo 4 = 70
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

akkordeon = \relative c'' {
  \partial 8 g16 g16 |
  \repeat volta 3 {
   g8 g a e g g c d | e e e d d c c4 | e8 e f e e d4 e16 d | d8 c4. r4 r8 g | \break
   g g a e g g c d | e e e d d c c4 | e8 e f e e d4 e16 d | d8 c4. r4 e8 d | \break
   c4 e8 g a g g g | e16 d c8 a g e'2 | e8 e f e e d4 e16 d | 
  \alternative {
  { d8 c4.( c4) r8 g8 |  } 
  { d8 c4.( c2) |  \break }
  }}
}

bass = \relative c' {
  \clef bass
  \partial 8 r8 |
  \repeat volta 3 {
   c8 c4 c8 g8 g4 g8 | a4. g8 f8 f4 f8 | c4. f8 g8 g4 g8 | f2 c'2 |  \break
   c8 c4 c8 g8 g4 g8 | a4. g8 f8 f4 f8 | c4. f8 g8 g4 g8 | f2 c'2 |  \break
   c8 c4 c8 g8 g4 g8 | a4. g8 f8 f4 f8 | c4. f8 g8 g4 g8 | 
  \alternative {
  { f2 c'2 |  } 
  { f,2 c'2 | \break }
  }}
}

akkords = \chordmode {
	\partial 8 r8 |
  \repeat volta 3 {
  c2 g | a:m f | c g | f c | \break
  c g  | a:m f | c g | f c4 g4 | \break
  a2:m g | f c | c g |
  \alternative {
  { f2 c2 }
  { f2 c2 }
  }
  }
}

clarinet = {
  \key d \major
  \partial 8 r8 |
  \repeat volta 3 {
  d'2 a'2 | h'2 g'2 | d'2 a'4. fis'16 e' | g'2 r2 | \break
  d'2 a'2 | h'2 g'2 | d'2 a'4. fis'16 e' | g'2 r2 | \break
  h'2 a'2 | g'2 d'2 | r2 a'4.  fis'16 e' | 
  \alternative {
  { g'2 d'2 }
  { g'2 d'2 }
  }
  }
}

sax = {
  \key d \major
  \partial 8 r8 |
  \repeat volta 3 {
  fis'2 cis'2 | d'2 h'2 | fis'2 cis'4. fis'16 e' | h'2 r2 | \break
  fis'2 cis'2 | d'2 h'2 | fis'2 cis'4. fis'16 e' | h'2 r2 | \break
  fis'2 cis'2 | d'2 h'2 | fis'2 cis'4. fis'16 e' | 
  \alternative {
  { h'2 fis'2 }
  { h'2 fis'2 }
  }
  }  
}

metronomMidi = {
  \time 4/4
  \tempo 4 = 70
  \repeat unfold 17 {
    \drummode {
      hiwoodblock4 hiwoodblock4 hiwoodblock4 hiwoodblock4
    }
  }
}

\score {
  <<
    \new Staff  \with {
      instrumentName = "Akk."
	 shortInstrumentName = "Akk." 
	} {
	    \global
		\akkordeon 
	}
	
	\new ChordNames { 
		\akkords 
	}
	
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
		\sax 
	}
	
	\new Staff \with {
      instrumentName = "Bb"
	  shortInstrumentName = "Bb"
    } {
		\transpose c d { 
			\akkordeon
		}
	}
  >>
  \layout {
	indent = 2\cm       % Einzug der ersten Zeile
    short-indent = 2\cm % Einzug aller Folgesysteme (muss gleich sein!)
  }
}

\score {
 \unfoldRepeats
  <<
    \new DrumStaff {
	  \tempo 4 = 70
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
	
	\new Staff \chordmode {
	\set Staff.midiInstrument = #"accordion"
	  \akkords
    }

    \new Staff \with {
	  midiInstrument = #"acoustic bass"
	  midiMinimumVolume = #0.8
	  midiMaximumVolume = #1.0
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
		\transposition b
		\sax 
	}
  >>
  \midi { }
}