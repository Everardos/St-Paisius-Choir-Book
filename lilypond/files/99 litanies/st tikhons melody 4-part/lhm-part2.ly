\version "2.24.4"




keyTime = { \key g \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    b'4( a) b( c) b2( a) g1 \cadenzaMeasure \section
}

AltoMusic    = \relative { 
    \cadenzaOn
    %G G9sus G C/G D7(fis)
    g'2 g g( fis) d1 \cadenzaMeasure
}

TenorMusic   = \relative {
    \cadenzaOn
    d'4( c) d( e) d2( c) b1 \cadenzaMeasure \section
}

BassMusic   = \relative {
    \cadenzaOn
    g2 g g( d) g1 \cadenzaMeasure \section
}



VerseOne = \lyricmode {
    Lord, __ have mer -- cy.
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





