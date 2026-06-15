import time
import os
import shutil

while True:
    RootDir1 = r'./in'
    TargetFolder = r'./processing'
    for root, dirs, files in os.walk((os.path.normpath(RootDir1)), topdown=False):
        SourceFolder = os.path.join(root)
        shutil.copy2(SourceFolder, TargetFolder)

    time.sleep(10) # fa girare il codice ogni 10 sec