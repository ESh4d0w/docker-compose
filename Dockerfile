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


RUN docker --version && \
	docker compose version && \
	git --version

ENTRYPOINT ["docker-entrypoint.sh"]

CMD ["sh"]
