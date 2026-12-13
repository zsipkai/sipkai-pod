#!/usr/bin/env bash
# Sipk.ai POD process evaluations: replay known good and known bad cases
# and prove each check still reaches the right verdict. A mismatch fails
# the run. The cases are in cases.sh; add one there for every new failure
# class (R-3.5).
#
# The cases never run in the project that includes the pod. Wherever this
# starts (the pod's own repository and its CI, SI-186, or a project's gate),
# it builds a throwaway evaluation project from this copy of the pod and
# evals/project/sdlc.config.sh, on `main` with one commit, and runs them
# there. The fixtures are written for that project, so a real project's
# folders, settings, branch and records cannot change a verdict (SI-188).

set -uo pipefail
pod="$(cd "$(dirname "$0")/../.." && pwd)"
proj=$(mktemp -d) && proj=$(cd "$proj" && pwd -P) || { echo "FAIL  no folder for the evaluation project"; exit 1; }
trap 'rm -rf "$proj"' EXIT
mkdir "$proj/sipkai-pod"
(cd "$pod" && tar --exclude=.git -cf - .) | tar -xf - -C "$proj/sipkai-pod"
cp "$pod/sdlc/evals/project/sdlc.config.sh" "$proj/sdlc.config.sh"
git -C "$proj" init -q -b main && git -C "$proj" add -A && git -C "$proj" -c user.email=eval@example.test -c user.name=eval commit -qm "evaluation project"
SIPKAI_EVALS_PROJECT="$proj" bash "$proj/sipkai-pod/sdlc/evals/cases.sh"
