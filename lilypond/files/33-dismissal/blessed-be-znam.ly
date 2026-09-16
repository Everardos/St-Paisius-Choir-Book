\version "2.24.4"

keyTime = { \key g \major}
cadenzaMeasure = {
  \cadenzaOff
  \partial 1024 s1024
  \cadenzaOn

}

SopMusic    = \relative { 
    \cadenzaOn
    g'4 g2 \cadenzaMeasure
    \repeat volta 3 {
    g4 g g a b \hideNotes b b b
    b \unHideNotes b \allowBreak a8([ b]) c4 b2( a4 g a2) b4( a) g1 
    \textEndMark "repeat 3x"
    \cadenzaMeasure 
    }
}

AltoMusic    = \relative { 
    \cadenzaOn
    d'4 d2 \cadenzaMeasure
    d4 d d d g \hideNotes g g g
    g \unHideNotes g g g g2( fis4 e fis2) g4( fis) d1 \cadenzaMeasure
    
}

TenorMusic    = \relative { 
    \cadenzaOn
    b4 b2 \cadenzaMeasure
    b4 b b c d \hideNotes d d d 
    d \unHideNotes d c8([ d]) e4 d2( c4 b c2) d4( c) b1 \cadenzaMeasure
    
}

BassMusic   = \relative {
    \cadenzaOn
    g4 g2 \cadenzaMeasure
    g4 g g d g  \hideNotes g g g
    g4 \unHideNotes g a a g2( d1) e4( fis) g1 \cadenzaMeasure
    
    
}



VerseOne = \lyricmode {
    A -- men.
    Bless -- ed be the Name of the Lord
    hence -- forth and __ for -- ev -- er __ more.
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





