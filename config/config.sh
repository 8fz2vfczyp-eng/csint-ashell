#!/bin/bash

################################################################################
# CSINT-aShell Configuration File
# Configuration centrale pour l'outil CSINT
# Optimisé pour a-shell iOS
################################################################################

# ============================================================================
# CONFIGURATION GLOBALE
# ============================================================================

# Version de l'application
CSINT_VERSION="1.0.0"
CSINT_NAME="CSINT-aShell"

# Mode a-shell iOS
ASHELL_MODE=true

# ============================================================================
# CONFIGURATION API - CLÉS ET ENDPOINTS
# ============================================================================

# VirusTotal API (optionnel - ajoute ta clé si tu en as une)
VIRUSTOTAL_API_KEY=""
VIRUSTOTAL_ENDPOINT="https://www.virustotal.com/api/v3"

# AbuseIPDB API (optionnel)
ABUSEIPDB_API_KEY=""
ABUSEIPDB_ENDPOINT="https://api.abuseipdb.com/api/v2"

# Have I Been Pwned API
HIBP_ENDPOINT="https://haveibeenpwned.com/api/v3"

# CIRCL CVE Search
CIRCL_CVE_ENDPOINT="https://cve.circl.lu/api"

# URLhaus
URLHAUS_ENDPOINT="https://urlhaus-api.abuse.ch/v1"

# ============================================================================
# PARAMÈTRES DE PERFORMANCE
# ============================================================================

# Timeout pour les requêtes curl (en secondes)
CURL_TIMEOUT=15

# Nombre de tentatives en cas d'erreur réseau
MAX_RETRIES=2

# Délai entre les tentatives (en secondes)
RETRY_DELAY=1

# TTL du cache (en secondes) - 24 heures
CACHE_TTL=86400

# ============================================================================
# PARAMÈTRES DE SÉCURITÉ
# ============================================================================

# Niveau de verbosité (0=silent, 1=normal, 2=verbose, 3=debug)
VERBOSITY_LEVEL=1

# Activer les logs
ENABLE_LOGGING=true

# ============================================================================
# PARAMÈTRES DE RAPPORTS
# ============================================================================

# Format de rapport par défaut (json, csv, txt, html)
DEFAULT_REPORT_FORMAT="txt"

# ============================================================================
# EXPORT DES VARIABLES
# ============================================================================

export CSINT_VERSION CSINT_NAME
export VIRUSTOTAL_API_KEY VIRUSTOTAL_ENDPOINT
export ABUSEIPDB_API_KEY ABUSEIPDB_ENDPOINT
export HIBP_ENDPOINT CIRCL_CVE_ENDPOINT URLHAUS_ENDPOINT
export CURL_TIMEOUT MAX_RETRIES RETRY_DELAY CACHE_TTL
export VERBOSITY_LEVEL ENABLE_LOGGING
export DEFAULT_REPORT_FORMAT
export ASHELL_MODE
