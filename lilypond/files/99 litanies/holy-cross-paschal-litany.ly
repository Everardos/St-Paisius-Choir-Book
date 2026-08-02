\version "2.24.4"

\header {
    title = "litanies for pascha"
    subtitle = "As Sung at Holy Cross Monastery"
    composer = " "
    tagline = " "
}

bindernumber = \markup {
    \override #'(font-name . "Goudy Old Style Bold")

    \fontsize #14 "" 
     }


subTitleFont = \markup {\fill-line {
                \fontsize #1 \override #'(font-name . "EB Garamond Italic")
                \fromproperty #'header:subtitle
                }}

titleFont = \markup {\fill-line {
                \fontsize #8 \caps
                \override #'(font-name . "EB Garamond")
                \fromproperty #'header:title
                }}

\paper {
    #(set-paper-size "letter")
    page-breaking = #ly:optimal-breaking
    ragged-bottom = ##t
    right-margin = 17\mm
    left-margin = 17\mm
    #(define fonts
        (set-global-fonts
            #:roman "EB Garamond SemiBold"
    ))
    bookTitleMarkup = \markup \null
    oddHeaderMarkup = \markup {
        \override #'(baseline-skip . 3.5) \fill-line {
            \if \on-first-page  %version 2.23.4
            % \raise #8 \fromproperty #'header:dedication % to ajust and uncomment for dedication
            \if \on-first-page %version 2.23.4
            \raise #3 % to ajust
            \column {
                \titleFont
                \subTitleFont
                \fill-line {
                \smaller \bold
                \fromproperty #'header:subsubtitle
                }
                \fill-line {
                \large \override #'(font-name . "EB Garamond")
                \fromproperty #'header:poet
                { \large \bold \fromproperty #'header:instrument }
                \override #'(font-name . "EB Garamond Medium") \fromproperty #'header:composer
                }
                \fill-line {
                \fromproperty #'header:meter
                \fromproperty #'header:arranger
                }
            }
            \if \on-first-page
                \right-align \bindernumber

        }
        \raise #5
        \if \should-print-page-number %version 2.23.4
        % \if \should-print-page-number  %version 2.23.3
        \fromproperty #'page:page-number-string
    }
    evenHeaderMarkup = \oddHeaderMarkup

}


keyTime = { \key f \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    f'2 f1 \cadenzaMeasure \section
    f4( g a bes a2 g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure \section
    a4( bes c bes) \allowBreak d( c bes c bes a) \allowBreak g( a bes a) \allowBreak c( bes a bes a1 g) \cadenzaMeasure \section
    \textMark \markup { \italic { Slowly } }
    a2( bes4 a) \allowBreak g2.( f4 e2 d2 e f1) \cadenzaMeasure \fine
}

BassMusic   = \relative {
    \cadenzaOn
    f'2 f1 \cadenzaMeasure
    f4( c f d f2 c1) f4( c d c) f( g f) f1 \cadenzaMeasure
    f1 f1. g1 g1( f1 c1) \cadenzaMeasure
    f2( e4 f) c1.( d2 e f1) \cadenzaMeasure
    
}



VerseOne = \lyricmode {
   A -- men.
   Lord, __ have __ mer -- cy.
   To __ Thee, __ O __ Lord. __
   A -- men.
    }


\score {
    \header {
        piece = \markup {
            \fontsize #1 {"1. Great Litany"} 
        }
    }

    \new Staff 
    %\with {midiInstrument = "choir aahs"} 
    <<
        \clef "treble"
        \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
        \new Voice = "Bass" { \voiceTwo \BassMusic }
        \new Lyrics \lyricsto "Sop" { \VerseOne }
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


\markup \vspace #2




% Little Litany

SopMusic    = \relative { 
    \cadenzaOn
    f'4( g a bes a2 g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure \section
    a4( bes c bes) \allowBreak d( c bes c bes a) \allowBreak g( a bes a) \allowBreak c( bes a bes a1 g) \cadenzaMeasure \section
    a4( g f e f g f) f1 \cadenzaMeasure
}

BassMusic   = \relative {
    \cadenzaOn
    f'4( c f d f2 c1) f4( c d c) f( g f) f1 \cadenzaMeasure
    f1 f1. g1 g1( f1 c1) \cadenzaMeasure
    f4( c d c f g f) f1 \cadenzaMeasure \fine
    
}



VerseOne = \lyricmode {
   Lord, __ have __ mer -- cy.
   To __ Thee, __ O __ Lord. __
   A -- men.
    }


\score {
    \header {
        piece = \markup {
            \fontsize #1 {"2. Little Litany"} 
        }
    }

    \new Staff 
    %\with {midiInstrument = "choir aahs"} 
    <<
        \clef "treble"
        \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
        \new Voice = "Bass" { \voiceTwo \BassMusic }
        \new Lyrics \lyricsto "Sop" { \VerseOne }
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


\markup \vspace #2


% Augmented Litany

SopMusic    = \relative { 
    \cadenzaOn
    f'4( g a bes a2 g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure

    f4( g a bes a2 g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure \section

    f4 \hideNotes f f f f f \unHideNotes f \allowBreak f4( g a bes a2 g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure \section

    a4( g f e f g f) f1 \cadenzaMeasure
}

BassMusic   = \relative {
    \cadenzaOn
    f'4( c f d f2 c1) f4( c d c) f( g f) f1 \cadenzaMeasure

    f4( c f d f2 c1) f4( c d c) f( g f) f1 \cadenzaMeasure

    f4 \hideNotes f f f f f \unHideNotes f f4( c f d f2 c1) f4( c d c) f( g f) f1 \cadenzaMeasure

    f4( c d c f g f) f1 \cadenzaMeasure \fine
    
}



VerseOne = \lyricmode {
   Lord, __ have __ mer -- cy.
   Lord, __ have __ mer -- cy.
   Lord, have mercy. Lord, have mer -- cy. Lord, __ have __ mer -- cy.
   A -- men.
}


\score {
    \header {
        piece = \markup {
            \fontsize #1 {"3. Augmented Litany"} 
        }
    }

    \new Staff 
    %\with {midiInstrument = "choir aahs"} 
    <<
        \clef "treble"
        \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
        \new Voice = "Bass" { \voiceTwo \BassMusic }
        \new Lyrics \lyricsto "Sop" { \VerseOne }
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


\markup \vspace #2


% Litany of the Catechumens

SopMusic    = \relative { 
    \cadenzaOn
    f'4( g a bes a2 g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure \section
    a4( bes c bes) \allowBreak d( c bes c bes a) \allowBreak g( a bes a) \allowBreak c( bes a bes a1 g) \cadenzaMeasure \section
    a4( g f e f g f) f1 \cadenzaMeasure
}

BassMusic   = \relative {
    \cadenzaOn
    f'4( c f d f2 c1) f4( c d c) f( g f) f1 \cadenzaMeasure
    f1 f1. g1 g1( f1 c1) \cadenzaMeasure
    f4( c d c f g f) f1 \cadenzaMeasure \fine
    
}



VerseOne = \lyricmode {
   Lord, __ have __ mer -- cy.
   To __ Thee, __ O __ Lord. __
   A -- men.
    }


\score {
    \header {
        piece = \markup {
            \fontsize #1 {"4. Litany of the Catechumens"} 
        }
    }

    \new Staff 
    %\with {midiInstrument = "choir aahs"} 
    <<
        \clef "treble"
        \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
        \new Voice = "Bass" { \voiceTwo \BassMusic }
        \new Lyrics \lyricsto "Sop" { \VerseOne }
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

\markup \vspace #2


% Litanies of the Faithful

SopMusic    = \relative { 
    \cadenzaOn
    f'4( g a bes a2 g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure \section

    a4( g f e f g f) f1 \cadenzaMeasure \bar ".."

    f4( g a bes a2 g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure \section

    \textMark \markup { \italic { Slowly } }
    a2( bes4 a) \allowBreak g2.( f4 e2 d2 e f1) \cadenzaMeasure \fine
}

BassMusic   = \relative {
    \cadenzaOn
    f'4( c f d f2 c1) f4( c d c) f( g f) f1 \cadenzaMeasure

    f4( c d c f g f) f1 \cadenzaMeasure

    f4( c f d f2 c1) f4( c d c) f( g f) f1 \cadenzaMeasure

    f2( e4 f) c1.( d2 e f1) \cadenzaMeasure
    
}



VerseOne = \lyricmode {
   Lord, __ have __ mer -- cy.
   A -- men.
   Lord, __ have __ mer -- cy.
   A -- men.
    }


\score {
    \header {
        piece = \markup {
            \fontsize #1 {"5. Litanies of the Faithful"} 
        }
    }

    \new Staff 
    %\with {midiInstrument = "choir aahs"} 
    <<
        \clef "treble"
        \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
        \new Voice = "Bass" { \voiceTwo \BassMusic }
        \new Lyrics \lyricsto "Sop" { \VerseOne }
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

\markup \vspace #2



% Litany of Supplication

SopMusic    = \relative { 
    \cadenzaOn
    f'4( g a bes a2 g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure \section

    f4( g a bes a2 g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure \section

    a4( bes c bes) \allowBreak d( c bes c bes a) \allowBreak g( a bes a) \allowBreak c( bes a bes a1 g) \cadenzaMeasure \section

    a4( g f e f g f) f1 \cadenzaMeasure \section

    f4( g a bes) a2( g1) \allowBreak a4( g f e) \allowBreak f( g f) f1 \cadenzaMeasure \section



}

BassMusic   = \relative {
    \cadenzaOn
    f'4( c f d f2 c1) f4( c d c) f( g f) f1 \cadenzaMeasure

    f4( c f d f2 c1) f4( c d c) f( g f) f1 \cadenzaMeasure

    f1 f1. g1 g1( f1 c1) \cadenzaMeasure

    f4( c d c f g f) f1 \cadenzaMeasure

    f4( c f d) f2( c1) f4( c d c) f( g f) f1 \cadenzaMeasure


    
}



VerseOne = \lyricmode {
   Lord, __ have __ mer -- cy.
   Grant __ this, O __ Lord.
   To __ Thee, __ O __ Lord. __
   A -- men.
   And __ to __ thy __ spir -- it.
    }


\score {
    \header {
        piece = \markup {
            \fontsize #1 {"6. Litany of Supplication"} 
        }
    }

    \new Staff 
    %\with {midiInstrument = "choir aahs"} 
    <<
        \clef "treble"
        \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
        \new Voice = "Bass" { \voiceTwo \BassMusic }
        \new Lyrics \lyricsto "Sop" { \VerseOne }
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