FROM debian:bookworm

# Обновляем списки пакетов и устанавливаем необходимые зависимости
RUN apt-get update && apt-get install -y \
    wget \
    pigz \
    curl \
    gnupg \
    lsb-release \
    && wget https://repo.percona.com/apt/percona-release_latest.generic_all.deb \
    && dpkg -i percona-release_latest.generic_all.deb \
    && rm percona-release_latest.generic_all.deb

RUN percona-release setup pxb80 && \
    apt-get update && \
    apt-get install -y percona-xtrabackup-80

# Копируем скрипт резервного копирования и даем права на исполнение
ADD restore.backup.sh /restore.backup.sh
RUN chmod +x /restore.backup.sh

ENTRYPOINT ["/restore.backup.sh"]
