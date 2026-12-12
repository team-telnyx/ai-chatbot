# Debian 13 (trixie) base: ships OpenSSL 3.5, so the runtime offers the
# post-quantum X25519MLKEM768 TLS key exchange (AIINT-2757).
FROM node:24-trixie-slim

# set working directory
WORKDIR /src/app

# install app dependencies
COPY package.json ./
COPY yarn.lock ./

RUN yarn

COPY . ./

# compile backend ts into js
RUN yarn run build

# make the entrypoint script executable
RUN chmod +x entrypoint.sh

ENTRYPOINT ["./entrypoint.sh"]