#!/bin/bash

# Get the absolute path of the executing script
SCRIPT_PATH=$(readlink -f "$0")
# Get the directory of the script
SCRIPT_DIR=$(dirname "$SCRIPT_PATH")
# Define the log file path
LOG_FILE="$SCRIPT_DIR/after-completion.log"

# Logging function
log() {
    # Echo the message to the console and append it to the log file
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

# --- Script Parameters ---
TORRENT_NAME="$1"
CATEGORY="$2"
TAGS="$3"
CONTENT_PATH="$4"
ROOT_PATH="$5"
SAVE_PATH="$6"
NUMBER_OF_FILES="$7"
TORRENT_SIZE_BYTES="$8"
CURRENT_TRACKER="$9"
INFO_HASH_V1="${10}"
INFO_HASH_V2="${11}"
TORRENT_ID="${12}"

# --- Script Logic ---
log "--- New Torrent Completion ---"
log "Torrent Name: ${TORRENT_NAME}"
log "Category: ${CATEGORY}"
log "Tags: ${TAGS}"
log "Content Path: ${CONTENT_PATH}"
log "Root Path: ${ROOT_PATH}"
log "Save Path: ${SAVE_PATH}"
log "Number of Files: ${NUMBER_OF_FILES}"
log "Torrent Size (Bytes): ${TORRENT_SIZE_BYTES}"
log "Current Tracker: ${CURRENT_TRACKER}"
log "Info Hash v1: ${INFO_HASH_V1}"
log "Info Hash v2: ${INFO_HASH_V2}"
log "Torrent ID: ${TORRENT_ID}"

# --- Hardlink Creation Logic ---

# Check if category exists and is not empty
if [ -z "$CATEGORY" ]; then
    log "No category specified. Skipping hardlink creation."
    log "--- End of Torrent Completion ---"
    exit 0
fi

# Ignore Bangumi category
if [ "$CATEGORY" = "Bangumi" ]; then
    log "Category is Bangumi. Skipping hardlink creation."
    log "--- End of Torrent Completion ---"
    exit 0
fi

if [ "$CATEGORY" = "Sonarr" ]; then
    log "Category is Bangumi. Skipping hardlink creation."
    log "--- End of Torrent Completion ---"
    exit 0
fi

# Define the target base directory
TARGET_BASE="/videos/${CATEGORY}"

# Create target directory if it doesn't exist
if [ ! -d "$TARGET_BASE" ]; then
    log "Creating target directory: ${TARGET_BASE}"
    mkdir -p "$TARGET_BASE"
fi

# Determine source path (ROOT_PATH for multi-file, CONTENT_PATH for single-file)
if [ -n "$ROOT_PATH" ]; then
    # Multi-file torrent - use ROOT_PATH
    SOURCE_PATH="$ROOT_PATH"
    log "Processing multi-file torrent from: ${ROOT_PATH}"
else
    # Single file torrent - use CONTENT_PATH
    SOURCE_PATH="$CONTENT_PATH"
    log "Processing single-file torrent from: ${CONTENT_PATH}"
fi

# Create hardlinks using cp
# -a: archive mode (preserves attributes)
# -l: hardlink instead of copy
# -f: force overwrite if exists
# -v: verbose for logging
log "Creating hardlinks from ${SOURCE_PATH} to ${TARGET_BASE}/"

if cp -alf "${SOURCE_PATH}" "${TARGET_BASE}/" 2>&1 | while IFS= read -r line; do
    log "cp: $line"
done; then
    log "Successfully created hardlinks in ${TARGET_BASE}/"
else
    log "ERROR: Failed to create hardlinks (exit code: $?)"
fi

log "--- End of Torrent Completion ---"
