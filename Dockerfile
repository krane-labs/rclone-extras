FROM rclone/rclone:sha-90b51bb@sha256:62dae32d3bf7a5d665b6bdb184ae8a154f94a4ef3481de0172d9f25768166134
RUN apk add --no-cache postgresql-client mysql-client bash curl wget ca-certificates kubectl jq
# for rds
RUN wget https://truststore.pki.rds.amazonaws.com/global/global-bundle.pem \
    -O /etc/ssl/certs/rds-ca-bundle.pem
