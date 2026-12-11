# Changelog

## 25.4.0

### New

* Version bump to latest core-base release. [Thomas Merkel]
* Support shared mailboxes via IMAP ACL, enabled with mdata mbox_groupware=true. [Thomas Merkel]

  Users can share their mailbox or single folders with other users, also
  across domains. Shared mailboxes show up below shared/<user@domain>/.
  Sharing INBOX shares all folders without their own ACL. Read/unread state
  is kept per user.

  With groupware enabled the IMAP hierarchy separator changes from "." to
  "/". Sieve rules like fileinto "INBOX.Sub" have to be changed to
  fileinto "INBOX/Sub". [Thomas Merkel]

### Fix

* Use new Dovecot 2.3 filter syntax for stats metrics. [Thomas Merkel]
* Pin dovecot-core-authd to version 26.9.2-4.0. [Thomas Merkel]
* Switch to py313-redis for the mailbox remove script. [Thomas Merkel]
* Modernize delegated dataset setup. [Thomas Merkel]

### Other

* Remove packages which are provided by core-base. [Thomas Merkel]
* Remove old manifest file, manifest.json is used only. [Thomas Merkel]
* Update license year. [Thomas Merkel]

## 20.1.0

### New

* Refresh image and use latest core-base release. [Thomas Merkel]

## 18.4.1

### New

* Add Support for Dovecot SSL_DH parameter. [Thomas Merkel]
* Version bump to core-base 18Q4. [Thomas Merkel]
* Enable logadm rules for dovecot log files. [Thomas Merkel]
* Move dovecot maildir home to extra folder in user home directory. [Thomas Merkel]
  To avoid issues with dovcot user home folder and user maildir it's
  required to move the maildir to an extra subfolder in the user home.

  A migration script is provided in /opt/core/bin/dovecot-mv-maildir-home.sh

### Fix

* Update to latest Dovecot version, provide fix for vulnerability. [Thomas Merkel]
* Switch to extra logfiles for dovecot. [Thomas Merkel]
* Fix package rename for py-redis. [Thomas Merkel]
* Fix extglob is required for shell script to move maildirs [Thomas Merkel]

### Other

* Add npm and ignore failed example removals. [Thomas Merkel]
* Move away from mdata-setup to regular zoneinit. [Thomas Merkel]

# 17.1.0

### New

* Version bump to 17.1.x core-base. [Thomas Merkel]

## 16.4.1

### New

* Version bump and Let&#x27;s Encrypt support if no SSL cert is provided via
  mdata. [Thomas Merkel]

## 16.4.0

### New

* Version bump to 16.4.0 with newest Dovecot, etc. [Thomas Merkel]

## 16.2.0

### New

* Version bump to 16.2.2 core-base image. [Thomas Merkel]

  Includes new Dovecot version and fixes for munin-plugins

### Fix

* Log to syslog instead of own files - facility: mail. [Boris Poblotzki]

## 15.1.1

### New

* Update to new core-base image. [Thomas Merkel]

### Fix

* Switch to own dovecot version with SENDFILE fix. [Thomas Merkel]

	This update includes the core-base version bump which contains coreutils,
	so I removed base64.

## 15.1.0

### New

* For the security we should log failed logins to mbox server. [Thomas Merkel]

### Fix

* Rebuild mailbox remove script with some verify checks. [Thomas Merkel]

  We should not remove a mailbox and only archive it. Also it should
  be good to be sure the mailbox doesn't exists in redis anymore after
  two runs.

* Dont use /dev/null for cronjob script output. [Thomas Merkel]

### Other

* Cleanup for small space typo. [Thomas Merkel]
* Mdata-setup are provided via core-base. [Thomas Merkel]
* Minimal license update to 2015. [Thomas Merkel]
* Spiped provided via pkgsrc. [Thomas Merkel]
* We could use the upstream dovecot version for now. [Thomas Merkel]
* Munin plugins are provided via script from core-base. [Thomas Merkel]
* Move znapzend to the packages list because it's located in pkgsrc now. [Thomas Merkel]
* Update manifest files and add json manifest for new version. [Thomas Merkel]

## 14.2.11

### Other

* remove munin-node because its already in base. [Thomas Merkel]
* version bump. [Thomas Merkel]
* increased vsz_limit for service lmtp due to issues with larger mails (around 100MG) [Boris Poblotzki]
* add sieve_redirect_envelope_from for sieve redirect rules. [Thomas Merkel]
* increase the mail_max_userip_connections. [Thomas Merkel]
* update to backported dovecot. [Sebastian Wiedenroth]
* fix logging for dovecot. [Thomas Merkel]
* Modify logging, to log also local ports. [Thomas Merkel]
* Have valid logfile for dovecot munin plugin. [Thomas Merkel]

## 14.2.10

### Other

* version bump. [Thomas Merkel]
* performance mode. [Thomas Merkel]
* allow also starttls connections. [Thomas Merkel]

## 14.2.9

### New

* version bump and base image update. [Thomas Merkel]
* add logging to extra files and syslog. [Thomas Merkel]

### Fix

* add py27-redis-py required by remove old mailbox script. [Thomas Merkel]

### Other

* version bump. [Thomas Merkel]
* dont use .sieve extension for symlink file. [Thomas Merkel]
* enable sieve for lmtp. [Thomas Merkel]
* autocreate mailbox and folders, also used by sieve. [Thomas Merkel]
* fix maildir location and home folder per user. [Thomas Merkel]
* add extra logfile for all other stuff. [Thomas Merkel]
* add logadm for dovecot. [Thomas Merkel]
* create log folder for dovecot. [Thomas Merkel]

## 14.2.8

### New

* version bump and base image update. [Thomas Merkel]
* add logging to extra files and syslog. [Thomas Merkel]

### Fix

* add py27-redis-py required by remove old mailbox script. [Thomas Merkel]

### Other

* add extra logfile for all other stuff. [Thomas Merkel]
* add logadm for dovecot. [Thomas Merkel]
* create log folder for dovecot. [Thomas Merkel]

## 14.2.7

### New

* update to new core-base image cd298780-4d55-11e4-addf-63835732c9d9. [Thomas Merkel]

## 14.2.6 (2014-10-03)

### New

* add new trusted_proxies variable to readme. [Thomas Merkel]
* version update. [Thomas Merkel]
* add mdata for proxy setup which requires login_trusted_networks. [Thomas Merkel]

### Changes

* change name to trusted_proxies. [Thomas Merkel]

## 14.2.5 (2014-10-02)

### New

* update to new core-base image 5f32cd38-4a1f-11e4-82e4-632b59542bc6. [Thomas Merkel]

## 14.2.4 (2014-09-28)

### New

* update to new core-base image 4771851c-473c-11e4-a5d7-2336565b77d9. [Thomas Merkel]
* new munin plugin redis_replication_status. [Thomas Merkel]

### Changes

* also listen on localhost for redis to be able to use the munin plugin. [Thomas Merkel]

### Fix

* Dovecot require full path to find the correct config file. [Thomas Merkel]

## 14.2.3 (2014-09-27)

### New

* new: dev: be valid with new dovecot configuration @refactor. [Thomas Merkel]

    'pop3s' protocol can no longer be specified (use protocols=pop3) to
    disable non-ssl pop3, use service pop3-login { inet_listener pop3 {
    port=0 } }

* support of sieve and managesieve with dovecot. [Thomas Merkel]

### Changes

* chg: dev: rename files to start with core and not remove them @refactor. [Thomas Merkel]
* fix path for ssl config file. [Thomas Merkel]
* rename files to be dovecot valid. [Thomas Merkel]
* use tabs please. [Thomas Merkel]

### Fix

* fix path in dovecot variables. [Thomas Merkel]

### Other

* version update. [Thomas Merkel]
* add dovecot-pigeonhole pkg for sieve support. [Thomas Merkel]

## 14.2.2 (2014-09-27)

### New

* update to new core-base image 43aaede4-4622-11e4-a839-d3704910e498. [Thomas Merkel]

## 14.2.1 (2014-09-25)

### Other

* update changelog. [Thomas Merkel]
* update version number. [Thomas Merkel]
* update to new core-base image: a6fb1ff0-4333-11e4-a0e1-370c81688134. [Thomas Merkel]

## 14.2.0 (2014-09-21)

### Other

* add changelog. [Thomas Merkel]
* update to new core-base image: 6babbf24-3765-11e4-a87a-23e846a65e81. [Thomas Merkel]
* update to new core-base image: 99c9e7ac-34ed-11e4-bdc4-236f63b1ea9d. [Thomas Merkel]
* update readme file. [Thomas Merkel]
* remove [] for spide configuration to also allow hostnames. [Thomas Merkel]
* update to new core-base image: 89402478-34cf-11e4-ac94-f3a4d047918f. [Thomas Merkel]
* update to new core-base image: aed27f7a-34c4-11e4-be6c-4392ae5601bc. [Thomas Merkel]
* update to new core-base image: 5f749f3c-335f-11e4-a952-e780d226fa57. [Thomas Merkel]
* update to new core-base image: fbd244a6-32bf-11e4-8629-73c3e6ed202d. [Thomas Merkel]
* Add script to remove unused mailboxes from server. [Thomas Merkel]
* update to new core-base image: 86465fe4-312d-11e4-a145-57554f40fa40. [Thomas Merkel]
* version is not required. [Thomas Merkel]
* Activate munin plugins. [Thomas Merkel]
* update to new base. [Thomas Merkel]
* add --donotask to backup system. [Thomas Merkel]
* update to new base version. [Thomas Merkel]
* add backup via znapzend. [Thomas Merkel]
* remove rblwatch because not required on mbox server. [Thomas Merkel]
* Add rblwatch/rblcheck script as pip pkg and create cronjob. [Thomas Merkel]
* remove mdata setup script. [Thomas Merkel]
* update base image. [Thomas Merkel]
* spiped-configure-smf moved to base image. [Thomas Merkel]
* update to new version 14.2.0 and base image. [Thomas Merkel]
* holy munin - fixed typo. [BroSys]
* switch to munin community plugin repo and remove static file. [Thomas Merkel]
* Use mdata enable `-s` [Thomas Merkel]
* Use mdata extra include folder. [Thomas Merkel]
* fix plugin check for different munin stuff. [Thomas Merkel]
* missing munin plugin variables. [Thomas Merkel]
* be sure only valid plugins get activated. [Thomas Merkel]
* fix symlink for plugins. [Thomas Merkel]
* enable more plugins and build small script around. [Thomas Merkel]
* fix doveadm command. [Thomas Merkel]
* fix dovecot default mail log. [Thomas Merkel]
* configure munin plugins and add community plugins. [Thomas Merkel]
* Create munin config by ourself because includedir didn't work on munin-node. [Thomas Merkel]
* fix another typo for bash variable. [Thomas Merkel]
* typo, missing `in` at for loop and readme update. [Thomas Merkel]
* Add munin config options to readme. [Thomas Merkel]
* enable and configure munin. [Thomas Merkel]

    * enable munin by default * allow to configure allow and deny hosts
    via mdata

* enable munin-node after installation. [Thomas Merkel]

    * update permissions for .sh files to be not executeable

* add munin-node as default pkg for monitoring. [Thomas Merkel]
* update motd to be in core.io style. [Thomas Merkel]
* fix type in echo output. [Thomas Merkel]
* remove subshell command for possible usage. [Thomas Merkel]
* Rename path for openssl certificate and key. [Thomas Merkel]

    * provide new folder for ssl cert and key * setup permissions for the
    file * create extra ssl folder on dovecot

* also move the dovecot-core-authd socket. [Sebastian Wiedenroth]
* /var/mail/:saved/ should never end up in the image. [Sebastian Wiedenroth]
* don't auto enable mdata-setup during provisioning. [Sebastian Wiedenroth]
* use tmp for redis socket. [Sebastian Wiedenroth]
* list mdata variables and services in the readme. [Sebastian Wiedenroth]
* /var/run is swap and redis doesn't create missing folders. [Sebastian Wiedenroth]
* use full path to base64. [Sebastian Wiedenroth]
* dovecot should listen on lmtp port. [Sebastian Wiedenroth]
* use correct name of package. [Sebastian Wiedenroth]
* fix typo. [Sebastian Wiedenroth]
* no need to reinstall sdc stuff. [Sebastian Wiedenroth]
* 14.1 still callls it dovecot. [Sebastian Wiedenroth]
* deploy redis with config. [Sebastian Wiedenroth]
* use mdata to setup spiped and configure ssl. [Sebastian Wiedenroth]
* enable smf manifests for dovecot, dovecot-core-authd and redis. [Sebastian Wiedenroth]
* setup delegated dataset. [Sebastian Wiedenroth]
* dovecot config changes to only use pop3s and imaps + other small changes. [Sebastian Wiedenroth]
* Added config-files modified package-list. [Boris Poblotzki]
* initial commit mi-core-mbox. [Boris Poblotzki]
* Fixed verbage in packages file. [Derek Crudgington]
* Merge branch 'master' of github.com:joyent/mi-example. [Derek Crudgington]
* Added extra space to motd. [Derek Crudgington]
* Fixed customize. [Derek Crudgington]
* Added new packages file. [Derek Crudgington]
* Removed .gitignore from copy directory. [Derek Crudgington]
* Added var/zoneinit/includes directory. [Derek Crudgington]
* Added LICENSE and copy directory. [Derek Crudgington]
* Initial release. [Derek Crudgington]

