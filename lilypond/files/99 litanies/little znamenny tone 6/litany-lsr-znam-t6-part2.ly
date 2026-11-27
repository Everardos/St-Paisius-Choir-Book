\version "2.24.4"


\paper {
    #(define fonts
        (set-global-fonts
            #:roman "EB Garamond SemiBold"
    ))
}

keyTime = { \key f \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    g'2 g4 f4 g a( g f g) a1 \cadenzaMeasure \section
}

AltoMusic    = \relative { 
    e'2 e4 d e f( e d e) f1 \cadenzaMeasure
    \cadenzaOn
}

TenorMusic    = \relative { 
    c'2 c4 a4 c c2( a4 c) c1 \cadenzaMeasure
    \cadenzaOn
}

BassMusic   = \relative {
    \cadenzaOn
    c2 c4 d4 c f( c d c ) f1 \cadenzaMeasure \section
}



VerseOne = \lyricmode {
    Гос -- по -- ди по -- ми -- луй.
    }

VerseTwo = \lyricmode {
    Gos -- po -- di po -- mi -- luy.
    }
VerseThree = \lyricmode {
    \override LyricText.font-name = #"EB Garamond, Semi-Bold Italic"
    \override LyricText.font-size = #'-1
    Lord, _ _ have mer -- cy.

}


\score {
   \new ChoirStaff <<
        \new Staff
        \with {midiInstrument = "choir aahs"} <<
            \clef "treble"
            \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
            \new Voice = "Alto" { \voiceTwo \AltoMusic }
            \new Lyrics \lyricsto "Sop" { \VerseOne }
            \new Lyrics \lyricsto "Sop" { \VerseTwo }
            \new Lyrics \lyricsto "Sop" { \VerseThree }
        >>
        \new Staff
        \with {midiInstrument = "choir aahs"} <<          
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





