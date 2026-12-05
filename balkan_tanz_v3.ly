\version "2.24.0"

\header {
  title = "Balkan-Tanz"
  composer = "Alexander Jekic"
  subtitle = "Arrangiert von Reinhard Weismann"
}

\language "deutsch"

akkordeon = \relative c' {
  c4 c c8 d es f | es4 d d2 | d4 d d8 es f g | f4 es es2 | \break
  e4 e e8 f g e | g4 f f2  | es4 c8 d es4 d8 c | d2. r4 | \break
  g4 g g d8 es | f4 f f c8 d | es4 es es  d8 c | d2 \< g \! \f | \break
  g4 g g d8 es | f4 f f c8 d | es4 d8 c d4 es8 d| c2 c4 r4 | \break    
}

akkordeonBass = {
  \clef bass
  \time 4/4
  <c c'>4_\markup \center-column { "cm" "C" }  <c c'>4_\markup \center-column { "cm" "C" } r2 | 
  <f, f>4_\markup \center-column { "fm" "F" } <f, f>_\markup \center-column { "fm" "F" } r2 | 
  <g, g>4_\markup \center-column { "g" "G" } <g, g>_\markup \center-column { "g" "G" } r2 |
  <c c'>4_\markup \center-column { "cm" "C" }  <c c'>_\markup \center-column { "cm" "C" } r2  | \break
  <c c'>4_\markup \center-column { "c" "C" }  <c c'>_\markup \center-column { "c" "C" } r2 |
  <f, f>4_\markup \center-column { "fm" "F" } <f, f>_\markup \center-column { "fm" "F" } r2 |
  <c c'>4_\markup \center-column { "cm" "C" } r4 <f, f>_\markup \center-column { "fm" "F" } r4 |
  <g, g>4_\markup \center-column { "g" "G" } <g, g>4_\markup \center-column { "g" "G" } <g, g>4_\markup \center-column { "g" "G" } r4 | \break
  \repeat unfold 4 { c8_\markup \center-column { "C" } c'8_\markup \center-column { "cm" } } | 
  \repeat unfold 4 { f,8_\markup \center-column { "F" } f8_\markup \center-column { "fm" } } | 
  \repeat unfold 4 { c8_\markup \center-column { "C" } c'8_\markup \center-column { "cm" } } | 
  \repeat unfold 4 { g,8_\markup \center-column { "G" } g8_\markup \center-column { "g" } } | \break
  \repeat unfold 4 { c8_\markup \center-column { "C" } c'8_\markup \center-column { "cm" } } | 
  \repeat unfold 4 { f,8_\markup \center-column { "F" } f8_\markup \center-column { "fm" } } | 
  \repeat unfold 4 { c8_\markup \center-column { "C" } c'8_\markup \center-column { "cm" } } | 
  \repeat unfold 2 { c8_\markup \center-column { "C" } c'8_\markup \center-column { "cm" } }  
  <c c'>4_\markup \center-column { "cm" "C" }  r4 | \break
}

kontrabass = {
  c8 r8 es8 r8 g,4 c8 d8 | f4 c4 f4 g4  |g,8 r8 d8 r8 g,4 c8 d8 | c4 g4 c4 es4  | \break
  c8 r8 c8 r8 g,4 c8 d8 | f4 c4 f4 g4  |c8 r8 e8 r8 f,4 c8 g,8 | g,4 d4 g4 r4  | \break
  c8 c c c c c es es | f f f f f f as as  |c8 c c c c c es es | g g g g d d d d  | \break
  c8 c c c c c es es | f f f f f f as as  |c8 c c c es es es es | g,4 d c4 r4  | \break
}

clarinet = \relative c' {
  d4 d d8 e f g | f4 e e2 | e4 e e8 f g a | g4 f f2 | \break
  fis4 fis fis8 g a fis | a4 g g2  | f4 d8 e f4 e8 d | e2. r4 | \break
  a8-. a-. a-. a-. a-. a-. e8 f | g8-. g-. g-. g-. g-. g-. d8 e | f8-. f-. f-. f-. f-. f-. e8 d | e2\<( a ) \! \f | \break
  a8-. a-. a-. a-. a-. a-. e8 f | g8-. g-. g-. g-. g-. g-. d8 e | f4 e8 d e4 f8 e | d2 d'4 r4 | \break    
}

sax = \relative c' {
	f'8 r f r f r e8( d8) | a'4( g) r8 g8( a4) | g8 r g r g r f8( e) | e4( d) \acciaccatura e8 d2 | \break
	c'8 r c r c r d( a) | a4( d,) d2 | f8 r e8( d e) r f8( g) | a2. r4 | \break
	r8 c8 r c r c b( a) | r b r b r b a8( g) | r a r a r a g8( f) | e2\<( a2)\!\f \break
	r8 f r f r f f( c) | r d r d r d d( b)	| r8 c g( f) r g f( c) | d2 r2 | \break
}

global = {
  \clef treble
  \time 4/4
  \tempo 4 = 110
}

metronomMidi = {
  \time 4/4
  \tempo 4 = 110
  \repeat unfold 17 {
    \drummode {
      hiwoodblock4 hiwoodblock4 hiwoodblock4 hiwoodblock4
    }
  }
}

\score {
  <<
    
    \new PianoStaff \with {
      instrumentName = "Akkordeon"
      shortInstrumentName = "Akkordeon"
    } <<
      \new Staff {
	    \global
		\akkordeon 
		\bar ":|."
	  }
      \new Staff { 
		\akkordeonBass 
	  }
    >>
	
    \new Staff \with {
      instrumentName = "Kontrabass"
	  shortInstrumentName = "Kontrabass"
    } { 
		\clef bass
		\kontrabass 
	}
	
	\new Staff \with {
      instrumentName = "Violine"
	  shortInstrumentName = "Violine"
    } { 
		\clef treble
		\transpose c c' \kontrabass 
	}
	
	\new Staff \with {
      instrumentName = #"Clarinette"
      shortInstrumentName = #"Clarinette"
    } {
	
	\global
	\clarinet
  }
	
	\new Staff \with {
      instrumentName = "Sax"
	  shortInstrumentName = "Sax"
	  % midiInstrument = #"tenor sax" 
      % midiPanPosition = #0.2
    } { 
		\global
		\sax 
	}
  >>
  \layout {
	indent = 2\cm       % Einzug der ersten Zeile
    short-indent = 2\cm % Einzug aller Folgesysteme (muss gleich sein!)
  }
  
  %\midi {
  %  \context {
  %    \Score
  %    % Hier wird das Tempo für das gesamte Stück (alle Stimmen) gesetzt
  %    % tempoWholesPerMinute = #(ly:make-moment 60 4)
  %  }
  %}
}

\score {
  <<
    \new DrumStaff {
      \metronomMidi
    }

    \new Staff \with {
	  midiInstrument = #"accordion" 
	  midiMaximumVolume = #0.7
	  midiPanPosition = #-0.2
	} {
	  R1
      \akkordeon
    }

    \new Staff \with {
	  midiInstrument = #"accordion" 
	  midiMaximumVolume = #0.7
	  midiPanPosition = #-0.2
	} {
	  R1
      \akkordeonBass
    }

    \new Staff \with {
	  % midiInstrument = #"contrabass" 
	  midiInstrument = #"acoustic bass"
	  midiMinimumVolume = #0.8
	  midiMaximumVolume = #1.0
	  midiPanPosition = #0.0
    } {
	  R1
      \transpose c c, \kontrabass
    }
	
	\new Staff \with {
	  midiInstrument = #"violin"
	  midiMinimumVolume = #0.8
	  midiMaximumVolume = #1.0
	  midiPanPosition = #0.0
    } {
	  R1
      \transpose c c'' \kontrabass
    }
	
	\new Staff \with {
      midiInstrument = #"clarinet" 
	  midiMinimumVolume = #0.8
	  midiMaximumVolume = #0.7
      midiPanPosition = #0.3
    } {
	
	\transposition b
	R1
	\clarinet
	}
	
	\new Staff \with {
	  midiInstrument = #"tenor sax" 
	  midiMaximumVolume = #0.6
      midiPanPosition = #0.2
    } { 
		R1
		\transposition b
		\sax 
	}
  >>
  \midi { }
}