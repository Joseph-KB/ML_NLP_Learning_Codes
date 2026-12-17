#!/bin/bash

VIRTUALENV_FILE_NAME="venv"
PYTHON_VERSION="Python 3.12"

echo "Complete Machine Learning NLP Bootcamp MLOPS and Deployment by KRISH NAIK via UDEMY"
echo "-----OSTYPE-------$OSTYPE------------"

install_uv(){
    echo "Pip installing uv for creating virtualenv and python version if not installed"
    pip install --user "uv==0.13.16"
}

install_uv_linux(){
    echo "Pip installing uv for creating virtualenv and python version if not installed in linux"
    pip install --user "uv==0.13.16" --break-system-packages
}

create_venv_windows(){
    echo "Creating Virtualenv using uv --"$VIRTUALENV_FILE_NAME" PYTHON --VERSION $PYTHON_VERSION"
    uv venv $VIRTUALENV_FILE_NAME --seed --python $PYTHON_VERSION
}

create_venv_linux(){
    echo "Creating Virtualenv using uv: "$VIRTUALENV_FILE_NAME" PYTHON VERSION: $PYTHON_VERSION"
    uv venv $VIRTUALENV_FILE_NAME --seed --python $PYTHON_VERSION
}

activate_venv_windows(){
    echo "Activating VENV on windows machine"
    source ./$VIRTUALENV_FILE_NAME/Scripts/activate
}

activate_venv_linux(){
    echo "Activating VENV on linux machine"
    source ./$VIRTUALENV_FILE_NAME/bin/activate
}

pip_install_requirements(){
    echo "Installing pip packeges from requirements.txt"
    uv pip install -r "requirements.txt"
}

if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
    if [[ ! -d "$VIRTUALENV_FILE_NAME" ]]; then
        install_uv
        create_venv_windows
    fi
    activate_venv_windows
    
    echo "Pip packages installed ______________$(uv pip list | wc -l)_____________" 

    pip_install_requirements 
    
    echo "Pip packages installed after executing requirments.txt ______________$(uv pip list | wc -l)______________"

elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    if [[ ! -d "$VIRTUALENV_FILE_NAME" ]]; then
        install_uv_linux
        create_venv_linux
    fi
    activate_venv_linux

    echo "Pip packages installed ______________$(uv pip list | wc -l)_____________" 

    pip_install_requirements 
    
    echo "Pip packages installed after executing requirments.txt ______________$(uv pip list | wc -l)______________"

else
    echo "Unsupported OS : $OSTYPE"
    read -p "Only supported pip_install_requirementsWindows and Linux Press Enter to continue..."
fi

echo "Opening VS code"
code .
