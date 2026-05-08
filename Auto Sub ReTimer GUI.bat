@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
set PIP_DISABLE_PIP_VERSION_CHECK=1
set script_folder=Scripts\\GUI
set launcher_file=%script_folder%\\GUI.py
set torch_installed_flag=main\\.torch_installed

if not exist main (
    echo Creando entorno virtual...
    python\\python.exe -m venv main
    echo Instalando dependencias basicas...
    call main\\Scripts\\activate.bat
    main\\Scripts\\python.exe -m pip install --upgrade pip
    main\\Scripts\\python.exe -m pip install -r "%script_folder%\\requirements.txt"
    main\\Scripts\\python.exe -m pip install pysrt pysubs2 --use-pep517
)

if not exist "%torch_installed_flag%" (
    :ask_cuda
    echo.
    echo Quieres instalar PyTorch con CUDA para usar GPU?
    echo [1] GPU NVIDIA (CUDA)
    echo [2] CPU (AMD o sin GPU)
    set /p choice="Elige [1/2]: "
    
    if "!choice!"=="1" (
        echo Instalando PyTorch con CUDA...
        call main\Scripts\activate.bat
        main\Scripts\python.exe -m pip uninstall -y torch torchvision torchaudio
        main\Scripts\python.exe -m pip install torch==2.1.0 torchvision==0.16.0 torchaudio==2.1.0 --index-url https://download.pytorch.org/whl/cu118
        echo. > "%torch_installed_flag%"
        echo Instalacion GPU completa.
    ) else if "!choice!"=="2" (
        echo Instalando PyTorch para CPU...
        call main\Scripts\activate.bat
        main\Scripts\python.exe -m pip uninstall -y torch torchvision torchaudio
        main\Scripts\python.exe -m pip install torch==2.1.0 torchvision==0.16.0 torchaudio==2.1.0 --index-url https://download.pytorch.org/whl/cpu
        echo. > "%torch_installed_flag%"
        echo Instalacion CPU completa.
    ) else (
        echo Opcion invalida.
        goto ask_cuda
    )
)

if exist main if exist "%torch_installed_flag%" if not defined IS_MINIMIZED (
    set IS_MINIMIZED=1
    start "" /min cmd /c "%~dpnx0" %*
    exit
)

if exist "%launcher_file%" (
    echo Iniciando GUI....
    call main\Scripts\python.exe "%launcher_file%"
) else (
    echo ERROR: No se encuentra GUI.py en "%launcher_file%".
)
pause