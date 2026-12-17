<<<<<<< HEAD
# Summer Job Flowchart (CLIPS + Python)

## Autorzy
Artsiom Zhuk 163758, Raman Tsimashevich 163731

## Środowisko i biblioteki
- Python: 3.11+ (wpisz swoją dokładną wersję z `python --version`)
- CLIPS (przez `clipspy`): patrz `requirements.txt`
- GUI: `tkinter` (biblioteka standardowa Pythona)

## Plik .exe znajduję się w folderze dist/
Skompilować też można za pomocą:
```bash
pip install pyinstaller
pip install clipspy
pyinstaller --onefile --windowed --name SummerJobAdvisor --collect-all clips --add-data "knowledge_base;knowledge_base" --add-data "resources;resources" main.py
=======
# clips-summer-job-flowchart

>>>>>>> 5c8a6d1741b99e0d94c2a2a308a7de5ff2e05899
