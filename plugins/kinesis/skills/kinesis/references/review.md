# Audiovisual review and repair

Use selectively to resolve an observed weakness or qualify a complex work. Evidence categories are not interchangeable.

| Question | Evidence and action |
|---|---|
| Does the work fulfill the brief? | Compare actual format, content, aesthetic direction and required experience with the user's goal; separate constraints from preferences. |
| Is each focal subject perceptible? | Inspect rendered hero poses and the busiest overlap; check glyph legibility, layer occlusion, contrast, clipping and safe areas at delivery scale. |
| Does motion work over time? | Review entry/exit, transition and velocity extremes, holds, repeated patterns and loop seams; check neighboring frames or playback for flicker, jumps and pacing. |
| Does sound support the experience? | Listen if possible; otherwise objectively inspect levels, silence, channels, clipping, cue alignment and A/V timing; disclose the missing listening test. |
| Is the file usable? | Check dimensions, rational FPS, frame count/duration, expected streams and actual decode. Use independent decoder only for verification. |
| Did the revision preserve the rest? | Compare matching source/timeline and aligned decoded samples; inspect unaffected segments, audio and assets. |

Use the weakest consequential observable aspect to choose the next repair. Identify the actual cause (source, compositing, timing, assets, runtime, encoding or playback) before changing it. If multiple solutions meet the brief, prefer the one with the smallest unwanted impact. For example, an opaque text rectangle covering a motion field is a layer decision, not proof of a renderer defect. Removing it may require local contrast or repositioning; a deliberate opaque label in an explainer may be correct.

For review, sample each scene, major transition, motion extreme and relevant overlap. Add samples where a problem could be missed. A sampled visual review does not establish that every frame was examined; complete decoding or automated tests are different evidence. For detailed or every-frame requests define the coverage by actual index/time. For revisions preserve and reuse passing source and output whenever possible; re-render only the scope required by the engine and validate the final composite. Confirm any actual file save/transfer before reporting it.

Keep a small internal record only when needed for diagnosis or reproducibility: criterion, relevant timestamp or artifact, observation, cause, targeted change, and recheck result. No production notes or evaluator labels inside the work unless the brief asks for them. Report unverified criteria as such, not as passes.
