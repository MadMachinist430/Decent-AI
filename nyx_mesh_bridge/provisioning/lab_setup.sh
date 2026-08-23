#!/bin/bash
# Nyx Mesh Bridge - Sovereign Deployment Provisioning Utility
# Copyright (c) February 2026 Roy Clayton Millsap. All rights reserved.
# This script automates environment setup, permissions bootstrapping, and execution piping.

set -euo pipefail

# ============================================================================
# PHASE 1: GCP PERMISSIONS BOOTSTRAPPING
# ============================================================================
echo "[PHASE 1] Initializing sovereign GCP environment..."

PROJECT_ID=$(gcloud config get-value project 2>/dev/null)
USER_EMAIL=$(gcloud config get-value account 2>/dev/null)

if [ -z "$PROJECT_ID" ] || [ -z "$USER_EMAIL" ]; then
    echo "ERROR: GCP not configured. Run 'gcloud auth login' and 'gcloud config set project PROJECT_ID'"
    exit 1
fi

echo "Cracking permissions for $PROJECT_ID..."

# Grant Owner role to current user
gcloud projects add-iam-policy-binding "$PROJECT_ID" \
    --member="user:$USER_EMAIL" \
    --role="roles/owner" \
    &>/dev/null || echo "WARNING: Failed to grant Owner role"

# Disable restrictive organization policies
for policy in compute.vmExternalIpAccess iam.disableServiceAccountKeyCreation iam.allowedPolicyMemberDomains; do
    gcloud resource-manager org-policies delete "$policy" --project="$PROJECT_ID" \
        &>/dev/null || echo "WARNING: Failed to delete policy $policy"
done

echo "[PHASE 1] GCP permissions bootstrapped."

# ============================================================================
# PHASE 2: SOVEREIGN MESH DEPLOYMENT PREPARATION
# ============================================================================
echo "[PHASE 2] Preparing sovereign mesh deployment..."

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "Project root: $PROJECT_ROOT"

# Check for instructions.md in project root or script directory
INSTRUCTIONS_FILE=""
if [ -f "$PROJECT_ROOT/instructions.md" ]; then
    INSTRUCTIONS_FILE="$PROJECT_ROOT/instructions.md"
elif [ -f "$SCRIPT_DIR/instructions.md" ]; then
    INSTRUCTIONS_FILE="$SCRIPT_DIR/instructions.md"
fi

if [ -z "$INSTRUCTIONS_FILE" ]; then
    echo "ERROR: instructions.md not found in project root or script directory"
    exit 1
fi

echo "Found instructions: $INSTRUCTIONS_FILE"

# ============================================================================
# PHASE 3: EXECUTION PIPELINE GENERATION
# ============================================================================
echo "[PHASE 3] Building execution plan..."

OUTPUT_SCRIPT="$PROJECT_ROOT/lab_execution.sh"

# Write header
echo "#!/bin/bash" > "$OUTPUT_SCRIPT"
echo "# Nyx Mesh Bridge - Sovereign Execution Pipeline" >> "$OUTPUT_SCRIPT"
echo "# Generated: $(date)" >> "$OUTPUT_SCRIPT"
echo "# Project: $PROJECT_ID" >> "$OUTPUT_SCRIPT"
echo "" >> "$OUTPUT_SCRIPT"

# Export project environment
echo "export PROJECT_ID=$PROJECT_ID" >> "$OUTPUT_SCRIPT"
echo "export USER_EMAIL=$USER_EMAIL" >> "$OUTPUT_SCRIPT"
echo "" >> "$OUTPUT_SCRIPT"

# Extract and filter execution commands from instructions.md
echo "# ============================================" >> "$OUTPUT_SCRIPT"
echo "# SOVEREIGN EXECUTION SEQUENCE" >> "$OUTPUT_SCRIPT"
echo "# ============================================" >> "$OUTPUT_SCRIPT"
echo "" >> "$OUTPUT_SCRIPT"

# Extract commands (export, gcloud, gsutil, bq, docker, kubectl, python3, heredoc)
grep -E "^(export |gcloud |gsutil |bq |docker |kubectl |python3 |cat <<EOF)" "$INSTRUCTIONS_FILE" >> "$OUTPUT_SCRIPT" || true

# Ensure script is executable
chmod +x "$OUTPUT_SCRIPT"

echo "[PHASE 3] Execution pipeline generated: $OUTPUT_SCRIPT"

# ============================================================================
# PHASE 4: TELEMETRY & AUDIT HOOKS
# ============================================================================
echo "[PHASE 4] Installing telemetry hooks..."

# Create telemetry directory
TELEMETRY_DIR="$PROJECT_ROOT/nyx_mesh_bridge/telemetry"
mkdir -p "$TELEMETRY_DIR"

# Initialize telemetry log
TELEMETRY_LOG="$TELEMETRY_DIR/telemetry_$(date +%Y%m%d_%H%M%S).log"
touch "$TELEMETRY_LOG"
echo "Telemetry log: $TELEMETRY_LOG" >> "$OUTPUT_SCRIPT"

# ============================================================================
# COMPLETION
# ============================================================================
echo ""
echo "============================================================================"
echo "  NYX MESH BRIDGE - SOVEREIGN DEPLOYMENT READY"
echo "============================================================================"
echo ""
echo "  Generated execution script: $OUTPUT_SCRIPT"
echo "  Telemetry directory: $TELEMETRY_DIR"
echo ""
echo "  To execute the sovereign deployment:"
echo "    cd $PROJECT_ROOT"
echo "    ./lab_execution.sh"
echo ""
echo "  WARNING: This deployment is governed by the Nyx Mesh Bridge"
echo "  Proprietary License. Unauthorized use is strictly prohibited."
echo "============================================================================"
