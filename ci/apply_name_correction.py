from pathlib import Path
import json,subprocess
expected={x['path'] for x in json.loads(Path('MANIFEST.json').read_text())}
tracked=subprocess.check_output(['git','ls-files','-z']).decode().split('\0')
for name in tracked:
    if not name: continue
    path=Path(name)
    obsolete=(name.startswith('Assignment_') and name not in expected)
    obsolete=obsolete or (len(path.parts)==1 and path.suffix=='.zip' and path.name!='final_submission.zip')
    if obsolete:subprocess.run(['git','rm','--ignore-unmatch','--',name],check=True)
