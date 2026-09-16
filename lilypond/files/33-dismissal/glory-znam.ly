\version "2.24.4"


\paper {
    #(define fonts
        (set-global-fonts
            #:roman "EB Garamond SemiBold"
    ))
}

keyTime = { \key g \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

#(define-markup-command (ebItalic layout props text)
   (markup?)
   (interpret-markup layout props
     (markup #:override '(font-name . "EB Garamond Italic") text )))

SopMusic    = \relative { 
    \override Score.BarNumber.break-visibility = #all-visible
    \cadenzaOn
    g'4 g g a b \hideNotes \repeat unfold 10 {b} \unHideNotes b \cadenzaMeasure
    g4 g a b \hideNotes \repeat unfold 5 {b} \unHideNotes b a b2 b4 b b2 \cadenzaMeasure
    g4 a b \hideNotes \repeat unfold 4 {b} \unHideNotes b a b2 b2 \cadenzaMeasure
    c2 a g1 \cadenzaMeasure \fine
}

AltoMusic   = \relative {
    \override Score.BarNumber.break-visibility = #all-visible
    \cadenzaOn
    d'4 d d d g \hideNotes \repeat unfold 10 {g} \unHideNotes g \cadenzaMeasure
    d4 d d g \hideNotes \repeat unfold 5 {g} \unHideNotes g fis g2 g4 g g2 \cadenzaMeasure
    d4 d g \hideNotes \repeat unfold 4 {g} \unHideNotes g fis g2 g2 \cadenzaMeasure
    g2 fis d1 \cadenzaMeasure \fine
}

TenorMusic  = \relative {
    \override Score.BarNumber.break-visibility = #all-visible
    \cadenzaOn
    b4 b b c d \hideNotes \repeat unfold 10 {d} \unHideNotes d \cadenzaMeasure
    b4 b c d \hideNotes \repeat unfold 5 {d} \unHideNotes d c d2 d4 d d2 \cadenzaMeasure
    b4 c d \hideNotes \repeat unfold 4 {d} \unHideNotes d c d2 d2 \cadenzaMeasure
    e2 c b1 \cadenzaMeasure \fine
}

BassMusic   = \relative {
    \override Score.BarNumber.break-visibility = #all-visible
    \cadenzaOn
    g4 g g d g \hideNotes \repeat unfold 10 {g} \unHideNotes g \cadenzaMeasure
    g4 g d g \hideNotes \repeat unfold 5 {g} \unHideNotes g d g2 g4 g g2 \cadenzaMeasure
    g4 d g \hideNotes \repeat unfold 4 {g} \unHideNotes g d g2 g \cadenzaMeasure
    c,2 d g1 \cadenzaMeasure \fine
}

VerseOne = \lyricmode {
    Glo -- ry to the Fa -- ther, and to the Son, and to the Holy Spi -- rit,
    both now and ev -- er and unto the a -- ges of a -- ges. A -- men.
    Lord, have mer -- cy. Lord, have mercy. Lord, have mer -- cy.
    Fa -- ther, bless!
    }


\score {
    \new StaffGroup <<
        \new Staff <<
            \clef "treble"
            \new Voice = "Sop"  { \voiceOne \keyTime \SopMusic}
            \new Voice = "Alto" { \voiceTwo \AltoMusic }
            \new Lyrics \lyricsto "Sop" { \VerseOne }
        >>
        \new Staff <<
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





