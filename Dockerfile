FROM ubuntu:22.04

# Evitar prompts durante la instalación
ENV DEBIAN_FRONTEND=noninteractive

# Instalar servidor SSH, sudo y Python
RUN apt-get update && \
    apt-get install -y openssh-server sudo python3 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Crear carpeta necesaria para SSH
RUN mkdir /var/run/sshd

# Crear usuario 'ansible' con contraseña 'ansible'
RUN useradd -m -s /bin/bash ansible && \
    echo "ansible:ansible" | chpasswd

# Dar permisos sudo sin pedir contraseña
RUN echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Habilitar autenticación por contraseña en SSH
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Exponer el puerto SSH
EXPOSE 22

# Comando que mantiene el contenedor corriendo
CMD ["/usr/sbin/sshd", "-D"]
