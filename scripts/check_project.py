"""Read-only scaffold and provenance check; does not import a simulator or connect to hardware."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import sys

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--require-deployable', action='store_true',
                        help='Require complete evidence gates; never certifies physical safety.')
    args = parser.parse_args()
    errors = []
    warnings = []
    required = ['README.md', 'AGENTS.md', 'HANDOFF.md', 'docs/TECHNICAL_PLAN.md',
                'docs/IMPLEMENTATION_TASKS.md', 'docs/VALIDATION_PROTOCOL.md',
                'contracts/deployment_contract.json', 'configs/external_sources.json',
                'configs/validation_draft.json', 'evidence/source_manifest.json']
    for name in required:
        if not (ROOT / name).is_file():
            errors.append(f'Missing {name}')
    if errors:
        print(json.dumps({'structure_pass': False, 'errors': errors}, indent=2))
        return 1
    try:
        contract = json.loads((ROOT / 'contracts/deployment_contract.json').read_text())
        manifest = json.loads((ROOT / 'evidence/source_manifest.json').read_text())
        sources = json.loads((ROOT / 'configs/external_sources.json').read_text())
        protocol = json.loads((ROOT / 'configs/validation_draft.json').read_text())
        for item in manifest:
            path = Path(item['path'])
            path = path if path.is_absolute() else ROOT / path
            if not path.is_file():
                errors.append(f'Missing provenance file: {path}')
            elif hashlib.sha256(path.read_bytes()).hexdigest() != item['sha256']:
                errors.append(f'Provenance changed; review before updating hash: {path}')
        for name, info in sources.items():
            if not Path(info['path']).is_dir():
                errors.append(f'Missing reference directory: {name}')
            if info['dirty']:
                warnings.append(f'{name}: working tree was dirty at scaffold creation')
        for doc in ROOT.rglob('*.md'):
            for target in re.findall(r'\]\(([^)]+)\)', doc.read_text()):
                if '://' in target or target.startswith('#'):
                    continue
                path = (doc.parent / target.split('#')[0]).resolve()
                if not path.exists():
                    errors.append(f'Broken link in {doc.relative_to(ROOT)}: {target}')
        expected = {
            'observation_fields_order_frames_units', 'history_initialization_and_update',
            'normalization_and_clipping_order', 'command_filter_and_phase',
            'action_history_and_postprocessing', 'est_vel_semantics_and_consumers',
            'model_selection_and_switching', 'startup_exit_and_control_ownership',
            'model_loading_constraints', 'effective_config_resolution',
            'asset_variant_and_actuator_parity', 'full_official_simulation_path',
        }
        requirements = contract['requirements']
        blockers = []
        for key in sorted(expected):
            entry = requirements.get(key, {})
            if entry.get('status') != 'confirmed' or entry.get('value') is None or not entry.get('evidence'):
                blockers.append(key)
        if contract.get('status') != 'confirmed':
            blockers.append('contract_status')
        scope = contract.get('scope', {})
        if not scope.get('selected_slot') or not scope.get('validated_command_range'):
            blockers.append('selected_slot_and_validated_range')
        for key in ['numerical_parity', 'closed_loop_simulation', 'factory_loading']:
            if contract.get('validation', {}).get(key) != 'passed':
                blockers.append(key)
        protocol_fields = ['training_seeds', 'evaluation_seeds', 'command_range',
                           'numeric_tolerances', 'behavior_thresholds', 'minimum_scenario_coverage']
        if protocol.get('status') != 'frozen' or any(protocol.get(k) is None for k in protocol_fields):
            blockers.append('frozen_validation_protocol')
    except (KeyError, TypeError, ValueError, OSError) as exc:
        print(json.dumps({'structure_pass': False, 'errors': [str(exc)]}, indent=2))
        return 1
    print(json.dumps({'structure_pass': not errors, 'errors': errors, 'warnings': warnings,
                      'deployment_gate_pass': not blockers and not errors,
                      'deployment_blockers': blockers,
                      'note': 'Metadata checks only; no training, inference, simulation or hardware test.'},
                     ensure_ascii=False, indent=2))
    return 1 if errors else (2 if args.require_deployable and blockers else 0)


if __name__ == '__main__':
    sys.exit(main())
