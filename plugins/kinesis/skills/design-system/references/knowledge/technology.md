# Technology — operational units

Use the IDs for targeted retrieval. Apply only relevant prerequisites; related groups and formula candidates are not mandatory steps.

## Group index

- **T01** — HTML semantics
- **T02** — CSS layout
- **T03** — SVG and raster
- **T04** — Font implementation
- **T05** — Interaction logic
- **T06** — Runtime quality

## T01 — HTML semantics

Related groups: H01, H04, S04. Formula candidates: none.

### T01.1 — Native structure

- **Purpose:** Native structure in HTML semantics

- **Inputs:** content hierarchy, controls, navigation, landmarks

- **Preconditions:** Information and controls semantics known

- **Operation:** Choose headings, lists, table, button/link and form elements by purpose

- **Output:** Native HTML structure plan

- **Boundary:** Visual style not reason to replace native behavior; custom widgets need full behavior

- **Verification:** Inspect DOM structure and accessible tree

- **Acceptance:** Semantics match function and hierarchy

- **Correction and regression:** Replace inappropriate element or supply equivalent accessible behavior

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, H04, S04; formula candidates none.

### T01.2 — Accessible relationships

- **Purpose:** Accessible relationships in HTML semantics

- **Inputs:** labels, names, descriptions, headers, status roles

- **Preconditions:** Accessible names and semantic relationships known

- **Operation:** Bind labels and required relationships; announce relevant status without unnecessary focus shift When applicable, accessible name includes visible label (WCAG 2.5.3); icon-only controls need meaningful names. Check DOM/AX and actual announcements separately.

- **Output:** Label/role/status relationship specification

- **Boundary:** ARIA is not substitute for working native behavior

- **Verification:** Inspect accessibility tree and AT if available

- **Acceptance:** Programmatic names/roles/relationships correct in tested scope

- **Correction and regression:** Correct labels, roles and DOM structure; retest

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, H04, S04; formula candidates none.

### T01.3 — Reading and interaction order

- **Purpose:** Reading and interaction order in HTML semantics

- **Inputs:** DOM order, CSS reordering, focus sequence

- **Preconditions:** DOM and expected task order known

- **Operation:** Preserve meaningful order for keyboard and AT

- **Output:** Reading/focus order findings

- **Boundary:** Visual reorder may not change DOM order

- **Verification:** Test tab sequence and document reading at viewport variations

- **Acceptance:** Meaningful sequence and accessible actions preserved

- **Correction and regression:** Reorder DOM or layout appropriately

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, H04, S04; formula candidates none.

## T02 — CSS layout

Related groups: S02, S05, G04. Formula candidates: F23, F24, F25, F28, F29.

### T02.1 — Box model and units

- **Purpose:** Box model and units in CSS layout

- **Inputs:** CSS properties, padding/border, box-sizing, em/rem/lh/cap/container

- **Preconditions:** Box-sizing and unit referents known

- **Operation:** F29 with content size; identify actual unit referent and CSS resolution

- **Output:** Used-size calculation and measured discrepancy

- **Boundary:** Specified width may be border box; actual line boxes differ from lh unit

- **Verification:** Inspect computed style and measured rectangles Validate CSS calc syntax and inspect computed/used geometry, including invalid-at-computed-value-time custom property substitutions. Valid formula algebra does not ensure valid CSS grammar.

- **Acceptance:** Expected used sizes and units match or deviation explained

- **Correction and regression:** Change sizing rule or referent; verify wrapping

- **Direct formulas:** F29; **Owned formulas:** F29. **Related:** S02, S05, G04; formula candidates F23, F24, F25, F28, F29.

### T02.2 — Intrinsic layouts

- **Purpose:** Intrinsic layouts in CSS layout

- **Inputs:** min-content/max-content, track constraints, gap, flex shrink

- **Preconditions:** Intrinsic content requirements and container known

- **Operation:** Use Grid/Flexbox with intrinsic sizing and min-width:0 where appropriate Distinguish minimum track sizing from content breaking; minmax(0,1fr) or min-width:0 can fix the track yet leave unbreakable content overflowing. Use wrapping only when content semantics permit, otherwise local scroll or alternate representation.

- **Output:** Grid/Flex sizing rules and overflow status

- **Boundary:** min-width:0 can permit clipping if no wrap; hard min still must hold

- **Verification:** Measure actual overflow and widths with long content

- **Acceptance:** No hidden required content and capacity criteria met

- **Correction and regression:** Adjust wrap/tracks/reflow, not blindly shrink

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S02, S05, G04; formula candidates F23, F24, F25, F28, F29.

### T02.3 — Logical responsive rules

- **Purpose:** Logical responsive rules in CSS layout

- **Inputs:** direction, writing mode, container dimensions, breakpoints

- **Preconditions:** Writing mode and relevant container dimensions known

- **Operation:** Use inline/block properties and appropriate media/container queries; derive from capacity

- **Output:** Responsive logical CSS rule and regression results

- **Boundary:** Browser support and writing modes differ; check actual target

- **Verification:** Test required widths, RTL, zoom, short viewport and overflow

- **Acceptance:** Structure adapts without unintended oscillation or inaccessible controls

- **Correction and regression:** Revise query thresholds/logic; rerun regression

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S02, S05, G04; formula candidates F23, F24, F25, F28, F29.

## T03 — SVG and raster

Related groups: G01, G02, P05. Formula candidates: F06, F38.

### T03.1 — ViewBox transforms

- **Purpose:** ViewBox transforms in SVG and raster

- **Inputs:** viewBox, viewport, preserveAspectRatio, transforms

- **Preconditions:** Positive viewBox/viewport dimensions and mapping mode known

- **Operation:** Compute horizontal/vertical scale and translation; uniform fit based on mode For viewBox meet use min(sx,sy), slice max(sx,sy), none independent axes; include viewBox origin and alignment translation. Inspect clipping.

- **Output:** Scale/translation mapping

- **Boundary:** F38 alone not full transform; meet/slice differ

- **Verification:** Measure SVG bounds and rendered coordinates

- **Acceptance:** Mapping matches intended geometry

- **Correction and regression:** Fix viewBox/aspect or transform order

- **Direct formulas:** F38; **Owned formulas:** F38. **Related:** G01, G02, P05; formula candidates F06, F38.

### T03.2 — Stroke and clipping

- **Purpose:** Stroke and clipping in SVG and raster

- **Inputs:** paths, vector-effect, stroke width, clip/mask, scale

- **Preconditions:** Path, stroke and clipping policy known

- **Operation:** Select scaling or non-scaling stroke according to role; check painted extents

- **Output:** Stroke/clipping specification and findings

- **Boundary:** Non-scaling stroke can break intended proportion; clip may remove focus

- **Verification:** Inspect path/render at scales and clipped bounds

- **Acceptance:** No unintended clipping or distorted stroke

- **Correction and regression:** Adjust stroke policy or clip bounds; recheck icon family

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G01, G02, P05; formula candidates F06, F38.

### T03.3 — Raster inspection

- **Purpose:** Raster inspection in SVG and raster

- **Inputs:** rendered asset, DPR, zoom, alignment and AA

- **Preconditions:** Actual raster and environment available for runtime claim

- **Operation:** Compare actual screenshots with ideal coverage; inspect fine detail

- **Output:** Raster evidence or explicit unavailable status

- **Boundary:** Raster differs by engine/device; no universal snapping

- **Verification:** Capture target browser raster and evaluate pixel distribution Measure actual pixel samples at defined locations and DPR; document raster primitive (CSS rectangle, border, SVG path), color and compositing assumptions. Compare equivalent coverage only for the chosen solid foreground/background model; do not equate CSS width with device coverage or infer general antialiasing from one primitive. In HTML-embedded SVG, quote attributes before self-closing slashes; an unquoted attribute adjacent to a slash can change the value and invalidate paint despite nonempty geometry. Verify computed stroke and actual visual output.

- **Acceptance:** Visual detail acceptable in tested environments

- **Correction and regression:** Align or change stroke selectively; retain fractional motion when needed

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G01, G02, P05; formula candidates F06, F38.

## T04 — Font implementation

Related groups: G05, T02. Formula candidates: F14, F15, F16.

### T04.1 — Loading and fallback

- **Purpose:** Loading and fallback in Font implementation

- **Inputs:** font files, loading state, fallback metrics, language

- **Preconditions:** Font assets/loading context known

- **Operation:** Inspect font availability and fallback; reserve layout where feasible

- **Output:** Font/fallback and shift findings

- **Boundary:** Nominal family does not prove loaded face; network affects behavior

- **Verification:** Check document.fonts and actual rendered metrics When browser tooling permits inspect actual platform fonts for text runs (for example a platform-font inspection capability if exposed); computed font-family is a preference list, not proof of selected face. Test real script samples, record glyph counts and fallback, measure ink and line boxes separately. Font-family requests can resolve to different faces and script-specific fallbacks; measure actual runs.

- **Acceptance:** Correct font or explicit fallback behavior; no unhandled shift

- **Correction and regression:** Use appropriate fallback or adjust metrics and layout

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G05, T02; formula candidates F14, F15, F16.

### T04.2 — Shaping and baseline

- **Purpose:** Shaping and baseline in Font implementation

- **Inputs:** script, font, glyphs, kerning, direction, baseline

- **Preconditions:** Script/font and actual glyph sample known

- **Operation:** Measure shaped text and first-line reference rather than assume glyph widths

- **Output:** Shaping/baseline measurement and correction

- **Boundary:** Mixed scripts, ligatures, marks, descenders change ink bounds

- **Verification:** Use browser text metrics and rendered inspection

- **Acceptance:** Alignment and ink spacing suit actual script/context

- **Correction and regression:** Change font, reference or spacing; preserve readability

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G05, T02; formula candidates F14, F15, F16.

### T04.3 — Wrapping and sizing

- **Purpose:** Wrapping and sizing in Font implementation

- **Inputs:** text content, width, whitespace, line-height, locale

- **Preconditions:** Text content and container width known

- **Operation:** Measure intrinsic widths and line boxes across zoom and dynamic content

- **Output:** Line wraps and actual content dimensions

- **Boundary:** Fixed line count assumption invalid when wrapping changes

- **Verification:** Inspect scroll/client dimensions and line wraps

- **Acceptance:** Content fits or uses authorized accessible alternate representation

- **Correction and regression:** Allow wrapping or reflow and propagate height change

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G05, T02; formula candidates F14, F15, F16.

## T05 — Interaction logic

Related groups: D01, D06, H06. Formula candidates: none.

### T05.1 — Event mapping

- **Purpose:** Event mapping in Interaction logic

- **Inputs:** events, authoritative state, control and permissions

- **Preconditions:** Allowed events and state transitions defined

- **Operation:** Map allowed events to explicit transitions and UI representation

- **Output:** Event/state implementation and transition evidence

- **Boundary:** Hover/pointer only insufficient; state not authorized by visual control

- **Verification:** Inspect event trace and keyboard/pointer inputs

- **Acceptance:** Only legal actions occur in tested model/implementation

- **Correction and regression:** Repair handler or state guard

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** D01, D06, H06; formula candidates none.

### T05.2 — Feedback implementation

- **Purpose:** Feedback implementation in Interaction logic

- **Inputs:** state, status message, focus, reduced motion

- **Preconditions:** Authoritative status and feedback requirements defined

- **Operation:** Render truthful feedback and appropriate accessible announcement

- **Output:** Feedback mapping and accessible announcement

- **Boundary:** Visual transition does not establish data success

- **Verification:** Inspect DOM, state trace and screen reader if available

- **Acceptance:** Feedback matches state and remains accessible

- **Correction and regression:** Repair semantics or timing separately from backend

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** D01, D06, H06; formula candidates none.

### T05.3 — Race and duplicate actions

- **Purpose:** Race and duplicate actions in Interaction logic

- **Inputs:** request IDs, idempotency keys, versions, backend outcomes

- **Preconditions:** Request identity and backend capabilities known or unknown

- **Operation:** Guard duplicate UI input; reconcile stale responses and server idempotency Same logical transaction uses same idempotency key under verified server contract; stale view response may be ignored but side-effect outcomes must be reconciled.

- **Output:** Race/duplicate guard and unresolved backend criteria

- **Boundary:** UI guard cannot prove backend single execution; don't retry unknown blindly

- **Verification:** Test repeated events and real server separately

- **Acceptance:** No stale UI overwrite in test; duplicate prevention only if server proven

- **Correction and regression:** Use authoritative status and idempotency; test failure/recovery

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** D01, D06, H06; formula candidates none.

## T06 — Runtime quality

Related groups: T01, T02, T03, T04, T05, E05. Formula candidates: F36.

### T06.1 — Rendering workload

- **Purpose:** Rendering workload in Runtime quality

- **Inputs:** trace of style/layout/paint/composite, refresh rate

- **Preconditions:** Target environment and profiler available for runtime claim

- **Operation:** Profile measured work; F36 gives nominal refresh interval; optimize measured causes; Distinguish style/layout/paint/composite; transform or opacity may be composited but do not guarantee layer promotion or no paint; profile actual workload

- **Output:** Rendering trace and bottleneck diagnosis

- **Boundary:** Transform/opacity not guaranteed compositor-only; no fixed frame budget proof

- **Verification:** Record performance trace on target device

- **Acceptance:** Project frame objective met in measured scope or unknown

- **Correction and regression:** Reduce costly effects/layout or workload and reprofile

- **Direct formulas:** F36; **Owned formulas:** F36. **Related:** T01, T02, T03, T04, T05, E05; formula candidates F36.

### T06.2 — Web performance

- **Purpose:** Web performance in Runtime quality

- **Inputs:** field/lab metrics LCP, INP, CLS, device/network

- **Preconditions:** Metric source and measurement context known

- **Operation:** Measure metrics using appropriate tools; p75 field for CWV thresholds

- **Output:** Lab or field CWV result with scope

- **Boundary:** Lab proxy not field p75; no claim from theoretical budgets

- **Verification:** Collect field data or report lab separately

- **Acceptance:** LCP<=2.5s INP<=200ms CLS<=0.1 at p75 where applicable

- **Correction and regression:** Diagnose actual bottleneck and rerun comparable tests

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** T01, T02, T03, T04, T05, E05; formula candidates F36.

### T06.3 — Accessibility runtime

- **Purpose:** Accessibility runtime in Runtime quality

- **Inputs:** actual site, keyboard, screen reader, zoom, states, preference

- **Preconditions:** Actual site and applicable criteria known

- **Operation:** Combine automated checks and manual tasks; verify applicable WCAG criteria

- **Output:** Accessibility runtime test ledger

- **Boundary:** Automated partial checks not conformance; no AT proof from screenshots

- **Verification:** Run accessibility inspection and real task testing as available

- **Acceptance:** Applicable tested criteria pass with evidence; unknowns remain

- **Correction and regression:** Fix failed criteria and repeat affected tests

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** T01, T02, T03, T04, T05, E05; formula candidates F36.
