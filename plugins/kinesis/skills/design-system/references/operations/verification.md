# Acceptance criteria

Store criterion, target, version, applicability, expected, actual, tolerance, method, evidence, status and affected IDs. PASS/FAIL/UNKNOWN/BLOCKED/N/A (reason mandatory for N/A). Model pass only proves model. Geometry: formula residual and fit under stated assumptions; tolerance chosen for case, not universal. Phi: traceable anchor and levels or justified exception. Typography: actual glyph/line-box, wrapping, hit area. Perception: qualitative judgment or empirical evidence, not universal score. WCAG 2.2 selected AA baseline: normal text 4.5:1, large text 3:1 (18pt regular/14pt bold or equivalent), relevant nontext contrast 3:1; target size 24x24 CSS px subject to spacing/equivalent/inline/user-agent/essential exceptions; reflow at equivalent 320 CSS px width for vertical scrolling (256 CSS px height for horizontal scrolling), exceptions for inherently 2D content; keyboard, focus visible and not entirely obscured; status messages programmatic when applicable. Text resize/spacing and semantic relationships must also be checked where applicable. Respect reduced motion; no blanket AA claim for all motion preferences. CWV good thresholds p75 LCP<=2.5s, INP<=200ms, CLS<=0.1; field vs lab separate. Partial list is not full conformance. See R01/R04/R10/R11.

For undersized targets evaluate the actual 2.5.8 spacing exception with 24 CSS px diameter circles centered on bounding boxes, not merely hit-box nonoverlap. Focus visible and focus not obscured are separate criteria. Field Core Web Vitals at the 75th percentile are distinct from lab traces.


# Evidence contract

Classify evidence by the observation it can support: reference or source, mathematical derivation, model, implementation measurement, visual observation, or user/field evidence. Multiple types may support one claim; none is universally stronger. Provenance includes exact artifact/reference, method, date/context, scope, limits, version. Source identity/hash does not establish semantic understanding. Model calculation not actual runtime; screenshot not proof of behavior; tool call attempt not success. Document what was tested and what remains unknown; distinguish user feedback from hypothetical judgment. Do not fabricate citations or infer unavailable source details.


# Diagnosis and correction

Identify symptom and competing hypotheses; inspect discriminating evidence before repair. Categories: intent, knowledge, math, proportion, perception, implementation, verification, state. Example overflow: inspect min-content, actual font, wrapping, padding, track min, scrollWidth; do not merely shrink font. Alignment: inspect first line and baseline, icon ink vs box. Contrast: calculate actual composited pairs before rounding. Motion: examine x/v/a, state and frame trace. Timeout: unknown, reconcile rather than retry blindly. Choose minimal sufficient authorized change; record changed variables, observe actual outcome, verify failure and impacted tests; roll back harmful changes. If evidence absent, clearly mark hypothesis and use reversible experiment.


# Regression

Baseline stores version, prior criterion, evidence and result. Trace changed values through project dependency graph and reverse prerequisites plus invalidation edges; mark old results stale. Retest affected criteria under comparable conditions, include relevant extremes (320px, short viewport, zoom, locale, font fallback, rapid input, reduced motion, state failures). Preserve unchanged valid work and recheck wider scope if dependency unclear. Do not reuse old measurements for altered artifacts. If a correction creates new failure, repair or revert. Finish with scoped status; never convert unknown into pass.
