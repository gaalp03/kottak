\version "2.24.0"

%% ===================================================================
%%  AZ UTOLSÓ LÁMPÁS  –  Keringő zongorára
%%  Ambrus Lorenz
%%
%%  Forma (ütemszámok a nyomtatott kottában, ismétlés nélkül):
%%    1–10    Introduzione   f-moll → Esz7            (Lento, rubato)
%%    11–44   A              Asz-dúr: vamp, a, a', b, a''
%%    45–72   B              f-moll / Desz-dúr, hemiolák, visszavezetés
%%    73–88   A'             Asz-dúr, díszített, újraharmonizált téma
%%    89–94   Átvezetés      Asz → Fesz (= E-dúr), közös hang Asz/Gisz
%%    95–128  Trió           E-dúr (97–112 ismétlődik), cisz-moll kitérés
%%    129–144 Visszavezetés  E7 = német bővített szext → Esz orgonapont
%%    145–167 A''            grandioso, oktávok, álzárlat Fesz-be, nápolyi
%%    168–187 Coda           a lámpás kialszik
%%
%%  A „lámpás-motívum”: üres első negyed, majd C–Desz | Esz.
%% ===================================================================

\header {
  title = "Az utolsó lámpás"
  subtitle = "Keringő zongorára"
  subsubtitle = "Valse de la dernière lanterne"
  composer = "Ambrus Lorenz"
  dedication = \markup \italic "Mindazoknak, akik utolsóként hagyják el a báltermet"
  tagline = ##f
}

\paper {
  #(set-paper-size "a4")
  top-margin = 12\mm
  bottom-margin = 12\mm
  left-margin = 16\mm
  right-margin = 16\mm
  markup-system-spacing.basic-distance = #12
  system-system-spacing.basic-distance = #15
  ragged-last-bottom = ##f
}

#(set-global-staff-size 19)

%% Ütemszám-ellenőrzés csak a kottaképben (a MIDI-ben az ismétlés ki van bontva)
bnc = #(define-music-function (n) (integer?)
  #{ \tag #'layout \barNumberCheck #n #})

global = {
  \time 3/4
  \key aes \major
}

%% ===================================================================
%%  JOBB KÉZ
%% ===================================================================

%% --- Introduzione (1–10): a motívum f-mollban, mély fekvésben, sorozatban
introRH = {
  \sectionLabel "Introduzione"
  \tag #'layout \tempo "Lento, rubato" 4 = 60
  r4^\markup \italic "misterioso" c'4( des'4 |   % 1   f-moll
  ees'2.) |                                      % 2
  r4 des'4( ees'4 |                              % 3   Desz
  f'2.) |                                        % 4
  r4 ges'4( aes'4 |                              % 5   Gesz (nápolyi szín f-mollban)
  bes'2.) |                                      % 6
  r4 c''4( des''4 |                              % 7   Deszmaj7
  ees''2.) |                                     % 8   b9
  r4 f''4( g''4 |                                % 9   Esz7sus4
  aes''2 g''4)\fermata |                         % 10  Esz7
}

%% --- A (11–44)
aRH = {
  \bnc 11
  \sectionLabel "A"
  \tag #'layout \tempo "Tempo di valse (con grazia)" 2. = 63
  R2. | R2. |                                    % 11–12 vamp
  % a  (13–20)
  r4 c''4(^\markup \italic "cantabile" des''4 |  % 13  Asz
  ees''2.) |                                     % 14  Asz
  r4 des''4( ees''4 |                            % 15  b7
  f''2.) |                                       % 16  b7
  r4 g''4( aes''4 |                              % 17  Esz7
  bes''4. aes''8 g''4 |                          % 18  C7 (V/vi), pontozott sóhaj
  aes''4 g''4 f''4 |                             % 19  Desz (álzárlat f-mollban, líd G)
  ees''2.)^\markup \italic "poco esitando" |     % 20  Esz7 (félzárlat)
  % a' (21–28)
  r4^\markup \italic "a tempo" c''4( des''4 |   % 21  Asz
  ees''2.) |                                     % 22  Asz
  r4 des''4( ees''4 |                            % 23  Asz7/Gesz (V/IV)
  f''2.) |                                       % 24  Desz/F
  r4 fes''4(^\markup \italic "espress." ees''4 | % 25  desz-moll (kölcsön iv)
  c''2 ees''4 |                                  % 26  Asz/Esz
  des''4 c''4 bes'4 |                            % 27  Esz7
  aes'2.) |                                      % 28  Asz
  % b  (29–36)  leggiero
  c''8-3(^\markup \italic "leggiero" a'-1 c''-3 ees''-4) f''4-.-5 |  % 29 F7/A
  des''2( f''4) |                                % 30  b
  bes'8-3( g'-1 bes'-3 des''-4) ees''4-.-5 |     % 31  Esz7/G
  c''2( ees''4) |                                % 32  Asz
  aes''4-. f''4-. des''4-. |                     % 33  Desz
  d''4( f''4 aes''4 |                            % 34  D°7 (vii°7/V)
  c'''2 aes''4) |                                % 35  Asz/Esz
  g''4( f''4 ees''4) |                           % 36  Esz7
  % a'' (37–44)
  r4 <aes' c''>4(^\markup \italic "dolce, con grazia" <bes' des''>4 |  % 37 Asz – bécsi tercek
  <c'' ees''>2.) |                               % 38
  r4 <bes' des''>4( <c'' ees''>4 |               % 39  Asz7/Gesz
  <des'' f''>2.) |                               % 40  Desz/F
  r4 <des'' f''>4( <ees'' g''>4 |                % 41  b7
  <c'' aes''>2 <ees'' c'''>4 |                   % 42  Asz/Esz – szextek
  bes''4\turn g''4 ees''4) |                     % 43  Esz7
  aes''4-> r4 r4 |                               % 44  Asz
}

%% --- B (45–72)
bRH = {
  \bnc 45
  \sectionLabel "B"
  \tag #'layout \tempo "Più mosso, agitato" 2. = 72
  % B1 (45–52) f-moll
  c''4-> f''4-. aes''4-. |                       % 45  f
  g''8-3( aes''-4 g''-3 f''-2 e''4-1) |          % 46  f → C7
  e''4-> g''4-. bes''4-. |                       % 47  C7
  aes''8-3( bes''-4 aes''-3 g''-2 f''4-1) |      % 48  f
  f''4-> aes''4-. des'''4-. |                    % 49  Desz
  c'''8-3( des'''-4 c'''-3 bes''-2 aes''4-1) |   % 50  b
  <bes' des'' f''>2-> <g' bes' e''>4->~ |        % 51  hemiola: b | C7
  <g' bes' e''>4 <aes' c'' f''>2-> |             % 52  C7 | f
  % B2 (53–60) Desz-dúr, tercek, bal kezes ellenszólam
  <f'' aes''>2(^\markup \italic "dolce, grazioso" <ees'' ges''>4 |  % 53 Desz
  <des'' f''>2.) |                               % 54  Desz
  <ges'' bes''>2( <f'' aes''>4 |                 % 55  esz7
  <ees'' ges''>2.) |                             % 56  Asz7
  <des'' f''>2( <c'' ees''>4 |                   % 57  b
  <bes' des''>2.) |                              % 58  gø7
  e''4-. g''4-. bes''4-. |                       % 59  C7
  c'''4-> bes''8( g'' e'' bes') |                % 60  C7
  % B1' (61–68) oktávokban, nápolyi szext, hemiola
  <c' c''>4->-1-5^\markup \italic "con fuoco" <f' f''>4-. <aes' aes''>4-. |  % 61 f
  g''8( aes'' g'' f'') <e' e''>4-> |             % 62  f → C7
  <e' e''>4-> <g' g''>4-. <bes' bes''>4-. |      % 63  C7
  aes''8( bes'' aes'' g'') <f' f''>4-> |         % 64  f
  <f' f''>4-> <des' des''>4-. <bes bes'>4-. |    % 65  b
  <bes' des'' ges''>2->^\markup \italic "allargando" <bes' e'' g''>4->~ |  % 66 N6 | C7
  <bes' e'' g''>4 <aes' c'' f''>2-> |            % 67  C7 | f
  <f' aes' c'' f''>4-> r4 r4 |                   % 68  f
  % visszavezetés (69–72)
  \tag #'layout \tempo "Meno mosso" 2. = 56
  r4 c''4( des''4 |                              % 69  Deszmaj7
  ees''2.) |                                     % 70  b7
  r4^\markup \italic "rit." f''4( g''4 |         % 71  Esz7sus4
  aes''2 g''4)\fermata |                         % 72  Esz7
}

%% --- A' (73–88): díszített téma, új harmóniák
aPrimeRH = {
  \bnc 73
  \sectionLabel "A'"
  \tag #'layout \tempo "Tempo I (più tranquillo)" 2. = 58
  r4^\markup \italic "dolce, come un ricordo" c''8( bes' c'' des'' |  % 73 Asz/C
  ees''2.\turn) |                                % 74  Deszmaj9
  r4 des''8( c'' des'' ees'' |                   % 75  b9
  f''2.) |                                       % 76  B7/D (V/V)
  r4 g''8( f'' g'' aes'' |                       % 77  Esz7
  bes''2 g''4 |                                  % 78  C7
  aes''4 g''4 f''4 |                             % 79  f (most valódi feloldás)
  ees''2.) |                                     % 80  Esz7
  r4^\markup \italic "leggiero" <aes' c''>4-. q-. |  % 81  Asz – a dallam a bal kézben
  r4 <ges' c''>4-. q-. |                         % 82  Asz7/Gesz
  r4 <aes' des''>4-. q-. |                       % 83  Desz/F
  r4 <aes' des''>4-. q-. |                       % 84  desz/Fesz (a dallam mollba fordul)
  c''2( ees''4 |                                 % 85  Asz/Esz
  des''4 c''4 bes'4 |                            % 86  Esz7
  aes'2.)^\markup \italic "rit." ~ |             % 87  Asz
  aes'2. |                                       % 88  (bal kéz: C–Desz)
}

%% --- Átvezetés (89–94): Asz → Fesz = E
transRH = {
  \bnc 89
  <c'' ees'' aes''>2.(^\markup \italic "sospeso" |  % 89  Asz
  <ces'' fes'' aes''>2.) |                       % 90  Fesz (bVI) – közös hang: Asz
  \key e \major
  r4 gis'4( a'4 |                                % 91  cisz (= desz enharmonikusan)
  b'2.) |                                        % 92  fisz7
  r4 cis''4( dis''4 |                            % 93  H7
  e''2.)\fermata |                               % 94  H7 (függő E)
}

%% --- Trió (95–128), E-dúr
trioRH = {
  \bnc 95
  \sectionLabel "Trio"
  \tag #'layout \tempo "Meno mosso, sognando" 2. = 54
  R2. | R2. |                                    % 95–96
  \repeat volta 2 {
    b'2(^\markup \italic "cantabile, molto legato" gis'4 |  % 97  E
    e''2.) |                                     % 98  E
    cis''4( dis''4 e''4 |                        % 99  A
    fis''2 c''4 |                                % 100 D7 (bVII7)
    cis''2 b'4 |                                 % 101 cisz7
    ais'2 cis''4 |                               % 102 Fisz7 (V/V)
    e''4 dis''4 cis''4 |                         % 103 H7 (E-előke)
    b'2.) |                                      % 104 H7
    b'2( gis'4 |                                 % 105 E
    e''2.) |                                     % 106 E7/D
    cis''4( dis''4 e''4 |                        % 107 A/Cisz
    g''2^\markup \italic "espress." e''4 |       % 108 Cmaj7 (bVI)
    gis''4 b''4 a''4 |                           % 109 E/H
    fis''2 dis''4 |                              % 110 H7
    e''2.~ |                                     % 111 E
    e''2) r4 |                                   % 112 E
  }
  % T2 (113–128)
  gis'2( e'4 |                                   % 113 cisz
  cis''2.) |                                     % 114 cisz/Gisz
  a'4( b'4 cis''4 |                              % 115 fisz
  dis''2 bis'4) |                                % 116 Gisz7
  cis''4(^\markup \italic "poco animato" e''4 fis''4 |  % 117 A (megszakítás)
  g''2 e''4 |                                    % 118 Aisz°7
  gis''4 a''4 b''4 |                             % 119 E/H
  cis'''2 b''4 |                                 % 120 cisz7
  a''4-1 b''4-2 cis'''4-3 |                      % 121 fisz7
  d'''2-5 c'''4-4 |                              % 122 D7 (bVII7) – a trió csúcsa
  gis''2 fis''4 |                                % 123 E/H
  e''2.) |                                       % 124 cisz7
  cis''4(^\markup \italic "rit." b'4 a'4 |       % 125 A
  c''2 a'4 |                                     % 126 a6 (kölcsön iv)
  gis'2.)^\markup \italic "morendo" |            % 127 E/H
  <gis' d''>2.\fermata |                         % 128 E7
}

%% --- Visszavezetés (129–144): E7 → Ger+6 → Esz orgonapont
retransRH = {
  \bnc 129
  \key aes \major
  <aes' d''>2.(^\markup \italic "a tempo, misterioso" |  % 129 Fesz–Asz–Cesz–D (német bőv. szext)
  <aes' c'' ees''>2. |                           % 130 Asz/Esz
  <g' bes' des''>2.) |                           % 131 Esz7
  r4^\markup \italic "poco a poco animando e crescendo" c''4( des''4 |  % 132
  ees''2.) |                                     % 133
  r4 des''4( ees''4 |                            % 134
  f''2.) |                                       % 135
  r4 g''4( aes''4 |                              % 136
  bes''2.) |                                     % 137
  r4 c'''4( des'''4 |                            % 138
  ees'''2.) |                                    % 139
  <c'' f'' aes'' c'''>2-> <des'' g'' bes'' des'''>4->~ |  % 140 hemiola
  <des'' g'' bes'' des'''>4 <c'' ees'' aes'' c'''>2-> |   % 141
  <des'' g'' bes'' des'''>2.-> |                 % 142 Esz7
  des'''8-5(^\markup \italic "allargando" bes''-4 g''-3 ees''-2 des''-1 bes'-3 |  % 143
  g'2.)\fermata |                                % 144
}

%% --- A'' (145–167): grandioso, kromatikusan emelkedő basszus
aDoublePrimeRH = {
  \bnc 145
  \sectionLabel "A''"
  \tag #'layout \tempo "Tempo I, grandioso" 2. = 66
  <ees' aes' c''>4-> \ottava #1 <c'' c'''>4(-1-5 <des'' des'''>4 |  % 145 Asz – telt érkezés
  <ees'' ees'''>2.) |                            % 146 Asz/C
  r4 <des'' des'''>4( <ees'' ees'''>4 |          % 147 Desz
  <f'' f'''>2.) |                                % 148 B7/D
  r4 <g'' g'''>4( <aes'' aes'''>4 |              % 149 Esz7
  <bes'' bes'''>2 <g'' g'''>4 |                  % 150 C7/E
  <aes'' aes'''>4 <g'' g'''>4 <f'' f'''>4 |      % 151 f
  <ees'' ees'''>2.) |                            % 152 Esz7/G
  r4 <c'' c'''>4( <des'' des'''>4 |              % 153 Asz
  <ees'' ees'''>2.) |                            % 154 Asz7/Gesz
  r4 <des'' des'''>4( <ees'' ees'''>4 |          % 155 Desz/F
  <fes'' fes'''>2.) |                            % 156 desz/Fesz
  r4 <f'' f'''>4( <g'' g'''>4 |                  % 157 b7/Desz
  <aes'' aes'''>2 <c''' c''''>4 |                % 158 Asz/Esz – CSÚCSPONT
  <bes'' bes'''>4 <g'' g'''>4 <ees'' ees'''>4) | % 159 Esz7
  <aes'' ces''' aes'''>2.->^\markup \italic "con tutta forza" |  % 160 Fesz (álzárlat!)
  \ottava #0
  <fes'' fes'''>2( <ees'' ees'''>4 |             % 161 desz
  <des'' des'''>2.) |                            % 162 N6 (Heszesz/Desz)
  <c'' c'''>2(^\markup \italic "allargando" <ees'' ees'''>4 |  % 163 Asz/Esz
  <des'' des'''>4 <c'' c'''>4 <bes' bes''>4) |   % 164 Esz7
  <aes' c'' ees'' aes''>2.-> |                   % 165 Asz
  <aes' c'' ees'' aes''>4-. r4 r4 |              % 166 Asz („hamis befejezés”)
  R2.\fermata |                                  % 167 G.P.
}

%% --- Coda (168–187): a lámpás kialszik
codaRH = {
  \bnc 168
  \sectionLabel "Coda"
  \tag #'layout \tempo "Più lento, come da lontano" 2. = 50
  R2. | R2. |                                    % 168–169
  \ottava #1
  r4^\markup \italic "una corda, come un carillon" c'''4( des'''4 |  % 170 Asz
  ees'''2.) |                                    % 171 Deszmaj7/Asz
  r4 des'''4( ees'''4 |                          % 172 Gesz/Asz (bVII)
  f'''2.) |                                      % 173 Asz6
  r4 g'''4( aes'''4 |                            % 174 Aszmaj7
  bes'''2.)\fermata |                            % 175 Asz add9
  \ottava #0
  r4^\markup \italic "rit." c''4( des''4 |       % 176 desz/Asz
  c''2.)\fermata |                               % 177 Asz – a motívum nem jut fel
  r4^\markup \italic "Lento, come all'inizio" c'4( des'4 |  % 178 a bevezetés emléke
  ees'2.) |                                      % 179 az Esz most konszonáns
  <b d' f'>2.( |                                 % 180 közös hangú °7
  <c' ees' aes'>2.) |                            % 181 Asz
  <des' fes' aes'>2.( |                          % 182 desz/Asz (moll iv)
  <c' ees' aes'>2.) |                            % 183 Asz
  aes'4(^\markup \italic "smorzando" c''4 ees''4 |  % 184
  aes''2.) |                                     % 185
  \ottava #1
  <c''' ees''' aes'''>2.\fermata |               % 186
  \ottava #0
  R2.\fermata |                                  % 187 (mély Asz: kialszik)
}

rightHand = {
  \global
  \clef treble
  \introRH
  \aRH
  \bRH
  \aPrimeRH
  \transRH
  \trioRH
  \retransRH
  \aDoublePrimeRH
  \codaRH
  \bar "|."
}

%% ===================================================================
%%  BAL KÉZ
%% ===================================================================

introLH = {
  f,2.\sustainOn |                               % 1
  <c aes>2. |                                    % 2
  des,2.\sustainOff\sustainOn |                  % 3
  <f aes>2. |                                    % 4
  ges,2.\sustainOff\sustainOn |                  % 5
  <des bes>2. |                                  % 6
  des,4\sustainOff\sustainOn <aes c' f'>2 |      % 7
  bes,,4\sustainOff\sustainOn <f aes des'>2 |    % 8
  ees,4\sustainOff\sustainOn <bes, des aes>2 |   % 9
  ees,4\sustainOff\sustainOn <bes, des g>2\fermata |  % 10
}

aLH = {
  aes,4\sustainOff <ees aes c'>4-. q-. |         % 11
  ees,4 <ees aes c'>4-. q-. |                    % 12
  aes,4\sustainOn <ees aes c'>4 q |              % 13
  ees,4\sustainOff\sustainOn <aes c' ees'>4 q |  % 14
  bes,,4\sustainOff\sustainOn <f aes des'>4 q |  % 15
  f,4\sustainOff\sustainOn <f aes des'>4 q |     % 16
  ees,4\sustainOff\sustainOn <g bes des'>4 q |   % 17
  c,4\sustainOff\sustainOn <e g bes>4 q |        % 18
  des,4\sustainOff\sustainOn <f aes des'>4 q |   % 19
  ees,4\sustainOff\sustainOn <g bes des'>2 |     % 20  „hezitáló” keringő
  aes,4\sustainOff\sustainOn <ees aes c'>4 q |   % 21
  ees,4\sustainOff\sustainOn <aes c' ees'>4 q |  % 22
  ges,4\sustainOff\sustainOn <c ees aes>4 q |    % 23
  f,4\sustainOff\sustainOn <aes des'>4 q |       % 24
  des,4\sustainOff\sustainOn <fes aes>4 q |      % 25
  ees,4\sustainOff\sustainOn <aes c'>4 q |       % 26
  ees,4\sustainOff\sustainOn <g bes des'>4 q |   % 27
  aes,4\sustainOff\sustainOn <ees aes c'>4 q\sustainOff |  % 28
  a,4 <ees f c'>4-. q-. |                        % 29
  bes,4 <des f bes>4-. q-. |                     % 30
  g,4 <bes des' ees'>4-. q-. |                   % 31
  aes,4 <ees aes c'>4-. q-. |                    % 32
  des,4 <f aes des'>4-. q-. |                    % 33
  d,4 <aes ces' f'>4-. q-. |                     % 34
  ees,4 <aes c' ees'>4-. q-. |                   % 35
  ees,4 <g bes des'>4-. q-. |                    % 36
  aes,4\sustainOn <ees aes c'>4 q |              % 37
  ees,4\sustainOff\sustainOn <aes c' ees'>4 q |  % 38
  ges,4\sustainOff\sustainOn <c ees aes>4 q |    % 39
  f,4\sustainOff\sustainOn <aes des'>4 q |       % 40
  bes,,4\sustainOff\sustainOn <f aes des'>4 q |  % 41
  ees,4\sustainOff\sustainOn <aes c' ees'>4 q |  % 42
  ees,4\sustainOff\sustainOn <g bes des'>4 q |   % 43
  aes,4->\sustainOff\sustainOn r4 r4\sustainOff |  % 44
}

bLH = {
  f,4 <aes c'>4-. q-. |                          % 45
  aes,4 <c' f'>4-. <bes e'>4-. |                 % 46
  c,4 <e g bes>4-. q-. |                         % 47
  f,4 <aes c'>4-. q-. |                          % 48
  des,4 <f aes des'>4-. q-. |                    % 49
  bes,,4 <f bes des'>4-. q-. |                   % 50
  <bes,, bes,>2->\sustainOn <c, c>4->~\sustainOff\sustainOn |  % 51
  <c, c>4 <f,, f,>2->\sustainOff\sustainOn |     % 52
  des,4\sustainOff\sustainOn <f aes des'>4 q |   % 53
  aes,4\sustainOff\sustainOn c'4( des'4) |       % 54  ellenszólam: a motívum
  ees,4\sustainOff\sustainOn <ges bes des'>4 q | % 55
  aes,4\sustainOff\sustainOn c'4( ees'4) |       % 56
  bes,4\sustainOff\sustainOn <f bes des'>4 q |   % 57
  g,4\sustainOff\sustainOn f4( des'4) |          % 58
  c,4\sustainOff <e g bes>4-. q-. |              % 59
  c,4-> <c e bes>4-. q-. |                       % 60
  <f,, f,>4-> <c f aes>4-. q-. |                 % 61
  aes,4 <c f>4-. <bes, e>4-. |                   % 62
  <c, c>4-> <e g bes>4-. q-. |                   % 63
  <f,, f,>4-> <c f aes>4-. q-. |                 % 64
  <bes,, bes,>4-> <des f>4-. q-. |               % 65
  <bes,, bes,>2->\sustainOn <c, c>4->~\sustainOff\sustainOn |  % 66
  <c, c>4 <f,, f,>2->\sustainOff\sustainOn |     % 67
  <f,, c, f,>4->\sustainOff\sustainOn r4 r4\sustainOff |  % 68
  des,4\sustainOn <aes c' f'>2 |                 % 69
  bes,,4\sustainOff\sustainOn <f aes des'>2 |    % 70
  ees,4\sustainOff\sustainOn <bes, des aes>2 |   % 71
  ees,4\sustainOff\sustainOn <bes, des g>2\fermata |  % 72
}

aPrimeLH = {
  c,4\sustainOff\sustainOn <ees aes c'>4 q |     % 73
  des,4\sustainOff\sustainOn <f aes c'>4 q |     % 74
  bes,,4\sustainOff\sustainOn <f aes c'>4 q |    % 75
  d,4\sustainOff\sustainOn <f aes bes>4 q |      % 76
  ees,4\sustainOff\sustainOn <g bes des'>4 q |   % 77
  c,4\sustainOff\sustainOn <e g bes>4 q |        % 78
  f,4\sustainOff\sustainOn <aes c' f'>4 q |      % 79
  ees,4\sustainOff\sustainOn <g bes des'>2 |     % 80
  aes,4\sustainOff\sustainOn c'4(_\markup \italic "cantando" des'4 |  % 81  tenor-dallam
  ges,4\sustainOff\sustainOn ees'2) |            % 82
  f,4\sustainOff\sustainOn des'4( ees'4 |        % 83
  fes,4\sustainOff\sustainOn fes'2) |            % 84
  ees,4\sustainOff\sustainOn <aes c'>4 q |       % 85
  ees,4\sustainOff\sustainOn <g bes des'>4 q |   % 86
  aes,4\sustainOff\sustainOn <ees aes c'>2 |     % 87
  aes,4\sustainOff\sustainOn c'4( des'4) |       % 88
}

transLH = {
  <aes,, aes,>2.\sustainOff\sustainOn |          % 89
  <fes,, fes,>2.\sustainOff\sustainOn |          % 90
  \key e \major
  cis,4\sustainOff\sustainOn <e gis cis'>2 |     % 91
  fis,4\sustainOff\sustainOn <a cis' e'>2 |      % 92
  b,,4\sustainOff\sustainOn <fis a dis'>2 |      % 93
  b,,4\sustainOff\sustainOn <fis a dis'>2\fermata |  % 94
}

trioLH = {
  e,4\sustainOff\sustainOn <gis b e'>2 |         % 95
  b,,4\sustainOff\sustainOn <gis b e'>2 |        % 96
  \repeat volta 2 {
    e,4\sustainOff\sustainOn <gis b e'>2 |       % 97
    b,,4\sustainOff\sustainOn <gis b e'>2 |      % 98
    a,4\sustainOff\sustainOn <e a cis'>2 |       % 99
    d,4\sustainOff\sustainOn <fis a c'>2 |       % 100
    cis,4\sustainOff\sustainOn <gis b e'>2 |     % 101
    fis,4\sustainOff\sustainOn <ais cis' e'>2 |  % 102
    b,,4\sustainOff\sustainOn <fis a dis'>2 |    % 103
    b,,4\sustainOff\sustainOn fis4( a4) |        % 104
    e,4\sustainOff\sustainOn <gis b e'>2 |       % 105  lamento-basszus: E–D–Cisz–C–H
    d,4\sustainOff\sustainOn <gis b e'>2 |       % 106
    cis,4\sustainOff\sustainOn <e a cis'>2 |     % 107
    c,4\sustainOff\sustainOn <e g b>2 |          % 108
    b,,4\sustainOff\sustainOn <gis b e'>2 |      % 109
    b,,4\sustainOff\sustainOn <fis a dis'>2 |    % 110
    e,4\sustainOff\sustainOn <gis b e'>2 |       % 111
    e,4\sustainOff\sustainOn <gis b>4 b,4 |      % 112
  }
  cis,4\sustainOff\sustainOn <e gis cis'>2 |     % 113
  gis,,4\sustainOff\sustainOn <e gis cis'>2 |    % 114
  fis,4\sustainOff\sustainOn <a cis' fis'>2 |    % 115
  gis,4\sustainOff\sustainOn <bis dis' fis'>2 |  % 116
  a,4\sustainOff\sustainOn <e a cis'>2 |         % 117  A–Aisz–H–Cisz emelkedő basszus
  ais,4\sustainOff\sustainOn <cis' e' g'>2 |     % 118
  b,,4\sustainOff\sustainOn <gis b e'>2 |        % 119
  cis,4\sustainOff\sustainOn <gis b e'>2 |       % 120
  fis,4\sustainOff\sustainOn <a cis' e'>2 |      % 121
  d,4\sustainOff\sustainOn <fis a c'>2 |         % 122
  b,,4\sustainOff\sustainOn <gis b e'>2 |        % 123
  cis,4\sustainOff\sustainOn <gis b e'>2 |       % 124
  a,,4\sustainOff\sustainOn <e a cis'>2 |        % 125
  a,,4\sustainOff\sustainOn <c' e' fis'>2 |      % 126
  b,,4\sustainOff\sustainOn <gis b e'>2 |        % 127
  e,4\sustainOff\sustainOn <gis b d'>2\fermata | % 128
}

retransLH = {
  \key aes \major
  fes,4\sustainOff\sustainOn <aes ces'>2 |       % 129  ugyanaz a hangzás, mint az E7
  ees,4\sustainOff\sustainOn <aes c'>2 |         % 130
  ees,4\sustainOff\sustainOn <g bes des'>2 |     % 131
  ees,4\sustainOff <g bes des'>4-. q-. |         % 132  Esz orgonapont
  ees,4 <aes c' ees'>4-. q-. |                   % 133
  ees,4 <g bes des'>4-. q-. |                    % 134
  ees,4 <f aes des'>4-. q-. |                    % 135
  ees,4 <g bes des'>4-. q-. |                    % 136
  ees,4 <g bes des'>4-. q-. |                    % 137
  ees,4 <aes c' ees'>4-. q-. |                   % 138
  ees,4 <aes c' ees'>4-. q-. |                   % 139
  <ees,, ees,>2->\sustainOn q4->~\sustainOff\sustainOn |  % 140
  q4 q2->\sustainOff\sustainOn |                 % 141
  q2.->\sustainOff\sustainOn |                   % 142
  r4 <g bes des'>2 |                             % 143
  ees,2.\sustainOff\sustainOn\fermata |          % 144
}

aDoublePrimeLH = {
  <aes,, aes,>4\sustainOff\sustainOn <ees aes c'>4 q |      % 145  Asz
  <c, c>4\sustainOff\sustainOn <ees aes c'>4 q |            % 146  C
  <des, des>4\sustainOff\sustainOn <f aes des'>4 q |        % 147  Desz
  <d, d>4\sustainOff\sustainOn <f aes bes>4 q |             % 148  D
  <ees, ees>4\sustainOff\sustainOn <g bes des'>4 q |        % 149  Esz
  <e, e>4\sustainOff\sustainOn <g bes c'>4 q |              % 150  E
  <f, f>4\sustainOff\sustainOn <aes c' f'>4 q |             % 151  F
  <g, g>4\sustainOff\sustainOn <bes des' ees'>4 q |         % 152  G
  <aes,, aes,>4\sustainOff\sustainOn <ees aes c'>4 q |      % 153  Asz
  <ges,, ges,>4\sustainOff\sustainOn <c ees aes>4 q |       % 154
  <f,, f,>4\sustainOff\sustainOn <aes des'>4 q |            % 155
  <fes,, fes,>4\sustainOff\sustainOn <aes des'>4 q |        % 156
  <des, des>4\sustainOff\sustainOn <f aes bes>4 q |         % 157
  <ees, ees>4\sustainOff\sustainOn <aes c' ees'>4 q |       % 158
  <ees, ees>4\sustainOff\sustainOn <g bes des'>4 q |        % 159
  <fes, fes>4\sustainOff\sustainOn <aes ces' fes'>4 q |     % 160  Fesz!
  <des, des>4\sustainOff\sustainOn <fes aes des'>4 q |      % 161
  <des, des>4\sustainOff\sustainOn <fes beses des'>4 q |    % 162  nápolyi szext
  <ees, ees>4\sustainOff\sustainOn <aes c' ees'>4 q |       % 163
  <ees, ees>4\sustainOff\sustainOn <g bes des'>4 q |        % 164
  <aes,, aes,>2.\sustainOff\sustainOn |                     % 165
  <aes,, aes,>4-.\sustainOff r4 r4 |                        % 166
  R2.\fermata |                                             % 167
}

codaLH = {
  aes,4\sustainOn <ees aes c'>2 |                % 168
  ees,4\sustainOff\sustainOn <aes c' ees'>2 |    % 169
  aes,4\sustainOff\sustainOn <ees aes c'>2 |     % 170
  aes,4\sustainOff\sustainOn <des f c'>2 |       % 171
  aes,4\sustainOff\sustainOn <ges bes des'>2 |   % 172
  aes,4\sustainOff\sustainOn <f aes c'>2 |       % 173
  aes,4\sustainOff\sustainOn <ees g c'>2 |       % 174
  aes,4\sustainOff\sustainOn <ees aes c'>2\fermata |  % 175
  aes,4\sustainOff\sustainOn <fes aes des'>2 |   % 176
  aes,4\sustainOff\sustainOn <ees aes>2\fermata |  % 177
  <aes,, ees,>2.\sustainOff\sustainOn |          % 178
  <aes,, ees,>2. |                               % 179
  aes,,2.\sustainOff\sustainOn |                 % 180
  aes,,2.\sustainOff\sustainOn |                 % 181
  aes,,2.\sustainOff\sustainOn |                 % 182
  aes,,2.\sustainOff\sustainOn |                 % 183
  <aes,, ees,>2.\sustainOff\sustainOn |          % 184
  <ees aes c'>2. |                               % 185
  <ees aes c'>2.\fermata |                       % 186
  aes,,4-.\sustainOff r4 r4\fermata |            % 187
}

leftHand = {
  \global
  \clef bass
  \set Staff.pedalSustainStyle = #'mixed
  \introLH
  \aLH
  \bLH
  \aPrimeLH
  \transLH
  \trioLH
  \retransLH
  \aDoublePrimeLH
  \codaLH
  \bar "|."
}

%% ===================================================================
%%  DINAMIKA (a két kottasor között; a MIDI-ben mindkét kézre hat)
%% ===================================================================

dynamics = {
  % Introduzione 1–10
  s2.\pp | s2. | s2. | s2. |
  s4 s2\< | s2.\! |
  s4\p s2\< | s2.\mf |
  s2. | s2.\> |
  % A 11–44
  s2.\p | s2. |
  s2. | s2. | s2. | s2. |
  s4 s2\< | s2.\! | s2.\> | s2.\! |
  s2. | s2. | s2. | s2. |
  s4 s2\< | s2.\> | s2. | s2.\! |
  s2.\mf | s2. | s2. | s2. |
  s2. | s2.\< | s2.\f | s2. |
  s2.\p | s2. | s2. | s2. |
  s4 s2\< | s2.\f | s2. | s2. |
  % B 45–72
  s2.\f | s2. | s2. | s2. |
  s2.\< | s2. | s2.\ff | s2. |
  s2.\p | s2. | s2. | s2. |
  s2. | s2. | s2.\< | s2.\f |
  s2.\ff | s2. | s2. | s2. |
  s2. | s2. | s2. | s2. |
  s2.\p | s2. | s4 s2\< | s2\> s4\! |
  % A' 73–88
  s2.\pp | s2. | s2. | s2. |
  s4 s2\< | s2\> s4 | s2. | s2.\! |
  s2.\p | s2. | s2. | s2. |
  s2.\> | s2. | s2.\pp | s2. |
  % Átvezetés 89–94
  s2. | s2. | s2. | s2. | s2. | s2. |
  % Trió 95–128
  s2.\p | s2. |
  \repeat volta 2 {
    s2. | s2. | s2. | s2. |
    s2. | s2. | s2.\> | s2.\! |
    s2. | s2. | s2.\< | s2\> s4\! |
    s2.\mp | s2.\> | s2. | s2.\p |
  }
  s2.\pp | s2. | s2. | s2. |
  s2.\< | s2. | s2. | s2.\mf |
  s2.\< | s2.\f | s2.\> | s2. |
  s2.\p | s2. | s2.\pp | s2. |
  % Visszavezetés 129–144
  s2. | s2. | s2. |
  s2.\p\< | s2. | s2. | s2. |
  s2.\mf\< | s2. | s2. | s2.\f |
  s2.\ff | s2. | s2. |
  s2.\> | s2.\p |
  % A'' 145–167
  s2.\ff | s2. | s2. | s2. |
  s2. | s2. | s2. | s2. |
  s2.\f | s2. | s2. | s2. |
  s4 s2\< | s2. | s2. | s2.\ff |
  s2.\f | s2. | s2.\< | s2. |
  s2.\ff | s2. | s2. |
  % Coda 168–187
  s2.\pp | s2. | s2.\p | s2. |
  s2. | s2. | s2. | s2. |
  s2.\> | s2. |
  s2.\pp | s2. | s2. | s2. |
  s2. | s2. | s2. | s2. | s2. | s2. |
}

%% ===================================================================
%%  TEMPÓSÁV a MIDI-hez (rubato, ritardandók, koronák kiírva)
%% ===================================================================

tempoTrack = {
  \tempo 4 = 60 s2.*9
  \tempo 4 = 40 s2.                 % 10 korona
  \tempo 2. = 63 s2.*33             % 11–43
  \tempo 2. = 56 s2.                % 44
  \tempo 2. = 72 s2.*6              % 45–50
  \tempo 2. = 66 s2.*8              % 51–58
  \tempo 2. = 72 s2.*7              % 59–65
  \tempo 2. = 64 s2.*2              % 66–67 allargando
  \tempo 2. = 58 s2.                % 68
  \tempo 2. = 56 s2.*2              % 69–70
  \tempo 2. = 50 s2.                % 71 rit.
  \tempo 2. = 34 s2.                % 72 korona
  \tempo 2. = 58 s2.*14             % 73–86
  \tempo 2. = 50 s2.*2              % 87–88 rit.
  \tempo 2. = 44 s2.*2              % 89–90 sospeso
  \tempo 2. = 48 s2.*3              % 91–93
  \tempo 2. = 30 s2.                % 94 korona
  \tempo 2. = 54 s2.*2              % 95–96
  \repeat volta 2 { \tempo 2. = 54 s2.*16 }   % 97–112
  s2.*4                             % 113–116
  \tempo 2. = 58 s2.*6              % 117–122 poco animato
  \tempo 2. = 54 s2.*2              % 123–124
  \tempo 2. = 48 s2.*3              % 125–127 rit.
  \tempo 2. = 32 s2.                % 128 korona
  \tempo 2. = 48 s2.*3              % 129–131
  \tempo 2. = 58 s2.*2              % 132–133 animando
  \tempo 2. = 61 s2.*2
  \tempo 2. = 64 s2.*2
  \tempo 2. = 68 s2.*2
  \tempo 2. = 70 s2.*3              % 140–142
  \tempo 2. = 58 s2.                % 143 allargando
  \tempo 2. = 32 s2.                % 144 korona
  \tempo 2. = 66 s2.*18             % 145–162
  \tempo 2. = 56 s2.*2              % 163–164 allargando
  \tempo 2. = 50 s2.*2              % 165–166
  \tempo 2. = 24 s2.                % 167 G.P.
  \tempo 2. = 50 s2.*7              % 168–174
  \tempo 2. = 32 s2.                % 175 korona
  \tempo 2. = 44 s2.                % 176 rit.
  \tempo 2. = 30 s2.                % 177 korona
  \tempo 2. = 46 s2.*6              % 178–183
  \tempo 2. = 42 s2.*2              % 184–185
  \tempo 2. = 26 s2.*2              % 186–187
}

%% ===================================================================
%%  KOTTAKÉP
%% ===================================================================

\score {
  \keepWithTag #'layout
  \new PianoStaff <<
    \new Staff = "rh" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lh" \leftHand
  >>
  \layout {
    \context {
      \Score
      \override SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/8)
    }
  }
}

%% ===================================================================
%%  MIDI (ismétlés kibontva, rejtett tempóváltozásokkal)
%% ===================================================================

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
