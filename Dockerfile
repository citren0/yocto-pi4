
FROM python:3.14-trixie

# From https://docs.yoctoproject.org/ref-manual/system-requirements.html
RUN apt update -y
RUN apt install -y build-essential chrpath cpio debianutils diffstat file gawk gcc git iputils-ping libacl1 locales python3 python3-git \
                   python3-jinja2 python3-pexpect python3-pip python3-subunit socat texinfo unzip wget xz-utils zstd git librsvg2-bin \
                   locales make python3-saneyaml python3-sphinx-rtd-theme sphinx lz4

RUN echo "en_US.UTF-8 UTF-8" >> /etc/locale.gen
RUN locale-gen

# Things I like to have.
RUN apt install -y nano

# User config.
RUN useradd -m -s /bin/bash user
USER user

# Wait until I choose to exit.
CMD [ "tail", "-f", "/dev/null" ]