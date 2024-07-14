#!/bin/bash

# Destroy script for Advanced API Gateway Deployment Strategies with Blue-Green and Canary Patterns
# This script safely removes all resources created by the deploy.sh script

set -e  # Exit on any error
set -u  # Exit on undefined variables

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="${SCRIPT_DIR}/destruction.log"
STATE_FILE="${SCRIPT_DIR}/.deployment_state"

# Functions
log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "${LOG_FILE}"
}

info() {
    echo -e "${BLUE}[INFO]${NC} $1" | tee -a "${LOG_FILE}"
}

success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1" | tee -a "${LOG_FILE}"
}

warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1" | tee -a "${LOG_FILE}"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1" | tee -a "${LOG_FILE}"
}

# Usage function
usage() {
    cat << EOF
Usage: $0 [OPTIONS]

Destroy Advanced API Gateway deployment and all associated resources.

OPTIONS:
    -h, --help          Show this help message
    -v, --verbose       Enable verbose logging
    -d, --dry-run       Show what would be destroyed without executing
    -f, --force         Skip confirmation prompts
    -r, --region        AWS region (default: from state file or current configured)
    -p, --profile       AWS profile to use
    --keep-logs         Keep CloudWatch log groups
    --partial           Allow partial cleanup (continue on errors)

EXAMPLES:
    $0                  # Interactive destruction with confirmations
    $0 --force          # Destroy without prompts
    $0 --dry-run        # Preview what would be destroyed
    $0 --partial        # Continue cleanup even if some resources fail

EOF
}

# Parse command line arguments
parse_args() {
    VERBOSE=false
    DRY_RUN=false
    FORCE=false
    KEEP_LOGS=false
    PARTIAL=false
    AWS_REGION=""
    AWS_PROFILE=""

    while [[ $# -gt 0 ]]; do
        case $1 in
            -h|--help)
                usage
                exit 0
                ;;
            -v|--verbose)
                VERBOSE=true
                shift
                ;;
            -d|--dry-run)
                DRY_RUN=true
                shift
                ;;
            -f|--force)
                FORCE=true
                shift
                ;;
            -r|--region)
                AWS_REGION="$2"
                shift 2
                ;;
            -p|--profile)
                AWS_PROFILE="$2"
                shift 2
                ;;
            --keep-logs)
                KEEP_LOGS=true
                shift
                ;;
            --partial)
                PARTIAL=true
                shift
                ;;
            *)
                error "Unknown option: $1"
                usage
                exit 1
                ;;
        esac
    done

    # Override exit on error for partial cleanup
    if [[ "${PARTIAL}" == "true" ]]; then
        set +e
    fi
}
