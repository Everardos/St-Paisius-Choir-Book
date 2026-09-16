\version "2.24.4"




keyTime = { \key g \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    b'4( a b c d2) c4( b) a2( b4 c) b1 \cadenzaMeasure \section
}

AltoMusic    = \relative { 
    \cadenzaOn
    g'1( b2) a2 e1 d1 \cadenzaMeasure \section
}

TenorMusic    = \relative { 
    \cadenzaOn
    d'4( c d e d2) e4( d) c2( d4 e) d1 \cadenzaMeasure
}

BassMusic   = \relative {
    \cadenzaOn
    g1. a2 a1 g1 \cadenzaMeasure \section
}



VerseOne = \lyricmode {
    Lord, __ have __ mer -- cy.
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





