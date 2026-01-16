FROM scratch

COPY /staging-rootfs /

#USER root
#WORKDIR /root

ENTRYPOINT ["python3.9"]
