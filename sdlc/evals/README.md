# Process evaluations

`run-evals.sh` replays known good and known bad cases for every check: change records, sizes and budgets, the start check, improvements, drift, tools, secrets, dependencies, hooks, the second opinion, and a brand-new project reaching a green gate on day one.

The cases are in `cases.sh`, and they never run in the project that includes the pod. Wherever `run-evals.sh` starts, in the pod's own repository or from a project's gate, it builds a throwaway evaluation project from this copy of the pod and `project/sdlc.config.sh` and runs the cases there. The fixtures are written for that project (stories in `backlog/stories`, a second-opinion model that is never called, `main` with one commit), so a real project's folders, settings, branch and change records cannot change a verdict (SI-188). `cases.sh` refuses to start anywhere else.

Skills, reviewers, rules and gates are production process code (R-3.5). When any of them changes, these cases are replayed and a case is added for every new failure class. The move itself is proven by this suite passing unchanged (`method/decisions/MIGRATION-1.2-to-2.0.md`).
