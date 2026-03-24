# Usa directamente la imagen oficial de PyTorch con Python incluido
FROM pytorch/pytorch:latest

# Establece el directorio de trabajo
WORKDIR /app

# Copia tu script al contenedor
COPY train.py .

# Instala dependencias adicionales (torch ya viene instalado en la imagen)
RUN pip install numpy

# Comando por defecto
CMD ["python", "train.py"]
