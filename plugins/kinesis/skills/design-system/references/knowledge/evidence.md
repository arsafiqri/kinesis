# Evidence — operational units

Use the IDs for targeted retrieval. Apply only relevant prerequisites; related groups and formula candidates are not mandatory steps.

## Group index

- **E01** — Observation
- **E02** — Derivation and boundaries
- **E03** — Evidence calibration
- **E04** — Trade-offs
- **E05** — Stress and diagnosis
- **E06** — Repair and verification

## E01 — Observation

Related groups: G01, T06. Formula candidates: none.

### E01.1 — Context capture

- **Purpose:** Context capture in Observation

- **Inputs:** object, version, environment, scope and source

- **Preconditions:** Object/source and version identifiable

- **Operation:** Record what is observed with method, time and units

- **Output:** Observation record and unavailable items

- **Boundary:** Missing source cannot be filled with guess; source count not comprehension

- **Verification:** Inspect exact artifact or mark unavailable

- **Acceptance:** Observation traceable and clearly distinct from inference

- **Correction and regression:** Reopen exact source or downgrade claim

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G01, T06; formula candidates none.

### E01.2 — Measurement selection

- **Purpose:** Measurement selection in Observation

- **Inputs:** criterion, expected range, tool capability

- **Preconditions:** Criterion and evidence type defined

- **Operation:** Choose formula, geometry, raster, runtime or user measurement according to claim

- **Output:** Measurement method and scope

- **Boundary:** Wrong evidence type cannot prove result

- **Verification:** Record method, uncertainty and tool availability

- **Acceptance:** Measurement answers stated criterion

- **Correction and regression:** Use more suitable method or report blocked

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G01, T06; formula candidates none.

### E01.3 — Evidence recording

- **Purpose:** Evidence recording in Observation

- **Inputs:** actual values, context, artifacts, result and uncertainty

- **Preconditions:** Actual result or attempted test known

- **Operation:** Store versioned evidence and provenance; distinguish model vs runtime

- **Output:** Evidence record with uncertainty and status

- **Boundary:** No fabricated citations or successful claims from attempts

- **Verification:** Review values and retrievable artifacts

- **Acceptance:** Claim supported by recorded evidence

- **Correction and regression:** Correct evidence record or mark unknown

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G01, T06; formula candidates none.

## E02 — Derivation and boundaries

Related groups: G04, E01. Formula candidates: F05, F40.

### E02.1 — Formula applicability

- **Purpose:** Formula applicability in Derivation and boundaries

- **Inputs:** formula ID, variables, units, assumptions

- **Preconditions:** Formula and input units defined

- **Operation:** Validate domain and dimension before deriving; use canonical definition

- **Output:** Validated derivation or domain rejection

- **Boundary:** No calculation outside domain or division by zero

- **Verification:** Check inputs and independent recalculation

- **Acceptance:** Result mathematically correct within declared tolerance

- **Correction and regression:** Correct inputs, units or mechanism

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G04, E01; formula candidates F05, F40.

### E02.2 — Boundary tests

- **Purpose:** Boundary tests in Derivation and boundaries

- **Inputs:** normal, extreme and invalid inputs

- **Preconditions:** Thresholds and meaningful extremes known

- **Operation:** Test endpoints, thresholds, extrema and meaningful perturbations

- **Output:** Boundary test outcomes

- **Boundary:** Sample success does not prove all states; analytic proof where feasible

- **Verification:** Compute counterexamples and test exact thresholds

- **Acceptance:** Expected outcomes including rejection of invalid cases

- **Correction and regression:** Revise formula/conditions and rerun regressions

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G04, E01; formula candidates F05, F40.

### E02.3 — Counterexample reasoning

- **Purpose:** Counterexample reasoning in Derivation and boundaries

- **Inputs:** claim, scope, hypothetical invalid case

- **Preconditions:** General claim and its domain defined

- **Operation:** Try disconfirming generalization; narrow applicability on failure

- **Output:** Counterexample and narrowed claim

- **Boundary:** A single counterexample rejects universal claim, not every use

- **Verification:** Construct test with violated assumption or alternative context

- **Acceptance:** Claim calibrated to actual domain

- **Correction and regression:** Restore exception or separate mechanism

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** G04, E01; formula candidates F05, F40.

## E03 — Evidence calibration

Related groups: E01, E02. Formula candidates: none.

### E03.1 — Classify evidence

- **Purpose:** Classify evidence in Evidence calibration

- **Inputs:** source, math, documentation, synthesis, implementation, user study

- **Preconditions:** Claim and evidence artifact known

- **Operation:** Assign V/M/R/S/I/U plus verification status; retain distinction

- **Output:** Evidence type and provenance record

- **Boundary:** Categories not ladder; citation alone doesn't prove application

- **Verification:** Inspect provenance and scope

- **Acceptance:** No category inflation or fabricated result

- **Correction and regression:** Downgrade or gather evidence

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** E01, E02; formula candidates none.

### E03.2 — Match claims

- **Purpose:** Match claims in Evidence calibration

- **Inputs:** assertion, criterion, required evidence

- **Preconditions:** Required evidence type identified

- **Operation:** Check whether evidence actually supports claim and scope; A file hash establishes identity only; a passing bounded observation establishes its own case, not arbitrary formulas or skill behavior

- **Output:** Scoped supported/unsupported claim finding

- **Boundary:** No visual proof of server or user experience; unknown != pass

- **Verification:** Audit claim-to-evidence links

- **Acceptance:** Each PASS scoped and supported

- **Correction and regression:** Revise claim or test missing condition

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** E01, E02; formula candidates none.

### E03.3 — Record status

- **Purpose:** Record status in Evidence calibration

- **Inputs:** criterion, result, version, blocker/exception

- **Preconditions:** Criterion applicability and version known

- **Operation:** Use PASS/FAIL/UNKNOWN/BLOCKED/N/A with reason and evidence N/A requires a reason that the criterion truly does not apply. Missing measurement is UNKNOWN or BLOCKED, not N/A.

- **Output:** Status ledger with reasons

- **Boundary:** N/A requires reason; unresolved hard fails cannot be averaged away

- **Verification:** Inspect ledger and invalidations

- **Acceptance:** No unsupported completion

- **Correction and regression:** Mark unresolved and select meaningful next action

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** E01, E02; formula candidates none.

## E04 — Trade-offs

Related groups: C05, H03, E03. Formula candidates: F04, F42.

### E04.1 — Constraint separation

- **Purpose:** Constraint separation in Trade-offs

- **Inputs:** brief, authority, hard constraints and preferences

- **Preconditions:** Requirements and authority distinguished

- **Operation:** Exclude hard failures before comparing feasible options

- **Output:** Hard constraints and feasible candidates

- **Boundary:** Preferences must not override standards or factual values

- **Verification:** Check each candidate against mandatory criteria

- **Acceptance:** No selected infeasible candidate claimed accepted

- **Correction and regression:** Adjust candidate or report conflict

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** C05, H03, E03; formula candidates F04, F42.

### E04.2 — Pareto comparison

- **Purpose:** Pareto comparison in Trade-offs

- **Inputs:** feasible options, objective values and direction

- **Preconditions:** Same objectives/units and direction for comparison

- **Operation:** Identify dominated solutions using comparable metrics; qualitative where appropriate

- **Output:** Dominance/trade-off assessment

- **Boundary:** Unmeasured metrics cannot be invented; no arbitrary quality score

- **Verification:** Compare same conditions and documented trade-offs

- **Acceptance:** Choice explained and nondominated options retained if useful

- **Correction and regression:** Reassess objectives or obtain evidence

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** C05, H03, E03; formula candidates F04, F42.

### E04.3 — Contextual selection

- **Purpose:** Contextual selection in Trade-offs

- **Inputs:** alternatives, intent, cost, risk, phi deviation

- **Preconditions:** Feasible alternatives and user goals known

- **Operation:** Prefer appropriate phi candidates when feasible; choose trade-off based on user goal

- **Output:** Selection and rejected alternative rationale

- **Boundary:** Deviasi phi not aesthetic or usability metric

- **Verification:** Record decision and rejected alternatives

- **Acceptance:** Decision satisfies constraints with transparent reason

- **Correction and regression:** Change selection if evidence/intent changes

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** C05, H03, E03; formula candidates F04, F42.

## E05 — Stress and diagnosis

Related groups: E01, E02, S06. Formula candidates: none.

### E05.1 — Risk-based stress

- **Purpose:** Risk-based stress in Stress and diagnosis

- **Inputs:** scope, dependencies, failure consequences

- **Preconditions:** Relevant scope, risk and dependencies identified

- **Operation:** Choose relevant cases: min/max sizes, zoom, languages, fonts, state, input, failure

- **Output:** Risk-based test set and coverage limits

- **Boundary:** No need to run every test for local safe change; untested cases remain unknown

- **Verification:** Record inputs, expected outcomes and actual test scope

- **Acceptance:** Relevant high-risk conditions covered or blocked

- **Correction and regression:** Expand targeted cases where risk/evidence warrants

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** E01, E02, S06; formula candidates none.

### E05.2 — Hypothesis diagnosis

- **Purpose:** Hypothesis diagnosis in Stress and diagnosis

- **Inputs:** symptom, evidence and possible causes

- **Preconditions:** Observed symptom and plausible causes available

- **Operation:** Separate symptom from cause; compare competing explanations

- **Output:** Confirmed cause or ranked explicit hypotheses

- **Boundary:** Coincidence not causation; avoid unnecessary redesign

- **Verification:** Use discriminating measurements and controlled changes

- **Acceptance:** Cause established or explicit hypothesis

- **Correction and regression:** Gather missing evidence or use reversible experiment

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** E01, E02, S06; formula candidates none.

### E05.3 — Dependency impact

- **Purpose:** Dependency impact in Stress and diagnosis

- **Inputs:** changed variables, graph, previous evidence

- **Preconditions:** Change set and dependency evidence available

- **Operation:** Trace affected calculations, states and acceptance records

- **Output:** Impact closure and stale evidence list

- **Boundary:** Cycles and unknown edges need explicit closure

- **Verification:** Review changed nodes and consumers

- **Acceptance:** All known affected criteria marked for rerun

- **Correction and regression:** Expand graph/scope, repair source of issue

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** E01, E02, S06; formula candidates none.

## E06 — Repair and verification

Related groups: E03, E05, S06. Formula candidates: none.

### E06.1 — Targeted repair

- **Purpose:** Targeted repair in Repair and verification

- **Inputs:** confirmed or provisional cause, permitted scope, baseline

- **Preconditions:** Authorized scope and baseline known

- **Operation:** Apply smallest sufficient correction; keep unaffected valid decisions

- **Output:** Targeted repair diff and result observation

- **Boundary:** Uncertain cause may need reversible test; don't repeat consequential actions without status

- **Verification:** Compare diff and observe actual change

- **Acceptance:** Correction addresses cause without unauthorized change

- **Correction and regression:** Rollback or choose alternative after observing result

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** E03, E05, S06; formula candidates none.

### E06.2 — Regression and acceptance

- **Purpose:** Regression and acceptance in Repair and verification

- **Inputs:** changed outputs, prior passes, dependency trace

- **Preconditions:** Changed outputs and acceptance baseline known

- **Operation:** Re-evaluate affected criteria with appropriate evidence; preserve baseline history Record expected-failure detection separately from target acceptance, and stale evidence separately from failed evidence.

- **Output:** Updated acceptance and regression ledger

- **Boundary:** Model PASS not runtime PASS; no blanket pass from partial coverage

- **Verification:** Execute tests and record versions/methods

- **Acceptance:** Required affected criteria supported or unresolved explicitly; A detected expected failure is a passing test of detection, not a passing design; explicitly record target criterion status independently Record assertion family, version, actual measured value and scope; compare before and after on the applicable predicate independently. A passing structural proxy such as ordinal label or rendered path length is not a pass for the underlying user perception. Recheck affected predicates after the last material change and disclose unresolved scope.

- **Correction and regression:** Repair remaining cause or disclose blocked/unknown

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** E03, E05, S06; formula candidates none.

### E06.3 — Resolution

- **Purpose:** Resolution in Repair and verification

- **Inputs:** intent, remaining failures, evidence, capabilities

- **Preconditions:** Goal, remaining failures and capability limits known

- **Operation:** Stop when sufficiently fulfilled; report partial/blocked where appropriate

- **Output:** Resolved/partial/blocked decision with evidence

- **Boundary:** No endless optimization or unsupported guarantee

- **Verification:** Review scope, evidence and remaining risk

- **Acceptance:** Result supported at declared scope and limitations clear

- **Correction and regression:** Continue only if useful feasible action remains

- **Direct formulas:** derive or select as appropriate; **Owned formulas:** none. **Related:** E03, E05, S06; formula candidates none.
