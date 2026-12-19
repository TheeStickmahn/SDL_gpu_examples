# This is a small script for compiling all of the GPU examples HLSL code to all the different shader formats since
# every GPU API designer has a primal urge to make their own for some reason

import glob
import os
import subprocess
import sys
from pathlib import Path

workingDir = os.path.dirname(os.path.abspath(sys.argv[0]))


def compileFile(file):
    print(f"Compiling HLSL file {file}")

    subprocess.run(
        [
            f"shadercross {file} -o {workingDir}/Compiled/SPIRV/{Path(file).stem}.spv",
        ],
        check=False,
        shell=True,
    )

    subprocess.run(
        [
            f"shadercross {file} -o {workingDir}/Compiled/DXIL/{Path(file).stem}.dxil",
        ],
        check=False,
        shell=True,
    )

    subprocess.run(
        [
            f"shadercross {file} -o {workingDir}/Compiled/MSL/{Path(file).stem}.msl",
        ],
        check=False,
        shell=True,
    )

    subprocess.run(
        [
            f"shadercross {file} -o {workingDir}/Compiled/WGSL/{Path(file).stem}.wgsl",
        ],
        check=False,
        shell=True,
    )


for file in glob.glob(workingDir + "/Source/*.hlsl"):
    compileFile(file)
