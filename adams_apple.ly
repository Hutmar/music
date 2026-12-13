\version "2.24.0"

\language "deutsch"

\header {
  title = \markup { \bold "Adam's Apple" }
  composer = "Wayne Shorter"
}

\paper {
  markup-system-spacing.basic-distance = #18  
}

\layout {
  \context {
    \ChordNames
    \germanChords 
	\override ChordName.font-size = #-2
  }
}

intro = {
   r1^\markup { \italic Intro } | \compressMMRests { R1*7} | 
}

tenor = \relative c'' {
  \repeat volta 2 {
    \repeat volta 2 {
	b1 ~ | b1~ | b8 as b as c as b4 | \break
	r8 as b as c as b as | c1~|c4. des,8 c'4 g | \compressMMRests { R1*2}  | \break
	}
	c1~|c8 b c b es b c4-.|r8 b c b es b f' c | g'4-^ as8 g f es des4~ | \break
	des1~ | des2. c4~| 	c1~ | c2 r2 |\break
	}	
}

solo = \relative c''' {
	b8^\markup { \italic Solo } b as b r2 | as8 as g as r g16 f es4-.| f8 f es f r2 | des8 des c des r c16 b as4-.| b8 b d b r2 | \break
	r8 b c d r b as b~ | b4 d8 b as b r4 | d8 b as b d f as b~ |b2 ges8 c, es f | r2 es8 f ges as | \break
	b des c as b4 ges8 f| r es as g ges f es f |d4 f8 b, r4 r8 b | as8 b c d f4. d8 | g8 d as'4 r2 | \break
	r2 r4 r8 c8~| c2 c4. c8~ | c8 b es c r d as4 | r1 | f'4 es8 des b as f des |\break
	e4 es8 des r des4 des8~ | des4. b8 \tuplet 3/2 { des8 es des } b4 | \compressMMRests { R1*2} 
	g'4 b4-. b4. b8~| b2 g4 b-.| \break
	r2 g8 b4-. b8~| b2 des8 b c4| r2 g8 b4-. b8~ | 	b4. g8 \tuplet 3/2 { b8 c r } c4 | r2 g8 b4-. b8~ | \break
	b2 b8 as16 f des4| r4 r8 c as b c es | 	ges as b c es b c as | b4 ges8 es r2 | ges8 f16 es des8 c b as ges es |\break
	f2 b4. g8~| g2 r2 |	\compressMMRests { R1*2} | c'4-. es c r8 c8~| c8 c es es c c b4| \break
	r2 d8 f4.~|f2 c8 as16 f des8 c~| c1~|c2~c4. b8| c4 r r2 | r1 | \bar "||"
	
}

akkords = \chordmode {
  s1*8
  \repeat volta 2 {
    \repeat volta 2 {
      b1:7 | s1 *3| b1:7 | s1*3 
    }
    b1:m7 | es1:7 | c1:m7 | f:7 |
    b1:7 | s1 | s1 | s1 |
  }
}

metronomMidi = {
  \time 4/4
  \repeat unfold 64 {
    \drummode {
      hiwoodblock4 hiwoodblock4 hiwoodblock4 hiwoodblock4
    }
  }
}

global = {
  \time 4/4
  \key b \major
  \tempo 4 = 165
  \override Score.VoltaBracket.color = #(x11-color 'Red)
  \override Score.VoltaBracket.thickness = #3.0
  \override Score.VoltaBracket.padding = #4.0
  \override MultiMeasureRest.expand-limit = #1
}

\score {
  <<
  \new ChordNames {
		\akkords 
	}
	
    \new Staff {
	\global
	\intro
	\tenor
	\solo
	}
  >>
    \layout {
		indent = 0.1\cm
		short-indent = 0.1\cm
	}
}

\score {
<<  

  \new DrumStaff {
      \metronomMidi
  }
  
  \new Staff \with {
	  midiInstrument = "tenor sax" 
    } {
	
	\transposition b
	\global
	R1
	\tenor
	\solo
	}
 >>
\midi { }
}