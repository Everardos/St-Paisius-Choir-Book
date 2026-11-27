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
    g'4( a) bes2 a2. g4 a2( g f1) \cadenzaMeasure \section
}

AltoMusic    = \relative { 
    \cadenzaOn
    d'4( f) f2 f2. e4 f2( e d1) \cadenzaMeasure
}

TenorMusic    = \relative { 
    \cadenzaOn
    bes4( c) d2 c2. c4 c1( a) \cadenzaMeasure
}

BassMusic   = \relative {
    \cadenzaOn
    g4( f) bes,2 f'2. c4 f2( c d1) \cadenzaMeasure \section
}



VerseOne = \lyricmode {
    Те -- бе, Гос -- по -- ди. __
    }

VerseTwo = \lyricmode {
    Tye -- bye, Gos -- po -- di. __    
    }
VerseThree = \lyricmode {
    \override LyricText.font-name = #"EB Garamond, Semi-Bold Italic"
    \override LyricText.font-size = #'-1
    To Thee, _ O Lord. __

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





