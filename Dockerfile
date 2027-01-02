FROM debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979

RUN apt-get update && apt-get install -y --no-install-recommends build-essential ca-certificates clang curl file git llvm locales openssh-server procps sudo zsh && rm /etc/ssh/ssh_host_*
RUN sed -i 's/# \(en_US.UTF-8\)/\1/' /etc/locale.gen
RUN locale-gen
RUN useradd -mG sudo -s /usr/bin/zsh raviqqe
RUN passwd -d raviqqe
RUN echo '%sudo ALL=(ALL:ALL) NOPASSWD: ALL' > /etc/sudoers.d/nopasswd
RUN chmod 440 /etc/sudoers.d/nopasswd
RUN echo PermitEmptyPasswords yes >> /etc/ssh/sshd_config

USER raviqqe

RUN git clone https://github.com/raviqqe/dotfiles ~/.dotfiles
RUN cp ~/.dotfiles/profile ~/.profile
RUN . ~/.profile && ~/.dotfiles/local/bin/update-homebrew
RUN . ~/.profile && rcup -f
RUN . ~/.profile && update

ENTRYPOINT ["/usr/bin/zsh", "-l"]
