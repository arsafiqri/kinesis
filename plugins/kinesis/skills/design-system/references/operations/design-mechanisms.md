# Spatial, optical and temporal design mechanisms

Use these mechanisms only when the geometry, meaning and task call for them. They are optional retrieval entries, not a mandatory visual language.

## V01 — Nested corner geometry
Derive concentric radius from the outer radius and actual inset (F07), clamp only according to feasible geometry. When a nested surface becomes independent, choose a minimum radius or transition appropriate to the available distance; define breakpoints and continuous endpoints (F41 is one local piecewise candidate). Verify border, asymmetric pairs, clipping and intermediate states. Related: G03.1, G03.2, D04.2.

## V02 — Curved-edge optical compensation
A curved corner creates asymmetric negative space near a label or glyph. Establish actual ink/shape and pill radius. F09 estimates a contextual correction magnitude, not a universal signed offset; choose direction from the actual edge and reading direction, and compare optical balance before adjusting. Related: G02.3, G05.3.

## V03 — First-line alignment
When icon meaning belongs to the first line, align to its actual line box or ink/cap reference, not center of the multiline block. Determine line-height, cap size, padding and glyph bounds. F14/F15/F16 are conditional constructions. Preserve hit area independently. Related: G05.1, G05.2, S01.1.

## V04 — Relative sizing
Use font-relative lengths with their actual referent; `em`, `rem`, `lh`, `cap` and viewport/container units are not interchangeable. Use line-height-scale glyph candidates, preserve aspect ratio and logical direction. Negative margin changes layout but not necessarily ink/hit geometry; measure each. Related: G04.1, G04.3, G05.3, T02.1.

## V05 — Typographic spacing
For a compatible symmetric cap model, candidate horizontal padding Px=Py+(L−C)/2; choose gap and icon size from role and available space. Compare text-only, text+icon and icon-only geometry separately; F17 offset may compensate specific text-icon arrangements, but cannot substitute for target bounds or real font metrics. Related: G05.1, G05.3, G06.1.

## V06 — Navigation representation
Choose among edge bar, rail guide, smooth guide, dotted, numbered, ring marker, disclosure, checked and table-of-contents representations by semantics, information density and action. Distinguish current, completion, focus, expansion, hierarchy and progress. Preserve accessible label, destination and keyboard convention across visual alternatives. Related: S04.2, S04.3, D01.2.

## V07 — Spatial continuity
Connect tab/sidebar surfaces with shared edge, positive and negative curvature or deliberate separation. Derive seam and radius constraints independently; preserve control target geometry and semantic ownership through reflow. Related: G03.3, D03.2, D03.3.

## V08 — Contextual distinction
Evaluate active indicator against adjacent controls and environmental cues such as scrollbars, container borders and device-like frames. Use independent semantics and perceptual distinction; no arbitrary aesthetic score. Related: P01.3, P03.3.

## V09 — Overflow navigation
Separate clipped content extent, navigation owner, scroll affordance and gradient fade. Ensure selected and focused items remain reachable and the fade does not accidentally intercept input. Compare wrap, local scroll and disclosure by task. Related: S05.2, S05.3, D02.2.

## V10 — Temporal corner geometry
Check available extent, concave/convex arcs, tangent joins and shared constraints at every material intermediate state. Analyze extrema if claiming continuous bounds; sample-only evidence is local. Use compatible interpolation, avoid accidental clipping and preserve hit/focus contract. Related: G03.3, D04.2, D04.3.

## V11 — Interaction intent
Separate visible shape, hit geometry, activation ownership, hover timing and transient motion. Protect adjacent close/destructive actions from accidental activation. Prefer stable target positioning and explicit action guards; select timing for the actual task and device, never a universal duration. Related: G06.1, G06.2, H06.2, D05.2.
