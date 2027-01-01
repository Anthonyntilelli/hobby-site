#!/usr/bin/env bash
################ Script metadata ###############################################
#: Title        : check-content.sh
#: Author       : Anthony Tilelli
#: Description  : Validates the front matter of Hugo content files
#: Requirements : BASH 4.0+
#: Env Variables:
#:              : `DEBUG` set this to 1,yes or true to enable debug mode
#:              : `LOG_FILE` set this to control Log output
#: Version      : 0.0.1
#: ExitCodes    : (reserved https://www.tldp.org/LDP/abs/html/exitcodes.html)
#:              : 0 "Success"
#:              : 1 General Failure (varied message)
#:              : 3 Bash-4.0+ is required to run this script
#:              : 4 Error on the pre_flight_checks function
#:              : 5 Error on the parse_arg function
################ Script metadata ###############################################

# Strict mode
# http://redsymbol.net/articles/unofficial-bash-strict-mode/
# https://disconnected.systems/blog/another-bash-strict-mode/
set -euo pipefail
IFS=$'\n\t'

# Bash version check
if (( BASH_VERSINFO[0] < 4 )); then
  printf 'Bash 4.0+ is required.\n' >&2
  exit 3
fi

# GLOBALS
declare debug_active="no"
declare log_destination="/dev/null"
WORKING_DIRECTORY="$(mktemp -d)"
SITE_DIR="./site/content"  # NO / at end

# ERROR Conditions
ERROR_Missing_META_DATA_BLOCK=false
ERROR_INVALID_DRAFT_METADATA=false
# TODO: Additional error conditions for title, author, tags, categories, comment and yaml validation


# Freezing Global
readonly WORKING_DIRECTORY
readonly SITE_DIR

# Traps
# shellcheck disable=SC2317
function error_trap() {
  local rc="$?"
  local command="${0}"
  echo "${command}: Error on line ${LINENO}: ${BASH_COMMAND}" >&2
  if [[ "${debug_active}" != "yes" ]]; then
    echo "${command}: Error on line ${LINENO}: ${BASH_COMMAND}" >> "${log_destination:-/dev/null}"
  fi
  exit "$rc"
}
trap error_trap ERR

# shellcheck disable=SC2317
function cleanup_trap() {
  #@ DESCRIPTION:  Cleans up temp directory used in trap
  #@ USAGE:  `trap cleanup_trap EXIT`
  # No cleanup on debug
  if [[ "${debug_active}" != "yes" ]]; then
    if [[ -n "${WORKING_DIRECTORY:-}" ]]; then
      rm -rf -- "${WORKING_DIRECTORY}"
    fi
  fi
}
trap cleanup_trap EXIT

# Function
function init() {
  #@ DESCRIPTION:  Sets debug and logs settings
  #@ USAGE:  init

  # Enable xtrace if the DEBUG environment variable is set
  if [[ ${DEBUG-UNSET} =~ ^(1|yes|true)$ ]]; then
    set -o xtrace       # Trace the execution of the script (debug)
    log_destination="/proc/self/fd/1"   # stdout
    debug_active="yes"
  else
    log_destination="$(realpath -- "${LOG_FILE:-/dev/null}")"
    if [ "$log_destination" != "/dev/null" ]; then
      if [ -d "$log_destination" ]; then
        die 5 "$log_destination is a directory."
      fi
      # Don't want to overwrite existing file.
      if [ -e "$log_destination" ]; then
        die 5  "$log_destination file already exists."
      fi
      local dir # SC2155
      dir="$(dirname -- "$log_destination")"

      # Creates directory if it does not exist
      if [ -n "$dir" ] && [ "$dir" != "." ]; then
        mkdir -p -- "$dir"
      fi

      # create the file if it doesn't exist
      : > "$log_destination" 2>/dev/null || { die 7 "Cannot create output: $log_destination"; }
    fi
  fi
  echo "Starting $0 on $(date)" >> "$log_destination"
}

function die() {
  #@ DESCRIPTION:  prints error-message and exits script
  #@ USAGE:  die ERRORCODE ERROR_MESSAGE or die

  local -r ERRORCODE="${1:-1}"
  local -r ERROR_MESSAGE="${2:-"No \"ERROR_MESSAGE\" provided"}"
  local -r TIMESTAMP="$(date)"
  printf "FATAL %d: %s: %s\\n" "$ERRORCODE" "$TIMESTAMP" "$ERROR_MESSAGE" >&2
  [[ "$debug_active" == "yes" ]] && printf "FATAL %d: %s: %s\\n" "$ERRORCODE" "$TIMESTAMP" "$ERROR_MESSAGE" >> "${log_destination:-/dev/null}"
  exit "$ERRORCODE"
}

function output() {
  #@ DESCRIPTION:  prints message
  #@ USAGE:  output <MESSAGE>

  local -r MESSAGE="${1:-"No \"MESSAGE\" provided"}"
  local -r TIMESTAMP="$(date)"
  printf "%s: (%s)\\n" "$MESSAGE" "$TIMESTAMP"
  [[ "$debug_active" == "yes" ]] && printf "%s: (%s)\\n" "$MESSAGE" "$TIMESTAMP" >> "${log_destination:-/dev/null}"
  return 0
}

function warn() {
  #@ DESCRIPTION:  prints message to stderr
  #@ USAGE:  warn <MESSAGE>

  local -r MESSAGE="${1:-"No \"MESSAGE\" provided"}"
  local -r TIMESTAMP="$(date)"
  printf "WARNING: %s (%s)\\n" "$MESSAGE" "$TIMESTAMP" >&2
  [[ "$debug_active" == "yes" ]] && printf "WARNING: %s (%s)\\n" "$MESSAGE" "$TIMESTAMP" >> "${log_destination:-/dev/null}"
  return 0

}

function meta_data_error() {
  #@ DESCRIPTION:  prints message to stderr without timestamp
  #@ USAGE:  meta_data_error <MESSAGE>

  local -r MESSAGE="${1:-"No \"MESSAGE\" provided"}"

  printf "Content Metadata Error: %s\\n" "$MESSAGE" >&2
  [[ "$debug_active" == "yes" ]] && printf "Content Metadata Error: %s\\n" "$MESSAGE" >> "${log_destination:-/dev/null}"
  return 0

}

function meta_data_warning() {
  #@ DESCRIPTION:  prints message to stderr without timestamp
  #@ USAGE:  meta_data_error <MESSAGE>

  local -r MESSAGE="${1:-"No \"MESSAGE\" provided"}"

  printf "Content Metadata Warning: %s\\n" "$MESSAGE" >&2
  [[ "$debug_active" == "yes" ]] && printf "Content Metadata Warning: %s\\n" "$MESSAGE" >> "${log_destination:-/dev/null}"
  return 0

}

# shellcheck disable=SC2317
function trim() {
  #@ SOURCE: https://stackoverflow.com/questions/369758/how-to-trim-whitespace-from-a-bash-variable
  #@ DESCRIPTION:  Removes leading and trailing spaces
  #@ USAGE:  trim <string>

  local trimmed="$1"

  # Strip leading spaces.
  while [[ $trimmed == ' '* ]]; do
      trimmed="${trimmed## }"
  done
  # Strip trailing spaces.
  while [[ $trimmed == *' ' ]]; do
      trimmed="${trimmed%% }"
  done

  echo "$trimmed"
}

# FIXME:  Update usage for script
function usage() {
  #@ DESCRIPTION:  Prints usage information
  #@ USAGE:  usage

  cat << EOF
Add script description here
Usage:
     -h          Displays this help
     -a          Example of arg with no variable
     -b <text>   Example of arg with variable
     -f <file>   Example of arg for file (required)
EOF
return 0
}

function pre_flight_checks() {
  #@ DESCRIPTION: Check if needed CLI commands are in place.
  #@ USAGE: pre_flight_checks

  local required_commands=(realpath hugo find mapfile awk grep)

  for cmd in "${required_commands[@]}"; do
    if ! command -v "$cmd" &>/dev/null; then
      die 4 "$cmd is missing. Install it, then run this tool again."
    fi
  done

  return 0
}


function verify_draft() (
  #@ DESCRIPTION:  Verify draft is set to true or false
  #@ USAGE:  verify_draft <content_metadata> <file_name>

  local -r content="$1"
  local -r file_name="$2"

  draft_value=$(
    awk -F '=' '
        /^[[:space:]]*draft[[:space:]]*=/ {
            gsub(/[[:space:]]/, "", $2)
            print $2
            exit
        }
    ' <<< "$content"

  if [[ -z "$draft_value" ]]; then
    meta_data_error "draft key is missing in file: $file_name"
    ERROR_INVALID_DRAFT_METADATA=true
    return 0
  fi

  if ${draft_value} != "true" && ${draft_value} != "false"; then
    meta_data_error "draft key is not set to true or false in file: $file_name"
    ERROR_INVALID_DRAFT_METADATA=true
    return 0
  fi

  # TODO: WORK HERE CHECK for true draft and warn, for draft is true.

  return 0
)

printf '%s\n' "$draft_value"

  # line=$(printf '%s\n' "$content" | grep -m 1 '${KEY_DRAFT}')

  # echo $line
)

function main() {
  #@ DESCRIPTION:  Main function for script
  #@ USAGE:  main

  output "Starting $0"


# use "first_post.md"  as example
# write a bash script that does the following.
# Reads markdown files in site/content folder and all sub folder.
# Pull all content between two "+++"  and save it in an array called content_metadata
# Ensure that the array content_metadata size and number of file that are ended with .md are equal.

# Step A) Run thought the array,  and do the following
# 1) Echo if draft equal true
# 2) Echo if title is missing or set to "" or ''
# 3) echo if author is missing or set to '' or ""
# 4) Echo if tag is missing or equal to []
# 5) Echo is category is missing or equal to [] or if category is more then one entry
# 6) Echo if comment is missing or set to something other then true or false
# 7) Validate the content_metadata entry is valid yaml

# Step B: Finally run
# - Run `hugo list future` and `hugo list expired` and let me know if anything is listed.

# Step A may work best with a fontmatter and a yamllint
  local content_files
  local content_metadata

  mapfile -d '' -t content_files < <(
      find "$SITE_DIR" -type f -name '*.md' -print0
  )

  for file in "${content_files[@]}"; do
      if grep -Fq -- '+++' "$file"; then
          content_metadata=$(awk '/^\+\+\+$/ { delimiter++; next } delimiter == 1 { print }' "$file")
          verify_draft "$content_metadata" "$file"
          # TODO:  Add additional checks for title, author, tags, categories, comment and yaml validation
      else
          meta_data_error "Meta data block missing from: ${file}\n"
          ERROR_Missing_META_DATA_BLOCK=true
      fi
  done
  return 0
}


init
pre_flight_checks
main
exit 0
