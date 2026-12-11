FROM ghcr.io/linuxserver/mastodon:5.0.1

COPY root/ /

RUN chmod a+x \
    /custom-cont-init.d/unset_port_env_var \
    /etc/s6-overlay/s6-rc.d/init-mastodon-premigrate/run
