# extracted from https://raw.githubusercontent.com/JetBrains/junie/refs/heads/main/install.sh

UPDATE_INFO_URL="https://raw.githubusercontent.com/jetbrains-junie/junie/main/update-info.jsonl"
PLATFORM="linux-amd64"

log_error() { echo "ERROR: $*" >&2; }

# Fetch latest version info from update-info JSONL
fetch_latest_version() {
  local jsonl
  jsonl=$(curl -fsSL "$UPDATE_INFO_URL")

  # Find the entry with the greatest numeric version for our platform.
  local entry
  entry=$(echo "$jsonl" | grep "\"platform\":\"$PLATFORM\"" |
    sed 's/.*"version":"\([^"]*\)".*/\1\	&/' |
    LC_ALL=C sort -t. -k1,1n -k2,2n | tail -1 | cut -f2-)

  if [[ -z "$entry" ]]; then
    log_error "No release found for platform: $PLATFORM"
    exit 1
  fi

  # Parse fields from JSON
  VERSION=$(echo "$entry" | grep -o '"version":"[^"]*"' | sed 's/"version":"\([^"]*\)"/\1/')
  DOWNLOAD_URL=$(echo "$entry" | grep -o '"downloadUrl":"[^"]*"' | sed 's/"downloadUrl":"\([^"]*\)"/\1/')
  SHA256=$(echo "$entry" | grep -o '"sha256":"[^"]*"' | sed 's/"sha256":"\([^"]*\)"/\1/')

  if [[ -z "$VERSION" || -z "$DOWNLOAD_URL" ]]; then
    log_error "Failed to parse version info"
    exit 1
  fi

  echo $VERSION
}

fetch_latest_version
