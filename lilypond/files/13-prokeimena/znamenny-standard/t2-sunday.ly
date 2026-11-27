\version "2.24.4"




keyTime = { \key g \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    g'4 g g g a a a a2 \cadenzaMeasure
    a4 a a a a( g fis g) a2 \allowBreak 
    a2 g1( fis2 g2. fis4 e g fis2. e4) e1 \cadenzaMeasure \fine
}

AltoMusic   = \relative {
    \cadenzaOn
    d'4 d d e e e e e2 \cadenzaMeasure
    fis4 fis fis fis fis( g d2) fis2
    fis2 d1~( d2~ d1 b4 d1 b4) b1 \cadenzaMeasure
}

TenorMusic   = \relative {
    \cadenzaOn
    b4 b b b c c c c2 \cadenzaMeasure
    c4 c c c c( b a b) c2
    c2 b1( a2 b2. a4 g b a2. g4) g1 \cadenzaMeasure \fine

}

BassMusic   = \relative {
    \cadenzaOn
    g4 g g e a a a a2 \cadenzaMeasure
    d,4 d d d d1 d2
    d2 g1( d2 g2. d4 e b d2. e4) e1 \cadenzaMeasure \fine
}



VerseOne = \lyricmode {
    The Lord is my strength and my song,
    and he is be -- come __ my __ sal -- va -- tion.
    }


\score {
    \new ChoirStaff <<
        \new Staff
        %\with {midiInstrument = "choir aahs"} 
        <<
            \clef "treble"
            \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
            \new Voice = "Alto" { \voiceTwo \AltoMusic }
            \new Lyrics \lyricsto "Sop" { \VerseOne }
        >>
        \new Staff
        %\with {midiInstrument = "choir aahs"} 
        <<          
            \clef "bass"
            \new Voice = "Tenor" { \voiceOne \keyTime \TenorMusic}
            \new Voice = "Bass" { \voiceTwo \BassMusic} 
        >>
    >>

    \layout {
        ragged-last = ##t
        \context {
            \Score
                \omit BarNumber
                \override SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16)

        }
        \context {
            \Staff
                \remove Time_signature_engraver
        }
        \context {
            \Lyrics
                \override LyricSpace.minimum-distance = #1.0
        }
    }
    \midi {
        \tempo 4 = 180
    }
}





