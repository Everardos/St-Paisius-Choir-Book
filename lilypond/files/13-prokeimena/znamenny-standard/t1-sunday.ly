\version "2.24.4"




keyTime = { \key g \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    g'4 \hideNotes \repeat unfold 3 {g} \unHideNotes g g a b b \cadenzaMeasure
    b4 a g a2 \allowBreak
    g4( b) b( a) a8([ g] fis4 g fis e2) e d1 \cadenzaMeasure \fine
}

AltoMusic   = \relative {
    \cadenzaOn
    d'4 \hideNotes \repeat unfold 3 {d} \unHideNotes d e e g g \cadenzaMeasure
    g4 e e e2 e4( fis) g( e) e( d2. b2) cis a1 \cadenzaMeasure
}

TenorMusic   = \relative {
    \cadenzaOn
    b4 \hideNotes \repeat unfold 3 {b} \unHideNotes b b c d d \cadenzaMeasure
    d4 c b c2 b4( d) d( c) c8([ b] a4 b a g2) g fis1 \cadenzaMeasure
}

BassMusic   = \relative {
    \cadenzaOn
    g4 \hideNotes \repeat unfold 3 {g} \unHideNotes g e c g' g \cadenzaMeasure
    g4 a e a2 e4( d) g( a) a( d, g d e2) a,2 d1 \cadenzaMeasure \fine
}



VerseOne = \lyricmode {
    Let Thy mercy, O Lord, be up -- on us,
    ac -- cor -- ding as we have 
    hoped __ in Thee.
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





