FROM alpine:latest

RUN apk add --no-cache bash curl ca-certificates tzdata

CMD ["/bin/bash", "-c", "[ -z \"$CFSM_INSTALL_CMD\" ] && echo 'Error: CFSM_INSTALL_CMD is not set' && exit 1; eval \"$CFSM_INSTALL_CMD\"; tail -f /dev/null"]
