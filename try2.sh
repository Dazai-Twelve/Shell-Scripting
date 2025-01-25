#!/bin/bash

TARGET_URL=$1

if [[ -z "$TARGET_URL" ]]; then
  echo "Usage: $0 <target_url>"
  exit 1
fi

discover_urls() {
  echo "Discovering URLs on $TARGET_URL..."
  curl -s "$TARGET_URL" | grep -Eo '<a [^>]+>' | grep -Eo 'href="[^\"]+"' | cut -d'"' -f2 | while read -r url; do
    if [[ "$url" != http* ]]; then
      url="${TARGET_URL%/}/$url"
    fi
    echo "$url"
  done
}

check_sql_injection() {
  echo -e "\nChecking SQL injection vulnerability on $1"
  INJECTION_TEST="' OR '1'='1"
  response=$(curl -s "$1?id=$INJECTION_TEST")
  if echo "$response" | grep -iqE "error|warning|mysql|syntax"; then
    echo "SQL Injection vulnerability found on $1"
  else
    echo "No SQL Injection vulnerability found on $1"
  fi
}

check_xss() {
  echo -e "\nChecking XSS vulnerability on $1"
  XSS_PAYLOAD="<script>alert('XSS')</script>"
  response=$(curl -s "$1?input=$XSS_PAYLOAD")
  if echo "$response" | grep -q "$XSS_PAYLOAD"; then
    echo "XSS vulnerability found on $1"
  else
    echo "No XSS vulnerability found on $1"
  fi
}

check_insecure_configuration() {
  echo -e "\nChecking for insecure configuration on $1"
  if [[ "$1" != https* ]]; then
    echo "Insecure configuration detected (using HTTP): $1"
  else
    echo "Secure configuration detected (using HTTPS): $1"
  fi
}

scan_website() {
  echo "#############################################"
  echo "Scanning website: $TARGET_URL"
  echo "#############################################"
  
  discovered_urls=$(discover_urls)
  echo -e "\nDiscovered URLs:"
  echo "$discovered_urls"

  echo -e "\nScanning for vulnerabilities:"
  echo "$discovered_urls" | while read -r url; do
    check_sql_injection "$url"
    check_xss "$url"
    check_insecure_configuration "$url"
  done
}

scan_website
