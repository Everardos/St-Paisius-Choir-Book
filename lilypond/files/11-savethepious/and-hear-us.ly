\version "2.24.4"


\paper {
    #(set-paper-size "letter")
    page-breaking = #ly:optimal-breaking
    ragged-last-bottom = ##t
    right-margin = 17\mm
    left-margin = 17\mm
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
    g'4( f g a) bes2( a2. bes4 g2 a g4) g1 \cadenzaMeasure \section
}

AltoMusic    = \relative { 
    \cadenzaOn
    g'4( f e f) f2~( f1 d2 f g4) g1 \cadenzaMeasure \section
}

TenorMusic   = \relative {
    \cadenzaOn
    g4( a c2) d2( c2. d4 bes2 a g4) g1 \cadenzaMeasure \section
}

BassMusic   = \relative {
    \cadenzaOn
    g4( d c2) bes4( d f1 bes,2 d g4) g1 \cadenzaMeasure \section
}



VerseOne = \lyricmode {
    And __ hear __ us.
    }



\score {
    \new StaffGroup <<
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
        \tempo 4 = 120
    }
}





