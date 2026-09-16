\version "2.24.4"

% This is for after the our father


keyTime = { \key g \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    b'4( c b a) g2 a b1 \cadenzaMeasure
}

BassMusic   = \relative {
    \cadenzaOn
    g'1 e2 d g1 \cadenzaMeasure
}



VerseOne = \lyricmode {
    To __ Thee, O Lord.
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





