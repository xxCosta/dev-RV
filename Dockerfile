FROM fedora:latest

RUN <<EOF
dnf -y update
dnf -y upgrade
dnf install -y clang curl wget git node
EOF

RUN <<EOF
curl https://sh.rustup.rs -sSf | sh -s -- -y
git clone https://github.com/xxCosta/nvim.git ~/.config/nvim
EOF

ENV PATH="/root/.cargo/bin:${PATH}"

RUN cargo install --git https://github.com/MordechaiHadad/bob.git
ENV PATH="/root/.local/share/bob/nvim-bin:${PATH}"
RUN bob install stable && bob use stable

RUN nvim --headless "+Lazy! sync" +qa
RUN mkdir /vlocal

