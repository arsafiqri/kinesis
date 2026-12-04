# Human Experience — operational units

Use the IDs for targeted retrieval. Apply only relevant prerequisites; related groups and formula candidates are not mandatory steps.

## Group index

- **H01** — Mental model
- **H02** — Cognitive load
- **H03** — Attention and decision
- **H04** — Ergonomics and access
- **H05** — Trust and habit
- **H06** — Error and recovery

## H01 — Mental model

Related groups: S04, D01, T01. Formula candidates: none.

### H01.1 — Task understanding

- **Purpose:** Task understanding in Mental model

- **Inputs:** audience, task, environment, expected result

- **Preconditions:** User goal/brief available; assumptions labeled

- **Operation:** Map user goal and steps to system functions

- **Output:** Task model and unknowns

- **Boundary:** Audience assumptions not observed facts

- **Verification:** Interview/task evidence if available; otherwise explicit hypothesis

- **Acceptance:** Design addresses stated intent and unresolved assumptions identified

- **Correction and regression:** Reframe task or seek essential user input

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S04, D01, T01; formula candidates none.

### H01.2 — Signifier and function

- **Purpose:** Signifier and function in Mental model

- **Inputs:** control labels, affordances, roles, action consequences

- **Preconditions:** Action semantics and consequences known

- **Operation:** Match representation and semantics to action; distinguish save vs publish

- **Output:** Signifier and function mapping

- **Boundary:** Icon familiarity varies; ambiguous labels need context

- **Verification:** Inspect labels and test prediction of action

- **Acceptance:** Action purpose and consequence understandable; users required for empirical claim

- **Correction and regression:** Rename or redesign controls and feedback

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S04, D01, T01; formula candidates none.

### H01.3 — Feedback model

- **Purpose:** Feedback model in Mental model

- **Inputs:** state, trigger, expected outcomes, errors

- **Preconditions:** Known state and expected user response defined

- **Operation:** Communicate accurate results and next action

- **Output:** Feedback and recovery specification

- **Boundary:** Animation or visual feedback cannot prove backend state

- **Verification:** Review state transitions and representative task outcomes

- **Acceptance:** No misleading feedback or inaccessible state

- **Correction and regression:** Fix state mapping and provide recovery

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** S04, D01, T01; formula candidates none.

## H02 — Cognitive load

Related groups: H01, S04. Formula candidates: none.

### H02.1 — Memory demands

- **Purpose:** Memory demands in Cognitive load

- **Inputs:** steps, required remembered data, comparison task

- **Preconditions:** Task steps and required data known

- **Operation:** Identify recall burden and externalize relevant information

- **Output:** Recall burden inventory

- **Boundary:** No universal 4-item or menu count limit

- **Verification:** Task analysis, compare completion/error with users if possible

- **Acceptance:** Unnecessary memory demands reduced in design rationale

- **Correction and regression:** Persist context or split steps appropriately

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, S04; formula candidates none.

### H02.2 — Recognition support

- **Purpose:** Recognition support in Cognitive load

- **Inputs:** labels, history, recent choices, affordances

- **Preconditions:** Information required at each decision known

- **Operation:** Use clear choices, previews and visible context instead of recall when useful

- **Output:** Recognition and context support proposal

- **Boundary:** Too many visible options can add distraction

- **Verification:** Compare discoverability and error patterns

- **Acceptance:** Relevant information available at moment of decision

- **Correction and regression:** Reorganize cues and reduce irrelevant content

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, S04; formula candidates none.

### H02.3 — Comparison context

- **Purpose:** Comparison context in Cognitive load

- **Inputs:** options, decision attributes, user progress

- **Preconditions:** Comparison attributes and persistence constraints known

- **Operation:** Keep comparable attributes aligned and preserve selections on navigation

- **Output:** Comparison/preservation plan

- **Boundary:** Privacy and stale values may limit persistence

- **Verification:** Inspect back/forward and changed data cases

- **Acceptance:** Users can compare without losing valid selections

- **Correction and regression:** Restore safe state or mark changed data clearly

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, S04; formula candidates none.

## H03 — Attention and decision

Related groups: P03, H01, E04. Formula candidates: F20, F21, F22.

### H03.1 — Attention priorities

- **Purpose:** Attention priorities in Attention and decision

- **Inputs:** goal, content and competing visual cues

- **Preconditions:** User goal and competing information identified

- **Operation:** Prioritize task-relevant signals; compare alternative emphasis

- **Output:** Attention hierarchy hypothesis

- **Boundary:** Salience cannot be inferred from contrast alone

- **Verification:** Review task sequence and measure attention if available

- **Acceptance:** Essential decisions discoverable in context

- **Correction and regression:** Reduce distracting emphasis or restructure content

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** P03, H01, E04; formula candidates F20, F21, F22.

### H03.2 — Choice entropy

- **Purpose:** Choice entropy in Attention and decision

- **Inputs:** probabilities p_i, available actions, task complexity

- **Preconditions:** Choice distribution valid or assumed explicitly

- **Operation:** F22 including p=0 convention; log2 n only equal likelihood

- **Output:** Entropy with model scope

- **Boundary:** Entropy not direct reaction time; complexity and familiarity matter

- **Verification:** Check distribution and compute entropy; test actual decisions separately

- **Acceptance:** Math correct and claims limited to model

- **Correction and regression:** Use measured probabilities or avoid timing claims

- **Direct formulas:** F22; **Owned formulas:** F22. **Related:** P03, H01, E04; formula candidates F20, F21, F22.

### H03.3 — Decision cost

- **Purpose:** Decision cost in Attention and decision

- **Inputs:** distance, target width, options, stakes and timing

- **Preconditions:** Task/device data or declared model parameters known

- **Operation:** Compare Fitts model when applicable and task errors/effort otherwise

- **Output:** Decision trade-off and calibrated/uncalibrated model result

- **Boundary:** Fitts coefficients device/task-specific; no arbitrary timing constants

- **Verification:** Measure task completion, errors and calibrated data

- **Acceptance:** Trade-off justified by relevant evidence

- **Correction and regression:** Change target or flow; reassess consequence and access

- **Direct formulas:** F20, F21; **Owned formulas:** F20, F21. **Related:** P03, H01, E04; formula candidates F20, F21, F22.

## H04 — Ergonomics and access

Related groups: G06, P04, T01, T06. Formula candidates: F19, F20, F21, F31, F43.

### H04.1 — Input targets

- **Purpose:** Input targets in Ergonomics and access

- **Inputs:** pointer/touch target geometry, device, adjacent targets

- **Preconditions:** Applicable target rule and device context known

- **Operation:** Check applicable WCAG target size/spacing exceptions and project min; Fitts only calibrated For WCAG 2.5.8 spacing exception, test a 24 CSS px diameter circle centered on each undersized target bounding box against other targets and circles of other undersized targets; simple non-overlap of hit boxes is insufficient. Check other exceptions separately.

- **Output:** Target/spacing evaluation and exception status

- **Boundary:** 24px AA has exceptions; 44px not universal AA minimum

- **Verification:** Inspect actual hit region and keyboard/touch tests

- **Acceptance:** Applicable rules met and no unintended neighboring action

- **Correction and regression:** Expand/separate target or alternative control

- **Direct formulas:** F19, F20, F21; **Owned formulas:** none. **Related:** G06, P04, T01, T06; formula candidates F19, F20, F21, F31, F43.

### H04.2 — Focus and assistive access

- **Purpose:** Focus and assistive access in Ergonomics and access

- **Inputs:** DOM, accessible names, tab order, overlays, states

- **Preconditions:** Actual controls and keyboard/AT access for runtime evaluation

- **Operation:** Test keyboard, focus visible/not entirely obscured, screen reader feedback Distinguish focus visible (2.4.7) from focus not entirely obscured (2.4.11 AA). Full visibility is a stricter project criterion, not AA minimum. Check actual focused component.

- **Output:** Focus and accessible interaction findings

- **Boundary:** Automated checks not complete; CSS order may differ from DOM

- **Verification:** Run manual keyboard, accessibility tree and AT tests if available

- **Acceptance:** All applicable tested criteria pass; unknown explicitly retained

- **Correction and regression:** Repair semantics/focus/scroll, then rerun affected tests

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G06, P04, T01, T06; formula candidates F19, F20, F21, F31, F43.

### H04.3 — Readable adaptation

- **Purpose:** Readable adaptation in Ergonomics and access

- **Inputs:** text, color pairs, zoom, language, reduced-motion preference

- **Preconditions:** Relevant color, layout and preference contexts known

- **Operation:** Check contrast, reflow, text resize/spacing, non-color cues and preference

- **Output:** Accessibility criteria results by scope

- **Boundary:** 2D content exception limited; actual fonts/controls require browser

- **Verification:** Test actual layouts at zoom and text spacing, and color pairs

- **Acceptance:** Content and function retained under applicable criteria

- **Correction and regression:** Reflow, modify palette or provide accessible alternate representation

- **Direct formulas:** F31; **Owned formulas:** none. **Related:** G06, P04, T01, T06; formula candidates F19, F20, F21, F31, F43.

## H05 — Trust and habit

Related groups: H01, D06, T05. Formula candidates: none.

### H05.1 — Truthful feedback

- **Purpose:** Truthful feedback in Trust and habit

- **Inputs:** known backend status, uncertainty, wording

- **Preconditions:** Authoritative state or uncertainty known

- **Operation:** Only state what evidence establishes; distinguish pending/unknown/fail/success

- **Output:** Truthful status wording and verification path

- **Boundary:** Network timeout not final result; no fake reassurance

- **Verification:** Compare displayed text with underlying state evidence

- **Acceptance:** No false certainty or hidden consequence

- **Correction and regression:** Correct status text and provide verification route

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, D06, T05; formula candidates none.

### H05.2 — Learnable patterns

- **Purpose:** Learnable patterns in Trust and habit

- **Inputs:** existing navigation/control conventions, user expectations

- **Preconditions:** Existing patterns and expected task flow known

- **Operation:** Preserve valid placement and behavior; revise misleading patterns

- **Output:** Consistency changes with rationale

- **Boundary:** Consistency can perpetuate bad design; do not optimize compulsive engagement

- **Verification:** Compare repeated tasks and changes from baseline

- **Acceptance:** Pattern coherent and reversible where appropriate

- **Correction and regression:** Improve bad pattern while preserving context and orientation

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, D06, T05; formula candidates none.

### H05.3 — Control and trust

- **Purpose:** Control and trust in Trust and habit

- **Inputs:** permissions, reversibility, cost, privacy, consent

- **Preconditions:** Consent, authority and consequences defined

- **Operation:** Show consequences, control and relevant evidence without manipulation

- **Output:** User control and trust-risk assessment

- **Boundary:** UI cannot guarantee security or trust; claims require relevant proof

- **Verification:** Inspect critical flows and user feedback when available

- **Acceptance:** No misleading consent/price/status; user control retained

- **Correction and regression:** Revise flow and validate actual underlying behavior

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** H01, D06, T05; formula candidates none.

## H06 — Error and recovery

Related groups: G06, D06, T05. Formula candidates: none.

### H06.1 — Error classification

- **Purpose:** Error classification in Error and recovery

- **Inputs:** action log, intent, observed failure

- **Preconditions:** Action, intended result and observed outcome known

- **Operation:** Distinguish slip, mistake, memory lapse, state confusion, system fault

- **Output:** Error category or competing hypotheses

- **Boundary:** Cause may be uncertain; do not blame user

- **Verification:** Compare action, context and actual outcome

- **Acceptance:** Hypotheses separated from confirmed cause

- **Correction and regression:** Collect discriminating evidence then target cause

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G06, D06, T05; formula candidates none.

### H06.2 — Prevention by consequence

- **Purpose:** Prevention by consequence in Error and recovery

- **Inputs:** destructive action, neighboring controls, state and risk

- **Preconditions:** Risk and available recovery methods known

- **Operation:** Use distinct hit areas, stable controls, appropriate undo/confirmation; For close controls distinguish hover reveal from action activation; keep hit regions stable on pointer entry/exit; test entry paths and repeated input, not timing alone

- **Output:** Prevention controls and risk tests

- **Boundary:** Hover delays 0.07/0.18s source observations not safety thresholds; UI disable not backend idempotency

- **Verification:** Test accidental hover, rapid clicks, pointer/keyboard and server separately

- **Acceptance:** No unintentional action in tested conditions; server claims supported

- **Correction and regression:** Separate controls or change confirmation/recovery; verify server if needed

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G06, D06, T05; formula candidates none.

### H06.3 — Recovery design

- **Purpose:** Recovery design in Error and recovery

- **Inputs:** error/unknown state, preserved user data, reversibility

- **Preconditions:** Confirmed vs unknown outcome distinguished

- **Operation:** Offer status check, retry only when safe, undo or return with details

- **Output:** Recovery transition and preserved data plan

- **Boundary:** Irreversible/unknown outcomes require reconciliation before retry

- **Verification:** Test rejection, timeout, duplicate and restore flows

- **Acceptance:** No unsafe retry, data loss or invented outcome in tested state model

- **Correction and regression:** Repair recovery state and preserve previous valid input

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G06, D06, T05; formula candidates none.
