#!/bin/bash

VIRTUALENV_FILE_NAME="UVvenv"
PYTHON_VERSION="Python3.12"
UV_VERSION="uv==0.13.16"

export UV_LINK_MODE=copy

echo "Complete Machine Learning NLP Bootcamp MLOPS and Deployment by KRISH NAIK via UDEMY"
echo "-----OSTYPE-------$OSTYPE------------"

install_uv_windows(){
    echo "Pip installing uv for creating virtualenv and python version if not installed"
    python -m pip install --user "$UV_VERSION"
}

install_uv_linux(){
    echo "Pip installing uv for creating virtualenv and python version if not installed in linux"
    pip install --user "$UV_VERSION" --break-system-packages
}

create_venv_windows(){
    echo "Creating Virtualenv using uv--"$VIRTUALENV_FILE_NAME" PYTHON--VERSION $PYTHON_VERSION"
    python -m uv venv $VIRTUALENV_FILE_NAME --seed --python $PYTHON_VERSION
}

create_venv_linux(){
    echo "Creating Virtualenv using uv: "$VIRTUALENV_FILE_NAME" PYTHON VERSION: $PYTHON_VERSION"
    uv venv $VIRTUALENV_FILE_NAME --seed --python $PYTHON_VERSION
}

activate_venv_windows(){
    echo "Activating VENV on windows machine"
    source ./$VIRTUALENV_FILE_NAME/Scripts/activate
    echo "Installing UV inside the virtualenvironment"
    pip install "$UV_VERSION"
}

activate_venv_linux(){
    echo "Activating VENV on linux machine"
    source ./$VIRTUALENV_FILE_NAME/bin/activate
}

pip_install_requirements_windows(){
    echo "Installing pip packeges from requirements.txt"
    python -m uv pip install -r "requirements.txt"
}

pip_install_requirements_linux(){
    echo "Installing pip packeges from requirements.txt"
    uv pip install -r "requirements.txt"
}

if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
    if [[ ! -d "$VIRTUALENV_FILE_NAME" ]]; then
        install_uv_windows
        create_venv_windows
    fi
    activate_venv_windows
    
    echo "Pip packages installed ______________$(uv pip list | wc -l)_____________" 

    pip_install_requirements_windows 
    
    echo "Pip packages installed after executing requirments.txt ______________$(uv pip list | wc -l)______________"

elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    if [[ ! -d "$VIRTUALENV_FILE_NAME" ]]; then
        install_uv_linux
        create_venv_linux
    fi
    activate_venv_linux

    echo "Pip packages installed ______________$(uv pip list | wc -l)_____________" 

    pip_install_requirements_linux
    
    echo "Pip packages installed after executing requirments.txt ______________$(uv pip list | wc -l)______________"

else
    echo "Unsupported OS : $OSTYPE"
    read -p "Only supported pip_install_requirementsWindows and Linux Press Enter to continue..."
fi

echo "Opening VS code"
code .
