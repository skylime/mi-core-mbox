#!/usr/bin/env bash

# Configure dovecot trusted proxies
if mdata-get trusted_proxies 1>/dev/null 2>&1; then
	cat > /opt/local/etc/dovecot/conf.d/core-proxy-trusted.conf <<EOF
login_trusted_networks = $(mdata-get trusted_proxies)
EOF
fi

# If DH exists, place it on the file system
if mdata-get submission_dh 1>/dev/null 2>&1; then
	mdata-get submission_dh > /opt/local/etc/dovecot/ssl/dh.pem

	gsed -i 's|^#ssl_dh.*|ssl_dh =</opt/local/etc/dovecot/ssl/dh.pem|g' \
		/opt/local/etc/dovecot/conf.d/core-ssl.conf
fi

# Groupware features (shared mailboxes via ACL), disabled by default to keep
# the old behaviour ("." hierarchy separator) on existing installations
GROUPWARE_CONF=/opt/local/etc/dovecot/conf.d/core-groupware.conf
case "$(mdata-get mbox_groupware 2>/dev/null | tr '[:upper:]' '[:lower:]')" in
	true|yes|1)
		cp "${GROUPWARE_CONF}.dist" "${GROUPWARE_CONF}"

		# Folder for the shared mailbox dictionary (ACL), stored on the
		# delegated dataset so it survives reprovisioning
		mkdir -p /var/mail/.shared
		chown dovecot:dovecot /var/mail/.shared
		chmod 0700 /var/mail/.shared
		;;
	*)
		rm -f "${GROUPWARE_CONF}"
		;;
esac

/usr/sbin/svcadm enable svc:/pkgsrc/dovecot:default
