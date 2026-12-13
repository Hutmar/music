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
  r1 | r1 | g8-^ r r4 g8-^ r r4 | g8-^ r g-^ r g-^ r g-^ r | e2. \mp ~e8 e-.| \break
  e2. ~e8 e-.| e2. ~e8 e-.| e2. ~e8 e-.|  a2. ~a8 a-.| \break
  a2. ~a8 a-.| d8 r8_\markup {"bi bi"} r4_\markup {"bee"} r8_\markup {"bop"} r8_\markup {"b"} r8_\markup {"bop"} r8 | r1 | e,2. ~e8 e-. | \break
  e2. ~e8 e-. |e2. ~e8 e-. |e2. ~e8 e-. |a2. ~a8 a-. | \break
  a2. ~a8 a-.| d8 r8_\markup {"bi bi"} r4_\markup {"bee"} r8_\markup {"bop"} r8_\markup {"b"} r8_\markup {"bop"} r8  | r1 | r8 c r c r g r g | \break
  e8-. e-- r8 e-. e2-- | a2 a2 | h4-._\markup {"hi"} h-._\markup {"yi-y"} h--_\markup {"yi yi"} r_\markup {"yi yi"} |  e,2. ~e8 e-.| \break 
  e2. ~e8 e-.|e2. ~e8 e-.|e2. ~e8 e-.|a2. ~a8 a-.|\break
  a2. ~a8 a-.|  d8 r8_\markup {"bi bi"} r4_\markup {"bee"} r8_\markup {"bop"} r8_\markup {"b"} r8_\markup {"bop"} r8 | r1 | e,8.-.\mp e16-^ ~ e4 e8.-. e16-^ ~ e4 | \break
  \repeat unfold 3 { e8.-.\mp e16-> ~ e4 e8.-. e16-> ~ e4 |} a8.-. a16-^ ~ a4 a8.-. a16-^ ~ a4 |\break
  r8 \< c, c f f a a c  \! |  d8 r8_\markup {"bi bi"} r4_\markup {"bee"} r8_\markup {"bop"} r8_\markup {"b"} r8_\markup {"bop"} r8 | g,8-^ r g-^ r g-^ r g-^ r |  e2. \mp ~e8 e-. |\break
  e2. ~e8 e-.| e2. ~e8 e-.| e2. ~e8 e-.|  a2. ~a8 a-.|a2. ~a8 a-.| \break
  g8-^ r r4 g8-^ r r4 | g8-^ r g-^ r g-^ r g-^ r |a-. a-- r a-. g2--|e8-. e-- r e-. e2--|\break
  c'2 a2 | h4-._\markup {"hi"} h-._\markup {"yi-y"} h--_\markup {"yi yi"} r_\markup {"yi yi"}|  e,2. \mp ~e8 e-.|  e2. ~e8 e-.| \break
  e2. ~e8 e-.| e2. ~e8 e-.|  a2. ~a8 a-.| a2. ~a8 a-.| \break
   d8 r8_\markup {"bi bi"} r4_\markup {"bee"} r8_\markup {"bop"} r8_\markup {"b"} r8_\markup {"bop"} r8 | r1 | e,2. ~e8 e-. | e2. ~e8 e-. | \break
  e2. ~e8 e-. | e2. ~e8 e-.| a8.-. a16-^ ~ a4 a8.-. a16-^ ~ a4 | r8 \< c, c f f a a c  \! | \break
   d8 r8_\markup {"bi bi"} r4_\markup {"bee"} r8_\markup {"bop"} r8_\markup {"b"} r8_\markup {"bop"} r8 | g,8-^ r g-^ r g-^ r g-^ r | e2. ~e8 e-. | e2. ~e8 e-. | r1 | \break
  r1 | g8-^ r r4 g8-^ r r4 | g8-^ r g-^ r g-^ r g-^ r  | c2.~c8 c8-.| r1 | \break
  r1 | r1 | r1 | r1| h8 g16 g g4 g8. g16 g8 r8 | \break
  g16 g8 g16 g g8 g16 g8 r8 r4| c,4 c e8 d16 c~c4| c8 a16 c r8 c8 a16 g16~g8~g4| a4 a c a | h d8. d16 g8 g e d|\break
  e,8. \mp e16-^ ~ e4 e8. e16-^ ~ e4 | \repeat unfold 3 { e8. e16-^ ~ e4 e8. e16-^ ~ e4 |  } \break
  a8. a16-^ ~ a4 a8. a16-^ ~ a4 | r8 \< c, c f f a a c  \! | f8-^ r8 r4 r2 | \break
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
  \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | 
  <d g h>8_\markup \center-column {"g"} r8 r4 r2 | r1 |  
  \repeat unfold 2 { r8 <f a c>8_\markup \center-column {"f"}  } 
  \repeat unfold 2 { r8 <c e g>8_\markup \center-column {"c"}  } | \break
  \repeat unfold 2 { r8 <c e a>8_\markup \center-column {"am"}  } 
  \repeat unfold 2 { r8 <c e g>8_\markup \center-column {"c"}  } | 
  \repeat unfold 2 { r8 <f a c>8_\markup \center-column {"f"}  } 
  \repeat unfold 2 { r8 <d fis a c>8_\markup \center-column {"d7"}  } |
  <d g h>4_\markup \center-column {"g"} <g h>4 <d f g h>4_\markup \center-column {"g7"} r4 | 
   \repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } | \break
  \repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } |
  \repeat unfold 2 { \repeat unfold 4 { r8 <c e a>8_\markup \center-column {"am"}  } | } 
  \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | \break
  \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | 
  <d g h>8_\markup \center-column {"g"} r8 r4 r2 | r1 |  
  \repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } | \break
   \repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } |
  \repeat unfold 2 { \repeat unfold 4 { r8 <c e a>8_\markup \center-column {"am"}  } | } 
  \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | \break
  \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | 
  <d g h>8_\markup \center-column {"g"} r8 r4 r2 | r1 |  
  \repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } | \break
  \repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } |
  \repeat unfold 2 { \repeat unfold 4 { r8 <c e a>8_\markup \center-column {"am"}  } | } 
  \repeat unfold 2 { \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | } \break
  r1 | r1 | \repeat unfold 2 { r8 <f a c>8_\markup \center-column {"f"}  } 
  \repeat unfold 2 { r8 <c e g>8_\markup \center-column {"c"}  } 
  \repeat unfold 2 { r8 <c e a>8_\markup \center-column {"am"}  } 
  \repeat unfold 2 { r8 <c e g>8_\markup \center-column {"c"}  } | \break
  \repeat unfold 2 { r8 <f a c>8_\markup \center-column {"f"}  } 
  r8 <d fis a c>16_\markup \center-column {"d7"} <c e g>16_\markup \center-column {"c"} r8 
  <c e g>8_\markup \center-column {"c"} |
  <d g h>4_\markup \center-column {"g"} <g h>4 <d f g h>4_\markup \center-column {"g7"} r4 | 
  \repeat unfold 2 {\repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } |} \break
  \repeat unfold 2 { \repeat unfold 4 { r8 <c e a>8_\markup \center-column {"am"}  } | } 
  \repeat unfold 2 { \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | } \break
  <d g h>8_\markup \center-column {"g"} r8 r4 r2 | r1 | 
  \repeat unfold 2 {\repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } |} \break
  \repeat unfold 2 { \repeat unfold 4 { r8 <c e a>8_\markup \center-column {"am"}  } | } 
  \repeat unfold 2 { \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | } \break
  <d g h>8_\markup \center-column {"g"} r8 r4 r2 | r1 | 
  \repeat unfold 2 { \repeat unfold 4 { r8 <c e a>8_\markup \center-column {"am"}  } | } 
  \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | \break
  % 72  
  \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"}  } | r1 |r1 | 
  \repeat unfold 2 {\repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } |} \break
  \repeat unfold 2 { \repeat unfold 4 { r8 <c e a>8_\markup \center-column {"am"}  } | } 
  \repeat unfold 2 { \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"} } } | 
  <d g h>8_\markup \center-column {"g"} r8 r4 r2 | \break
  r1 |  \repeat unfold 2 { r8 <f a c>8_\markup \center-column {"f"}  } 
  \repeat unfold 2 { r8 <c e g>8_\markup \center-column {"c"}  } |
  \repeat unfold 2 { r8 <c e a>8_\markup \center-column {"am"}  } 
  \repeat unfold 2 { r8 <c e g>8_\markup \center-column {"c"}  } |
   \repeat unfold 2 { r8 <f a c>8_\markup \center-column {"f"}  } 
  \repeat unfold 2 { r8 <d fis a c>8_\markup \center-column {"d7"}  } |
  <d g h>4_\markup \center-column {"g"} <g h>4 <d f g h>4_\markup \center-column {"g7"} r4 | \break  
  \repeat unfold 2 {\repeat unfold 4 { r8 <c e g>8_\markup \center-column {"c"}  } |} 
  \repeat unfold 2 { \repeat unfold 4 { r8 <c e a>8_\markup \center-column {"am"}  } | }
  \repeat unfold 2 { \repeat unfold 4 { r8 <f a c>8_\markup \center-column {"f"} } }
  <c e g>8_\markup \center-column {"c"} r8 r4 r2 | \break
}
  

bass = \relative c {
  \clef bass
   r1 | r2 r8 g a h | g8 \f g16 g16 g8 d16 g ~ g g  g8 g8 d16 d16 | g8 g16 g g8 d16 g r8 g a h |  c4 g c8 g a h | \break
   c4 g c8 g c h | a a e8. a16 ~ a a e8 e e | a a e e16 a8 a16 e8 a g | f8 f c'8. f,16~ f f f8 c' r |  \break
   f,8 f c'8. f,16~ f f f8 f fis | g r8 r4 r2 | 
   g'8_\markup {"Bee"} g16_\markup {"bi"} g_\markup {"bi"} g_\markup {"bi"} g8_\markup {"bee"} g16_\markup {"bi"} 
   g8_\markup {"bee"} g_\markup {"bom"} e_\markup {"bom"} f_\markup {"bom"} | c4 g c8 g a h | \break
   c4 g c8 g a h | a8 a e8. a16 a a e8 e e | a a e e16 a8 a16 e8 a g | f8 f c'8. f,16~ f f f8 c' r | \break
   f,8 f c'8. f,16~ f f f8 f fis | g r8 r4 r2 | 
   g'8_\markup {"Bee"} g16_\markup {"bi"} g_\markup {"bi"} g_\markup {"bi"} g8_\markup {"bee"} g16_\markup {"bi"} 
   g8_\markup {"bee"} g,_\markup {"bom"} a_\markup {"bom"} h_\markup {"bom"} | f'4 c a'8 g e c | \break
   a4 c a8 g g4 | f' f d d | g g\glissando g,8 g a h | c4 g c8 g a h | \break
   c4 g c8 g c h| a a e8. a16 ~ a a e8 e e | a a e e16 a8 a16 e8 a g | f8 f c'8. f,16~ f f f8 c' r |  \break
   f,8 f c'8. f,16~ f f f8 f fis | g r8 r4 r2 | 
   g'8_\markup {"Bee"} g16_\markup {"bi"} g_\markup {"bi"} g_\markup {"bi"} g8_\markup {"bee"} g16_\markup {"bi"} 
   g8_\markup {"bee"} g,_\markup {"bom"} a_\markup {"bom"} h_\markup {"bom"} | c4 g c8 g a h | \break
   c4 g c8 g c h | a8 a e8. a16 a a e8 e e | a a e e16 a8 a16 e8 a g | f8 f c'8. f,16~ f f f8 c' r | \break
   f,8 f c'8. f,16~ f f f8 f fis | g r8 r4 r2 | 
   g'8_\markup {"Bee"} g16_\markup {"bi"} g_\markup {"bi"} g_\markup {"bi"} g8_\markup {"bee"} g16_\markup {"bi"} 
   g8_\markup {"bee"} g,_\markup {"bom"} a_\markup {"bom"} h_\markup {"bom"} | 
   \improvisationOn d4 d d d \improvisationOff | \break
   \improvisationOn d4 d d d \improvisationOff | r1 | r2 r4 r | 
   \repeat unfold 2 { \improvisationOn d4 d d d \improvisationOff | } \break
   f,8_\markup {"Bum"} f16_\markup {"ba"} f_\markup {"ba"} a8_\markup {"Bum"} a16_\markup {"ba"} a_\markup {"ba"} 
   c8_\markup {"Bum"} c16_\markup {"ba"} c_\markup {"ba"} e8_\markup {"Bum"} e16_\markup {"ba"} 16_\markup {"ba"} |
   d8 d16 d8 d16 d8 d r g, ges | f4 c' a'8 g e c| a4 c a8 g g4 | \break  
   f'4 f d d | g2 \glissando g,8 g a h | c4 g c8 g a h | c4 g c8 g c h | \break
   a a e8. a16 ~ a a e8 e e | a a e e16 a8 a16 e8 a g | f8 f c'8. f,16~ f f f8 c' r |
   f,8 f c'8. f,16~ f f f8 f fis |\break
   g r8 r4 r2 |
   g'8_\markup {"Bee"} g16_\markup {"bi"} g_\markup {"bi"} g_\markup {"bi"} g8_\markup {"bee"} g16_\markup {"bi"} 
   g8_\markup {"bee"} g,_\markup {"bom"} a_\markup {"bom"} h_\markup {"bom"} | c4 g c8 g a h |c4 g c8 g c h |\break
   a a e8. a16 ~ a a e8 e e | a a e e16 a8 a16 e8 a g |f8 f c'8. f,16~ f f f8 c' r|f,8 f c'8. f,16~ f f f8 f fis |\break
   g8 r r4 r4. r8 | g'8_\markup {"Bee"} g16_\markup {"bi"} g_\markup {"bi"} g_\markup {"bi"} g8_\markup {"bee"} 
   g16_\markup {"bi"} g8_\markup {"bee"} r8 r4 | r1 | r1| r1| \break
   R1*5| \break R1*5| \break r1|r1|r1|r1|r2 r8 g a h | \break
   c,4 g c8 g a h | c4 g c8 g c g | a8 a e8. a16~ a a e8 e e | a a e e16 a8 a16 e8 a g | \break
   f8 f c'8. f,16~ f f f8 c'8 r| f,8 \< f c'8. f,16~ f f f8 f f \! | c'8-^ r r4 r2 |\break  
}

clarinet =  \relative c'' {
  \key d \major
  r1 | r1 | g8-^ r r4 g8-^ r r4 | g8-^ r8 g8-^ r8 g8-^ r8 g8-^ r8 | a2. \mp ~ a8 a-. | \break
  a2. ~ a8 a-. |d,2. ~ d8 d-. | d2. ~ d8 d-. |  d2. ~ d8 d-. | \break
  d2. ~ d8 d-. | a'8 r r4 r2 | r1 | a2. ~ a8 a-. | \break
  a2. ~ a8 a-. | d,2. ~ d8 d-. | d2. ~ d8 d-. | d2. ~ d8 d-. | \break
  d2. ~ d8 d-. | a'8 r r4 r2 | r1 | r8 h'16 h r8 h8 r fis16 fis r8 fis | \break
  d,8-. d-- r d-. d2--| g'2 gis | e,4-. e-. e-- r | a2.~a8 8-.| \break  
  a2. ~ a8 a-. |d,2. ~ d8 d-. | d2. ~ d8 d-. |  d2. ~ d8 d-. | \break
  d2. ~ d8 d-. | a'8 r r4 r2 | r1 |  a8.-.\mp a16-^ ~ a4 a8.-. a16-^ ~ a4 | \break
  a8.-. a16-^ ~ a4 a8.-. a16-^ ~ a4 | d,8.-. d16-^ ~ d4 d8.-. d16-^ ~ d4| 
  \repeat unfold 2 { d8.-. d16-^ ~ d4 d8.-. d16-^ ~ d4| } \break
  r8 \< h' h d d g g h  \! | a,8 r8 r4 r2 | g8-^ r g-^ r g-^ r g-^ r |  a2. \mp ~a8 a-. | \break 
  a2. ~ a8 a-.| d,2. ~ d8 d-.| d2. ~ d8 d-. | d2. ~ d8 d-. |d2. ~ d8 d-. |\break
  g8-^ r r4 g8-^ r r4 | g8-^ r g-^ r g-^ r g-^ r| d8-.d-- r d-. d2--| d8-.d-- r d-. d2--| \break
  h'2 gis | e4-. e-. e-- r | a2. \mp ~ a8 a-. |a2. ~ a8 a-. | \break
  d,2. ~ d8 d-. | d2. ~ d8 d-. | d2. ~ d8 d-. |d2. ~ d8 d-. |\break
  a'8 r r4 r2 |  r1 | a2. ~ a8 a-. |a2. ~ a8 a-. |\break
  d,2. ~ d8 d-. | d2. ~ d8 d-. |  d8.-. d16-^ ~ d4 d8.-. d16-^ ~ d4|r8 \< h' h d d g g h  \! |\break
  a,8 r r4 r2 | g8-^ r g-^ r g-^ r g-^ r|d2. ~ d8 d-. | d2. ~ d8 d-. 
  |h'8. \f fis16 ~ fis fis fis8 h16 h fis8 fis fis |\break
  h8 h fis fis16 h8 h16 fis8 h a | g8 g16g16 h8 h16 h d8 d16 d fis8 fis16 fis | g,8-^ r g-^ r g-^ r g-^ r| 
  r4 e'8 fis e8. d16~d4| r4 e8 d fis e d cis |\break
  r8 d cis d cis8. h16~ h4 | r8 d cis h d d cis h| r8 h a h a8. g16~g4 |g8 g g h h h d d | 
  cis a16 a a4 a8. a16 a8 r8 |\break
  a'16 a8 a16 a16 a8 a16 a8 r8 r4 | d,4 d fis8 e16 d~ d4| d8 h16 d r8 d h16 a~ a8 a4| h h d h | 
  cis e8. e16 a8 a fis e |\break 
  a,8.-. \mp a16-^ ~ a4 a8.-. a16-^ ~ a4 |a8.-. a16-^ ~ a4 a8.-. a16-^ ~ a4 |
  d,8.-. d16-^ ~ d4 d8.-. d16-^ ~ d4|d8.-. d16-^ ~ d4 d8.-. d16-^ ~ d4|\break
  d8.-. d16-^ ~ d4 d8.-. d16-^ ~ d4|r8 \< h' h d d g g h  \!  | a8-^ r r4 r2 | \break
}

sax = \relative c'' {
  r1 | r1 | r1 | r1 | r4 d8 \ff e d8. c16~c4 | \break
  r8 e d c e d c h | r c h c h8. a16 ~ a4 | r8 c h a c c h a | r8 a g a g8. f16~ f4 | \break
  r8 f f a a4 c | h8 g16 g g4 g8. g16 g8 r8 | r1 | r4 d'8 e d8. c16 ~ c4 | \break
  r4 d8 c e d c h | r8 c h c h8. a16 a4 | r8 c h a c c h a | r8 a g a g8. f16~ f4 | \break
  f8 f f a a a c c | h g16 g g4 g8. g16 g8 r| r1 | \tuplet 3/2 { r8 c c4 c } e8 d c4-. | \break
  c8 a16 c r8 c a16 g~ g4. | a4 a c a | h d8. d16 g8 g e d | r8 e d e d8. c16~ c4 |\break 
  r8 e d c e d c h | r4 c8 c h8. a16 ~ a4 | r8 c h a c c h( a) | r8 a g a g8. f16~ f4 | \break
  r8 f f a a c c c | h8 g16 g g4 g8. g16 g8 r8 | r1 | r8 e'8 \f d e d8. c16 ~ c4 | \break
  r8 e d c e d c h | r4 c8 c h8. a16 ~ a4 | r8 c h a c c h( a) | r8 a g a g8. f16~ f4 | \break
  r8 f f a a c c c | h8 g16 g g4 g8. g16 g8 r8 | g8 r8 r4 r2 | r1 | \break
  r1 | \repeat unfold 4 { \improvisationOn a4 a a a \improvisationOff | } \break
  f8 f16 f a8 a16 a c8 c16 c e8 e16 e | r1 |  \tuplet 3/2 { r8 c c4 c } e8 d c4-.|c8 a16 c r8 c a16 g~ g4.|\break
  a4 a c a | h d8. d16 g8 g e d | r4 d8 \ff e d8. c16~c4 |r8 e d c e d c h |\break
  r c h c h8. a16 ~ a4 | r8 c h a c c h a | r8 a g a g8. f16~ f4 |r8 f f a a4 c |\break
  h8 g16 g g4 g8. g16 g8 r8 | r1 | r4 d'8 e d8. c16 ~ c4 | r4 d8 c e d c h |\break
  r8 c h c h8. a16 a4 | r8 c h a c c h a | r8 a g a g8. f16~ f4 | r8 f f a a c c c | \break
  h g16 g g4 g8. g16 g8 r| g8 r r4 r2 | r1 | r1 | r1 | \break
  R1*5 | \break R1*5 | \break R1*5 | \break
  r8 e'8 \f d e d8. c16 ~ c4 |  r8 e8 d c e d c h| r4 c8 c h8. a16 ~ a4| r8 c h a c c h( a)| \break
  r8 a g a g8. f16 ~ f4 | r8 \< f8 f a a c c c \! | c8-^ r r4 r2 |\break  
}

metronomMidi = {
  \time 4/4
  \tempo 4 = 116
  \repeat unfold 64 {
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
	indent = 0.1\cm       % Einzug der ersten Zeile
    short-indent = 0.1\cm % Einzug aller Folgesysteme (muss gleich sein!)
  }
}


\bookpart {
  \header {
    piece = "Bass"
  }
  \score {
    \new Staff { \bass }
    \layout {
		indent = 0.1\cm
		short-indent = 0.1\cm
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
		indent = 0.1\cm
		short-indent = 0.1\cm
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
		indent = 0.1\cm
		short-indent = 0.1\cm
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
		indent = 0.1\cm
		short-indent = 0.1\cm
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