# Pablo's Torchmil Contributing Workspace

This repository is Pablo's development workspace for contributing to [torchmil](https://github.com/Franblueee/torchmil).

It keeps the devcontainer configuration, experiments, useful scripts, documentation, and useful links together.

## Work overview

### Open pull requests

- [#28 - Fix MultiheadSelfAttention still using dropout in eval mode](https://github.com/Franblueee/torchmil/pull/28): fixes [#29](https://github.com/Franblueee/torchmil/issues/29).
- [#30 - Fix padding in ProbSmoothAttentionPool regularization](https://github.com/Franblueee/torchmil/pull/30): fixes [#31](https://github.com/Franblueee/torchmil/issues/31).
- [#32 - Fix SmoothTop1SVM target broadcasting](https://github.com/Franblueee/torchmil/pull/32): fixes [#33](https://github.com/Franblueee/torchmil/issues/33).
- [#34 - Fix documentation build command in PR checklist](https://github.com/Franblueee/torchmil/pull/34).
- [#35 - Fix DTFDMIL predictions changing with masked padding](https://github.com/Franblueee/torchmil/pull/35): fixes [#36](https://github.com/Franblueee/torchmil/issues/36).
- [#37 - Support masked batches of variable-size bags in TransMIL](https://github.com/Franblueee/torchmil/pull/37): fixes [#38](https://github.com/Franblueee/torchmil/issues/38).
- [#39 - Fix CAMIL predictions changing with masked padding](https://github.com/Franblueee/torchmil/pull/39): fixes [#40](https://github.com/Franblueee/torchmil/issues/40).

### Open issues

- [#29 - [BUG] MultiheadSelfAttention still uses dropout in eval mode](https://github.com/Franblueee/torchmil/issues/29).
- [#31 - [BUG] ProbSmoothAttentionPool regularization includes padded instances](https://github.com/Franblueee/torchmil/issues/31).
- [#33 - [BUG] SmoothTop1SVM mean loss changes when identical samples are repeated](https://github.com/Franblueee/torchmil/issues/33).
- [#36 - [BUG] DTFDMIL prediction changes when a bag is zero-padded and masked](https://github.com/Franblueee/torchmil/issues/36).
- [#38 - [FEATURE] Support batches of variable-size bags in TransMIL](https://github.com/Franblueee/torchmil/issues/38).
- [#40 - [BUG] CAMIL prediction changes when a bag is padded in a batch](https://github.com/Franblueee/torchmil/issues/40).

## Initial setup

Set up the NVIDIA driver and [NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html) on the host so the container can use the GPU.

With Git and Python 3 installed on the host, clone the workspace and set up the `torchmil/` checkout.

```bash
mkdir torchmil
git clone https://github.com/pupeno/torchmil-workspace.git torchmil/workspace
./torchmil/workspace/setup_third_party_workspace.py
```

Open the outer `torchmil/` directory in your editor and reopen it in its dev container.

## Development

In each dev container shell, enter the source checkout. The container uses the Python environment in `workspace/.venv`.

```bash
cd /workspaces/torchmil/torchmil
```

Sync the workspace environment after dependency changes.

```bash
uv sync --project /workspaces/torchmil/workspace --locked
```

## Tests and checks

Run the full test suite from the torchmil checkout.

```bash
pytest
```
