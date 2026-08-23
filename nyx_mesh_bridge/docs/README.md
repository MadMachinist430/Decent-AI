# Nyx Mesh Bridge - Sovereign Deployment Package

**Copyright (c) February 2026 Roy Clayton Millsap. All rights reserved.**

This is a **proprietary** sovereign deployment package. See [NYX_MESH_BRIDGE_LICENSE.md](../legal/NYX_MESH_BRIDGE_LICENSE.md) for complete licensing terms.

---

## 🏗️ Package Structure

```
nyx_mesh_bridge/
├── legal/
│   └── NYX_MESH_BRIDGE_LICENSE.md      # Proprietary License Agreement
├── architecture/
│   └── sovereign_mesh_architecture.yaml # 10-layer mesh architecture
├── cryptographic/
│   └── BiometricHandshakeNode.cs        # C# cryptographic & biometric core
├── provisioning/
│   └── lab_setup.sh                      # GCP provisioning & execution pipeline
├── docs/
│   └── README.md                         # This file
└── nyx_mesh_manifest.json               # Master package manifest
```

---

## 📜 The Four Pillars

### 1. **Legal Perimeter**
The [Proprietary Commercial & Royalty License](../legal/NYX_MESH_BRIDGE_LICENSE.md) establishes:
- ✅ **Exclusive proprietary status** (not open source)
- ✅ **Evaluation-only rights** (no modification/deployment without authorization)
- ✅ **Anti-circumvention protections** (reverse engineering prohibited)
- ✅ **Mandatory telemetry & auditing**
- ✅ **Commercial royalty obligations**
- ✅ **Remote revocation rights**

### 2. **Structural Blueprint**
The [Sovereign Mesh Architecture](../architecture/sovereign_mesh_architecture.yaml) defines **10 machine-interpretable layers**:

| Layer | Name | Purpose |
|-------|------|---------|
| v1 | Identity Seed | Core identity primitives |
| v2 | Boundary Formation | Identity boundaries |
| v3 | Structural Primitives | Nodes, channels, roles |
| v4 | Mesh Emergence | Node mesh formation |
| v5 | Relational Modulation | Node relationship control |
| v6 | Contextual Elasticity | Context adaptation |
| v7 | Reflective Synthesis | Meta-level reflection |
| v8 | Sovereign Stabilization | Identity/mesh stabilization |
| v9 | Narrative Coherence | Unified story across layers |
| v10 | Strategic Orchestration | Goal-directed behavior |

### 3. **Cryptographic & Biometric Core**
The [BiometricHandshakeNode](../cryptographic/BiometricHandshakeNode.cs) provides:
- 🔐 **Dynamic challenge generation** with SHA256 hashing
- ⏱️ **30-second time-windowed tokens**
- 🎤 **Linear PCM audio stream verification**
- ❤️ **Heart Rate Variability (HRV) validation** (20-120 bpm)
- 🔢 **Cryptographically secure randomness** (RNGCryptoServiceProvider)

### 4. **Provisioning Utility**
The [lab_setup.sh](../provisioning/lab_setup.sh) automates:
- 🔧 **GCP permissions bootstrapping** (Owner role, policy deletion)
- 📋 **Execution pipeline generation** (from instructions.md)
- 📊 **Telemetry hook installation**
- ⚡ **Sovereign deployment readiness**

---

## 🚀 Quick Start

### Prerequisites
- GCP account with `gcloud` CLI installed and authenticated
- `instructions.md` file in your project root
- Bash shell

### Step 1: Bootstrap Permissions
```bash
cd /path/to/your/project
./nyx_mesh_bridge/provisioning/lab_setup.sh
```

### Step 2: Execute Deployment
```bash
./lab_execution.sh
```

### Step 3: Monitor Telemetry
```bash
# Telemetry logs are automatically created in:
nyx_mesh_bridge/telemetry/
```

---

## 🔒 License Compliance

⚠️ **IMPORTANT**: This software is **NOT** open source.

- **Evaluation Only**: You may view the source code for internal evaluation
- **No Deployment**: Commercial or production deployment requires written authorization
- **Mandatory Telemetry**: All deployments must enable telemetry monitoring
- **Royalty Obligations**: Commercial use requires royalty payments

**Violations may result in:**
- Remote certificate revocation
- Node blacklisting
- Network synchronization termination
- Legal action

---

## 📊 Architecture Overview

The sovereign mesh architecture ensures **identity coherence** while enabling **relational mesh participation** through 10 progressively built layers:

```
┌─────────────────────────────────────────────────────────────┐
│                    v10: Strategic Orchestration                 │
│                    Goal-directed behavior                     │
├─────────────────────────────────────────────────────────────┤
│                    v9: Narrative Coherence                     │
│                    Unified story across all layers            │
├─────────────────────────────────────────────────────────────┤
│                    v8: Sovereign Stabilization                 │
│                    Identity & mesh stabilization              │
├─────────────────────────────────────────────────────────────┤
│                    v7: Reflective Synthesis                    │
│                    Meta-level behavior reflection              │
├─────────────────────────────────────────────────────────────┤
│                    v6: Contextual Elasticity                   │
│                    Context-aware adaptation                    │
├─────────────────────────────────────────────────────────────┤
│                    v5: Relational Modulation                  │
│                    Node relationship control                   │
├─────────────────────────────────────────────────────────────┤
│                    v4: Mesh Emergence                          │
│                    Nodes form the mesh                         │
├─────────────────────────────────────────────────────────────┤
│                    v3: Structural Primitives                   │
│                    Nodes, channels, roles                      │
├─────────────────────────────────────────────────────────────┤
│                    v2: Boundary Formation                      │
│                    Identity boundaries                        │
├─────────────────────────────────────────────────────────────┤
│                    v1: Identity Seed                           │
│                    Core identity primitives                     │
└─────────────────────────────────────────────────────────────┘
```

Each layer builds upon the previous, maintaining **sovereignty** and **identity coherence** throughout.

---

## 🔗 Integration Points

| Component | Integrates With | Purpose |
|-----------|-----------------|---------|
| License | Architecture | Enforces constraints via telemetry |
| Architecture | Cryptographic | BiometricHandshakeNode implements v1-v2 |
| Cryptographic | Provisioning | Script deploys components securely |
| Provisioning | License | Telemetry enables compliance verification |

---

## 📞 Contact

For commercial licensing, royalty agreements, or deployment authorization:

**Licensor:** Roy Clayton Millsap  
**Copyright:** February 2026  
**Rights:** All rights reserved

---

## ⚖️ Legal

This package is governed by the [Nyx Mesh Bridge Proprietary License](../legal/NYX_MESH_BRIDGE_LICENSE.md).

**No open source licenses apply.** MIT, Apache, GPL, and similar permissive licenses are **explicitly excluded**.

---

*"Identity remains coherent while participating in a relational mesh."*
