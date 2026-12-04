# Geometry — operational units

Use the IDs for targeted retrieval. Apply only relevant prerequisites; related groups and formula candidates are not mandatory steps.

## Group index

- **G01** — Coordinates
- **G02** — Primitives
- **G03** — Relational radius
- **G04** — Proportional scale
- **G05** — Optical typography
- **G06** — Interaction geometry

## G01 — Coordinates

Related groups: G02, T03, E01. Formula candidates: F06, F38.

### G01.1 — Local mapping

- **Purpose:** Local mapping in Coordinates

- **Inputs:** local points, ancestor matrices, scroll offsets (CSS px)

- **Preconditions:** Known coordinate spaces and transform order; invert only nonsingular matrices

- **Operation:** Compose affine transforms in order and map corners. Forward-map singular transforms where defined; inverse hit mapping requires a nonsingular mapping. Use projective mapping only for perspective, not merely singularity.

- **Output:** Mapped point/rectangle set with coordinate-space labels

- **Boundary:** Perspective needs projective handling; singular mappings can map forward but cannot be inverted; bounding box is not shape.

- **Verification:** Compare mapped points with measured client rectangles and transform matrices

- **Acceptance:** Mapped reference points agree within declared measurement tolerance

- **Correction and regression:** Correct coordinate origin, order or transform; recheck clipping and hit tests

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G02, T03, E01; formula candidates F06, F38.

### G01.2 — Device mapping

- **Purpose:** Device mapping in Coordinates

- **Inputs:** CSS coordinate, DPR, zoom and transform

- **Preconditions:** Known DPR and CSS mapping, no unmodeled scale for F06

- **Operation:** Apply F06 only to final CSS coordinate in simple mapping; keep fractional values Map interval endpoints with the actual device-space origin/translation; fractional CSS origin is multiplied by DPR in the simple model.

- **Output:** Device-pixel positions and uncertainty

- **Boundary:** DPR alone cannot account for transformed or resampled layers

- **Verification:** Record browser DPR, zoom, actual raster and computed geometry

- **Acceptance:** Unit conversions match model; raster remains separate evidence

- **Correction and regression:** Resolve transform/scale mismatch before rounding

- **Direct formulas:** F06; **Owned formulas:** F06. **Related:** G02, T03, E01; formula candidates F06, F38.

### G01.3 — Subpixel coverage

- **Purpose:** Subpixel coverage in Coordinates

- **Inputs:** pixel interval [j,j+1], stroke start a and width w in device px

- **Preconditions:** Axis-aligned interval, finite start and nonnegative width

- **Operation:** Coverage=max(0,min(j+1,a+w)-max(j,a)); sum coverage across intersected pixels

- **Output:** Per-pixel coverage fractions and total

- **Boundary:** Ideal axis-aligned 1D area only; real AA, gamma, rotation differ

- **Verification:** Compute interval intersections and inspect screenshots at fractional DPR Measure specified, computed and bounding-rectangle geometry separately before comparing screenshot pixel coverage. Fractional CSS widths can produce device coverage different from CSS width × DPR; inspect actual raster and phase rather than assuming universal rounding.

- **Acceptance:** Coverage lies in [0,1] and sums to width in unbounded model

- **Correction and regression:** Adjust alignment or stroke only after checking visual trade-offs

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G02, T03, E01; formula candidates F06, F38.

## G02 — Primitives

Related groups: G01, P02, T03. Formula candidates: F08, F11.

### G02.1 — Path construction

- **Purpose:** Path construction in Primitives

- **Inputs:** endpoints, control points, radii, stroke, local coordinates

- **Preconditions:** Defined path topology, units and intended joins

- **Operation:** Construct line/arc/Bézier paths; verify endpoints and tangent direction at joins

- **Output:** Path data and continuity findings

- **Boundary:** Circular formulas do not describe arbitrary Bézier or elliptical arcs

- **Verification:** Inspect path data, derivatives and bounding geometry

- **Acceptance:** Endpoints and required tangent continuity match intended shape

- **Correction and regression:** Repair control points or joins; recheck bounds and raster

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G01, P02, T03; formula candidates F08, F11.

### G02.2 — Stroke semantics

- **Purpose:** Stroke semantics in Primitives

- **Inputs:** path length, stroke width, cap, join, transform

- **Preconditions:** Known path length, width, caps and joins

- **Operation:** Use F11 for thin non-overlapping stroke estimate; evaluate caps, miter limit and scaling separately

- **Output:** Stroke policy, estimated area and painted-bound findings

- **Boundary:** Self-intersection, acute joins and caps invalidate simple area estimate

- **Verification:** Measure path length, painted bounds and raster

- **Acceptance:** Stroke thickness and joins meet declared visual and geometric requirements

- **Correction and regression:** Change width, cap/join or scale policy; retest icon family

- **Direct formulas:** F11; **Owned formulas:** F11. **Related:** G01, P02, T03; formula candidates F08, F11.

### G02.3 — Negative space

- **Purpose:** Negative space in Primitives

- **Inputs:** circle quadrant radius r, surrounding square, pill radius

- **Preconditions:** Circular quadrant model, r>=0, positive pill radius for compensation

- **Operation:** Apply F08; refer F09 to G05.3 for optical compensation

- **Output:** Negative area and eligible compensation input

- **Boundary:** Area model is geometric, not psychophysical; R must be positive for F09

- **Verification:** Compare area analytic result, drawn shape and source configuration

- **Acceptance:** Area correct for model; optical judgment separately marked

- **Correction and regression:** Use actual path area for noncircular shapes; evaluate alternatives

- **Direct formulas:** F08, F09; **Owned formulas:** F08. **Related:** G01, P02, T03; formula candidates F08, F09, F11.

## G03 — Relational radius

Related groups: G02, D04, T02. Formula candidates: F07, F10, F40, F41.

### G03.1 — Concentric corners

- **Purpose:** Concentric corners in Relational radius

- **Inputs:** outer radius, uniform total inset including border, dimensions

- **Preconditions:** Uniform inset and feasible circular corners

- **Operation:** F07; verify shared center and CSS radius normalization For CSS normalization use common factor min(1, each side length / sum of adjacent radii on that side, ignoring zero sums); compare used rather than declared radii.

- **Output:** Inner radius, center and residual

- **Boundary:** Requires circular corners, nonnegative radius and feasible dimensions; elliptical/nonuniform require separate construction

- **Verification:** Measure actual radii/inset and residual F40; inspect center positions

- **Acceptance:** Residual within specified tolerance and no radius normalization breaks relation

- **Correction and regression:** Recompute total inset or use independent geometry; check clipping

- **Direct formulas:** F07, F40; **Owned formulas:** F07, F40. **Related:** G02, D04, T02; formula candidates F07, F10, F40, F41.

### G03.2 — Minimum and independent radii

- **Purpose:** Minimum and independent radii in Relational radius

- **Inputs:** own radius, inset, minimum radius, context threshold

- **Preconditions:** Known own radius and contextual minimum/transition goals

- **Operation:** Use source V01 three regimes; F41 is illustrative piecewise reconstruction, not exact source algorithm; Separate exact concentric relation F07 from illustrative plateau/interpolation F41; do not infer universal half-radius or threshold from sample

- **Output:** Piecewise or independent radius policy with rationale

- **Boundary:** Minimum half-radius and thresholds belong to demonstrated case, not global requirements

- **Verification:** Compare curve regimes and resulting geometry against source/brief

- **Acceptance:** Each regime intentional and radius fits actual box; continuity tested if transition required

- **Correction and regression:** Revise thresholds or use independent radius; preserve three regimes

- **Direct formulas:** F07, F41; **Owned formulas:** F41. **Related:** G02, D04, T02; formula candidates F07, F10, F40, F41.

### G03.3 — Concave and moving corners

- **Purpose:** Concave and moving corners in Relational radius

- **Inputs:** available segment D, r1,r2, signed curvature, time

- **Preconditions:** Known segment geometry and time domain

- **Operation:** Check F10 where geometry fits; construct concave/convex transitions and test all intermediate values

- **Output:** Permissible radii and path collision findings

- **Boundary:** F10 insufficient for arbitrary path collisions; normalize radii as necessary

- **Verification:** Inspect path intersections, extrema and transition frames

- **Acceptance:** No forbidden intersection or invalid radius over relevant interval

- **Correction and regression:** Constrain radii/lint path or change geometry before retargeting

- **Direct formulas:** F10; **Owned formulas:** F10. **Related:** G02, D04, T02; formula candidates F07, F10, F40, F41.

## G04 — Proportional scale

Related groups: G01, T02, T04, E02. Formula candidates: F01, F02, F04, F05, F42.

### G04.1 — Local reference

- **Purpose:** Local reference in Proportional scale

- **Inputs:** purpose, font/container/device metric, unit

- **Preconditions:** Quantity is freely designable and local referent known

- **Operation:** Choose positive anchor b and meaningful scale levels before generating candidates

- **Output:** Anchor and admissible exponent levels

- **Boundary:** Measured values and standards are not free; avoid arbitrary retrospective fitting

- **Verification:** Record anchor provenance, unit and exponent set

- **Acceptance:** Anchor serves brief and unit matches target quantity

- **Correction and regression:** Replace unsuitable anchor and invalidate dependent values

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G01, T02, T04, E02; formula candidates F01, F02, F04, F05, F42.

### G04.2 — Phi candidates

- **Purpose:** Phi candidates in Proportional scale

- **Inputs:** anchor b, discrete k or justified fractional steps

- **Preconditions:** Positive anchor and predeclared exponent

- **Operation:** Apply F02; compare full vs half scale; record candidate and role For implemented designs enumerate active and inactive numeric declarations, token uses, media conditions, artwork coordinates and dynamic literals. Record explicit anchor/exponent or original formula, measured input, constraint, state/data, or unresolved manual choice. Do not turn a coincidentally close number into provenance by fitting an exponent after selection. Treat mixed declarations and untraced colors/artwork as open, not compliant. Distinguish source occurrences from unique decisions and computed use.

- **Output:** Candidate value with unit and trace

- **Boundary:** No automatic readability or beauty; negative/zero anchors invalid

- **Verification:** Recalculate numeric candidates with full precision

- **Acceptance:** Candidate traceable to declared b and k

- **Correction and regression:** Change scale granularity or reference; re-evaluate constraints

- **Direct formulas:** F01, F02, F04, F42; **Owned formulas:** F01, F02, F04, F42. **Related:** G01, T02, T04, E02; formula candidates F01, F02, F04, F05, F42.

### G04.3 — Scale resolution

- **Purpose:** Scale resolution in Proportional scale

- **Inputs:** candidate, lower/upper constraints, dependent properties

- **Preconditions:** Known bounds and relationship constraints

- **Operation:** F05 for scalar interval; solve coupled constraints separately; preserve original formula

- **Output:** Resolved value or explicit infeasible status

- **Boundary:** Empty interval cannot be clamped into feasibility; relative units may inherit error

- **Verification:** Check bounds, computed CSS units and propagated changes

- **Acceptance:** Every mandatory bound holds or conflict reported

- **Correction and regression:** Reflow, adjust anchor or ask authorized constraint revision

- **Direct formulas:** F05; **Owned formulas:** F05. **Related:** G01, T02, T04, E02; formula candidates F01, F02, F04, F05, F42.

## G05 — Optical typography

Related groups: G02, G04, T04, S01. Formula candidates: F09, F14, F15, F16, F17, F18.

### G05.1 — Metric selection

- **Purpose:** Metric selection in Optical typography

- **Inputs:** font, line-height, cap-height, baseline, actual glyphs, direction

- **Preconditions:** Font/script identified or metrics labeled assumptions

- **Operation:** Separate nominal cap/lh from ink and line-box; choose relevant metrics

- **Output:** Metric record with actual/assumed flags

- **Boundary:** Latin cap model fails for many scripts, accents and mixed fonts; multiline asymmetry

- **Verification:** Inspect font metrics, text bounds and rendered lines; record fallback

- **Acceptance:** Metrics are for actual font/context or explicitly assumed

- **Correction and regression:** Remeasure after font load/fallback; use script-specific alignment

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G02, G04, T04, S01; formula candidates F09, F14, F15, F16, F17, F18.

### G05.2 — First-line alignment

- **Purpose:** First-line alignment in Optical typography

- **Inputs:** first line box L, icon I, cap C, baseline

- **Preconditions:** First-line reference and icon bounds known

- **Operation:** F14 for center of first line, F15 only with cap-relative reference; use start alignment then adjust F15 gives offset from the cap-box start, not line-box start; add actual cap-box offset before applying it to line-box coordinates. Negative offset can require more room.

- **Output:** Offset and chosen alignment anchor

- **Boundary:** Do not center against entire multiline group; baseline reference must be explicit

- **Verification:** Measure first line and icon center offsets before/after wrap

- **Acceptance:** Chosen reference aligns within tolerance and optically reviewed

- **Correction and regression:** Change alignment reference or icon positioning; test wrapping

- **Direct formulas:** F14, F15; **Owned formulas:** F14, F15. **Related:** G02, G04, T04, S01; formula candidates F09, F14, F15, F16, F17, F18.

### G05.3 — Optical spacing configurations

- **Purpose:** Optical spacing configurations in Optical typography

- **Inputs:** L,C,Py, icon width, pill radius, button type

- **Preconditions:** Relevant component type, metrics and padding reference known

- **Operation:** F16 horizontal padding, F17 icon negative margin, F09 curved-edge offset; distinguish text-only/text-icon/icon-only, gap may follow Px; apply F18 for height; For source-style text+icon, set icon box to 1lh where suitable and gap=Px, then apply logical margin F17 only after checking both start/end and hit bounds. For icon-only derive an independent square and accessible name; do not apply cap padding automatically For asymmetric ink, measure top and bottom separately; F16 is not proof of optical balance. Ensure negative margins do not create unintended overlap and check both width and height.

- **Output:** Derived padding/gap/margins and exception rationale

- **Boundary:** Symmetric cap model and curved compensation contextual; icon-only needs own square/hit geometry; border changes height; Padding and line-height candidates must follow actual content and metric requirements; actual ink, fallback and border alter geometry

- **Verification:** Compute residuals and inspect ink, gap, pill, focus/hit area Verify used values for each text-only, text+icon and icon-only configuration; a malformed calc() token sequence can invalidate the entire padding shorthand while leaving an apparently reasonable line-height. Include required whitespace around binary + and − in CSS calc expressions; compare computed geometry rather than merely inspecting the formula string.

- **Acceptance:** Equations valid under assumptions and no clipping or undersized target

- **Correction and regression:** Adjust metrics/padding/gap, use alternate geometry; recheck adjacent components

- **Direct formulas:** F09, F16, F17, F18; **Owned formulas:** F09, F16, F17, F18. **Related:** G02, G04, T04, S01; formula candidates F09, F14, F15, F16, F17, F18.

## G06 — Interaction geometry

Related groups: G01, H04, D01. Formula candidates: F19, F20, F43.

### G06.1 — Bounds separation

- **Purpose:** Bounds separation in Interaction geometry

- **Inputs:** visible bounds, hit bounds, pointer and keyboard behavior

- **Preconditions:** Control meaning and intended input method known

- **Operation:** Model independent hit area; preserve semantic control and focus outline

- **Output:** Visual/hit bounds and focus requirement

- **Boundary:** Decorative enlargement does not ensure clickable area; overlapping controls may have priority ambiguity

- **Verification:** Inspect actual event targets and bounding rects, keyboard focus

- **Acceptance:** Target meets applicable size/spacing rule and intended hit behavior

- **Correction and regression:** Expand/restructure target without overlap; retest keyboard and pointer

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G01, H04, D01; formula candidates F19, F20, F43.

### G06.2 — Overlap and distance

- **Purpose:** Overlap and distance in Interaction geometry

- **Inputs:** equal square width W, center distance D; actual target paths

- **Preconditions:** Comparable target geometry and centers known

- **Operation:** F19 for aligned equal squares; use actual shape intersections elsewhere

- **Output:** Overlap and gap measurements

- **Boundary:** Unequal/rotated/offset targets require 2D geometry; overlap not automatically harmful if same action

- **Verification:** Compute pairwise overlap, gap and target events

- **Acceptance:** Independent incompatible actions have no unintended overlap

- **Correction and regression:** Separate targets or change representation; preserve size and focus

- **Direct formulas:** F19; **Owned formulas:** F19. **Related:** G01, H04, D01; formula candidates F19, F20, F43.

### G06.3 — Occlusion

- **Purpose:** Occlusion in Interaction geometry

- **Inputs:** focus bounds, overlays, sticky regions, scroll range

- **Preconditions:** Actual target/overlay bounds and available scroll known for runtime claim

- **Operation:** Compute intersection; ensure required focus visibility; scroll or unstick when needed Compute visible intersection with all relevant clipping and overlay regions; do not subtract overlapping occluders twice. Verify actual scroll extent and focus position.

- **Output:** Occlusion measurement and correction candidate

- **Boundary:** Model assumes scroll capacity; nested clipping and virtual keyboard change geometry

- **Verification:** Check actual focused target via keyboard and screenshots

- **Acceptance:** Applicable focus criterion met, project may require fully visible target

- **Correction and regression:** Adjust scroll-padding/position or overlay; retest viewport extremes Test sticky elements against ordinary content as well as focused targets; unstick an in-flow checkout action when persistent positioning is unnecessary and overlaps headings. Include outline width plus outline offset in focus envelope and reserve extra clearance for scroll/layout quantization. In a 320px topic scroller, 6.111px padding left only 5.671875px at the far end for a 6px outline envelope; 9.889px candidate passed both ends. Not a universal minimum.

- **Direct formulas:** F43; **Owned formulas:** F43. **Related:** G01, H04, D01; formula candidates F19, F20, F43.
