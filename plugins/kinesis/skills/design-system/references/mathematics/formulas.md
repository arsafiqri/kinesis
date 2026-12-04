# Mathematical registry F01–F48

Use the declared model only within its domain. Determine units, actual referents, boundary and constraints before applying. Do not snap derived quantities to a preferred ratio.

## F01 — G04.2

`phi=(1+sqrt(5))/2`

- **Inputs:** dimensionless
- **Preconditions:** positive root
- **Boundaries:** phi²=phi+1; phi-1/phi=1

## F02 — G04.2

`s=b*phi^k`

- **Inputs:** b positive length/time/etc; k dimensionless
- **Preconditions:** anchor and exponent specified before selection
- **Boundaries:** s retains b unit; use constraints separately; full or half scale are candidates

## F03 — S02.1

`a=W/phi; b=W/phi²`

- **Inputs:** W>0, same unit
- **Preconditions:** net width after gaps/margins
- **Boundaries:** a+b=W; verify each intrinsic min, otherwise clamp feasible interval or reflow

## F04 — G04.2

`D=abs(ln(r/phi))`

- **Inputs:** r>0 dimensionless
- **Preconditions:** ordered ratio with positive terms
- **Boundaries:** zero at phi, not beauty/usability score

## F05 — G04.3

`x=min(U,max(L,candidate))`

- **Inputs:** same unit, L<=U
- **Preconditions:** scalar closed interval only
- **Boundaries:** if interval empty report infeasible; coupled constraints need solver

## F06 — G01.2

`x_device=x_css*DPR`

- **Inputs:** DPR>0, px
- **Preconditions:** simple mapping after transforms
- **Boundaries:** not browser AA or transformed origin proof

## F07 — G03.1

`Ri=Ro-d`

- **Inputs:** Ro,d>=0; d<=Ro; same unit
- **Preconditions:** uniform inset circular corners; fit box; include border
- **Boundaries:** when invalid use independent geometry; CSS normalization can alter radii

## F08 — G02.3

`A=r²*(1-pi/4)`

- **Inputs:** r>=0, area unit²
- **Preconditions:** square r by r minus quadrant
- **Boundaries:** not general curve area

## F09 — G05.3

`E=r*(1-pi/4)*r/Rpill`

- **Inputs:** r>=0; Rpill>0; same length units
- **Preconditions:** specific curved-edge compensation geometry; sign depends on side
- **Boundaries:** do not generalize beyond the defined geometry; evaluate label/icon configurations; Rpill must be the context-specific pill radius, not arbitrary outer radius; effect on perceived balance requires visual evidence. Do not infer sign or exact label placement from magnitude alone; check actual configuration and direction.

## F10 — G03.3

`r1+r2<=D`

- **Inputs:** nonnegative lengths
- **Preconditions:** two arcs sharing constrained segment in specified construction
- **Boundaries:** not sufficient for arbitrary path collisions; check actual geometry

## F11 — G02.2

`A_stroke≈path_length*stroke_width`

- **Inputs:** nonnegative lengths
- **Preconditions:** thin non-overlapping path approximation
- **Boundaries:** caps/joins/self-overlap/transform need corrections

## F12 — P02.1

`centroid_x=integral_A(x dA)/A`

- **Inputs:** A>0 finite
- **Preconditions:** area centroid of defined planar shape
- **Boundaries:** not optical center

## F13 — P02.1

`abs(delta_x)=W/6`

- **Inputs:** W>0
- **Preconditions:** triangle vertical base and opposite vertex at distance W, compare bbox midpoint
- **Boundaries:** sign depends on orientation; not universal optical offset

## F14 — G05.2

`Mb=(L-I)/2`

- **Inputs:** L,I nonnegative lengths
- **Preconditions:** icon centered on first line box, start-based reference
- **Boundaries:** negative result possible if icon larger; check clipping

## F15 — G05.2

`Mi=(C-I)/2`

- **Inputs:** C,I nonnegative lengths
- **Preconditions:** cap-relative center with correct baseline reference
- **Boundaries:** not actual ink, especially non-Latin Offset relative to cap-box start; line-box offset requires actual cap-box origin.

## F16 — G05.3

`Px=Py+(L-C)/2`

- **Inputs:** same units; resulting padding nonnegative
- **Preconditions:** symmetric cap model with compatible line and glyph metrics
- **Boundaries:** font metrics/asymmetry/multiline require alternate measurement

## F17 — G05.3

`Micon=Py-Px`

- **Inputs:** same unit
- **Preconditions:** negative margin for applicable text-icon configuration
- **Boundaries:** check logical direction, hit region and gap; icon-only separate

## F18 — G05.3

`Py=max(Py0,(Hmin-L)/2)`

- **Inputs:** L,Hmin,Py0>=0
- **Preconditions:** single-line button without border, hit follows height
- **Boundaries:** with borders subtract total border, with multiline measure actual content; check width separately

## F19 — G06.2

`O=max(0,W-D)`

- **Inputs:** W,D>=0
- **Preconditions:** equal square targets, aligned centers; D center distance
- **Boundaries:** different shapes require actual intersections Requires aligned centers along one axis with overlapping extent on other axis; it is not a 2D collision criterion.

## F20 — H03.3

`ID=log2(1+D/W)`

- **Inputs:** D>=0,W>0
- **Preconditions:** Shannon Fitts formulation; W on movement axis
- **Boundaries:** ID in bits not actual time

## F21 — H03.3

`MT=a+b*ID`

- **Inputs:** calibrated a,b in time units
- **Preconditions:** empirical task/device fit
- **Boundaries:** no invented coefficients; do not infer universal speed

## F22 — H03.2

`H=-sum(p_i*log2(p_i))`

- **Inputs:** p_i>=0,sum p=1; 0log0=0
- **Preconditions:** entropy of probability distribution
- **Boundaries:** log2(n) if equiprobable; not web reaction time

## F23 — S02.1

`Wmin=sum(widths)+sum(gaps)+p_left+p_right`

- **Inputs:** nonnegative lengths
- **Preconditions:** single row, gaps counted once
- **Boundaries:** include borders/scrollbar if consuming space

## F24 — S02.1

`w=(A-(n-1)*g)/n`

- **Inputs:** n positive integer,A>=0,g>=0
- **Preconditions:** equal tracks
- **Boundaries:** negative/undersized w infeasible; rounding distribution not independent Check A >= (n-1)*g before interpreting width as nonnegative.

## F25 — S02.1

`n=floor((A+g)/(wmin+g))`

- **Inputs:** A,g>=0,wmin>0
- **Preconditions:** uniform min width and gap
- **Boundaries:** n may be zero; max(1,n) is fallback only and requires min recheck

## F26 — S06.2

`deltaH=N2*L2-N1*L1+deltaP+deltaG`

- **Inputs:** N nonnegative integer; lengths
- **Preconditions:** uniform line boxes in each state
- **Boundaries:** add border/other content changes; measure variable lines

## F27 — S05.1

`N=floor(Havailable/Hrow)`

- **Inputs:** Havailable>=0,Hrow>0
- **Preconditions:** equal row heights with no gaps
- **Boundaries:** if gap g use floor((Havailable+g)/(Hrow+g)); check actual fit

## F28 — S02.3

`m(W)=b+(b*phi-b)*clamp((W-W0)/(W1-W0),0,1)`

- **Inputs:** b>=0,W1>W0; example b=16,W0=320,W1=640
- **Preconditions:** continuous margin interpolation
- **Boundaries:** A=W-2m is nondecreasing inside iff 2*b*(phi-1)<=W1-W0, strictly increasing iff <; require A>=0 and check gap/min changes. Equality yields zero slope.

## F29 — T02.1

`Wborder=Wcontent+Pl+Pr+Bl+Br`

- **Inputs:** nonnegative lengths
- **Preconditions:** content-box dimensions, no margin
- **Boundaries:** specified width under border-box is not Wcontent

## F30 — P04.2

`Y=0.2126*Rl+0.7152*Gl+0.0722*Bl`

- **Inputs:** linear sRGB channels in [0,1]
- **Preconditions:** WCAG relative luminance
- **Boundaries:** not OKLCH lightness

## F31 — P04.2

`CR=(max(Y1,Y2)+0.05)/(min(Y1,Y2)+0.05)`

- **Inputs:** Y in [0,1]
- **Preconditions:** actual adjacent opaque or composited colors
- **Boundaries:** no rounding before threshold; gradients need relevant samples

## F32 — P04.3

`C=alpha*Cf+(1-alpha)*Cb`

- **Inputs:** alpha in [0,1], same compositing color space
- **Preconditions:** opaque background per channel
- **Boundaries:** general layered alpha requires correct alpha/space; inspect actual rendering

## F33 — D04.1

`x=x0+(x1-x0)*E(u)`

- **Inputs:** u in [0,1], E endpoints 0,1
- **Preconditions:** normalized interpolation
- **Boundaries:** validate all intermediate constraints

## F34 — D05.1

`E(u)=3*u²-2*u³`

- **Inputs:** u in [0,1]
- **Preconditions:** smoothstep illustration
- **Boundaries:** not generic CSS ease

## F35 — D05.2

`v=(x1-x0)*6*u*(1-u)/T`

- **Inputs:** T>0 seconds if px/s
- **Preconditions:** Derivative with respect to physical time of F34 smoothstep; u=t/T; T>0.
- **Boundaries:** endpoint v=0, does not preserve previous velocity automatically

## F36 — T06.1

`Tf=1000/f`

- **Inputs:** f>0 Hz
- **Preconditions:** nominal refresh interval ms
- **Boundaries:** not available app work budget or measured frame latency

## F37 — C05.1

`N=product(n_i)`

- **Inputs:** positive integer choice counts
- **Preconditions:** independent theoretical dimensions
- **Boundaries:** filter constraints, do not equate count with originality; dependent choices cannot be counted as independent feasible combinations.

## F38 — T03.1

`sx=Wviewport/WviewBox`

- **Inputs:** positive viewBox and viewport dimensions
- **Preconditions:** horizontal SVG ratio
- **Boundaries:** preserveAspectRatio changes final scale/translation For uniform meet use min(sx,sy); slice max(sx,sy); none independent; include viewBox origin and alignment translation.

## F39 — P03.1

`M=A*d`

- **Inputs:** area and distance
- **Preconditions:** analogy to geometric moment only
- **Boundaries:** not validated aesthetic metric

## F40 — G03.1

`e=abs(Ro-Ri-d)`

- **Inputs:** same units
- **Preconditions:** valid F07 geometry
- **Boundaries:** residual tolerance declared; does not prove optical quality

## F41 — G03.2

`Ri=12-d if 0<=d<=6; 6 if 6<d<=15; 6+(d-15)*6/9 if 15<d<=24; 12 if d>24`

- **Inputs:** d>=0, illustrated units
- **Preconditions:** Illustrative piecewise curve for card and independent radius 12, minimum radius 6 and transition onset 15 in the same units. These are chosen model parameters, not universal constants.
- **Boundaries:** linear interpolation is a chosen local model; derive new breakpoints for other geometry

## F42 — G04.2

`D=abs(ln(x/(b*phi^k)))`

- **Inputs:** x,b>0 same units, k predeclared
- **Preconditions:** deviation from candidate scale
- **Boundaries:** no aesthetic score or retrospective exponent fitting

## F43 — G06.3

`overlap=max(0,min(a_end,b_end)-max(a_start,b_start))`

- **Inputs:** ordered interval endpoints
- **Preconditions:** 1D target/occlusion intersection; 2D needs both axes
- **Boundaries:** scroll correction requires actual room and focus checks 2D axis-aligned rectangular intersection area = overlap_x * overlap_y; for multiple occluders use union, not raw sum.

## F44 — P04.2

`linear(c)=c/12.92 if c<=0.04045 else ((c+0.055)/1.055)^2.4`

- **Inputs:** normalized sRGB c in [0,1]
- **Preconditions:** WCAG luminance conversion
- **Boundaries:** do not apply to OKLCH directly

## F45 — P04.1

`L_n=L0+deltaL*phi^n`

- **Inputs:** L0 in [0,1]; deltaL signed; n dimensionless; final lightness must be in [0,1]
- **Preconditions:** OKLCH exploratory palette
- **Boundaries:** if outside range revise interval; gamut mapping needed Out-of-range candidates can be generated but are not valid final OKLCH lightness.

## F46 — P04.1

`C_n=C0*phi^n`

- **Inputs:** C0>=0, n dimensionless
- **Preconditions:** OKLCH chroma candidate
- **Boundaries:** target gamut depends on L,H; no direct RGB channel multiplication

## F47 — P05.1

`blur_n=blur0*phi^n; offset_n=offset0*phi^n`

- **Inputs:** blur0>=0; signed offset0 allowed; same length units; n dimensionless; opacity separate
- **Preconditions:** shadow parameter candidates
- **Boundaries:** Gaussian sigma not identical CSS blur; evaluate visual and runtime Blur anchor nonnegative; offset may be signed or zero, scale magnitude while preserving intended direction.

## F48 — D05.2

`x(u)=(2u³-3u²+1)x0+(u³-2u²+u)T*v0+(-2u³+3u²)x1+(u³-u²)T*v1`

- **Inputs:** T>0 seconds, u∈[0,1], velocities length/s
- **Preconditions:** cubic Hermite endpoint position and velocity
- **Boundaries:** check interior extrema, overshoot, acceleration and geometry; C1 not C2

## Derivation methods for boundary-sensitive formulas

- F10: on a shared segment of length D, the opposing arc tangency extents must sum to no more than D; equality permits contact but does not prove absence of other path intersections. Inspect the remaining geometry and tangent continuity.
- F12: for area with height h(x), integrate area A=∫h(x)dx and first moment Mx=∫xh(x)dx. Divide Mx/A for positive finite area; compute y moment separately. An area centroid is not optical balance or ink center.
- F22: sum only positive probability terms using base-2 log, interpret zero terms by their limit. Normalize only if weights truly represent a distribution. Entropy cannot establish reaction time or usability.
- F33: use normalized u and an easing E with required endpoints; for smoothstep E=3u²−2u³, E′=6u(1−u) establishes monotonicity on [0,1]. Check bounds and derivatives for any other easing; overshooting easing is not automatically invalid if allowed by actual constraints.
- F41: construct a constrained concentric radius, a minimum plateau if appropriate, and a transition to an independent radius. Bind interval endpoints before selection; check continuity, nonnegative geometry and available shared space. Piecewise linear interpolation is one option, not a universal radius law.
- F44: apply the two branches to normalized sRGB only; calculate luminance F30 and contrast F31 before rounding. Other color spaces require a correct conversion and effective composited colors.
- F48: substitute u=0 and u=1 to check positions; differentiate with respect to u and divide by T to check endpoint velocities. Solve roots of the quadratic derivative inside (0,1), evaluate extrema plus endpoints, and check overshoot, speed, acceleration and coupled geometry. If endpoint velocity conflicts with hard path bounds, change duration/control strategy or use a feasible transition rather than claiming C1 alone ensures safety.
