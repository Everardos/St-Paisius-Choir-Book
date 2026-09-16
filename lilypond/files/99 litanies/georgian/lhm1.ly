\version "2.24.4"




keyTime = { \key g \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    b'4( c b) a8([ g]) fis([ g] a4) g2 \cadenzaMeasure
    b4 a8([ g]) fis([ g] a4) g2 \cadenzaMeasure
    g4 b( a8[ g] fis[ g]) a4 g2 \cadenzaMeasure
    b2 b \cadenzaMeasure
}

BassMusic   = \relative {
    \cadenzaOn
    g'2. g4 d2 g2 \cadenzaMeasure
    g4 g d2 g2 \cadenzaMeasure
    g4 g2( d4) d4 g2 \cadenzaMeasure
    g2 g \cadenzaMeasure
    
    
}



VerseOne = \lyricmode {
    Lord, __ have __ mer -- cy.
    Lord, have __ mer -- cy.
    To Thee, __ O Lord.
    A -- men.
    }


\score {
    \new Staff <<
        \clef "treble"
        \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
        \new Voice = "Bass" { \voiceTwo \BassMusic }
        \new Lyrics \lyricsto "Sop" { \VerseOne }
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





