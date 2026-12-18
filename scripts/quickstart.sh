#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="309"
SKILL_SLUG="seo-local-gbp-map-pack-ranking"
REPO_URL="https://github.com/vbc-official/seo-local-gbp-map-pack-ranking.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Business Locations & Service Areas" "Physical street addresses (or service-area boundaries), local phone numbers, hours, and storefront vs. SAB status."
  printf '  - %s: %s\n' "Core Services & Primary Category" "Main revenue services and current Google Business Profile primary and secondary categories."
  printf '  - %s: %s\n' "Existing Citations & Website Pages" "Current directory listings (Yelp, Apple Maps, Bing, industry directories) and local website URLs."
  printf '  - %s: %s\n' "Review Profile" "Current Google review count, average rating, review velocity, and response habits."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Completed Google Business Profile optimization sheet (categories, services, description, UTM URL, photo checklist)."
  printf '%s\n' "2. [ ] Local landing page blueprint with `LocalBusiness` JSON-LD schema and unique local-proof modules."
  printf '%s\n' "3. [ ] NAP citation audit log with duplicate suppression and correction targets."
  printf '%s\n' "4. [ ] Compliant review generation workflow and owner response playbook."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Audit and Optimize Google Business Profile"
  printf '   - %s\n' "Verify exact legal/brand business name (no keyword stuffing) and select the optimal primary + secondary categories."
  printf '   - %s\n' "Complete all services, products, attributes, business description, UTM-tagged website URL, and high-resolution authentic photos."
  printf '%s\n' "2. Build High-Converting Local Landing Pages"
  printf '   - %s\n' "Create a dedicated page per physical location (linked from the GBP) with embedded map, exact NAP, hours, and `LocalBusiness` JSON-LD."
  printf '   - %s\n' "Include unique local proof: neighborhood landmarks, local case studies, staff bios, and location-specific FAQs."
  printf '%s\n' "3. Standardize NAP Citations and Suppress Duplicates"
  printf '   - %s\n' "Audit top aggregators and industry directories to fix mismatched phone numbers, old addresses, or duplicate listings."
  printf '   - %s\n' "Ensure website footer/contact page NAP matches GBP character-for-character."
  printf '%s\n' "4. Systematize Review Velocity and Owner Responses"
  printf '   - %s\n' "Design a compliant post-service SMS/email review request flow using the direct GBP review link (no gating, no incentives)."
  printf '   - %s\n' "Draft response templates that naturally reference the service performed and city when replying to reviews."
  printf '%s\n' "5. Track Local Grid Rankings and GBP Actions"
  printf '   - %s\n' "Monitor geogrid rank distribution across target neighborhoods rather than single-point checks."
  printf '   - %s\n' "Track UTM-attributed GBP website clicks, calls, and direction requests monthly."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "GBP UTM Rule: Always tag the GBP website link (`?utm_source=google&utm_medium=organic&utm_campaign=gbp`) to separate Map Pack traffic in GA4."
  printf '  * %s\n' "Name Compliance: GBP name must match real-world signage and legal branding; never append '| Best Plumber Austin'."
  printf '  * %s\n' "Local Page Uniqueness: Include >= 40% location-specific proof on each city/branch page."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
