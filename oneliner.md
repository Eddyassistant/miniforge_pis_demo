curl -fsSLo Miniforge3.sh "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-MacOSX-$(uname -m).sh" && bash Miniforge3.sh -b -p "${HOME}/conda" && source "${HOME}/conda/etc/profile.d/conda.sh" && conda init zsh && conda init bash 



