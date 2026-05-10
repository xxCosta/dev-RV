FROM fedora:latest
WORKDIR /~/.config
RUN <<EOF 
dnf -y update 
dnf -y upgrade 
dnf install -y tar curl wget git
curl https://sh.rustup.rs -sSf | sh -s -- -y
git clone https://github.com/xxCosta/nvim.git ~/.config/nvim
cargo install --git https://github.com/MordechaiHadad/bob.git
bob install 0.12.2
EOF
