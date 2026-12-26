%% ===========================================================
%%  voces.ly — AQUÍ SE COMPONE
%%  26 bloques de 4 compases (cc. 1–104) + compás final (c.105).
%%  2 bloques = 1 sistema de 8 compases · 4 sistemas por página.
%%
%%  \bloque {S} {A} {X} {Y}   las 4 voces, siempre en este orden
%%    · voz que calla: \vacio      · un compás por línea:  ... | % c.N
%%    · cada voz mide 4 compases (si no, LilyPond avisa: "voz A: 3 compases…")
%%  Alturas: \relative = cerca de la nota anterior de ESA voz (ajusta con ' ,)
%%           \fixed do = absolutas (do' = Do4, la' = La4, dos'' = Do#5)
%%  Pentagrama: \aInf \aSup \xInf \xSup \yInf \ySup (vale hasta el siguiente)
%%  La mayor: escribe las alteradas (fas dos sols).
%% ===========================================================

material = {

  %% ═══ SISTEMA 1 · cc. 1–8 ═════════════════════════════════
  %% ── Bloque 1 · cc. 1–4 · S + A
  \bloque
    {                                  % S
      %mi8 dos si re sols, si
      dos4 la4 fas'4                 | % c.1
      si,4 mi8 re8 dos4              | % c.2
      re4 mi4 fas4                   | % c.3
      mi4 re4 dos8 si8               | % c.4
    }
    {                                  % A
      mi4 dos4 re8 la'8              | % c.1
      sols2 la4                      | % c.2
      si4 la4 la,8 si16 la16         | % c.3
      sols8 la8 sols8 la8~ la8 sols8 | % c.4
    }
    \vacio \vacio                      % X Y

  %% ── Bloque 2 · cc. 5–8 · S + A
  \bloque
    {                                                                   % S
      %mi8 dos si re sols, si
      dos4 la4 fas'4                                                  | % c.5
      si,4 mi8 re8 \tuplet 3/2 { dos4 si16 dos16 }                    | % c.6
      re4 \tuplet 3/2 { mi4 re16 mi16 } fas4~                         | % c.7
      fas16 mi16 re16 fas16 mi16 re16 dos16 mi16 re16 dos16 si16 la16 | % c.8
    }
    {                                                                   % A
      la4 dos4 re8 la'8                                               | % c.5
      sols2 la4                                                       | % c.6
      si4 la4 la,8 si16 la16                                          | % c.7
      sols4 la4 sols16 la16 si16 dos16                                | % c.8
    }
    \vacio \vacio                                                       % X Y

  %% ═══ SISTEMA 2 · cc. 9–16 ════════════════════════════════
  %% ── Bloque 3 · cc. 9–12 · S + A
  \bloque
    {                                  % S
      la4 la'8 sols8 fas4~           | % c.9
      fas4 mi4 re8 dos8              | % c.10
      re4 dos4 si4~                  | % c.11
      si4 la4 si4                    | % c.12
    }
    {                                  % A
      dos4 r4 r8 la'8                | % c.9
      sols8 fas8 sols8 si8 la4~      | % c.10
      la8 sols8 la8 mi8 fas8 re8     | % c.11
      sols,8 si8 dos8 mi8 sols4      | % c.12
    }
    \vacio \vacio                      % X Y

  %% ── Bloque 4 · cc. 13–16 · S + A
  \bloque
    {                                          % S
      la8 la16 si16 dos8 re16 mi16 fas4      | % c.13
      r8 mi16 fas16 sols8 la16 si16 la4~     | % c.14
      la4 sols4 fas4                         | % c.15
      mi8 fas8 sols8 si,8 mi8 re8            | % c.16
    }
    {                                          % A
      la8 r8 r4 r8 si,16 la16                | % c.13
      sols4 r4 r8 fas'16 mi16                | % c.14
      re8 mi16 fas16 mi8 sols16 la16 si8 la8 | % c.15
      sols8 r8 r4 sols4                      | % c.16
    }
    \vacio \vacio                              % X Y

  %% ═══ SISTEMA 3 · cc. 17–24 ═══════════════════════════════
  %% ── Bloque 5 · cc. 17–20 · S + A
  \bloque
    {                                          % S
      dos8 dos16 si16 dos8 la8 dos8 la8      | % c.17
      sols8 mi'16 re16 mi8 sols,8 mi'8 la,8  | % c.18
      re8 la8 mi'8 sols,8 fas'8 fas,8        | % c.19
      sols8 si'16 la16 si8 sols8 mi8 re8     | % c.20
    }
    {                                          % A
      la8 r8 mi4 fas4                        | % c.17
      mi4 re4 dos4                           | % c.18
      si4 la8 si8 la8 re16 dos16             | % c.19
      si8 sols'16 fas16 sols8 si8 sols8 fas8 | % c.20
    }
    \vacio \vacio                              % X Y

  %% ── Bloque 6 · cc. 21–24 · S + A
  \bloque
    {                                                                       % S
      dos8 r8 la'8 sol8 fas8 r8                                           | % c.21
      r16 dos16 si16 dos16 mi16 dos16 re16 mi16 las,16 fas16 sols16 las16 | % c.22
      si16 re16 dos16 re16 mi16 mi16 re16 mi16 fas16 mi16 re16 dos16      | % c.23
      si8 r8 r16 la16 si16 dos16 si16 la16 sols16 si16                    | % c.24
    }
    {                                                                       % A
      mi8 la8 dos4 r16 re,16 mi16 fas16                                   | % c.21
      sol4 dos,4 fas8 mi8                                                 | % c.22
      re4 la4 r4                                                          | % c.23
      r16 sols16 la16 si16 dos16 dos16 re16 mi16 re16 dos16 si16 re16     | % c.24
    }
    \vacio \vacio                                                           % X Y

  %% ═══ SISTEMA 4 · cc. 25–32 ═══════════════════════════════
  %% ── Bloque 7 · cc. 25–28 · S en semicorcheas + A
  \bloque
    {                                                                               % S
      la8 dos16 mi,16 dos'16 mi,16 dos'16 mi,16 dos'16 fas,16 dos'16 fas,16       | % c.25
      si16 sols16 si16 sols16 mi'16 sols,16 mi'16 sols,16 mi'16 la,16 mi'16 la,16 | % c.26
      re16 la16 re16 la16 mi'16 sols,16 mi'16 sols,16 fas'16 fas,16 si16 fas'16   | % c.27
      mi16 sols,16 fas16 sols16 mi'16 la,16 mi16 mi'16 re16 fas,16 sols16 re'16   | % c.28
    }
    {                                                                               % A
      dos8 r8 la2                                                                 | % c.25
      r4 mi'8 re8 dos4                                                            | % c.26
      si2.                                                                        | % c.27
      si4 dos4 si8 mi8                                                            | % c.28
    }
    \vacio \vacio                                                                   % X Y

  %% ── Bloque 8 · cc. 29–32 · S + A
  \bloque
    {                                                     % S
      dos4 la'8 sol8 fas8 mi8                           | % c.29
      mi8 re8 dos8 mi8 las,8. fas'16                    | % c.30
      fas16 mi16 re8 mi16 re16 dos8 la16 si32 dos32 re8 | % c.31
      re16 dos16 si8 dos16 si16 la8 si16 la8 sols16     | % c.32
    }
    {                                                     % A
      mi4 r4 la4                                        | % c.29
      sol8 fas8 mi8 sol8 fas8 dos8                      | % c.30
      re16 dos16 si8 sols'16 fas16 mi8 fas8 fas,8       | % c.31
      fas'16 mi16 re8 mi16 re16 dos8 re16 mi16 si8      | % c.32
    }
    \vacio \vacio                                         % X Y

  %% ═══ SISTEMA 5 · cc. 33–40 ═══════════════════════════════
  %% ── Bloque 9 · cc. 33–36 · S + A
  \bloque
    {                                                     % S
      la4 la'8 sol8 fas8 mi8                            | % c.33
      mi8 re8 dos8 mi8 las,8. fas'16                    | % c.34
      fas16 mi16 re8 mi16 re16 dos8 la16 si32 dos32 re8 | % c.35
      sols,2 sols'4\prall                               | % c.36
    }
    {                                                     % A
      dos4 r4 la'4                                      | % c.33
      sol8 fas8 mi8 sol8 fas8 dos8                      | % c.34
      re16 dos16 si8 sols'16 fas16 mi8 fas8 fa8         | % c.35
      r8 si,8 mi8 re16 dos16 re8 dos16 si16             | % c.36
    }
    \vacio \vacio                                         % X Y

  %% ── Bloque 10 · cc. 37–40 · S + A
  \bloque
    {                                    % S
      la4 sols8 sol8 fas8 fa8          | % c.37
      mi4 mib8 re8 dos4                | % c.38
      re4 mi8 mis8 fas4                | % c.39
      mi4 re4 dos4                     | % c.40
    }
    {                                    % A
      dos4 r8 si'8 la4                 | % c.37
      sols8 sol8 fas8 fa8 la4~         | % c.38
      la8 sols8~ sols4 fas8 la8        | % c.39
      sols8 sol8 fas8 sols8 la8 sols8~ | % c.40
    }
    \vacio \vacio                        % X Y

  %% ═══ SISTEMA 6 · cc. 41–48 ═══════════════════════════════
  %% ── Bloque 11 · cc. 41–44 · S + A
  \bloque
    {                                        % S
      dos8 mi8 dos8 sols8 fas8 fas'8       | % c.41
      fas8 sols,8 mi'8 sols,8 mi'8 la,8    | % c.42
      re8 si'8 la8 mi8 fas8 dos'8          | % c.43
      dos2 si4                             | % c.44
    }
    {                                        % A
      sols4 mi8 si8 la4                    | % c.41
      r4 dos4 dos4                         | % c.42
      r4 mi4 la4                           | % c.43
      la8 mi8 fas8 sols16 la16 sols4\prall | % c.44
    }
    \vacio \vacio                            % X Y

  %% ── Bloque 12 · cc. 45–48 · S y A en tresillos
  \bloque
    {                                                    % S
      \tuplet 3/2 4 { la4. dos,8 si8 dos8 re8 dos8 re8 | % c.45
      sols,8 la8 si8 mi,8 fas8 sols8 las8 si8 dos8     | % c.46
      re8 sol8 fas8 mis8 sols8 dos,8~dos8 si8 la8      | % c.47
      sols8 la8 si8 dos8 re8 mi8 fas8 sols8. la16}     | % c.48
    }
    {                                                    % A
      \tuplet 3/2 4 { la4. mi4 mi8 fas8 mi8 fas8       | % c.45
      mi4. re4. dos8 r8 las8                           | % c.46
      si8 r8 re8 dos8 r8 mis8 fas4.                    | % c.47
      mi4 sols,8 la8 si8 dos8 re4. }                   | % c.48
    }
    \vacio \vacio                                        % X Y

  %% ═══ SISTEMA 7 · cc. 49–56 ═══════════════════════════════
  %% ── Bloque 13 · cc. 49–52 · S en semicorcheas + A
  \bloque
    {                                                                            % S
      la4 la,16 dos16 mi16 sols16 la,16 dos16 re16 fas16                       | % c.49
      sols,16 si16 re16 fas16 si,16 re16 fas16 sols16 las16 dos,16 fas16 las16 | % c.50
      si16 fas,16 si16 re16 mi16 mi,16 sols16 dos16 fas16 la,16 si16 fas'16    | % c.51
      mi16 mi,16 la16 dos16 mi16 mi,16la16 si16 mi16 mi,16 sols16 re'16        | % c.52
    }
    {                                                                            % A
      dos4 r2                                                                  | % c.49
      r2.                                                                      | % c.50
      r2.                                                                      | % c.51
      r2.                                                                      | % c.52
    }
    \vacio \vacio                                                                % X Y

  %% ── Bloque 14 · cc. 53–56 · S + A
  \bloque
    {                                                                         % S
      dos8 dos16 re16 mi8 re16 mi16 fas8 mi16 fas16                         | % c.53
      sols4 r2                                                              | % c.54
      r8 si16 la16 sols16 mis16 dos16 si16 la16 re16 dos16 si16             | % c.55
      la16 mi'16 dos16 si16 la16 mi'16 si16 la16 sols16 re'16 fas,16 sols16 | % c.56
    }
    {                                                                         % A
      r2.                                                                   | % c.53
      r8 mi16 fas16 sols8 fas16 sols16 las8 sols16 las16                    | % c.54
      si4 mis,4 fas4                                                        | % c.55
      mi2~mi8 re8                                                           | % c.56
    }
    \vacio \vacio                                                             % X Y

  %% ═══ SISTEMA 8 · cc. 57–64 ═══════════════════════════════
  %% ── Bloque 15 · cc. 57–60 · tema en S + dúo X en el pentagrama del bajo
  \bloque
    {                                     % S
      la4 la4 re4                       | % c.57
      mi2 fas4                          | % c.58
      si,4 dos4 re4                     | % c.59
      mi2.                              | % c.60
    }
    \vacio                                % A
    \fixed do {                           % X
      \xInf r4 la8 mi8 fas8 la8         | % c.57
      si8 mi8 dos8 la16 sol16 fas8 re'8 | % c.58
      si4 las4 si8 la8                  | % c.59
      la4 sols8 si8 la8 sols8           | % c.60
    }
    \vacio                                % Y

  %% ── Bloque 16 · cc. 61–64 · tema en S + bajo en semicorcheas
  \bloque
    {                                  % S
      la,2 re4                       | % c.61
      mi2 fas4                       | % c.62
      si,4 dos4 re4                  | % c.63
      mi2.                           | % c.64
    }
    \vacio \vacio \vacio               % A X Y

  %% ═══ SISTEMA 9 · cc. 65–72 ═══════════════════════════════
  %% ── Bloque 17 · cc. 65–68 · tema en S + A
  \bloque
    {                                              % S
      la,2 re4                                   | % c.65
      mi2 fas4                                   | % c.66
      si,4 dos4 re4                              | % c.67
      mi2.                                       | % c.68
    }
    {                                              % A
      dos4 dos8 mi8 fas8 la8                     | % c.65
      sol16 la16 sol16 fas16 mi4 la8 si,16 dos16 | % c.66
      re8 sol8 fas8 mi8 re8 fas8                 | % c.67
      la,8 sols16 la16 si8 la8 sols8 re'8        | % c.68
    }
    \vacio \vacio                                  % X Y

  %% ── Bloque 18 · cc. 69–72 · tema en S + A en tresillos (bajo en tresillos)
  \bloque
    {                                      % S
      la,2 re4                           | % c.69
      mi2 fas4                           | % c.70
      si,4 dos4 re4                      | % c.71
      mi2.                               | % c.72
    }
    {                                      % A
      \tuplet 3/2 4 { dos2. re4.         | % c.69
      la'4. sols4 si8 fas8 sols8 las8    | % c.70
      fas4 sols8 la8 dos,8 mi8 la4.      | % c.71
      si4. la8 si8 la8  sols8 si,8 re8 } | % c.72
    }
    \vacio \vacio                          % X Y

  %% ── (bloque comentado, desactivado: no suena ni cuenta como bloque)
  % \bloque
  %   {                                                  % S
  %     mi4 la8 mi8 fas16 mi16 re16 dos16              | % c.73
  %     si8 mi16 fas16 sols8 re8 mi16 re16 dos16 si16  | % c.74
  %     la8 re16 mi16 fas8 dos8 res16 fas16 mi16 res16 | % c.75
  %     mi16 re16 dos8 si16 dos16 re8 sols,16 la16 si8 | % c.76
  %   }
  %   {                                                  % A
  %     dos'4 r8 dos16 si16 la16 sols16 fas8~          | % c.73
  %     fas16 sols16 r8 r8 si16 la16 sols16 fas16 mi8~ | % c.74
  %     mi16 fas16 r8 r8 la16 sols16 fas8 sols16 la16  | % c.75
  %     sols8 la8 sols8 fas8 si,8 re8                  | % c.76
  %   }
  %   \vacio \vacio                                      % X Y

  %% ═══ SISTEMA 10 · cc. 73–80 ══════════════════════════════
  %% ── Bloque 19 · cc. 73–76 · S + A · bajo de quintas (2ª vez)
  \bloque
    {                                                                      % S
      mi4 dos8 la8 fas8 re'16 dos16                                     | % c.73
      si16 la16 sols16 la16 si8 sols8 mi8 dos'16 si16                    | % c.74
      la16 sols16 fas16 sols16 la8 fas8 mi16 res16 si'16 la16            | % c.75
      sols16 fas16 mi16 fas16 sols16 fas16 mi16 fas16 sols8 fas16 sols16 | % c.76
    }
    {                                                                      % A
      dos4 r16 re16 dos16 mi16 re8 fas8~                                 | % c.73
      fas8 r8 r16 dos16 si16 re16  dos8 mi8~                              | % c.74
      mi8 r8 r16 si16 la16 dos16 si8 r8                                  | % c.75
      si16 la16 sols16 la16 si16 la16 sols16 la16 si8 la16 si16          | % c.76
    }
    \vacio \vacio                                                          % X Y

  %% ── Bloque 20 · cc. 77–80 · S + A · quintas hacia Fa# menor
  \bloque
    {                                               % S
      la4 dos,8 mi8 fas8 la8~                     | % c.77
      la8 sol8 si,8 re8 mi8 sol8~                 | % c.78
      sol8 fas8 las,8 dos8 re8 fas8               | % c.79
      mis4 fas8 la8 sols4                         | % c.80
    }
    {                                               % A
      dos4 r4 re8 dos8                            | % c.77
      si4 r4 dos8 si8                             | % c.78
      las4 r4 si8 la8                             | % c.79
      sols8 dos8 res8 fas8 mis16 res16 dos16 si16 | % c.80
    }
    \vacio \vacio                                   % X Y

  %% ═══ SISTEMA 11 · cc. 81–88 ══════════════════════════════
  %% ── Bloque 21 · cc. 81–84 · S + A
  \bloque
    {                                               % S
      la4 dos,8 mi8 fas8 la8~                     | % c.81
      la8 sol8 si,8 re8 mi8 sol8~                 | % c.82
      sol8 fas8 las,8 dos8 re8 fas8               | % c.83
      mis4 fas8 la8 sols8 mis'8                   | % c.84
    }
    {                                               % A
      dos4 r4 re8 dos8                            | % c.81
      si4 r4 dos8 si8                             | % c.82
      las4 r4 si8 la8                             | % c.83
      sols8 dos8 res8 fas8 mis16 res16 dos16 si16 | % c.84
    }
    \vacio \vacio                                   % X Y

  %% ── Bloque 22 · cc. 85–88 · S + A · Fa# menor
  \bloque
    {                                        % S
      fas8 mi16 re16 dos8 si8 la8 sols8    | % c.85
      la8 dos8 re8 la8 sols8 si8           | % c.86
      dos8 si8 mi4 re4                     | % c.87
      dos4 r8 dos16 dos16 dos8 dos16 dos16 | % c.88
    }
    {                                        % A
      la4 r4 mis'4                         | % c.85
      fas8 mis8 fas4 re8 sols,8            | % c.86
      sols'4 dos,8 mi8 sols8 fas8          | % c.87
      mis4 r2                              | % c.88
    }
    \vacio \vacio                            % X Y

  %% ═══ SISTEMA 12 · cc. 89–96 ══════════════════════════════
  %% ── Bloque 23 · cc. 89–92 · S + A en tresillos · Fa# menor
  \bloque
    {                                                             % S
      la'2 sols4                                                | % c.89
      fas2.                                                     | % c.90
      mi2 re4                                                   | % c.91
      dos4 res4 mis4                                            | % c.92
    }
    {                                                             % A
      \tuplet 3/2 4 { fas4 sols8 la8 sols8 fas8 mis8 res8 mis8  | % c.89
      \omit TupletNumber fas8 dos8 si8 la8 si8 dos8 re8 si8 la8 | % c.90
      \aInf sols8 la8 si8 dos8 la8 sols8 fas8 sols8 fas8        | % c.91
      mis8 res8 mis8 fas8 mis8 fas8 sols8 dos8 si8 }            | % c.92
    }
    \vacio \vacio                                                 % X Y

  %% ── Bloque 24 · cc. 93–96 · S y A en tresillos · Fa# menor
  \bloque
    {                                                                                              % S
      \tuplet 3/2 4 { fas4. fas8 mis8 fas8 mi8 la,8 mi'8                                         | % c.93
      fas8 re8 dos8 re8 do8 re8~ re8 mi16 fas16 sol8                                             | % c.94
      sol8 fas8 sol8 la8 re,8 fas8 sol8 si,8 re8                                                 | % c.95
      dos4. } r8 dos16 dos16 dos8 dos16 dos16                                                    | % c.96
    }
    {                                                                                              % A
      \aSup \undo \omit TupletNumber \tuplet 3/2 4 { la8 la'8 sols8 la8 sols8 la8 sols8 mi8 dos8 | % c.93
      re8 fas8 mi8 fas8 mi8 fas8 sol8 sol,8 re'8                                                 | % c.94
      do8 re8 si8 do8 fas8 mi8 re8 sol8 fas8                                                     | % c.95
      mis4.\prall} r4 r4                                                                         | % c.96
    }
    \vacio \vacio                                                                                  % X Y

  %% ═══ SISTEMA 13 · cc. 97–104 ═════════════════════════════
  %% ── Bloque 25 · cc. 97–100 · S + X e Y en el pentagrama del bajo · vuelta a La
  \bloque
    {                                                                             % S
      dos'8 la8 la8 fas8 sols16 la16 sols16 la16                                | % c.97
      sol16 dos,16 sol'16 dos,16 re16 fas16 fas16 la16 si16 res,16 si'16 res,16 | % c.98
      mi16 sol16 sol16 si16 dos16 mi,16 sol16 dos16 re16 fas,16 mi16 re16        | % c.99
      dos8 r8 r16 re'16 dos16 si16 la8. r16                                      | % c.100
    }
    \vacio                                                                        % A
    \fixed do' {                                                                   % X
      \xInf \voiceThree s2.                                                     | % c.97
      mi4 fas4 fas4                                                             | % c.98
      sol4 mi4 r4                                                               | % c.99
      dos'2 res'8. r16                                                          | % c.100
    }
    {                                                                             % Y
      r2.                                                                       | % c.97
      \yInf sol''4 fas4 la4                                                      | % c.98
      sol4 sol4 fas8 \ySup sol16 fas16                                         | % c.99
      mis2 fas8. r16                                                            | % c.100
    }

  %% ── Bloque 26 · cc. 101–104 · final: arpegios sobre Si–Do#–Re–Mi
  \bloque
    \fixed do {                                                                        % S
      \voiceOne r4 si''16 sols''16 fas''16 re''16 si'16 sols'16 fas'16 re'16         | % c.101
      r4 si''16 sols''16 mis''16 dos''16 si'16 sols'16 mis'16 dos'16                 | % c.102
      r4 la''16 fas''16 re''16 la'16 si'16 fas'16 re'16 si'16                        | % c.103
      r8. si''16 si''16 sols''16 mi''16 si'16 mi''16 sols''16 si''16 mi'''32 re'''32 | % c.104
    }
    \fixed do {                                                                        % A
      \aSup s2.                                                                      | % c.101
      s2.                                                                            | % c.102
      s2.                                                                            | % c.103
      s2.                                                                            | % c.104
    }
    \vacio \vacio                                                                      % X Y

  %% ── c.105 · acorde final de La mayor (fuera de bloque)
  \tag #'S \fixed do { dos'''2. | }      % c.105  Do#6
  \tag #'A \fixed do { <la' mi''>2. | }  % c.105  La4 + Mi5
  \tag #'X \fixed do { <la mi'>2. | }    % c.105  La3 + Mi4 (pentagrama del bajo)
  \tag #'Y { s2. | }                     % c.105
}
