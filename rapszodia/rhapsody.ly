\version "2.24.0"

%% ===================================================================
%%  TŰZTÁNC  –  Magyar rapszódia zongorára
%%  Ambrus Lorenz
%%
%%  I. LASSAN (4/4, g-moll)
%%     1–4 + kadencia  Introduzione: a „kiáltás” G–B–Cisz–D
%%     5–12   A    panasz-téma        13–20  A'   oktávval feljebb, cimbalom-arpeggio
%%     21–28  B    verbunk B-dúrban   29–36  A''  grandioso
%%     37–39  Coda → G-dúr
%%  II. FRISKA (2/4, G-dúr)
%%     40–41 vamp | 42–49 Fa (ism.) | 50–57 Fb e-moll (ism.) | 58–65 Fa'
%%     66–69 átvezetés | 70–77 Fc Esz-dúr (ism.) | 78–85 Fd cimbalom g-moll (ism.)
%%     86–93 Fa ff unisono | 94–101 Fb ff g-moll | 102–109 Stretto
%%     110–111 + kadencia: a kiáltás visszatér | 112–121 Prestissimo
%% ===================================================================

\header {
  title = "Tűztánc"
  subtitle = "Magyar rapszódia zongorára"
  subsubtitle = "Rapsodia ungherese"
  composer = "Ambrus Lorenz"
  dedication = \markup \italic "Az öreg prímásnak, aki utoljára hagyta abba"
  tagline = ##f
}

\paper {
  #(set-paper-size "a4")
  top-margin = 12\mm
  bottom-margin = 12\mm
  left-margin = 15\mm
  right-margin = 15\mm
  markup-system-spacing.basic-distance = #12
  system-system-spacing.basic-distance = #15
  ragged-last-bottom = ##f
}

#(set-global-staff-size 18)

bnc = #(define-music-function (n) (integer?)
  #{ \tag #'layout \barNumberCheck #n #})

%% ===================================================================
%%  I. LASSAN – JOBB KÉZ
%% ===================================================================

lassanIntroRH = {
  \sectionLabel "Lassan"
  \tag #'layout \tempo "Lento a capriccio" 4 = 50
  <g' g''>4->^\markup \italic "con fierezza" <bes' bes''>8. <cis'' cis'''>16 <d'' d'''>2\fermata |  % 1 a kiáltás
  <bes' d'' g''>2.:32^\markup \italic "quasi zimbalo" r4\fermata |   % 2
  <c'' c'''>4-> <ees'' ees'''>8. <fis'' fis'''>16 <g'' g'''>2\fermata |  % 3
  <e'' g'' bes'' cis'''>2.:32 <e'' g'' bes'' cis'''>4-> |            % 4 Cisz°7
  % kadencia: lezúduló magyar moll
  \cadenzaOn
  \magnifyMusic 0.75 {
    \ottava #1 bes'''16[^\markup \italic "precipitato" a''' g''' fis''' ees''' d''' cis'''
    \ottava #0 bes'' a'' g'' fis'' ees'' d'' cis'' bes' a' g' fis' ees']
  }
  d'4\fermata
  \cadenzaOff
  \bar "|"
}

lassanART = {
  \bnc 5
  \tag #'layout \tempo "Andante mesto" 4 = 60
  d''2(^\markup \italic "con dolore" ees''8. d''16 cis''8. d''16) |   % 5  g
  bes'4.( a'8) g'8.( fis'16 g'8. a'16) |       % 6  c6 | D7
  fis'4( a'8. c''16) ees''4( d''4) |           % 7  D7(b9)
  d''8( c'' bes' a') a'16( g'8.) g'4 |         % 8  g – bokázó
  g''2( aes''8. g''16 fis''8. g''16) |         % 9  c
  c''4.( ees''8) aes'8.( g'16 aes'8. c''16) |  % 10 Asz (nápolyi)
  cis''4( bes'8. g'16) ees''4( d''4) |         % 11 Ger+6 | D7
  d''8( c'' bes' a') a'16( g'8.) g'4 |         % 12 g
}

lassanAPrimeRH = {
  \bnc 13
  \acciaccatura cis'''8 d'''2(^\markup \italic "più appassionato" ees'''8. d'''16 cis'''8. d'''16) |  % 13
  bes''4.\turn( a''8) g''8.( fis''16 g''8. a''16) |   % 14
  fis''4( a''8. c'''16) ees'''4( d'''4) |             % 15
  d'''8( c''' bes'' a'') \acciaccatura bes''8 a''16( g''8.) g''4 |  % 16
  \ottava #1 g'''2( aes'''8. g'''16 fis'''8. g'''16) \ottava #0 |  % 17
  c'''4.( ees'''8) aes''8.( g''16 aes''8. c'''16) |   % 18
  cis'''4\prall( bes''8. g''16) ees'''4( d'''4) |     % 19
  d'''8( c''' bes'' a'') <fis'' a'' d'''>2\fermata |  % 20 félzárlat D-n
}

lassanBRH = {
  \bnc 21
  \tag #'layout \tempo "Più animato, appassionato" 4 = 72
  d''8.( f''16) bes''4-> a''16( bes''8.) f''4 |        % 21 B
  ees''8.( g''16) c'''4-> b''16( c'''8.) a''4 |        % 22 F7
  d'''8.( c'''16) bes''8.( a''16) g''8.( f''16) ees''8.( d''16) |  % 23 g | c
  a'8.( c''16) ees''8.( a''16) bes''4-> r4 |           % 24 F7 | B
  g''8.( bes''16) ees'''4-> d'''16( ees'''8.) bes''4 | % 25 Esz
  <e'' g'' bes'' cis'''>2.:32 <e'' g'' bes'' cis'''>4-> |   % 26 Cisz°7
  <d''-1 d'''-5>16 <c'' c'''> <bes' bes''> <a' a''> <g' g''> <fis' fis''> <ees' ees''> <d' d''> r2 |  % 27
  <fis' a' c'' ees''>2.->\fermata r4 |                 % 28 D7(b9)
}

lassanADPRH = {
  \bnc 29
  \tag #'layout \tempo "Tempo I, grandioso" 4 = 58
  <d'' g'' bes'' d'''>2->( <ees'' ees'''>8. <d'' d'''>16 <cis'' cis'''>8. <d'' d'''>16) |  % 29
  <bes' d'' g'' bes''>4.( <a' a''>8) <g' g''>8.( <fis' fis''>16 <g' g''>8. <a' a''>16) |   % 30
  <fis' a' c'' fis''>4( <a' a''>8. <c'' c'''>16) <ees'' ees'''>4( <d'' fis'' a'' d'''>4) | % 31
  <d'' d'''>8( <c'' c'''> <bes' bes''> <a' a''>) <a' a''>16( <g' g''>8.) <g' bes' d'' g''>4 | % 32
  <g' c'' ees'' g''>2->( <aes' aes''>8. <g' g''>16 <fis' fis''>8. <g' g''>16) |            % 33
  <c'' ees'' aes'' c'''>4.( <ees'' ees'''>8) <aes' aes''>8.( <g' g''>16 <aes' aes''>8. <c'' c'''>16) |  % 34
  <cis'' g'' bes'' cis'''>4->(^\markup \italic "allargando" <bes' bes''>8. <g' g''>16) <ees'' ees'''>4( <d'' fis'' a'' d'''>4) |  % 35
  <d'' d'''>8( <c'' c'''> <bes' bes''> <a' a''>) <a' a''>16( <g' g''>8.) <g' bes' d'' g''>4\fermata |  % 36
}

lassanCodaRH = {
  \bnc 37
  \tag #'layout \tempo "Lento" 4 = 48
  d''2(^\markup \italic "morendo" ees''8. d''16 cis''8. d''16) |   % 37
  bes'4.( a'8) g'2 |                                               % 38
  <b d' g'>1\fermata |                                             % 39 G-dúr
  \bar "||"
}

%% ===================================================================
%%  II. FRISKA – JOBB KÉZ
%% ===================================================================

friskaVampRH = {
  \bnc 40
  \time 2/4
  \key g \major
  \sectionLabel "Friska"
  \tag #'layout \tempo "Allegro vivace" 4 = 126
  R2 | R2 |                                       % 40–41
}

faRH = {
  g'16-. a'-. b'-. cis''-. d''8-> b'-. |   % G (líd Cisz)
  g'16-. a'-. b'-. cis''-. d''8-> g''-. |
  fis''16( e'' d'' cis'') d''8-. b'-. |           % D7
  a'16( g'8.) g'8-. r8 |                          % bokázó
  g'16-. a'-. b'-. cis''-. d''8-> b'-. |
  e''16-. fis''-. g''-. a''-. b''8-> g''-. |      % e
  fis''16( e'' d'' cis'') d''( b' a' fis') |      % A7 | D7
  a'16( g'8.) g'8-. r8 |
}

fbRH = {
  e''8-> b'16( c'') dis''8-> e''-. |   % e (C–Disz)
  g''16( fis'' e'' dis'') e''8-. b'-. |           % H7 | e
  c''16( d'' e'' fis'') g''8-> fis''16( e'') |    % a | H7
  dis''16( e''8.) e''8-. r8 |                     % bokázó
  \ottava #1
  e'''8-> b''16( c''') dis'''8-> e'''-. |
  g'''16( fis''' e''' dis''') e'''8-. c'''-. |    % C
  \ottava #0
  a''16( b'' c''' a'') fis''( g'' a'' fis'') |    % a6 | H7
  dis''16( e''8.) e''8-. r8 |
}

linkRH = {
  \bnc 66
  <g' b' d'' g''>4-> r4 |                         % 66 G
  <g' bes' d'' g''>4-> r4 |                       % 67 g (hirtelen moll)
  <aes' d'' f''>2\fermata |                       % 68 B7
  \key ees \major
  R2 |                                            % 69 vamp
}

fcRH = {
  g''4(\turn^\markup \italic "dolce, con grazia" f''8 ees'') |   % Esz
  \acciaccatura d'''8 c'''4( bes''8 aes'') |      % Asz
  aes''8( g'' f'' d'') |                          % B7
  ees''4 r4 |                                     % Esz
  ees'''4(\turn d'''8 c''') |                     % c
  \acciaccatura d'''8 c'''4( bes''8 aes'') |      % Asz
  aes''8( c''' bes'' d'') |                       % f7 | B7
  ees''4 r4 |                                     % Esz
}

fdRH = {
  <bes'-1 d''-2>16^\markup \italic "quasi zimbalo" g''-5 q g'' q a'' q bes'' |   % g
  <bes' d''>16 cis''' q d''' q cis''' q d''' |    % g (Cisz súrlódás)
  <g' c''>16 ees''' q d''' q c''' q bes'' |       % c
  <a' c''>16 a'' q fis'' q a'' q c''' |           % D7
  <bes' d''>16 d''' q c''' q bes'' q a'' |        % g
  <bes' ees''>16 g'' q fis'' q g'' q a'' |        % Esz
  <a' c''>16 fis'' q a'' q c''' q ees''' |        % D7(b9)
  <bes' d''>16 d''' q g'' <bes' d'' g''>8-> r8 |  % g
}

faffRH = {
  \bnc 86
  \tag #'layout \tempo "Più mosso" 4 = 144
  \ottava #1
  g''16-1^\markup \italic "tutta forza" a''-2 b''-3 cis'''-4 <fis'' a'' d'''>8-> <d'' g'' b''>-. |   % 86
  g''16 a'' b'' cis''' <fis'' a'' d'''>8-> <b'' d''' g'''>-. |       % 87
  fis'''16 e''' d''' cis''' <a'' c''' d'''>8-> <fis'' a'' c'''>-. |  % 88
  a''16( g''8.) <g'' b'' d''' g'''>8-> r8 |                          % 89
  g''16 a'' b'' cis''' <fis'' a'' d'''>8-> <d'' g'' b''>-. |         % 90
  e''16 fis'' g'' a'' <g'' b'' e'''>8-> <e'' g'' b''>-. |            % 91
  fis'''16 e''' d''' cis''' d''' b'' a'' fis'' |                     % 92
  a''16( g''8.) <g'' b'' d''' g'''>8-> r8 |                          % 93
  \ottava #0
}

strettoRH = {
  \bnc 102
  \key g \major
  \tag #'layout \tempo "Presto" 4 = 152
  \repeat unfold 2 { <g' b' d'' g''>16-. r16 } \repeat unfold 2 { <b' d'' g'' b''>16-> r16 } |        % 102 G
  \repeat unfold 2 { <b' d'' g'' b''>16-. r16 } \repeat unfold 2 { <d'' g'' b'' d'''>16-> r16 } |     % 103 G/H
  \repeat unfold 2 { <c'' e'' g'' c'''>16-. r16 } \repeat unfold 2 { <e'' g'' c''' e'''>16-> r16 } |  % 104 C
  \repeat unfold 2 { <cis'' e'' g'' bes''>16-. r16 } \repeat unfold 2 { <e'' g'' bes'' cis'''>16-> r16 } |  % 105 Cisz°7
  \ottava #1
  \repeat unfold 2 { <d'' g'' b'' d'''>16-. r16 } \repeat unfold 2 { <g'' b'' d''' g'''>16-> r16 } |  % 106 G/D
  \repeat unfold 2 { <e'' gis'' b'' d'''>16-. r16 } \repeat unfold 2 { <gis'' b'' d''' e'''>16-> r16 } |  % 107 E7
  \repeat unfold 2 { <e'' a'' c''' e'''>16-. r16 } \repeat unfold 2 { <a'' c''' e''' a'''>16-> r16 } |  % 108 a
  \repeat unfold 2 { <fis'' a'' c''' d'''>16-. r16 } \repeat unfold 2 { <a'' c''' d''' fis'''>16-> r16 } |  % 109 D7
  \ottava #0
}

recallRH = {
  \bnc 110
  \tag #'layout \tempo "Lento" 4 = 50
  <g' g''>4->^\markup \italic "come all'inizio" <bes' bes''>8. <cis'' cis'''>16 |   % 110 a kiáltás
  <d'' d'''>2\fermata |                                                            % 111
  \cadenzaOn
  d''4\glissando \ottava #1 d''''4\fermata
  \magnifyMusic 0.75 {
    cis''''16[ c'''' b''' bes''' a''' aes''' g''' fis''' f''' e''' ees''' d'''
    \ottava #0 cis''' c''' b'' bes'' a'' aes'' g'' fis'']
  }
  d''4\fermata
  \cadenzaOff
  \bar "||"
}

codaFRH = {
  \bnc 112
  \tag #'layout \tempo "Prestissimo" 4 = 176
  <g'-1 g''-5>8-> <b' b''>-. <d'' d'''>-> <b' b''>-. |   % 112 G
  <c'' c'''>8-> <a' a''>-. <fis' fis''>-> <a' a''>-. |   % 113 D7
  <g' g''>8-> <b' b''>-. <d'' d'''>-> <b' b''>-. |       % 114 G
  <c'' c'''>8-> <d'' d'''> <e'' e'''> <fis'' fis'''> |   % 115 D7
  <g' b' d'' g''>8-> r8 <g' b' d'' g''>8-> r8 |          % 116 G
  <g' c'' e'' g''>8-> r8 <g' c'' e'' g''>8-> r8 |        % 117 C
  <fis' a' c'' d''>8-> r8 <fis' a' c'' d''>8-> r8 |      % 118 D7
  <a' c'' d'' fis''>16 <g' b' d'' g''>8. <g' b' d'' g''>8-> r8 |  % 119 bokázó
  r8 <b' d'' g''>8-> r8 <b' d'' g''>8-> |                % 120 szinkópa
  <g' b' d'' g''>4->\fermata r4 |                        % 121
  \bar "|."
}

rightHand = {
  \clef treble
  \time 4/4
  \key g \minor
  \lassanIntroRH
  \lassanART
  \lassanAPrimeRH
  \lassanBRH
  \lassanADPRH
  \lassanCodaRH
  \friskaVampRH
  \bnc 42
  <>^\markup \italic "leggiero"
  \repeat volta 2 \faRH
  \key e \minor
  \bnc 50
  <>^\markup \italic "con brio"
  \repeat volta 2 \fbRH
  \key g \major
  \bnc 58
  <>^\markup \italic "brillante"
  \ottava #1 \transpose c c' \faRH \ottava #0
  \linkRH
  \bnc 70
  \tag #'layout \tempo "Meno mosso" 4 = 112
  \repeat volta 2 \fcRH
  \key g \minor
  \bnc 78
  \tag #'layout \tempo "Agitato" 4 = 132
  \repeat volta 2 \fdRH
  \key g \major
  \faffRH
  \key g \minor
  \bnc 94
  <>^\markup \italic "con fuoco, pesante"
  \transpose e g \fbRH
  \strettoRH
  \recallRH
  \codaFRH
}

%% ===================================================================
%%  I. LASSAN – BAL KÉZ
%% ===================================================================

lassanIntroLH = {
  <g, g>4-> <bes, bes>8. <cis cis'>16 <d d'>2\fermata |   % 1
  <g,, d, g,>2.:32 r4\fermata |                            % 2
  <c c'>4-> <ees ees'>8. <fis fis'>16 <g g'>2\fermata |    % 3
  <cis, cis>2.:32 <cis, cis>4-> |                          % 4
  \cadenzaOn
  <d,, d,>4\sustainOn\fermata s16*15 <a, c fis>4\fermata
  \cadenzaOff
  \bar "|"
}

lassanALH = {
  <g,, g,>4\sustainOff\sustainOn <d g bes>4 <d, d>4\sustainOff\sustainOn <d g bes>4 |      % 5
  <c, c>4\sustainOff\sustainOn <ees g a>4 <d, d>4\sustainOff\sustainOn <c fis a>4 |        % 6
  <d,, d,>4\sustainOff\sustainOn <c fis a>4 <a,, a,>4\sustainOff\sustainOn <c fis a>4 |    % 7
  <g,, g,>4\sustainOff\sustainOn <d g bes>4 <d, d>4\sustainOff\sustainOn <g,, g,>4\sustainOff\sustainOn |  % 8
  <c, c>4\sustainOff\sustainOn <ees g c'>4 <g,, g,>4\sustainOff\sustainOn <ees g c'>4 |    % 9
  <aes,, aes,>4\sustainOff\sustainOn <ees aes c'>4 <ees, ees>4\sustainOff\sustainOn <ees aes c'>4 |  % 10
  <ees, ees>4\sustainOff\sustainOn <g bes cis'>4 <d, d>4\sustainOff\sustainOn <fis a c'>4 |  % 11
  <g,, g,>4\sustainOff\sustainOn <d g bes>4 <d, d>4\sustainOff\sustainOn <g,, g,>4\sustainOff\sustainOn |  % 12
}

lassanAPrimeLH = {
  g,,16\sustainOff\sustainOn d g bes d' bes g d  d,16\sustainOff\sustainOn d g bes d' bes g d |      % 13
  c,16\sustainOff\sustainOn ees g a c' a g ees  d,16\sustainOff\sustainOn fis a c' d' c' a fis |     % 14
  d,16\sustainOff\sustainOn fis a c' d' c' a fis  a,,16\sustainOff\sustainOn fis a c' ees' c' a fis | % 15
  g,,16\sustainOff\sustainOn d g bes d' bes g d  d,16\sustainOff\sustainOn fis a c' g,,4\sustainOff\sustainOn |  % 16
  c,16\sustainOff\sustainOn ees g c' ees' c' g ees  g,,16\sustainOff\sustainOn ees g c' ees' c' g ees |  % 17
  aes,,16\sustainOff\sustainOn ees aes c' ees' c' aes ees  ees,16\sustainOff\sustainOn ees aes c' ees' c' aes ees |  % 18
  ees,16\sustainOff\sustainOn g bes cis' ees' cis' bes g  d,16\sustainOff\sustainOn fis a c' d' c' a fis |  % 19
  g,,16\sustainOff\sustainOn d g bes d' bes g d  <d,, d,>2\sustainOff\sustainOn\fermata |  % 20
}

lassanBLH = {
  <bes,, bes,>4\sustainOff <d f bes>4-. <f, f>4 <d f bes>4-. |      % 21
  <f,, f,>4 <a c' ees'>4-. <c, c>4 <a c' ees'>4-. |                 % 22
  <g,, g,>4 <d g bes>4-. <c, c>4 <ees g c'>4-. |                    % 23
  <f,, f,>4 <a c' ees'>4-. <bes,, bes,>4 <d f bes>4-. |             % 24
  <ees, ees>4 <g bes ees'>4-. <bes,, bes,>4 <g bes ees'>4-. |       % 25
  <cis, cis>2.:32\sustainOn <cis, cis>4-> |                         % 26
  r2\sustainOff <c c'>16 <bes, bes> <a, a> <g, g> <fis, fis> <ees, ees> <d, d>8 |  % 27
  <d,, d,>2.\sustainOn\fermata r4 |                                 % 28
}

lassanADPLH = {
  <g,, g,>4\sustainOff\sustainOn <d g bes>4 <d, d>4\sustainOff\sustainOn <d g bes>4 |      % 29
  <c, c>4\sustainOff\sustainOn <ees g a>4 <d, d>4\sustainOff\sustainOn <c fis a>4 |        % 30
  <d,, d,>4\sustainOff\sustainOn <c fis a>4 <a,, a,>4\sustainOff\sustainOn <c fis a>4 |    % 31
  <g,, g,>4\sustainOff\sustainOn <d g bes>4 <d, d>4\sustainOff\sustainOn <g,, g,>4\sustainOff\sustainOn |  % 32
  <c, c>4\sustainOff\sustainOn <ees g c'>4 <g,, g,>4\sustainOff\sustainOn <ees g c'>4 |    % 33
  <aes,, aes,>4\sustainOff\sustainOn <ees aes c'>4 <ees, ees>4\sustainOff\sustainOn <ees aes c'>4 |  % 34
  <ees, ees>4\sustainOff\sustainOn <g bes cis'>4 <d, d>4\sustainOff\sustainOn <fis a c'>4 |  % 35
  <g,, g,>4\sustainOff\sustainOn <d g bes>4 <d, d>4\sustainOff\sustainOn <g,, g,>4\sustainOff\sustainOn\fermata |  % 36
}

lassanCodaLH = {
  <g,, g,>4\sustainOff\sustainOn <d g bes>4 <d, d>4\sustainOff\sustainOn <d g bes>4 |      % 37
  <c, c>4\sustainOff\sustainOn <ees g a>4 <g,, g,>4\sustainOff\sustainOn <d g bes>4 |      % 38
  <g,, d, g,>1\sustainOff\sustainOn\fermata |                                             % 39
}

%% ===================================================================
%%  II. FRISKA – BAL KÉZ
%% ===================================================================

friskaVampLH = {
  \time 2/4
  \key g \major
  g,16-.\sustainOff d-. g,-. d-. g,-. d-. g,-. d-. |    % 40 cimbalom-kvintek
  g,16-. d-. g,-. d-. g,-. d-. g,-. d-. |               % 41
}

faLH = {
  g,8-. <b d'>-. d,-. <b d'>-. |
  g,8-. <b d'>-. d,-. <b d'>-. |
  d,8-. <fis a c'>-. a,,-. <fis a c'>-. |
  g,8-. <b d'>-. <g,, g,>8-. r8 |
  g,8-. <b d'>-. d,-. <b d'>-. |
  e,8-. <g b e'>-. b,,-. <g b e'>-. |
  a,,8-. <g cis' e'>-. d,-. <fis a c'>-. |
  g,8-. <b d'>-. <g,, g,>8-. r8 |
}

fbLH = {
  e,8-. <g b>-. b,,-. <g b>-. |
  b,,8-. <a dis'>-. e,-. <g b>-. |
  a,8-. <c' e'>-. b,,-. <a dis'>-. |
  b,,8-. <a dis'>-. <e,, e,>8-. r8 |
  e,8-. <g b e'>-. b,,-. <g b e'>-. |
  c,8-. <e g c'>-. g,,-. <e g c'>-. |
  a,,8-. <e fis c'>-. b,,-. <a dis'>-. |
  b,,8-. <a dis'>-. <e,, e,>8-. r8 |
}

faTwoLH = {
  g,16 d g d g, d g d |
  g,16 d g d g, d g d |
  d,16 a c' a d, a c' a |
  g,16 d g d <g,, g,>8-. r8 |
  g,16 d g d g, d g d |
  e,16 b e' b e, b e' b |
  a,,16 e g e d, a c' a |
  g,16 d g d <g,, g,>8-. r8 |
}

linkLH = {
  <g,, g,>4-> r4 |
  <g,, g,>4-> r4 |
  <bes,, bes,>2\fermata |
  \key ees \major
  ees,8-. <g bes>-. bes,,-. <g bes>-. |
}

fcLH = {
  ees,8 <g bes ees'>-. bes,, <g bes ees'>-. |
  aes,,8 <aes c' ees'>-. ees, <aes c' ees'>-. |
  bes,,8 <aes bes d'>-. f, <aes bes d'>-. |
  ees,8 <g bes ees'>-. bes,, <g bes ees'>-. |
  c,8 <g c' ees'>-. g,, <g c' ees'>-. |
  aes,,8 <aes c' ees'>-. ees, <aes c' ees'>-. |
  f,8 <aes c' ees'>-. bes,, <aes bes d'>-. |
  ees,8 <g bes ees'>-. ees,8-. r8 |
}

fdLH = {
  <g,, g,>8-> <d g bes>-. <d, d>8-> <d g bes>-. |
  <g,, g,>8-> <d g bes>-. <d, d>8-> <d g bes>-. |
  <c, c>8-> <ees g c'>-. <g,, g,>8-> <ees g c'>-. |
  <d, d>8-> <fis a c'>-. <a,, a,>8-> <fis a c'>-. |
  <g,, g,>8-> <d g bes>-. <d, d>8-> <d g bes>-. |
  <ees, ees>8-> <g bes ees'>-. <bes,, bes,>8-> <g bes ees'>-. |
  <d, d>8-> <fis a c'>-. <a,, a,>8-> <fis a c'>-. |
  <g,, g,>8-> <d g bes>-. <g,, g,>8-> r8 |
}

faffLH = {
  g16-4 a-3 b-2 cis'-1 <d, d>8-> <g,, g,>8-. |   % unisono a jobb kézzel
  g16 a b cis' <d, d>8-> <g,, g,>8-. |
  fis'16 e' d' cis' <d, d>8-> <d, d>8-. |
  <d, d>16 <g,, g,>8. <g,, g,>8-> r8 |
  g16 a b cis' <d, d>8-> <g,, g,>8-. |
  e16 fis g a <b,, b,>8-> <e, e>8-. |
  fis'16 e' d' cis' d' b a fis |
  <d, d>16 <g,, g,>8. <g,, g,>8-> r8 |
}

strettoLH = {
  \key g \major
  \repeat unfold 4 { r16 <g,, g,>16-. } |
  \repeat unfold 4 { r16 <b,, b,>16-. } |
  \repeat unfold 4 { r16 <c, c>16-. } |
  \repeat unfold 4 { r16 <cis, cis>16-. } |
  \repeat unfold 4 { r16 <d, d>16-. } |
  \repeat unfold 4 { r16 <e, e>16-. } |
  \repeat unfold 4 { r16 <a,, a,>16-. } |
  \repeat unfold 4 { r16 <d, d>16-. } |
}

recallLH = {
  <g, g>4-> <bes, bes>8. <cis cis'>16 |
  <d d'>2\fermata |
  \cadenzaOn
  <d,, d,>4\sustainOn s4 s16*20 <c fis a>4\fermata
  \cadenzaOff
  \bar "||"
}

codaFLH = {
  <g,, g,>8->\sustainOff <g b d'>-. <d, d>8-> <g b d'>-. |
  <d, d>8-> <fis a c'>-. <a,, a,>8-> <fis a c'>-. |
  <g,, g,>8-> <g b d'>-. <d, d>8-> <g b d'>-. |
  <d, d>8-> <fis a c'>-. <d,, d,>8-> <a c' d'>-. |
  <g,, g,>8-> r8 <g,, g,>8-> r8 |
  <c, c>8-> r8 <c, c>8-> r8 |
  <d, d>8-> r8 <d,, d,>8-> r8 |
  <d, d>16 <g,, g,>8. <g,, g,>8-> r8 |
  <g,, g,>8-> r8 <g,, g,>8-> r8 |
  <g,, d, g,>4->\fermata r4 |
  \bar "|."
}

leftHand = {
  \clef bass
  \time 4/4
  \key g \minor
  \set Staff.pedalSustainStyle = #'mixed
  \lassanIntroLH
  \lassanALH
  \lassanAPrimeLH
  \lassanBLH
  \lassanADPLH
  \lassanCodaLH
  \friskaVampLH
  \repeat volta 2 \faLH
  \key e \minor
  \repeat volta 2 \fbLH
  \key g \major
  \faTwoLH
  \linkLH
  \repeat volta 2 \fcLH
  \key g \minor
  \repeat volta 2 \fdLH
  \key g \major
  \faffLH
  \key g \minor
  \transpose e g \fbLH
  \strettoLH
  \recallLH
  \codaFLH
}

%% ===================================================================
%%  DINAMIKA
%% ===================================================================

dynamics = {
  % Lassan intro 1–4 + kadencia
  s1\ff | s2.\pp\< s4\! | s1\ff | s2.\p\< s4\ff |
  s16*19\> s4\!
  % A 5–12
  s1\p | s1 | s2\< s2 | s2\mp\> s2\! | s1\mf | s1 | s2\< s2\f | s2\> s2\p |
  % A' 13–20
  s1\mf | s1 | s2\< s2 | s2\f\> s2\! | s1 | s1 | s2\< s2\ff | s2\> s2\mf |
  % B 21–28
  s1\f | s1 | s1\< | s1\ff | s1\f\< | s1\ff | s1 | s1\sf |
  % A'' 29–36
  s1\ff | s1 | s1 | s2 s2\f | s1\< | s1\ff | s1 | s1\> |
  % coda 37–39
  s1\p | s1\> | s1\pp |
  % Friska 40–41
  s2 | s2 |
  \repeat volta 2 { s2\p | s2 | s2 | s2 | s2 | s2\< | s2 | s2\! | }
  \repeat volta 2 { s2\mf | s2 | s2 | s2 | s2\< | s2 | s2 | s2\! | }
  s2\f | s2 | s2 | s2 | s2 | s2\< | s2 | s2\ff |        % 58–65
  s2 | s2\mf | s2\p | s2\pp |                            % 66–69
  \repeat volta 2 { s2\p | s2 | s2 | s2 | s2\mp | s2 | s2\> | s2\! | }   % 70–77
  \repeat volta 2 { s2\mf | s2 | s2\< | s2 | s2\f | s2 | s2\< | s2\ff | } % 78–85
  s2 | s2 | s2 | s2 | s2 | s2 | s2 | s2 |                % 86–93
  s2 | s2 | s2 | s2 | s2 | s2 | s2 | s2 |                % 94–101
  s2\mf\< | s2 | s2 | s2 | s2 | s2 | s2 | s2\ff |        % 102–109
  s2 | s2 |                                              % 110–111
  s16*32                                                 % kadencia
  s2 | s2 | s2 | s2 | s2 | s2 | s2 | s2 | s2 | s2 |      % 112–121
}

%% ===================================================================
%%  TEMPÓSÁV a MIDI-hez
%% ===================================================================

tempoTrack = {
  \tempo 4 = 50 s1*4
  \tempo 4 = 112 s16*19 \tempo 4 = 40 s4                   % kadencia
  \tempo 4 = 60 s1*8                                       % 5–12
  \tempo 4 = 63 s1*7 \tempo 4 = 54 s2 \tempo 4 = 30 s2     % 13–20
  \tempo 4 = 72 s1*6 \tempo 4 = 66 s1 \tempo 4 = 36 s1     % 21–28
  \tempo 4 = 58 s1*7 \tempo 4 = 44 s1                      % 29–36
  \tempo 4 = 48 s1*2 \tempo 4 = 30 s1                      % 37–39
  \tempo 4 = 126 s2*2                                      % 40–41
  \repeat volta 2 { \tempo 4 = 126 s2*8 }                  % 42–49
  \repeat volta 2 { \tempo 4 = 132 s2*8 }                  % 50–57
  \tempo 4 = 138 s2*8                                      % 58–65
  \tempo 4 = 138 s2*2 \tempo 4 = 60 s2 \tempo 4 = 112 s2   % 66–69
  \repeat volta 2 { \tempo 4 = 112 s2*8 }                  % 70–77
  \repeat volta 2 { \tempo 4 = 132 s2*4 \tempo 4 = 140 s2*4 }  % 78–85
  \tempo 4 = 144 s2*8                                      % 86–93
  \tempo 4 = 148 s2*8                                      % 94–101
  \tempo 4 = 152 s2*2 \tempo 4 = 156 s2*2
  \tempo 4 = 162 s2*2 \tempo 4 = 168 s2*2                  % 102–109
  \tempo 4 = 50 s2 \tempo 4 = 30 s2                        % 110–111
  \tempo 4 = 60 s4*2 \tempo 4 = 120 s16*20 \tempo 4 = 40 s4  % kadencia
  \tempo 4 = 176 s2*8 \tempo 4 = 150 s2 \tempo 4 = 50 s2   % 112–121
}

%% ===================================================================

\score {
  \keepWithTag #'layout
  \new PianoStaff <<
    \new Staff = "rh" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lh" \leftHand
  >>
  \layout { }
}

\score {
  \removeWithTag #'layout
  \unfoldRepeats
  \new PianoStaff <<
    \new Staff = "rh" \with { midiInstrument = "acoustic grand" }
      << \rightHand \dynamics \tempoTrack >>
    \new Staff = "lh" \with { midiInstrument = "acoustic grand" }
      << \leftHand \dynamics >>
  >>
  \midi { }
}
