\version "2.24.4"




keyTime = { \key f \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    a'2 a1 \cadenzaMeasure \section

    \textMark "1" a2( g4) f g( a) f1 \cadenzaMeasure
    \textMark "2" a2( g4) a bes( c) a1 \cadenzaMeasure
    \textMark "3" c4( a bes) c d2 c1 \cadenzaMeasure
    \textMark "4" d4( c bes) a bes( c) a1 \cadenzaMeasure
    \textMark "5" c2( g4) a bes( g) f1 \cadenzaMeasure \section

    c'4 g( a bes) g f1 \cadenzaMeasure \section
    a2 a1 \cadenzaMeasure \fine
}

AltoMusic   = \relative {
    \cadenzaOn
    f'2 f1 \cadenzaMeasure

    f2. f4 e2 c1 \cadenzaMeasure
    f2. f4 f2 f1 \cadenzaMeasure
    a4( f g) a f2 a1 \cadenzaMeasure
    f2( g4) a g2 f1 \cadenzaMeasure
    f2. f4 f( e) c1 \cadenzaMeasure

    f4 g( f g) e c1 \cadenzaMeasure
    f2 f1 \cadenzaMeasure
}

TenorMusic   = \relative {
    \cadenzaOn
    c'2 c1 \cadenzaMeasure

    c2( bes4) a c2 a1 \cadenzaMeasure
    c2( bes4) c d2 c1 \cadenzaMeasure
    c2. c4 bes2 c1 \cadenzaMeasure
    d2. d4 d( c) c1 \cadenzaMeasure
    a2( bes4) c d( c) a1 \cadenzaMeasure

    a4 d2. c4 a1 \cadenzaMeasure
    c2 c1 \cadenzaMeasure
}

BassMusic   = \relative {
    \cadenzaOn
    f2 f1 \cadenzaMeasure \section

    f2. f4 c2 f1 \cadenzaMeasure
    f2. f4 bes2 f1 \cadenzaMeasure
    f2. f4 bes2 f1 \cadenzaMeasure
    bes4( a g) f e2 f1 \cadenzaMeasure
    f2( d4) c bes( c) f1 \cadenzaMeasure \section

    f4 bes4( a g) c,f1 \cadenzaMeasure \section
    f2 f1 \cadenzaMeasure \fine

    
}



VerseOne = \lyricmode {
    A -- men.
    Lord, __ have mer -- cy.
    Lord, __ have mer -- cy.
    Lord, __ have mer -- cy.
    Lord, __ have mer -- cy.
    Lord, __ have mer -- cy.
    To Thee, __ O Lord.
    A -- men.
    }


\score {
    \header {
        piece = \markup {\large \italic "2. Romanian"}
    }
    \new ChoirStaff <<
        \new Staff
        \with {midiInstrument = "choir aahs"} <<
            \clef "treble"
            \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
            \new Voice = "Alto" { \voiceTwo \AltoMusic }
            \new Lyrics \lyricsto "Sop" { \VerseOne }
        >>
        \new Staff
        \with {midiInstrument = "choir aahs"} <<          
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





