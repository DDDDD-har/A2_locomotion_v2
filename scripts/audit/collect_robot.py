"""Read-only remote payload: run through ssh python3 stdin; never writes on robot."""
from pathlib import Path
import hashlib,json,subprocess
root=Path('/agibot/software/v0/config/motion_control/configuration/robot/raise_a2_p1d2_flagship')
files={}
for sub in ['learning_controller/default.yaml','model_info/default.yaml','model_info/real_robot.yaml','model_instance_info/default.yaml','closed_ankle_wrist/default.yaml','joint_limits/real_robot.yaml','action_setting/real_robot.yaml','action_manager/default.yaml','aimrt/real_robot.yaml','aimrt/real_robot.yaml.dump','model_group/default.yaml']:
 p=root/sub
 if p.is_file():
  b=p.read_bytes();files[sub]={'path':str(p),'sha256':hashlib.sha256(b).hexdigest(),'text':b.decode()}
print(json.dumps(files,ensure_ascii=False,indent=2))
