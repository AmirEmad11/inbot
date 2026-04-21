#!/bin/bash
# ══════════════════════════════════════════════════════════════════
#  entrypoint.sh — Instagram Lead Bot
#  يصلح صلاحيات الـ volumes المحمّلة ثم يشغّل التطبيق بـ botuser
# ══════════════════════════════════════════════════════════════════
set -e

# إصلاح صلاحيات مجلدات الـ volumes المحمّلة من الـ host
# (بتتنفذ كـ root قبل ما ننزل لـ botuser)
chown -R botuser:botuser \
    /app/data \
    /var/log/instabot \
    2>/dev/null || true

# تأكد من وجود المجلدات الضرورية
mkdir -p /app/data/screenshots /app/data/logs 2>/dev/null || true

# تشغيل الأمر المطلوب كـ botuser (non-root)
exec gosu botuser "$@"
