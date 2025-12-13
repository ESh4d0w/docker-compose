FROM docker

RUN apk update

RUN apk upgrade

RUN apk add --no-cache \
	ca-certificates \
	py3-pip python3-dev \
	libffi-dev \
	openssl-dev \
	gcc \
	libc-dev \
	make \
	bash \
	git \
	curl

COPY docker-compose /usr/bin/docker-compose
COPY docker-compose /usr/local/bin/docker-compose
RUN chmod 755 /usr/local/bin/docker-compose
RUN chmod 755 /usr/bin/docker-compose

RUN docker --version && \
	docker-compose version && \
	git --version

ENTRYPOINT ["docker-entrypoint.sh"]

CMD ["sh"]
