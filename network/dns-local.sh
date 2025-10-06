#!/bin/bash
set -e

DNSMASQ_CONF="/etc/dnsmasq.d/kelvin.conf"
RESOLV_CONF="/etc/resolv.conf"

function configure_dnsmasq_direct() {
  echo "* Configurando dnsmasq para escutar na porta 53..."
  sudo systemctl stop systemd-resolved || true
  sudo systemctl disable systemd-resolved || true
  # Exemplo de configuração em que podem ser definidos os endereços para cada dns externo
  sudo tee "$DNSMASQ_CONF" >/dev/null <<EOF
server=/kelvin.andrade.com/10.0.0.1
server=/google.com/8.8.8.8
server=1.1.1.1
server=8.8.8.8
listen-address=127.0.0.1
port=53
no-resolv
EOF

  sudo systemctl restart dnsmasq
}

function configure_resolv_conf() {
  echo "* Substituindo /etc/resolv.conf para usar somente 127.0.0.1"
  sudo rm -f "$RESOLV_CONF"
  echo "nameserver 127.0.0.1" | sudo tee "$RESOLV_CONF"
}

function restore_dns() {
  echo "*  Restaurando configuração padrão do DNS..."

  sudo rm -f "$DNSMASQ_CONF"
  sudo systemctl restart dnsmasq

  sudo systemctl enable --now systemd-resolved
  sudo ln -sf /run/systemd/resolve/stub-resolv.conf "$RESOLV_CONF"
  sudo systemctl restart systemd-resolved

  echo "[✅] DNS padrão restaurado."
}

if [[ "$1" == "--restore" ]]; then
  restore_dns
else
  configure_dnsmasq_direct
  configure_resolv_conf
  echo "[✅] DNS local com dnsmasq ativado direto na porta 53!"
fi

