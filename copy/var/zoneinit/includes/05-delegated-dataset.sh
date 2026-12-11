#!/usr/bin/env bash

if DDS=$(/opt/core/bin/dds); then
	if ! zfs get -o value -H mountpoint "${DDS}" | grep -q "^/var/mail$"; then
		zfs set compression=lz4 "${DDS}"
		zfs set mountpoint=/var/mail "${DDS}"
	fi

	if [[ "$(zfs get -H -o value org.znapzend:enabled "${DDS}" 2>&1)" != "on" ]]; then
		log "znapzend for backup"
		znapzendzetup create --recursive --tsformat='%Y-%m-%d-%H%M%S' --donotask \
			SRC '7day=>1hour,30day=>1day,1year=>1week,10year=>1month' "${DDS}"
	fi
	svcadm enable svc:/pkgsrc/znapzend:default
else
	mkdir -p /var/mail
fi

chown dovecot:dovecot /var/mail
