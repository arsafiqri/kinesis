# Perception — operational units

Use the IDs for targeted retrieval. Apply only relevant prerequisites; related groups and formula candidates are not mandatory steps.

## Group index

- **P01** — Visual grouping
- **P02** — Optical center
- **P03** — Visual weight
- **P04** — Color
- **P05** — Light and depth
- **P06** — Harmony

## P01 — Visual grouping

Related groups: S03, S04, D04. Formula candidates: none.

### P01.1 — Proximity and similarity

- **Purpose:** Proximity and similarity in Visual grouping

- **Inputs:** positions, colors, shapes, semantic groups

- **Preconditions:** Semantic grouping identified and comparable visual contexts

- **Operation:** Compare within-group vs between-group distances and shared visual features

- **Output:** Grouping hypothesis and cue conflicts

- **Boundary:** Conflicting cues may dominate; distance alone not proof

- **Verification:** Inspect alternatives; test grouping with representative tasks

- **Acceptance:** Visual grouping supports semantic grouping or is explicitly hypothesis

- **Correction and regression:** Adjust spacing or similarities; check hierarchy

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S03, S04, D04; formula candidates none.

### P01.2 — Continuity closure common fate

- **Purpose:** Continuity closure common fate in Visual grouping

- **Inputs:** paths, alignments, partial outlines, motion trajectories

- **Preconditions:** Related objects and intended path/motion known

- **Operation:** Identify implied continuity and closed forms; use shared motion only for related elements

- **Output:** Continuity or common-fate assessment

- **Boundary:** Motion can distract and reduced motion removes cues

- **Verification:** Inspect static and moving states; evaluate comprehension

- **Acceptance:** Relationships remain understandable without optional motion

- **Correction and regression:** Add non-motion cues or alter path/outline

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S03, S04, D04; formula candidates none.

### P01.3 — Region and figure ground

- **Purpose:** Region and figure ground in Visual grouping

- **Inputs:** surfaces, boundaries, connectedness, active indicator context

- **Preconditions:** Indicator role and surrounding visual environment known

- **Operation:** Test region boundaries, scrollbar/bezel confusion and visual separation

- **Output:** Figure-ground and interference assessment

- **Boundary:** Contrast alone cannot resolve identical competing signs

- **Verification:** Inspect device/scrollbar contexts and ask users to identify active item

- **Acceptance:** Active region distinguishable; human certainty requires user evidence

- **Correction and regression:** Change placement/shape/labels or contrast; retain semantic state

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S03, S04, D04; formula candidates none.

## P02 — Optical center

Related groups: G02, G05, E01. Formula candidates: F12, F13.

### P02.1 — Geometric center

- **Purpose:** Geometric center in Optical center

- **Inputs:** bounding box, area geometry

- **Preconditions:** Defined shape/bounds and nonzero area for centroid

- **Operation:** Compute midpoint or centroid F12; triangular example F13 with orientation

- **Output:** Geometric center and orientation-dependent offset

- **Boundary:** Area centroid differs from bounding midpoint and perceived center

- **Verification:** Calculate known shapes and inspect bounds

- **Acceptance:** Mathematical center correct for selected shape

- **Correction and regression:** Correct shape/orientation or integration assumptions

- **Direct formulas:** F12, F13; **Owned formulas:** F12, F13. **Related:** G02, G05, E01; formula candidates F12, F13.

### P02.2 — Negative-space evaluation

- **Purpose:** Negative-space evaluation in Optical center

- **Inputs:** ink contours, surrounding surface, orientation

- **Preconditions:** Ink/negative-space context available or explicitly modeled

- **Operation:** Compare distribution of empty space on sides; estimate offset as candidate

- **Output:** Optical compensation candidates

- **Boundary:** No universal optical center; semantics and orientation influence perception

- **Verification:** Compare visual alternatives at target sizes

- **Acceptance:** Proposed compensation justified; perception remains judgment until tested

- **Correction and regression:** Vary offset locally instead of globally changing alignment

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G02, G05, E01; formula candidates F12, F13.

### P02.3 — Optical correction

- **Purpose:** Optical correction in Optical center

- **Inputs:** geometric anchor, candidate shifts, brief

- **Preconditions:** Same task/context for visual comparison

- **Operation:** Compare candidates side by side under consistent context; preserve hit bounds

- **Output:** Selected offset and perceptual uncertainty

- **Boundary:** Do not treat user preference as universal offset

- **Verification:** Inspect raster at multiple scales and gather feedback if needed

- **Acceptance:** No functional regression and visual choice traceable

- **Correction and regression:** Revert or adjust only optically relevant element

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G02, G05, E01; formula candidates F12, F13.

## P03 — Visual weight

Related groups: P04, S04, H03, D05. Formula candidates: F39.

### P03.1 — Static salience

- **Purpose:** Static salience in Visual weight

- **Inputs:** area, position, contrast, complexity

- **Preconditions:** Task hierarchy and actual visual elements known

- **Operation:** Use factors as hypotheses; F39 only geometric analogy

- **Output:** Static attention hypothesis

- **Boundary:** No calibrated universal score from area or moment

- **Verification:** Inspect alternative compositions with same content

- **Acceptance:** Priority visually plausible and task priority preserved

- **Correction and regression:** Rebalance position/contrast/scale; test task discovery

- **Direct formulas:** F39; **Owned formulas:** F39. **Related:** P04, S04, H03, D05; formula candidates F39.

### P03.2 — Dynamic salience

- **Purpose:** Dynamic salience in Visual weight

- **Inputs:** meaning, motion, state, competing elements

- **Preconditions:** State changes and intended feedback known

- **Operation:** Identify attention shifts and possible distraction; compare static substitute

- **Output:** Dynamic salience and distraction assessment

- **Boundary:** Animations and novelty can conflict with task

- **Verification:** Inspect transitions and reduced-motion state

- **Acceptance:** Essential feedback understandable without distracting competition

- **Correction and regression:** Reduce nonessential emphasis or add textual signal

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** P04, S04, H03, D05; formula candidates F39.

### P03.3 — Contextual interference

- **Purpose:** Contextual interference in Visual weight

- **Inputs:** indicator, scrollbar, bezel, neighboring controls

- **Preconditions:** Actual indicator environment identified

- **Operation:** Check similar shapes and positions in context; vary boundary/placement Distinguish a position-in-sequence indicator from a spatial underline: unequal tab widths and a separate equal-partition track can encode different coordinates. If ordinal, label it as ordinal and keep the visible count, selected control and track state synchronized. If spatial, measure the selected element relative to the track. Separation from scrollbar does not prove perceptual identification.

- **Output:** Distinction assessment and candidate changes

- **Boundary:** Source score 100 has unknown methodology

- **Verification:** Inspect actual device and navigation behavior; user identification test

- **Acceptance:** No ambiguity in evaluated context; no universal preference claim

- **Correction and regression:** Redesign indicator or separate environment cues

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** P04, S04, H03, D05; formula candidates F39.

## P04 — Color

Related groups: H04, T03, E02. Formula candidates: F30, F31, F32, F44, F45, F46.

### P04.1 — Role palette

- **Purpose:** Role palette in Color

- **Inputs:** surface, text, identity, accent, semantic roles, color space

- **Preconditions:** Color roles and intended display gamut defined

- **Operation:** Generate OKLCH candidates using F45/F46 and phi where free; allocate hue intentionally

- **Output:** Role palette candidates and gamut status

- **Boundary:** Lightness range [0,1], chroma nonnegative and target gamut; hue circular; do not treat OKLCH L as luminance

- **Verification:** Convert to target gamut and list actual adjacent pairs

- **Acceptance:** Role distinctions and constraints satisfied or unresolved clearly

- **Correction and regression:** Adjust candidate interval/chroma/hue; preserve semantic labels

- **Direct formulas:** F02, F45, F46; **Owned formulas:** F45, F46. **Related:** H04, T03, E02; formula candidates F02, F30, F31, F32, F44, F45, F46.

### P04.2 — Contrast

- **Purpose:** Contrast in Color

- **Inputs:** opaque sRGB colors or composited backgrounds

- **Preconditions:** Actual adjacent pair or explicit modeled composite known

- **Operation:** F44 linearize, F30 luminance, F31 ratio; do not round before threshold

- **Output:** Luminance and contrast ratio with threshold status

- **Boundary:** Normal/large/nontext thresholds have exceptions; gradients/images require context

- **Verification:** Calculate each actual adjacent state pair including focus/hover

- **Acceptance:** Applicable threshold satisfied on actual colors

- **Correction and regression:** Adjust foreground/background or add solid backing; recheck states

- **Direct formulas:** F30, F31, F44; **Owned formulas:** F30, F31, F44. **Related:** H04, T03, E02; formula candidates F30, F31, F32, F44, F45, F46.

### P04.3 — Gamut and compositing

- **Purpose:** Gamut and compositing in Color

- **Inputs:** color space, alpha, foreground/background, layer order

- **Preconditions:** Color/compositing space, layers and alpha defined

- **Operation:** Map out-of-gamut colors with explicit method; F32 for defined compositing space and opaque back; If OKLCH candidate is out of gamut, use documented conversion/gamut mapping or reduce chroma with a bounded search; recalculate contrast on final composited sRGB pair; never substitute OKLCH lightness for luminance

- **Output:** Mapped colors and rechecked contrast pairs

- **Boundary:** Clipping channels can shift hue/lightness; transparency over varying surfaces requires sampling

- **Verification:** Inspect actual rendered or converted colors and repeat contrast

- **Acceptance:** All selected colors representable in intended gamut; critical contrast met

- **Correction and regression:** Reduce chroma or adjust lightness; revalidate palette and semantics

- **Direct formulas:** F31, F32; **Owned formulas:** F32. **Related:** H04, T03, E02; formula candidates F30, F31, F32, F44, F45, F46.

## P05 — Light and depth

Related groups: P04, T03, D01. Formula candidates: F32, F47.

### P05.1 — Shadow formation

- **Purpose:** Shadow formation in Light and depth

- **Inputs:** surface, elevation intent, blur sigma/offset, opacity

- **Preconditions:** Surface roles and elevation intention defined

- **Operation:** Use phi candidates for blur and offset, separate ambient/contact layers

- **Output:** Shadow parameters and visual hypothesis

- **Boundary:** Gaussian sigma not equal CSS blur radius; no claim physical light simulation

- **Verification:** Compare rendering against surface separation and performance

- **Acceptance:** Depth cue supports role without obscuring content

- **Correction and regression:** Change blur/offset/opacity or use border/tonal separation

- **Direct formulas:** F02, F47; **Owned formulas:** F47. **Related:** P04, T03, D01; formula candidates F02, F32, F47.

### P05.2 — Tonal separation

- **Purpose:** Tonal separation in Light and depth

- **Inputs:** surface colors, overlay and shadow stack

- **Preconditions:** Adjacent surfaces and layer colors known

- **Operation:** Evaluate luminance difference, alpha compositing and edges in light/dark

- **Output:** Tonal separation alternatives

- **Boundary:** Dark shadows may disappear on dark surfaces; visual hierarchy not just contrast

- **Verification:** Inspect actual pairs and overlays

- **Acceptance:** Surfaces remain distinct and content readable

- **Correction and regression:** Modify tones, border, elevation treatment; rerun contrast

- **Direct formulas:** F32; **Owned formulas:** none. **Related:** P04, T03, D01; formula candidates F32, F47.

### P05.3 — Depth vs stacking

- **Purpose:** Depth vs stacking in Light and depth

- **Inputs:** visual elevation, DOM stacking, focus and hit regions

- **Preconditions:** Stacking context and interaction priority identified

- **Operation:** Separate perception, z-order and interaction priority

- **Output:** Depth vs actual stacking assessment

- **Boundary:** Shadow does not create stacking or modal semantics

- **Verification:** Inspect stacking contexts, pointer and keyboard behavior

- **Acceptance:** Visual hierarchy matches intended access and no hidden focus

- **Correction and regression:** Fix stacking/modal/focus semantics or surface cue independently

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** P04, T03, D01; formula candidates F32, F47.

## P06 — Harmony

Related groups: P01, P02, P03, C06. Formula candidates: none.

### P06.1 — Relationship consistency

- **Purpose:** Relationship consistency in Harmony

- **Inputs:** brief, type, color, radii, stroke, space, icon family

- **Preconditions:** Brief and comparable component specimens available

- **Operation:** Find relationships repeated meaningfully across components

- **Output:** Coherence assessment and intentional exceptions

- **Boundary:** Uniformity can erase distinction; aesthetic judgments conditional

- **Verification:** Compare design specimens and trace deviations to roles

- **Acceptance:** Coherent relationships, no unintentional stylistic outlier in review

- **Correction and regression:** Adjust local family or document intentional contrast

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** P01, P02, P03, C06; formula candidates none.

### P06.2 — Balance and tension

- **Purpose:** Balance and tension in Harmony

- **Inputs:** composition, dominant and supporting elements, whitespace

- **Preconditions:** Content and visual priorities fixed for comparison

- **Operation:** Explore symmetry/asymmetry, rhythm, controlled variation

- **Output:** Composition alternatives and rationale

- **Boundary:** Geometric balance not proof of perceptual balance

- **Verification:** Compare alternate compositions with same content and purpose

- **Acceptance:** Visual rationale supports priority; preference unverified without users

- **Correction and regression:** Change scale/placement/spacing without damaging function

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** P01, P02, P03, C06; formula candidates none.

### P06.3 — Character alignment

- **Purpose:** Character alignment in Harmony

- **Inputs:** brief descriptors, audience, constraints, visual language

- **Preconditions:** Character descriptors and audience context known

- **Operation:** Translate descriptors to hypotheses and assess coherent expression

- **Output:** Character assessment and unresolved preference questions

- **Boundary:** Descriptors subjective and cultural; no universal beauty claim

- **Verification:** Review alternatives and seek audience feedback where available

- **Acceptance:** Character matches explicit brief or choice recorded

- **Correction and regression:** Revise visual language variables rather than blindly applying theme

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** P01, P02, P03, C06; formula candidates none.
