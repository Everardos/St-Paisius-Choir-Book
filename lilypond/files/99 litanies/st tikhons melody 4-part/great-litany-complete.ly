\version "2.24.4"




keyTime = { \key g \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    b'4( a b c d2 c b a) g1 \cadenzaMeasure \section

    \textMark "1" g4( fis) g( a) b2( a) g1 \cadenzaMeasure
    \textMark "2" b4( a) b( c) b2( a) g1 \cadenzaMeasure
    \textMark "3" g4( fis e) fis g( a) g1 \cadenzaMeasure
    \textMark "4" g4( fis g a b2) a4( g) a( b2 a4) g1 \cadenzaMeasure
    \textMark "5" b4( a b c d2) c4( b) a2( b4 c) b1 \cadenzaMeasure \section

    g4( fis g a) b2 a g1 \cadenzaMeasure \section

    b2 b1 \cadenzaMeasure \fine
}

AltoMusic    = \relative { 
    \cadenzaOn
    g'1(b2 a2 g2 fis) d1 \cadenzaMeasure \section

    d2 d2 g2( fis) d1 \cadenzaMeasure
    g2 g g( fis) d1 \cadenzaMeasure
    e2. fis4 g2 d1 \cadenzaMeasure
    d1~ d2 e4( g) fis1 d1 \cadenzaMeasure
    g1( b2) a2 e1 d1 \cadenzaMeasure

    e4( d g2) g2 fis d1 \cadenzaMeasure

    d2 d1 \cadenzaMeasure \section



}

TenorMusic    = \relative { 
    \cadenzaOn
    d'4( c d e fis2 e d c) b1 \cadenzaMeasure \section

    b4( a) b( c) d2( c) b1 \cadenzaMeasure
    d4( c) d( e) d2( c) b1 \cadenzaMeasure
    b4( a g) a b( c) b1 \cadenzaMeasure
    b4( a b c d2) c4( b) c( d2 c4) b1 \cadenzaMeasure
    d4( c d e d2) e4( d) c2( d4 e) d1 \cadenzaMeasure

    b4( a b c) d2 c b1 \cadenzaMeasure

    b2 b1 \cadenzaMeasure \section

}

BassMusic   = \relative {
    \cadenzaOn
    g1.( g1 d2) g1 \cadenzaMeasure \section

    g4( d) g2 g2( d) g1 \cadenzaMeasure
    g2 g g( d) g1 \cadenzaMeasure
    e2. d4 g2 g1 \cadenzaMeasure
    g4( fis g1) e2 d1 g \cadenzaMeasure
    g1. a2 a1 g1 \cadenzaMeasure \section

    e4( d g2) g fis g1 \cadenzaMeasure \section

    g2 g1 \cadenzaMeasure \fine
}



VerseOne = \lyricmode {
    A -- men.
    Lord, __ have mer -- cy.
    Lord, __ have mer -- cy.
    Lord, __ have mer -- cy.
    Lord, __ have __ mer -- cy.
    Lord, __ have __ mer -- cy.
    To Thee, O Lord.
    A -- men. __
    }


\score {
    \new ChoirStaff <<
        \new Staff
        \with {midiInstrument = "choir aahs"} 
        <<
            \clef "treble"
            \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
            \new Voice = "Alto" { \voiceTwo \AltoMusic }
            \new Lyrics \lyricsto "Sop" { \VerseOne }
        >>
        \new Staff
        \with {midiInstrument = "choir aahs"} 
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
        \tempo 4 = 120
    }
}





