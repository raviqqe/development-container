FROM archlinux:latest@sha256:2ae190ae22928877ca9c8c3b6f4843db3462597fea2c376958402e05715f731c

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
RUN . ~/.profile && update -x ssh

USER root

EXPOSE 22

# TODO Somehow the following shell form does not work on Google Cloud Run.
# ENTRYPOINT foo bar
ENTRYPOINT ["/bin/sh", "-c", "ssh-keygen -A && exec /usr/bin/sshd -D"]
