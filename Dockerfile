FROM archlinux:latest@sha256:ff915a70e9b20e35d4bd0b596df4d5955ad252c3df03b9fcc8f71890ea5ae334

RUN pacman -Syu --noconfirm base-devel clang git llvm openssh zsh
RUN useradd -mG wheel -s /usr/bin/zsh raviqqe
RUN passwd -d raviqqe
RUN sed -i 's/# \(%wheel.*NOPASSWD.*\)/\1/' /etc/sudoers
RUN echo PermitEmptyPasswords yes >> /etc/ssh/sshd_config

USER raviqqe

RUN git clone https://github.com/raviqqe/dotfiles ~/.dotfiles
RUN cp ~/.dotfiles/profile ~/.profile
RUN . ~/.profile && ~/.dotfiles/local/bin/update-homebrew
RUN . ~/.profile && rcup -f
RUN . ~/.profile && update

ENTRYPOINT ["/usr/bin/zsh", "-l"]
