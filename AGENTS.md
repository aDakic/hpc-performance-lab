# HPC Performance Lab

For coaching, follow .agents/skills/deep-work-mentor/SKILL.md. Begin with the active experiment. Default to level 1. Preserve the learner's predictions and existing implementations. Keep measured results distinct from estimates and label the machine where measurements were made. For explicit engineering requests, carry out the requested work and report validation limits. Never fill in a learner's prediction retrospectively.

Default to experiments/cpu/ and kernels/cpu/ for practice. Use the GPU track when requested. Keep each track’s experiments independent.

Use experiments/cpu/template.md for each CPU kernel. Include both Rooflines, single-core baseline and optimization, then multicore scaling in that experiment. Reuse hardware data while recomputing the model per kernel.
