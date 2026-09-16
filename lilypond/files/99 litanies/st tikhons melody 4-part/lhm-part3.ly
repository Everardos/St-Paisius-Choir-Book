\version "2.24.4"




keyTime = { \key g \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    g'4( fis e) fis g( a) g1 \cadenzaMeasure \section
}

AltoMusic    = \relative { 
    \cadenzaOn
    e'2. d4 d4( e) d1 \cadenzaMeasure \section
}

TenorMusic    = \relative { 
    \cadenzaOn
    b4( a g) a b( c) b1 \cadenzaMeasure
}

BassMusic   = \relative {
    \cadenzaOn
    e2. d4 g2 g1 \cadenzaMeasure \section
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





