# The throwaway project the process evaluations always run in: in the pod's
# own repository and its CI (SI-186) and from a project's gate alike (SI-188).
# The fixtures are written for these folders and this model name.
SDLC_PROJECT_NAME="Evaluation project"
SDLC_STORIES_DIR="backlog/stories"
SDLC_RECORDS_DIR="backlog/change-records"
SDLC_BOARD="backlog/BACKLOG.md"
SDLC_TRUTH_FILES=()
project_drift_checks() { echo "PASS  no project drift checks in the evaluation project"; }
SECOND_OPINION_MODEL="evaluation-model"   # never called: the evaluations stand in for the API
