# Development

FROM python:3.14-trixie

RUN apt update -y
RUN apt install -y build-essential

RUN locale --all-locales | grep -i en_US.utf8 || true


