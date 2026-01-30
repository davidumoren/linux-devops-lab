#!/bin/bash
BACKUP_DIR="/backup"
mkdir -p $BACKUP_DIR


tar -czf $BACKUP_DIR/system-$(date +%F).tar.gz /var/log /etc
