# Dynamics — operational units

Use the IDs for targeted retrieval. Apply only relevant prerequisites; related groups and formula candidates are not mandatory steps.

## Group index

- **D01** — State
- **D02** — Responsive adaptation
- **D03** — Spatial continuity
- **D04** — Geometric interpolation
- **D05** — Motion
- **D06** — Failure and recovery

## D01 — State

Related groups: H01, T05, S04. Formula candidates: none.

### D01.1 — Application state

- **Purpose:** Application state in State

- **Inputs:** domain data, authoritative event, version

- **Preconditions:** Domain events and authoritative state source defined

- **Operation:** Define idle/pending/success/error/unknown and legal transitions

- **Output:** Application state and legal transition table

- **Boundary:** Client request is not server confirmation

- **Verification:** Inspect event/state trace and authoritative evidence

- **Acceptance:** Only valid transitions occur in tested state model

- **Correction and regression:** Reject illegal transition or reconcile version

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, T05, S04; formula candidates none.

### D01.2 — Semantic visual mapping

- **Purpose:** Semantic visual mapping in State

- **Inputs:** application state, role, status and labels

- **Preconditions:** Application state and semantic roles defined

- **Operation:** Map state to accessible representation; keep semantics separate from visuals

- **Output:** Semantic and visual state mapping

- **Boundary:** Color and animation alone insufficient

- **Verification:** Check DOM, labels, status announcements and visuals

- **Acceptance:** UI meaning matches known state and is perceivable

- **Correction and regression:** Correct semantic mapping and visual treatment separately

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, T05, S04; formula candidates none.

### D01.3 — Interaction state

- **Purpose:** Interaction state in State

- **Inputs:** hover, focus, disabled, active, permissions

- **Preconditions:** Input modality and authorization known

- **Operation:** Define independent interaction flags and allowed actions

- **Output:** Allowed interaction flags and actions

- **Boundary:** Disabled UI not a security boundary; focus not selected state

- **Verification:** Test combinations and input modalities

- **Acceptance:** Actions available only as intended; feedback remains meaningful

- **Correction and regression:** Adjust transitions, permissions and control behavior

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, T05, S04; formula candidates none.

## D02 — Responsive adaptation

Related groups: S05, S02, T02. Formula candidates: F23, F24, F25, F28.

### D02.1 — Container capacity

- **Purpose:** Container capacity in Responsive adaptation

- **Inputs:** inline/block dimensions, margin/gap, intrinsic content

- **Preconditions:** Net inline/block space and content minimums known

- **Operation:** Compute available space, select minimum-driven thresholds

- **Output:** Capacity calculation and feasible thresholds

- **Boundary:** Device width alone insufficient; virtual keyboard/scrollbars alter room

- **Verification:** Sweep actual container and measured content

- **Acceptance:** No unexplained overflow or minimum failure

- **Correction and regression:** Recompute thresholds or adjust structure

- **Direct formulas:** F23; **Owned formulas:** none. **Related:** S05, S02, T02; formula candidates F23, F24, F25, F28.

### D02.2 — Structure adaptation

- **Purpose:** Structure adaptation in Responsive adaptation

- **Inputs:** available width/height, ordered content, function

- **Preconditions:** Content order and required functions defined

- **Operation:** Choose stacked, grid, local scrolling or alternate representation; Check net available width after padding, gap and scrollbar; confirm both feasibility and access to content. Reflow is not equivalent to uniformly scaling geometry

- **Output:** Responsive structure or infeasibility status

- **Boundary:** Stacking must recheck one-column min and reading order

- **Verification:** Measure widths and inspect focus/order

- **Acceptance:** All hard constraints met or conflict explicitly retained

- **Correction and regression:** Change representation or negotiate minimum; don't fake pass

- **Direct formulas:** F03, F05, F24, F25, F28; **Owned formulas:** none. **Related:** S05, S02, T02; formula candidates F03, F05, F23, F24, F25, F28.

### D02.3 — Dynamic content and language

- **Purpose:** Dynamic content and language in Responsive adaptation

- **Inputs:** text scale, long labels, RTL, fonts, content changes

- **Preconditions:** Representative content/languages and constraints known

- **Operation:** Use logical axes and intrinsic sizing; reflow without hiding meaning Use dir and language metadata, logical axes, and bidi isolation for mixed-direction identifiers where appropriate; measure actual shaped text.

- **Output:** Dynamic adaptation findings and revised structure

- **Boundary:** Cap-based Latin metrics and fixed heights fail in other scripts

- **Verification:** Test representative strings, zoom, fallback and vertical constraints

- **Acceptance:** Required information and controls remain accessible

- **Correction and regression:** Allow wrapping/restructure and re-evaluate hierarchy

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S05, S02, T02; formula candidates F23, F24, F25, F28.

## D03 — Spatial continuity

Related groups: G03, D01, H04. Formula candidates: none.

### D03.1 — Identity preservation

- **Purpose:** Identity preservation in Spatial continuity

- **Inputs:** object ID, old/new layout, semantic state

- **Preconditions:** Object identity and before/after context defined

- **Operation:** Track same object across transitions or reflow

- **Output:** Identity tracking and continuity mapping

- **Boundary:** Different objects may require separate representation

- **Verification:** Inspect before/after state and object IDs

- **Acceptance:** No unintended identity switch or misleading state

- **Correction and regression:** Retain identity or communicate replacement

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G03, D01, H04; formula candidates none.

### D03.2 — Surface continuity

- **Purpose:** Surface continuity in Spatial continuity

- **Inputs:** neighboring surfaces, signed curvature and separation

- **Preconditions:** Adjacent surfaces and intended connections known

- **Operation:** Coordinate edge alignment and concave/convex junctions

- **Output:** Surface junction specification

- **Boundary:** Do not force same radius for separate surfaces

- **Verification:** Inspect junctions at each relevant state For a connected silhouette inspect path continuity, curvature sign and tangent directions at intended joins; a nonzero path length only confirms path rendering, not seam quality. Keep source reconstruction distinct from exact original geometry.

- **Acceptance:** Intended connected surfaces remain visually coherent

- **Correction and regression:** Correct path/spacing or make independence explicit

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G03, D01, H04; formula candidates none.

### D03.3 — Control stability

- **Purpose:** Control stability in Spatial continuity

- **Inputs:** control positions, pointer focus, layout changes

- **Preconditions:** Control function and position changes known

- **Operation:** Keep controls predictable where feasible; respect reflow and access

- **Output:** Control displacement/access findings

- **Boundary:** Stable position may obstruct content or focus

- **Verification:** Compare target displacement and access under changes

- **Acceptance:** No unexpected target movement causing accidental action in tested case

- **Correction and regression:** Reserve space or move with clear cue; retest focus

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G03, D01, H04; formula candidates none.

## D04 — Geometric interpolation

Related groups: G01, G03, D05. Formula candidates: F10, F33, F34, F35, F48.

### D04.1 — Path derivation

- **Purpose:** Path derivation in Geometric interpolation

- **Inputs:** start/end values, normalized time, easing and duration

- **Preconditions:** Compatible start/end shape representation and positive duration

- **Operation:** F33 with explicit units; interpolate signed geometry with constraints

- **Output:** Interpolation function and endpoint values

- **Boundary:** Different paths may need compatible topology; duration positive

- **Verification:** Evaluate endpoints and sample/solve extrema

- **Acceptance:** Endpoints correct, shape remains meaningful

- **Correction and regression:** Use compatible path representation or alter interpolation

- **Direct formulas:** F33; **Owned formulas:** F33. **Related:** G01, G03, D05; formula candidates F10, F33, F34, F35, F48.

### D04.2 — Continuous constraints

- **Purpose:** Continuous constraints in Geometric interpolation

- **Inputs:** radii, segment distances, collision bounds, time

- **Preconditions:** Geometry constraints and time interval known

- **Operation:** Apply F10 only in valid geometry; check extrema over interval not just sampled endpoints For the illustrative symmetric case with nonnegative D and desired radius R, choose r=min(R,D/2); then 2r<=D for all D>=0, not just sampled endpoints. Validate that the path actually has this geometry; this bound does not certify velocity continuity or arbitrary asymmetric layouts.

- **Output:** Allowed trajectory/extrema findings

- **Boundary:** Sampling can miss violations; use analytic extrema where feasible

- **Verification:** Compute bounds or dense sampling with declared uncertainty

- **Acceptance:** All mathematically covered states feasible; untested states marked

- **Correction and regression:** Clamp or redesign trajectory; verify no new discontinuity

- **Direct formulas:** F10; **Owned formulas:** none. **Related:** G01, G03, D05; formula candidates F10, F33, F34, F35, F48.

### D04.3 — Intermediate representation

- **Purpose:** Intermediate representation in Geometric interpolation

- **Inputs:** frame positions, radius, clipping, moving controls

- **Preconditions:** Intermediate samples or render available

- **Operation:** Inspect in-between shapes and relationship with surfaces

- **Output:** Intermediate geometry assessment

- **Boundary:** No screenshot-only proof of timing/interaction

- **Verification:** Render/sample frames and measure runtime if available

- **Acceptance:** No invalid intermediate shape in tested scope

- **Correction and regression:** Adjust geometric interpolation or separate transition stages

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G01, G03, D05; formula candidates F10, F33, F34, F35, F48.

## D05 — Motion

Related groups: D01, D04, T06, H04. Formula candidates: F02, F33, F34, F35, F36, F48.

### D05.1 — Duration and easing

- **Purpose:** Duration and easing in Motion

- **Inputs:** distance, intent, duration anchor, display refresh

- **Preconditions:** Motion purpose, distance and preference known

- **Operation:** Use phi candidates for duration/stagger; F33/F34 for illustrative easing

- **Output:** Candidate timing/easing and performance scope

- **Boundary:** No universal timings; refresh interval not guaranteed frame budget

- **Verification:** Compare temporal paths and actual profiling if available

- **Acceptance:** Feedback timely for task and path valid; runtime timing separate

- **Correction and regression:** Shorten/adjust motion or optimize measured bottleneck

- **Direct formulas:** F02, F33, F34; **Owned formulas:** F34. **Related:** D01, D04, T06, H04; formula candidates F02, F33, F34, F35, F36, F48.

### D05.2 — Interruption and retarget

- **Purpose:** Interruption and retarget in Motion

- **Inputs:** current x,v, new target, duration T

- **Preconditions:** Current position/velocity and new target known or modeled

- **Operation:** Start from actual x; F48 Hermite may match v endpoints; check overshoot and acceleration; Solve derivative roots in [0,1] for cubic extrema; check signed velocity, acceleration and bounds before choosing duration; if the previous velocity points away, matching it can require initial reverse motion

- **Output:** Retarget curve, continuity and overshoot findings

- **Boundary:** C1 not C2; opposite-direction input or short distance may make monotone path impossible

- **Verification:** Compute endpoint derivatives and interior extrema; runtime input stress

- **Acceptance:** Continuity meets required order and constraints throughout

- **Correction and regression:** Alter duration/velocity/path or intentionally snap under reduced motion

- **Direct formulas:** F35, F48; **Owned formulas:** F35, F48. **Related:** D01, D04, T06, H04; formula candidates F02, F33, F34, F35, F36, F48.

### D05.3 — Reduced motion

- **Purpose:** Reduced motion in Motion

- **Inputs:** user preference, essential vs nonessential motion, state

- **Preconditions:** User motion preference and state semantics known

- **Operation:** Remove/reduce nonessential motion; preserve semantic change and focus

- **Output:** Reduced-motion alternative and state feedback

- **Boundary:** No need to animate for feedback; essential motion alternative context-dependent

- **Verification:** Test preference and rapid actions with motion removed

- **Acceptance:** Meaning and function retained without optional animation

- **Correction and regression:** Replace movement with static text/state cue

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** D01, D04, T06, H04; formula candidates F02, F33, F34, F35, F36, F48.

## D06 — Failure and recovery

Related groups: H06, D01, T05. Formula candidates: none.

### D06.1 — Failure state taxonomy

- **Purpose:** Failure state taxonomy in Failure and recovery

- **Inputs:** request/result state, error, offline, timeout

- **Preconditions:** Request and authoritative outcome taxonomy defined

- **Operation:** Distinguish empty/pending/rejected/unknown; preserve truth

- **Output:** Failure-state mapping and status verification

- **Boundary:** Timeout may still commit server side

- **Verification:** Inspect modeled event traces and real backend if available

- **Acceptance:** Unknown never mislabeled as failed/successful

- **Correction and regression:** Reconcile state and expose status check

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H06, D01, T05; formula candidates none.

### D06.2 — Race conditions

- **Purpose:** Race conditions in Failure and recovery

- **Inputs:** request IDs, versions, response ordering

- **Preconditions:** Version/request IDs and side-effect semantics known

- **Operation:** Latest view may ignore stale response but reconcile independent transaction outcomes

- **Output:** Race-handling and reconciliation policy

- **Boundary:** Discarding old UI response does not cancel side effects

- **Verification:** Test out-of-order events and idempotency at server when available

- **Acceptance:** Stale state does not overwrite current view; side-effect evidence separate

- **Correction and regression:** Add version guards and reconcile transaction state

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H06, D01, T05; formula candidates none.

### D06.3 — Data recovery

- **Purpose:** Data recovery in Failure and recovery

- **Inputs:** form data, confirmed outcomes, safe retry policy

- **Preconditions:** Recovery authority and data retention constraints known

- **Operation:** Preserve user details and restore valid state; retry after known failure or idempotent guarantee For unknown transaction outcome, reconcile via authoritative status or retry only under a verified idempotency contract using the same logical operation key and compatible request payload; a UI guard alone is insufficient.

- **Output:** Safe retry/restore policy

- **Boundary:** Sensitive/stale data may need expiration; unknown outcomes not blindly retried

- **Verification:** Inspect failure/restore transitions and persistence scope

- **Acceptance:** No avoidable data loss or duplicate action in tested scope

- **Correction and regression:** Repair persistence and recovery flow; require backend verification

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H06, D01, T05; formula candidates none.
