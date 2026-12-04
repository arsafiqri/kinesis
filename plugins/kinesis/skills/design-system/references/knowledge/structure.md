# Structure — operational units

Use the IDs for targeted retrieval. Apply only relevant prerequisites; related groups and formula candidates are not mandatory steps.

## Group index

- **S01** — Composition
- **S02** — Grid and rhythm
- **S03** — Whitespace
- **S04** — Information hierarchy
- **S05** — Density and overflow
- **S06** — Dependency

## S01 — Composition

Related groups: G05, P02, S04. Formula candidates: F14, F15.

### S01.1 — Alignment axes

- **Purpose:** Alignment axes in Composition

- **Inputs:** element bounds, baseline, grid, semantic groups

- **Preconditions:** Relevant alignment references and content known

- **Operation:** Choose edge/baseline/center anchors based on content; permit optical exceptions

- **Output:** Alignment specification and measured residual

- **Boundary:** Multiline and asymmetric shapes require contextual anchors

- **Verification:** Measure aligned positions and inspect layout

- **Acceptance:** Required axes aligned within declared tolerance

- **Correction and regression:** Change reference or layout alignment; retest font variants

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G05, P02, S04; formula candidates F14, F15.

### S01.2 — Component composition

- **Purpose:** Component composition in Composition

- **Inputs:** components, relative priority, whitespace, container

- **Preconditions:** Component roles and section purpose known

- **Operation:** Place and size according to grouping and meaningful relationships

- **Output:** Section arrangement and relationship rationale

- **Boundary:** No mandatory hero/card composition; content determines arrangement

- **Verification:** Inspect section structure and task sequence

- **Acceptance:** Components support purpose and no overlap/hidden information

- **Correction and regression:** Reorganize rather than merely shrink content

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G05, P02, S04; formula candidates F14, F15.

### S01.3 — Bidirectional composition

- **Purpose:** Bidirectional composition in Composition

- **Inputs:** macro intent, local defects and dependency map

- **Preconditions:** Macro intent and local change context known

- **Operation:** Derive detail from overall character and feed local constraints upward

- **Output:** Bidirectional change impact and corrected composition

- **Boundary:** Local optimization can break whole-page rhythm

- **Verification:** Compare page and detail views before/after

- **Acceptance:** Local correction preserves global goals and hard constraints

- **Correction and regression:** Trace root cause and revise appropriate level

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G05, P02, S04; formula candidates F14, F15.

## S02 — Grid and rhythm

Related groups: G04, T02, S05. Formula candidates: F02, F03, F23, F24, F25, F28.

### S02.1 — Column capacity

- **Purpose:** Column capacity in Grid and rhythm

- **Inputs:** available width A, min width, gap, margin, max count

- **Preconditions:** Net width, gap and minimum widths known

- **Operation:** F25 then clamp candidate count only if min width checked; F24 for equal tracks

- **Output:** Feasible count and widths or conflict

- **Boundary:** A below min width means infeasible even with one column

- **Verification:** Compute track widths and compare actual grid

- **Acceptance:** No minimum violation or explicit alternative representation

- **Correction and regression:** Reflow, adjust legitimate min or change content representation

- **Direct formulas:** F03, F23, F24, F25; **Owned formulas:** F03, F23, F24, F25. **Related:** G04, T02, S05; formula candidates F02, F03, F23, F24, F25, F28.

### S02.2 — Spacing derivation

- **Purpose:** Spacing derivation in Grid and rhythm

- **Inputs:** semantic spacing role, b,k, container and density

- **Preconditions:** Semantic spacing roles and anchor defined

- **Operation:** F02 for candidate gaps; choose full or half scale consistently

- **Output:** Spacing candidates and role mapping

- **Boundary:** Negative/free spaces and constraints may not fit discrete scale

- **Verification:** Record each reference and measure used gap

- **Acceptance:** Spacing roles distinguish related and unrelated groups

- **Correction and regression:** Adjust anchors or scale levels with rationale

- **Direct formulas:** F02; **Owned formulas:** none. **Related:** G04, T02, S05; formula candidates F02, F23, F24, F25, F28.

### S02.3 — Rhythm under resize

- **Purpose:** Rhythm under resize in Grid and rhythm

- **Inputs:** viewport, margins, gaps, repeated blocks, wrapping

- **Preconditions:** Viewport interval and margin/gap rules defined

- **Operation:** Use continuous F28 generalized; verify A(W) monotonic when intended

- **Output:** Capacity sweep and rhythm change findings

- **Boundary:** Changing gap/min constraints can still cause threshold flips; fixed integers not mandatory

- **Verification:** Sweep viewport and inspect line wraps/track rounding

- **Acceptance:** No unintended capacity drop, expected breakpoint changes documented

- **Correction and regression:** Smooth transitions or derive thresholds from actual capacity

- **Direct formulas:** F28; **Owned formulas:** F28. **Related:** G04, T02, S05; formula candidates F02, F23, F24, F25, F28.

## S03 — Whitespace

Related groups: P01, G05, S02. Formula candidates: F02.

### S03.1 — Internal external space

- **Purpose:** Internal external space in Whitespace

- **Inputs:** content bounds, padding, gaps, surrounding groups

- **Preconditions:** Content bounds and spacing layer identified

- **Operation:** Separate internal ink spacing, element gaps and group separation

- **Output:** Internal/external spacing specification

- **Boundary:** Line box is not ink; margins may collapse or logical axes change

- **Verification:** Measure actual geometry and assess groups

- **Acceptance:** Space supports containment and separation

- **Correction and regression:** Adjust correct layer of spacing, not all margins

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** P01, G05, S02; formula candidates F02.

### S03.2 — Semantic spacing hierarchy

- **Purpose:** Semantic spacing hierarchy in Whitespace

- **Inputs:** relatedness and information hierarchy, scale levels

- **Preconditions:** Semantic relationships known

- **Operation:** Map stronger relationships to appropriate smaller gaps while preserving legibility

- **Output:** Spacing hierarchy and grouping hypothesis

- **Boundary:** Common region/color can override proximity; not universal ratio

- **Verification:** Compare grouping before/after and visual task cue

- **Acceptance:** Grouping coherent with semantics

- **Correction and regression:** Adjust whitespace plus boundary if needed

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** P01, G05, S02; formula candidates F02.

### S03.3 — Reflow grouping

- **Purpose:** Reflow grouping in Whitespace

- **Inputs:** wrapped content, RTL, reduced viewport, container

- **Preconditions:** Reflow state and logical axes known

- **Operation:** Maintain group integrity and separators when columns stack

- **Output:** Preserved grouping assessment

- **Boundary:** Fixed heights and gaps may break associations

- **Verification:** Inspect multiple sizes and languages

- **Acceptance:** No ambiguous reassociation or clipped information

- **Correction and regression:** Change section flow/spacing based on logical groups

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** P01, G05, S02; formula candidates F02.

## S04 — Information hierarchy

Related groups: H01, D01, P03. Formula candidates: none.

### S04.1 — Priority structure

- **Purpose:** Priority structure in Information hierarchy

- **Inputs:** user task, content roles, action risk

- **Preconditions:** Task priority and information roles known

- **Operation:** Rank information by need; choose heading structure and emphasis

- **Output:** Information hierarchy and reading order

- **Boundary:** Visual prominence alone not semantic order

- **Verification:** Inspect headings, reading order and task discovery

- **Acceptance:** Primary task discoverable; actual user success separate

- **Correction and regression:** Change structure or emphasis without losing secondary access

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, D01, P03; formula candidates none.

### S04.2 — Navigation semantics

- **Purpose:** Navigation semantics in Information hierarchy

- **Inputs:** hierarchy, current item, progress, completion, disclosure

- **Preconditions:** Navigation purpose and state semantics defined

- **Operation:** Choose among edge bar, rail guide, smooth guide, dotted, numbered, ring markers, disclosure, checked, table of contents or new form; Use edge bar for current-item emphasis; rail/smooth guide for spatial continuity; dotted/numbered/ring markers for appropriate sequence or progress; disclosure for expansion; checked for completion; table of contents for document orientation. These proposed mappings are synthesis, not verified exclusive source meanings

- **Output:** Navigation mechanism and marker mapping

- **Boundary:** Variants are inventory, not templates; progress and active are not interchangeable

- **Verification:** Review navigation state and keyboard interaction

- **Acceptance:** Each marker has distinct meaning and programmatic representation; Do not present completion as current or a visual rail as keyboard focus; combine states if necessary and expose semantics

- **Correction and regression:** Change indicator or navigation structure; retain content and state

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, D01, P03; formula candidates none.

### S04.3 — State distinction

- **Purpose:** State distinction in Information hierarchy

- **Inputs:** active, focus, hover, selected, completed, progress states

- **Preconditions:** Independent interaction/state flags defined

- **Operation:** Represent independent states and combinations via semantic and visual cues Preserve independent completion while changing current item; distinguish aria-current page, step and location according to actual semantics. Disclosure state can be independent of navigation state. Selection controls and real navigation links have different contracts; do not substitute one for the other.

- **Output:** State distinction matrix and cues

- **Boundary:** A single accent cannot mean every state; hover unavailable on touch

- **Verification:** Inspect state matrix and keyboard/pointer

- **Acceptance:** All required states distinguishable and meaningful

- **Correction and regression:** Add labels/shape/focus styles and correct state mapping

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, D01, P03; formula candidates none.

## S05 — Density and overflow

Related groups: S02, T02, H04. Formula candidates: F23, F25, F27.

### S05.1 — Capacity

- **Purpose:** Capacity in Density and overflow

- **Inputs:** available block/inline size, intrinsic content, gaps

- **Preconditions:** Available space, content dimensions and gap known

- **Operation:** Compute width/row capacities with explicit gaps; check minimums after count

- **Output:** Capacity and overflow amount

- **Boundary:** Mixed row heights, scrollbars and long unbroken text change capacity

- **Verification:** Measure scrollWidth/clientWidth and actual row heights

- **Acceptance:** No unhandled overflow under required conditions

- **Correction and regression:** Reflow, wrap or change representation; preserve access

- **Direct formulas:** F23, F24, F25, F27; **Owned formulas:** F27. **Related:** S02, T02, H04; formula candidates F23, F24, F25, F27.

### S05.2 — Clipping

- **Purpose:** Clipping in Density and overflow

- **Inputs:** content bounds, clip regions, fades, focus ring

- **Preconditions:** Clip boundary and meaningful content/focus identified

- **Operation:** Find hidden content and control boundaries; reserve edge fade/control space

- **Output:** Clipping findings and accessible escape strategy

- **Boundary:** Clipping can mask focus or hide meaningful text

- **Verification:** Inspect screenshot, geometry and keyboard traversal

- **Acceptance:** Important content reachable and focus meets criteria

- **Correction and regression:** Adjust clipping container or controls; retest keyboard and scroll

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S02, T02, H04; formula candidates F23, F25, F27.

### S05.3 — Overflow navigation

- **Purpose:** Overflow navigation in Density and overflow

- **Inputs:** wide table/tabs, viewport, meaning, user constraints

- **Preconditions:** Wide content and allowed alternatives defined

- **Operation:** Choose local scroll, overflow menu/arrows, reflow or accessible alternate representation

- **Output:** Overflow strategy or unresolved conflict

- **Boundary:** 2D reflow exception scoped; no-scroll plus fixed min may be infeasible

- **Verification:** Test scrolling, discoverability, focus and preservation of header relations Measure clientWidth/scrollWidth and actual logical scroll position; disable or hide unavailable directional controls at both ends and when there is no overflow. Re-evaluate after resize, content/font changes and direction changes. Fade is decorative, noninteractive, should not cover keyboard focus; test clipping and terminal focus independently of scrollability.

- **Acceptance:** Content accessible under allowed interaction; conflict reported when impossible

- **Correction and regression:** Provide semantic alternate layout or seek constraint revision

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S02, T02, H04; formula candidates F23, F25, F27.

## S06 — Dependency

Related groups: G04, S01, T04, E06. Formula candidates: F26.

### S06.1 — Micro macro graph

- **Purpose:** Micro macro graph in Dependency

- **Inputs:** component structure, inputs, downstream decisions

- **Preconditions:** Artifact version and changed variables known

- **Operation:** Map typed requires/derives/invalidates edges and project version

- **Output:** Typed project dependency links

- **Boundary:** Graph may cycle; computational dependencies need explicit solver/order

- **Verification:** Inspect adjacency, trace changed input through outputs

- **Acceptance:** Affected decisions and evidence identified

- **Correction and regression:** Add missing edges or resolve cycle before evaluation

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G04, S01, T04, E06; formula candidates F26.

### S06.2 — Height propagation

- **Purpose:** Height propagation in Dependency

- **Inputs:** old/new line count, line height, padding, gaps

- **Preconditions:** Old/new line count and measured or modeled heights known

- **Operation:** F26; include border/content changes separately if relevant

- **Output:** Height delta and downstream impact

- **Boundary:** Nonuniform line boxes and wrapping require measurement

- **Verification:** Compare before/after actual heights and breaks

- **Acceptance:** Calculated model correct, runtime verified only with measurement

- **Correction and regression:** Recompute from real lines or revise container

- **Direct formulas:** F26; **Owned formulas:** F26. **Related:** G04, S01, T04, E06; formula candidates F26.

### S06.3 — Regression scope

- **Purpose:** Regression scope in Dependency

- **Inputs:** change set, previous results, dependencies

- **Preconditions:** Change set and prior evidence ledger available

- **Operation:** Invalidate impacted evidence; preserve unaffected valid results; Traverse forward invalidates and reverse requires/derives using a visited set; propagate through project-specific typed links; record unknown impact if the graph is incomplete

- **Output:** Invalidated criteria and regression scope

- **Boundary:** Uncertain dependencies require wider checks; no claim unchanged without basis

- **Verification:** Review baseline and changed nodes

- **Acceptance:** All impacted mandatory criteria rerun or reported unknown

- **Correction and regression:** Expand trace, repair or rollback targeted changes

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G04, S01, T04, E06; formula candidates F26.
