%% ===========================================================
%%  voces.ly — AQUÍ SE COMPONE
%%
%%  La pieza = 24 bloques de 4 compases = 96 compases + 1 compás final (c.97).
%%  2 bloques por sistema → 8 compases por sistema, 4 sistemas por página.
%%
%%  Cada bloque lleva las 4 voces apiladas, siempre en este orden:
%%
%%      \bloque
%%        { ... }   % S  voz 1 — SIEMPRE pentagrama superior
%%        { ... }   % A  voz 2 — superior, o abajo con el bajo (\aInf)
%%        { ... }   % X  voz 3 — extra (casi siempre \vacio)
%%        { ... }   % Y  voz 4 — extra (casi siempre \vacio)
%%
%%  Dentro de cada voz: UN COMPÁS POR LÍNEA, con su número a la derecha.
%%
%%  Una voz que calla:  \vacio      Todo el bloque vacío:  \bloqueVacio
%%
%%  REGLAS
%%   · Cada voz mide 4 compases y cada compás acaba en |  (si no,
%%     LilyPond avisa con la línea exacta: "voz A: 3 compases en vez de 4").
%%   · Casi todo está en \relative. Cada voz es UNA línea continua:
%%     la 1ª nota de un bloque se coloca cerca de la última nota de ESA
%%     voz en el bloque anterior. Ajusta con ' o , si hace falta.
%%     (Inicios: S = do'' · A y X = do' · Y = do)
%%   · Donde pone \fixed do (cc. 49–52 X, 89–92 X, 93–97): alturas absolutas
%%     do' = Do central (Do4), la' = La4, dos'' = Do#5, mi'' = Mi5.
%%   · Cambiar de pentagrama:  \aInf  \aSup  \xInf  \xSup  \yInf  \ySup
%%     Ej.:  { \aInf dos4 mi la, | ... }   ← la voz A baja al bajo.
%%     Se queda allí hasta que escribas \aSup.
%%   · Tonalidad La mayor: escribe las alteradas  fas  dos  sols
%%   · Ligaduras entre bloques: permitidas (las voces son continuas).
%%   · %% ?? = nota mía de la transcripción del manuscrito: revisar.
%% ===========================================================

material = {

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 1 · cc. 1–8                                    ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 1 · cc. 1–4 · S + A ─────────────────────────────
  \bloque
    {                                   % S
      %mi8 dos si re sols, si
      dos4 la4 fas'4                              | % c.1
      si,4 mi8 re8 dos4                           | % c.2
      re4 \tuplet 3/2 { mi4 re16 mi16 } fas8 si,8 | % c.3
      dos8 si8 la4 sols4\prall                    | % c.4
    }
    {                                   % A
      mi4 dos re8 la'                                        | % c.1
      sols2 la4                                   | % c.2
      si4 la4 r4                             | % c.3
      mi8 re8 dos8 si16 dos16 re8 mi8             | % c.4
    }
    \vacio                              % X
    \vacio                              % Y

  %% ── Bloque 2 · cc. 5–8 · S + A ─────────────────────────────
  \bloque
    {                                   % S
      la4 la'8 sols8 fas4~                 | % c.5
      fas4 mi4 re8 dos8                    | % c.6
      re4 dos4 si4~                        | % c.7
      si4 la4 si4                          | % c.8
    }
    {                                   % A
      dos4 r4 r8 la'8                      | % c.5
      sols8 fas8 sols8 si8 la4~            | % c.6
      la8 sols8 la8 mi8 fas8 re8           | % c.7
      sols,8 si8 dos8 mi8 sols4            | % c.8
    }
    \vacio                              % X
    \vacio                              % Y

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 2 · cc. 9–16                                   ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 3 · cc. 9–12 · S + A ────────────────────────────
  \bloque
    {                                   % S
      la8 la16 si16 dos8 re16 mi16 fas4      | % c.9
      r8 mi16 fas16 sols8 la16 si16 la4~     | % c.10
      la4 sols4 fas4                         | % c.11
      mi8 fas8 sols8 si,8 mi8 re8            | % c.12
    }
    {                                   % A
      la8 r8 r4 r8 si,16 la16                | % c.9
      sols4 r4 r8 fas'16 mi16                | % c.10
      re8 mi16 fas16 mi8 sols16 la16 si8 la8 | % c.11
      sols8 r8 r4 sols4                      | % c.12
    }
    \vacio                              % X
    \vacio                              % Y

  %% ── Bloque 4 · cc. 13–16 · S + A ───────────────────────────
  \bloque
    {                                   % S
      dos8 dos16 si16 dos8 la8 dos8 la8     | % c.13
      sols8 mi'16 re16 mi8 sols,8 mi'8 la,8 | % c.14
      re8 la8 mi'8 sols,8 fas'8 fas,8       | % c.15
      sols8 si'16 la16 si8 sols8 mi8 re8    | % c.16
    }
    {                                   % A
      la8 r8 mi4 fas4                       | % c.13
      mi4 re4 dos4                          | % c.14
      si2.                                  | % c.15
      mi8 sols16 fas16 sols8 si8 sols8 fas8 | % c.16
    }
    \vacio                              % X
    \vacio                              % Y

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 3 · cc. 17–24                                  ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 5 · cc. 17–20 · S + A ───────────────────────────
  %% ?? c.17 (S) y c.18 (A): "sol" = Sol natural. ¿Querías sols?
  \bloque
    {                                   % S
      dos8 r8 la'8 sol8 fas8 r8                                           | % c.17
      r16 dos16 si16 dos16 mi16 dos16 re16 mi16 las,16 fas16 sols16 las16 | % c.18
      si16 re16 dos16 re16 mi16 mi16 re16 mi16 fas16 mi16 re16 dos16      | % c.19
      si8 r8 r16 la16 si16 dos16 si16 la16 sols16 si16                    | % c.20
    }
    {                                   % A
      mi8 la8 dos4 r16 re,16 mi16 fas16                                   | % c.17
      sol4 dos,4 fas8 mi8                                                 | % c.18
      re4 la4 r4                                                          | % c.19
      r16 sols16 la16 si16 dos16 dos16 re16 mi16 re16 dos16 si16 re16     | % c.20
    }
    \vacio                              % X
    \vacio                              % Y

  %% ── Bloque 6 · cc. 21–24 · S (semicorcheas) + A ────────────
  \bloque
    {                                   % S
      la8 dos16 mi,16 dos'16 mi,16 dos'16 mi,16 dos'16 fas,16 dos'16 fas,16       | % c.21
      si16 sols16 si16 sols16 mi'16 sols,16 mi'16 sols,16 mi'16 la,16 mi'16 la,16 | % c.22
      re16 la16 re16 la16 mi'16 sols,16 mi'16 sols,16 fas'16 fas,16 si16 fas'16   | % c.23
      mi16 sols,16 fas16 sols16 mi'16 la,16 mi16 mi'16 re16 fas,16 sols16 re'16   | % c.24
    }
    {                                   % A
      dos8 r8 la2                                                                | % c.21
      r4 mi'8 re8 dos4                                                            | % c.22
      si2.                                                                        | % c.23
      si4 dos4 si8 mi8                                                            | % c.24
    }
    \vacio                              % X
    \vacio                              % Y

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 4 · cc. 25–32                                  ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 7 · cc. 25–28 · S + A
      \bloque
    {                                   % S
      dos4 la'8 sol8 fas8 mi8                           | % c.25
      mi8 re8 dos8 mi8 las,8. fas'16                    | % c.26
      fas16 mi16 re8 mi16 re16 dos8 la16 si32 dos32 re8 | % c.27
      sols,2 sols'4\prall                               | % c.28
    }
    {                                   % A
      mi4 r4 la4                                        | % c.25
      sol8 fas8 mi8 sol8 fas8 dos8                      | % c.26
      re16 dos16 si8 sols'16 fas16 mi8 fas8 fa8         | % c.27
      r8 si,8 mi8 re16 dos16 re8 dos16 si16             | % c.28
    }
    \vacio                              % X
    \vacio                              % A

  %% ── Bloque 8 · cc. 29–32 · S + A
  \bloque
   {                         % S
      la4 sols8 sol8 fas8 fa8              | % c.29
      mi4 mib8 re8 dos4                    | % c.30
      re4 mi8 mis8 fas4                    | % c.31
      mi4 re4 dos4                         | % c.32
    }
    {                         % A
      dos4 r8 si'8 la4                     | % c.29
      sols8 sol8 fas8 fa8 la4~             | % c.30
      la8 sols8~ sols4 fas8 la8            | % c.31
      sols8 sol8 fas8 sols8 la8 sols8~     | % c.32
    }
    \vacio                              % X
    \vacio                              % Y

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 5 · cc. 33–40                                  ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 9 · cc. 33–36 · S + A
  \bloque
     {                         % S
      dos8 mi8 dos8 sols8 fas8 fas'8       | % c.33
      fas8 sols,8 mi'8 sols,8 mi'8 la,8    | % c.34
      re8 si'8 la8 mi8 fas8 dos'8          | % c.35
      dos2 si4                             | % c.36
    }
    {                         % A
      sols4 mi8 si8 la4                    | % c.33
      r4 dos4 dos4                         | % c.34
      r4 mi4 la4                           | % c.35
      la8 mi8 fas8 sols16 la16 sols4\prall | % c.36
    }
    \vacio                              % X
    \vacio                              % Y

  %% ── Bloque 10 · cc. 37–40 · TRESILLOS en cada negra (S) + A ─
  %% S: arpegios en tresillos de corchea sobre la armonía del bajo
  %%    (La–Re | Mi–Fa#m | Sim–Do#m–Re | Mi7).
  %% A: también en tresillos (nota de la armonía + notas del acorde).
  %% \tuplet 3/2 4 { ... } = un tresillo de corcheas en cada negra.
  \bloque
    {                         % S
      \tuplet 3/2 4 { la4. dos,8 si8 dos8 re8 dos8 re8 | % c.37
      sols,8 la8 si8 mi,8 fas8 sols8 las8 si8 dos8     | % c.38
      re8 sol8 fas8 mis8 sols8 dos,8~dos8 si8 la8      | % c.39
      sols8 la8 si8 dos8 re8 mi8 fas8 sols8. la16}     | % c.40
    }
    {                         % A  (tresillos: nota original + notas del acorde)
      \tuplet 3/2 4 { la4. mi4 mi8 fas8 mi8 fas8       | % c.37
      mi4. re4. dos8 r8 las8                           | % c.38
      si4 re8 dos4 mis8 fas4.                          | % c.39
      mi4 sols,8 la8 si8 dos8 re4. }                   | % c.40
    }
    \vacio                              % X
    \vacio                              % Y

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 6 · cc. 41–48                                  ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 11 · cc. 41–44 · S (semicorcheas) + A
 \bloque
     {                              % S
      la4 la,16 dos16 mi16 sols16 la,16 dos16 re16 fas16                       | % c.41
      sols,16 si16 re16 fas16 si,16 re16 fas16 sols16 las16 dos,16 fas16 las16 | % c.42
      si16 fas,16 si16 re16 mi16 mi,16 sols16 dos16 fas16 la,16 si16 fas'16    | % c.43
      mi16 mi,16 la16 dos16 mi16 mi,16la16 si16 mi16 mi,16 sols16 re'16        | % c.44
    }
     {
      dos4 r2                                                                  | % c.41
      r2.                                                                      | % c.42
      r2.                                                                      | % c.43
      r2.                                                                      | % c.44
    }                             % A
    \vacio                              % X
    \vacio                              % Y

  %% ── Bloque 12 · cc. 45–48 · S + A
         \bloque
     {                              % S
      dos8 dos16 re16 mi8 re16 mi16 fas8 mi16 fas16                         | % c.45
      sols4 r2                                                              | % c.46
      r8 si16 la16 sols16 mis16 dos16 si16 la16 re16 dos16 si16             | % c.47
      la16 mi'16 dos16 si16 la16 mi'16 si16 la16 sols16 re'16 fas,16 sols16 | % c.48
    }
     {                              % A
      r2.                                                                   | % c.45
      r8 mi16 fas16 sols8 fas16 sols16 las8 sols16 las16                    | % c.46
      si4 mis,4 fas4                                                        | % c.47
      mi2~mi8 re8                                                           | % c.48
    }
    \vacio                              % X
    \vacio                          % Y

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 7 · cc. 49–56                                  ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 13 · cc. 49–52 · tema en S + dúo en el pentagrama del bajo (voz X) ─
  \bloque
         {                              % S
      la4 la4 re4                          | % c.49
      mi2 fas4                             | % c.50
      si,4 dos4 re4                        | % c.51
      mi2.                                 | % c.52
    }
\vacio                              % A
    \fixed do {                         % X  (dúo con el bajo, en el pentagrama de abajo)
      \xInf r4 la8 mi8 fas8 la8            | % c.49
      si8 mi8 dos8 la16 sol16 fas8 re'8    | % c.50
      si4 las4 si8 la8                     | % c.51
      la4 sols8 si8 la8 sols8              | % c.52
    }
    \vacio                          % Y

  %% ── Bloque 14 · cc. 53–56 · tema en S + variación del bajo en semicorcheas ─
  \bloque
    {                                   % S
      la,2 re4                             | % c.53
      mi2 fas4                             | % c.54
      si,4 dos4 re4                        | % c.55
      mi2.                                 | % c.56
    }
    \vacio                              % A
    \vacio                              % X
    \vacio                              % Y

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 8 · cc. 57–64                                  ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 15 · cc. 57–60 · S + A ─
  \bloque
    {                                   % S  (el tema)
      la,2 re4                                   | % c.57
      mi2 fas4                                   | % c.58
      si,4 dos4 re4                              | % c.59
      mi2.                                       | % c.60
    }
    {
      dos4 dos8 mi8 fas8 la8                     | % c.57
      sol16 la16 sol16 fas16 mi4 la8 si,16 dos16 | % c.58
      re8 sol8 fas8 mi8 re8 fas8                 | % c.59
      la,8 sols16 la16 si8 la8 sols8 re'8        | % c.60
    }                             % A
    \vacio                              % X
    \vacio                              % Y

  %% ── Bloque 16 · cc. 61–64 · S + A (bajo en tresillos) ─
  \bloque
    {                                   % S  (el tema)
      la,2 re4                             | % c.61
      mi2 fas4                             | % c.62
      si,4 dos4 re4                        | % c.63
      mi2.                                 | % c.64
    }
    {                                   % A  (tresillos)
      \tuplet 3/2 4 { dos2. re4.           | % c.61
      la'4. sols4 si8 fas8 sols8 mi8       | % c.62
      fas4 sols8 la8 dos,8 mi8 la4.        | % c.63
      si4.~ si8 la8 sols8 sols8 si,8 re8 } | % c.64
    }
    \vacio                              % X
    \vacio                              % Y

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 9 · cc. 65–72                                  ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 17 · cc. 65–68 · S + A (bajo de quintas, 1ª vez) ─
      \bloque
    {
      mi4 la8 mi8 fas16 mi16 re16 dos16                 | % c.65
      si8 mi16 fas16 sols8 re8 mi16 re16 dos16 si16     | % c.66
      la8 re16 mi16 fas8 dos8 res16 fas16 mi16 res16    | % c.67
      mi16 re16 dos8 si16 dos16 re8 sols,16 la16 si8    | % c.68
    }                            % S
      {
      dos4 r16 mi16 fas16 sols16 la16 sols16 fas16 mi16 | % c.65
      re4 r16 fas16 sols16 la16 sols16 fas16 mi16 re16  | % c.66
      dos4 r16 mi16 fas16 sols16 fas8 sols16 la16       | % c.67
      sols8 la8 sols8 fas8 si,8 re8                     | % c.68
    }                                       % A
    \vacio                              % X
    \vacio                              % Y

  %% ── Bloque 18 · cc. 69–72 · S + A (bajo de quintas, 2ª vez) ─
    \bloque
    {
      la4 dos8 la8 fas8 re'16 dos16                                      | % c.69
      si16 la16 sols16 la16 si8 sols8 mi8 dos'16 si16                    | % c.70
      la16 sols16 fas16 sols16 la8 fas8 res8 si'16 la16                  | % c.71
      sols16 fas16 mi16 fas16 sols16 fas16 mi16 fas16 sols8 fas16 sols16 | % c.72
    }                            % S
    {
      dos8 re8 mi8 dos8 re4                                              | % c.69
      re16 dos16 si8 r16 re16 dos16 si16 dos4                            | % c.70
      dos16 si16 la8 r16 dos16 si16 la16 si4                             | % c.71
      si16 la16 sols16 la16 si16 la16 sols16 la16 si8 la16 si16          | % c.72
    }                           % A
    \vacio                              % X
    \vacio    

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 10 · cc. 73–80                                 ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 19 · cc. 73–76 · S + A · bajo de quintas hacia Fa# menor ─
\bloque
         {                              % S
      la4 dos,8 mi8 fas8 la8~                     | % c.73
      la8 sol8 si,8 re8 mi8 sol8~                 | % c.74
      sol8 fas8 las,8 dos8 re8 fas8               | % c.75
      mis4 fas8 la8 sols8 mis'8                   | % c.76
    }
{                                   % A
      dos4 r4 re8 dos8                            | % c.73
      si4 r4 dos8 si8                             | % c.74
      las4 r4 si8 la8                             | % c.75
      sols8 dos8 res8 fas8 mis16 res16 dos16 si16 | % c.76
    }
    \vacio                              % X
    \vacio                          % Y

  %% ── Bloque 20 · cc. 77–80 · S + A · Fa# menor (celulamenor) ─
\bloque
         {                              % S
      fas8 mi16 re16 dos8 si8 la8 sols8    | % c.77
      la8 dos8 re8 la8 sols8 si8           | % c.78
      dos8 si8 mi4 re4                     | % c.79
      dos4 r8 dos16 dos16 dos8 dos16 dos16 | % c.80
    }
{                                   % A
      la4 r4 mis'4                         | % c.77
      fas8 mis8 fas4 re8 sols,8            | % c.78
      sols'4 dos,8 mi8 sols8 fas8          | % c.79
      mis4 r2                              | % c.80
    }
    \vacio                              % X
    \vacio                          % Y

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 11 · cc. 81–88                                 ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 21 · cc. 81–84 · S + A (A en tresillos) · Fa# menor
  \bloque
    {                                   % S
      la'2 sols4                                               | % c.81
      fas2.                                                    | % c.82
      mi2 re4                                                  | % c.83
      dos4 res mis                                                    | % c.84
    }
    {                                   % A  (tresillos)
      \tuplet 3/2 4 { fas4 sols8 la8 sols8 fas8 mis8 res8 mis8 | % c.81
      \omit TupletNumber fas8 dos8 si8 la8 si8 dos8 re8 si8 la8                  | % c.82
      \aInf sols8 la8 si8 dos8 la8 sols8 fas8 sols8 fas8             | % c.83
      mis8 res mis fas mis fas sols dos si }                                      | % c.84
    }
    \vacio                              % X
    \vacio                              % Y

  %% ── Bloque 22 · cc. 85–88 · S + A en tresillos · Fa# menor (c.88 en silencio)
  \bloque
    {                                   % S  (tresillos)
      \tuplet 3/2 4 { fas4. fas8 mis8 fas8 mi8 la,8 mi'8     | % c.85
      fas8 re8 dos8 re8 do8 re8~ re8 mi16 fas sol8          | % c.86
      sol fas sol la fas do re si sol             | % c.87
      mis4. }     r8 dos'16 dos dos8 dos16 dos                                            | % c.88
    }
    {                                   % A  (tresillos)
      \aSup \undo \omit TupletNumber \tuplet 3/2 4 { la8 la' sols8 la8 sols8 la8 sols8 mi8 dos8 | % c.85
      re8 fas8 mi8 fas8 mi8 fas8 re8 si sol8               | % c.86
      do8 re si do re la' sol re si                            | % c.87
        sols4.\prall} r4 r4                                 | % c.88
    }
    \vacio                              % X
    \vacio                              % Y

  %% ╔═════════════════════════════════════════════════════════╗
  %% ║  SISTEMA 12 · cc. 89–96                                 ║
  %% ╚═════════════════════════════════════════════════════════╝

  %% ── Bloque 23 · cc. 89–92 · S + 4ª voz (X e Y en el pentagrama del bajo, cc. 90–92) · vuelta a La
  \bloque
         {                              % S
      dos8 la8 la8 fas8 sols16 la16 sols16 la16                                 | % c.89
      sol16 dos,16 sol'16 dos,16 re16 fas16 fas16 la16 si16 res,16 si'16 res,16 | % c.90
      mi16 sol16 sol16 si16 dos16 mi, sol dos re fas16 mi16 re16       | % c.91
      dos8 r8 r16 re16 dos16 si16 la8. r16                                      | % c.92
    }
\vacio                              % A
    \fixed do {                         % X  (4ª voz, en el pentagrama del bajo)
      \xInf \voiceThree s2.                                                     | % c.89
      mi4 fas4 fas4                                                             | % c.90
      sol4 mi4 r4                                                               | % c.91
      dos'2 res'8. r16                                                          | % c.92
    }
    {                               % Y
      r2. \yInf                                                                 | % c.89
      sol'4 fas4 la4                                                            | % c.90
      sol4 sol4 fas8 \ySup sol'16 fas16                                         | % c.91
      mis2 fas8. r16                                                            | % c.92
    }

  %% ── Bloque 24 · cc. 93–96 · final: arpegios descendentes sobre Si–Do#–Re–Mi
  \bloque
    \fixed do {                         % S
      \voiceOne r4 si''16 sols''16 fas''16 re''16 si'16 sols'16 fas'16 re'16         | % c.93
      r4 si''16 sols''16 mis''16 dos''16 si'16 sols'16 mis'16 dos'16                 | % c.94
      r4 la''16 fas''16 re''16 la'16 si'16 fas'16 re'16 si'16                        | % c.95
      r8. si''16 si''16 sols''16 mi''16 si'16 mi''16 sols''16 si''16 mi'''32 re'''32 | % c.96
    }
    \fixed do {                         % A
      \aSup s2.                                                                      | % c.93
      s2.                                                                            | % c.94
      s2.                                                                            | % c.95
      s2.                                                                            | % c.96
    }
    \vacio                              % X
    \vacio                              % Y

  %% c.97 · La mayor: La2 (bajo) · La3 Mi4 · La4 Mi5 tenidos · Do#6 tenido
  %%        (fuera de bloque: un solo compás)
  \tag #'S \fixed do { dos'''2.| }  % c.97  Do#6 tenido
  \tag #'A \fixed do { <la' mi''>2. | }                     % c.97  La4 + Mi5 tenidos
  \tag #'X \fixed do { <la mi'>2. | }                       % c.97  La3 + Mi4 tenidos (pentagrama del bajo)
  \tag #'Y { s2. | }                                          % c.97
}
