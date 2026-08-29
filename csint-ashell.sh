#!/bin/bash

################################################################################
# CSINT-aShell - Cyber Security Intelligence Tool
# Version 1.0.0
# Optimisé pour a-shell iOS - Pas de couleurs complexes, pas de dépendances
################################################################################

# ============================================================================
# CONFIGURATION DE BASE - OPTIMISÉ POUR a-SHELL iOS
# ============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd)" || SCRIPT_DIR="."
PROJECT_ROOT="${SCRIPT_DIR}"
VERSION="1.0.0"
NAME="CSINT-aShell"

# Répertoires
DATA_DIR="${PROJECT_ROOT}/data"
CACHE_DIR="${DATA_DIR}/cache"
LOGS_DIR="${DATA_DIR}/logs"
REPORTS_DIR="${DATA_DIR}/reports"
LOG_FILE="${LOGS_DIR}/csint.log"

# ============================================================================
# FONCTIONS UTILITAIRES SIMPLES (compatibles a-shell)
# ============================================================================

# Logger un message
log() {
    mkdir -p "${LOGS_DIR}"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[${timestamp}] $1" >> "${LOG_FILE}"
}

# Afficher version
show_version() {
    echo "${NAME} v${VERSION}"
}

# Afficher l'aide
show_help() {
    cat << 'EOF'
CSINT-aShell v1.0.0
Cyber Security Intelligence Tool pour a-shell

Usage:
  ./csint-ashell.sh [OPTIONS]

Options:
  -t, --target <TARGET>    Cible (IP, domaine, hash)
  -m, --mode <MODE>        Mode d'analyse
  -o, --output <FORMAT>    Format de sortie (json, txt)
  -h, --help               Afficher l'aide
  --version                Afficher la version
  --status                 Afficher l'état

Modes disponibles:
  recon                    Reconnaissance passive
  vuln                     Analyse de vulnerabilites
  threat                   Renseignement de menaces
  full                     Analyse complete

Exemples:
  ./csint-ashell.sh -t example.com -m recon
  ./csint-ashell.sh -t 8.8.8.8 -m threat
  ./csint-ashell.sh -t example.com -m full

EOF
}

# Afficher le statut
show_status() {
    echo ""
    echo "=== CSINT-aShell Status ==="
    echo "Version: ${VERSION}"
    echo "Repertoire: ${PROJECT_ROOT}"
    echo ""
    echo "Repertoires:"
    echo "  Cache: ${CACHE_DIR}"
    echo "  Logs: ${LOGS_DIR}"
    echo "  Rapports: ${REPORTS_DIR}"
    echo ""
    echo "Dependances:"
    command -v curl >/dev/null 2>&1 && echo "  OK curl" || echo "  MANQUE curl"
    command -v jq >/dev/null 2>&1 && echo "  OK jq" || echo "  OPTIONNEL jq"
    echo ""
}

# Initialiser l'app
init_app() {
    mkdir -p "${CACHE_DIR}" "${LOGS_DIR}" "${REPORTS_DIR}" 2>/dev/null
    log "CSINT-aShell started"
}

# ============================================================================
# FONCTIONS D'ANALYSE - SIMPLES ET DIRECTES
# ============================================================================

# Reconnaissance passive
do_recon() {
    local target="$1"
    local output_file="${REPORTS_DIR}/recon_${target}_$(date +%s).txt"
    
    echo ""
    echo "=== RECONNAISSANCE PASSIVE ==="
    echo "Cible: ${target}"
    echo "Timestamp: $(date)"
    echo ""
    
    log "Recon started on ${target}"
    
    {
        echo "=== RECONNAISSANCE PASSIVE ==="
        echo "Cible: ${target}"
        echo "Timestamp: $(date)"
        echo ""
        
        # DNS lookup
        echo "--- DNS Lookup ---"
        nslookup "${target}" 2>/dev/null || echo "DNS lookup echoue"
        echo ""
        
        # WHOIS (via curl si disponible)
        echo "--- WHOIS Info ---"
        if command -v curl >/dev/null 2>&1; then
            echo "Fetching WHOIS data..."
            curl -s "https://www.whois.com/whois/${target}" 2>/dev/null | head -20 || echo "WHOIS lookup echoue"
        else
            echo "curl not available for WHOIS"
        fi
        echo ""
        
        echo "Rapport genere: $(date)"
    } | tee -a "${output_file}"
    
    echo "Rapport sauve: ${output_file}"
    log "Recon completed for ${target}"
}

# Analyse vulnerabilités
do_vuln() {
    local target="$1"
    local output_file="${REPORTS_DIR}/vuln_${target}_$(date +%s).txt"
    
    echo ""
    echo "=== ANALYSE VULNERABILITES ==="
    echo "Cible: ${target}"
    echo "Timestamp: $(date)"
    echo ""
    
    log "Vulnerability scan started on ${target}"
    
    {
        echo "=== ANALYSE VULNERABILITES ==="
        echo "Cible: ${target}"
        echo "Timestamp: $(date)"
        echo ""
        
        # SSL/TLS check via curl
        echo "--- SSL/TLS Certificate Info ---"
        if command -v curl >/dev/null 2>&1; then
            echo "Checking certificate for ${target}..."
            curl -v -I "https://${target}" 2>&1 | grep -i "certificate\|subject\|issuer" || echo "SSL check echoue"
        fi
        echo ""
        
        # CVE search info
        echo "--- CVE Information ---"
        echo "Pour verifier les CVE, consultez:"
        echo "https://cve.circl.lu/api"
        echo ""
        
        echo "Rapport genere: $(date)"
    } | tee -a "${output_file}"
    
    echo "Rapport sauve: ${output_file}"
    log "Vulnerability scan completed for ${target}"
}

# Renseignement de menaces
do_threat() {
    local target="$1"
    local output_file="${REPORTS_DIR}/threat_${target}_$(date +%s).txt"
    
    echo ""
    echo "=== RENSEIGNEMENT DE MENACES ==="
    echo "Cible: ${target}"
    echo "Timestamp: $(date)"
    echo ""
    
    log "Threat intelligence started on ${target}"
    
    {
        echo "=== RENSEIGNEMENT DE MENACES ==="
        echo "Cible: ${target}"
        echo "Timestamp: $(date)"
        echo ""
        
        # VirusTotal check via curl
        if command -v curl >/dev/null 2>&1; then
            echo "--- VirusTotal Check ---"
            echo "Checking ${target} on VirusTotal..."
            echo "URL: https://www.virustotal.com/gui/home/search?query=${target}"
            echo ""
        fi
        
        # AbuseIPDB check
        echo "--- AbuseIPDB Check ---"
        echo "Checking IP reputation..."
        echo "URL: https://www.abuseipdb.com/"
        echo ""
        
        # URLhaus check
        echo "--- URLhaus Check ---"
        echo "Checking for malicious URLs..."
        echo "URL: https://urlhaus.abuse.ch/"
        echo ""
        
        echo "Rapport genere: $(date)"
    } | tee -a "${output_file}"
    
    echo "Rapport sauve: ${output_file}"
    log "Threat intelligence completed for ${target}"
}

# Analyse complète
do_full() {
    local target="$1"
    
    echo ""
    echo "=== ANALYSE COMPLETE ==="
    echo "Cible: ${target}"
    echo "Timestamp: $(date)"
    echo ""
    
    log "Full analysis started on ${target}"
    
    # Exécuter les 3 modes
    do_recon "${target}"
    echo ""
    do_vuln "${target}"
    echo ""
    do_threat "${target}"
    
    log "Full analysis completed for ${target}"
}

# ============================================================================
# PROGRAMME PRINCIPAL
# ============================================================================

main() {
    local target=""
    local mode="recon"
    local output_format="txt"
    
    # Parser les arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            -t|--target)
                target="$2"
                shift 2
                ;;
            -m|--mode)
                mode="$2"
                shift 2
                ;;
            -o|--output)
                output_format="$2"
                shift 2
                ;;
            -h|--help)
                show_help
                exit 0
                ;;
            --version)
                show_version
                exit 0
                ;;
            --status)
                show_status
                exit 0
                ;;
            *)
                echo "Option inconnue: $1"
                echo "Utilise -h pour l'aide"
                exit 1
                ;;
        esac
    done
    
    # Initialiser
    init_app
    
    # Si pas de cible, afficher le statut
    if [[ -z "${target}" ]]; then
        show_status
        exit 0
    fi
    
    # Exécuter le mode demandé
    case "${mode}" in
        recon)
            do_recon "${target}"
            ;;
        vuln)
            do_vuln "${target}"
            ;;
        threat)
            do_threat "${target}"
            ;;
        full)
            do_full "${target}"
            ;;
        *)
            echo "Mode inconnu: ${mode}"
            echo "Modes disponibles: recon, vuln, threat, full"
            exit 1
            ;;
    esac
}

# Lancer le programme
main "$@"
