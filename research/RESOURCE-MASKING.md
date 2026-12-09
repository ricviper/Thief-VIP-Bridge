# Resource masking

Masking was investigated as an alternative to priority promotion. Removing the entire mesh directory from a test copy produced mixed visual results: some HD assets, invisible soldiers and malformed floating clothing. Missing models or skeleton/animation mismatch are hypotheses, not proven causes.

A later extraction-based test moved exactly 71 matching direct mesh BIN files to a backup outside Workshop. SHA-256 verification confirmed all 71 moved files. 314 direct BIN files and 1,079 non-BIN files remained in the extracted mesh tree. Other resources were not intentionally removed.

The active ZIP was not verified at every intermediate run; do not infer that masking was necessary from those comparisons. In the final successful hybrid session the active archive contained all 385 direct BIN entries. This suggests masking is not required for the observed partial HD result.

Future work: inspect exact model names and dependencies, use one-file-at-a-time tests on disposable copies, retain manifests and hashes, and investigate virtual exclusion only if a supported mechanism exists. Never replace a valid model with an empty file as a presumed fallback trigger.
