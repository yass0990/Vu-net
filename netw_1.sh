#!/bin/sh

echo "=========================================="
echo "   Nettoyage Pro Enigma2 (OpenATV 7.5)"
echo "=========================================="

echo "-> Espace Flash AVANT :"
df -h / | awk 'NR==2 {print "Utilise: " $3 " | Libre: " $4 " (" $5 ")"}'

echo ""
echo "[1/6] Nettoyage cache opkg & fichiers temporaires..."
opkg clean >/dev/null 2>&1
rm -rf /tmp/* /var/tmp/* /var/cache/opkg/*

echo "[2/6] Suppression des anciens fichiers .ipk dans /home/root..."
rm -f /home/root/*.ipk

echo "[3/6] Suppression des anciens crashlogs..."
rm -f /home/root/logs/enigma2_crash* /media/hdd/enigma2_crash* /home/root/enigma2_crash*

echo "[4/6] Suppression des manuels & documentations inutiles..."
rm -rf /usr/share/doc/* /usr/share/man/*

echo "[5/6] Suppression des langues inutiles (Systeme + Plugins - garde FR/EN/AR)..."
if [ -d /usr/share/enigma2/po ]; then
  find /usr/share/enigma2/po/ -mindepth 1 -maxdepth 1 ! -name 'en*' ! -name 'fr*' ! -name 'ar*' -exec rm -rf {} +
fi
find /usr/lib/enigma2/python/Plugins/ -type d -name "locale" 2>/dev/null | while read locdir; do
  find "$locdir" -mindepth 1 -maxdepth 1 ! -name 'en*' ! -name 'fr*' ! -name 'ar*' -exec rm -rf {} +
done

echo "[6/6] Liberation du cache RAM (sans toucher aux chaines/plugins)..."
sync
echo 3 > /proc/sys/vm/drop_caches 2>/dev/null

echo ""
echo "-> Espace Flash APRES :"
df -h / | awk 'NR==2 {print "Utilise: " $3 " | Libre: " $4 " (" $5 ")"}'
echo "=========================================="
echo "   Nettoyage termine avec succes !"
echo "=========================================="
