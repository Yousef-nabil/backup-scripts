.PHONY: backup restore

dir ?=
backupDir ?=
interval ?=
maxBackup ?=

backup:
	@mkdir -p "$(backupDir)"
	@./backupd.sh "$(dir)" "$(backupDir)" "$(interval)" "$(maxBackup)"

restore:
	@mkdir -p "$(backupDir)"
	@./restore.sh "$(dir)" "$(backupDir)"