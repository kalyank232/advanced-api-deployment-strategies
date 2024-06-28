#!/bin/bash

# Deploy script for Advanced API Gateway Deployment Strategies with Blue-Green and Canary Patterns
# This script implements enterprise-grade API deployment with automated traffic shifting and monitoring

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
LOG_FILE="${SCRIPT_DIR}/deployment.log"
STATE_FILE="${SCRIPT_DIR}/.deployment_state"

# Default values
DEFAULT_CANARY_PERCENTAGE=10
DEFAULT_TRAFFIC_STEPS="10,25,50,100"
DEFAULT_MONITORING_INTERVAL=120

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

Deploy Advanced API Gateway with Blue-Green and Canary deployment patterns.

OPTIONS:
    -h, --help                  Show this help message
    -v, --verbose               Enable verbose logging
    -d, --dry-run              Show what would be deployed without executing
    -c, --canary-percentage    Initial canary traffic percentage (default: ${DEFAULT_CANARY_PERCENTAGE})
    -s, --traffic-steps        Comma-separated traffic percentages (default: ${DEFAULT_TRAFFIC_STEPS})
    -i, --monitoring-interval  Monitoring interval in seconds (default: ${DEFAULT_MONITORING_INTERVAL})
    -r, --region               AWS region (default: current configured region)
    -p, --profile              AWS profile to use
    --skip-tests               Skip validation tests
    --auto-approve             Skip confirmation prompts

EXAMPLES:
    $0                          # Deploy with default settings
    $0 --canary-percentage 5    # Start with 5% canary traffic
    $0 --traffic-steps 5,15,50  # Custom traffic progression
    $0 --dry-run                # Preview deployment without executing
    $0 --verbose --auto-approve # Verbose output with no prompts

EOF
}

# Parse command line arguments
parse_args() {
    VERBOSE=false
    DRY_RUN=false
    SKIP_TESTS=false
    AUTO_APPROVE=false
    CANARY_PERCENTAGE=${DEFAULT_CANARY_PERCENTAGE}
    TRAFFIC_STEPS=${DEFAULT_TRAFFIC_STEPS}
    MONITORING_INTERVAL=${DEFAULT_MONITORING_INTERVAL}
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
            -c|--canary-percentage)
                CANARY_PERCENTAGE="$2"
                shift 2
                ;;
            -s|--traffic-steps)
                TRAFFIC_STEPS="$2"
                shift 2
                ;;
            -i|--monitoring-interval)
                MONITORING_INTERVAL="$2"
                shift 2
                ;;
            -r|--region)
                AWS_REGION="$2"
                shift 2
                ;;
            -p|--profile)
                AWS_PROFILE="$2"
                shift 2
                ;;
            --skip-tests)
                SKIP_TESTS=true
                shift
                ;;
            --auto-approve)
                AUTO_APPROVE=true
                shift
                ;;
            *)
                error "Unknown option: $1"
                usage
                exit 1
                ;;
        esac
    done
}
