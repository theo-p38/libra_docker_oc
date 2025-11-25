FROM ubuntu:noble

# On rend paramétrable la version de l'application Libra à télécharger
# et l'empreinte de vérification d'intégrité de l'archive souhaitée
ARG LIBRA_VERSION=0.0.1
ARG LIBRA_CHECKSUM=d0757c5b427825126f98ffa07683d676fb8c62a02d098659cce9d3cd485b79a0
ARG LIBRA_REPOSITORY=https://github.com/Bornholm/libra

# Mise à jour minimale des dépendances pour éviter trop de paquets
RUN apt-get update -y && DEBIAN_FRONTEND=noninteractive apt-get upgrade -y

# Installer curl au lieu de wget
RUN apt-get update -y && DEBIAN_FRONTEND=noninteractive apt-get install -y curl

# Télécharger l'archive contenant l'exécutable Libra
RUN curl -L -o libra.tar.gz \
    ${LIBRA_REPOSITORY}/releases/download/v${LIBRA_VERSION}/libra_${LIBRA_VERSION}_linux_amd64.tar.gz

# Vérifier l'empreinte de l'archive
RUN echo "${LIBRA_CHECKSUM} libra.tar.gz" | sha256sum --check --status

# Créer le répertoire /usr/local/bin
RUN mkdir -p /usr/local/bin

# Extraire le binaire Libra et le placer dans /usr/local/bin
RUN tar -xzf libra.tar.gz -C /usr/local/bin libra

# S'assurer que le binaire est exécutable
RUN chmod +x /usr/local/bin/libra

# Indiquer que l'application écoute sur le port 8080
EXPOSE 8080

# Indiquer que le conteneur souhaite utiliser un volume pour /uploads
VOLUME /uploads

# Configurer l'exécutable comme processus à lancer au démarrage
CMD ["/usr/local/bin/libra"]

