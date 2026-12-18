#!/usr/bin/env python3
"""Python runner and input validator for seo-local-gbp-map-pack-ranking."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "309",
  "slug": "seo-local-gbp-map-pack-ranking",
  "title": "Local SEO, Google Business Profile, and Map Pack Optimization",
  "description": "Optimizes Google Business Profile listings, local landing pages, NAP citation consistency, and review velocity workflows to win Google Map Pack and localized organic rankings.",
  "category": "SEO, Content & Copywriting",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Business Locations & Service Areas",
      "detail": "Physical street addresses (or service-area boundaries), local phone numbers, hours, and storefront vs. SAB status."
    },
    {
      "field": "Core Services & Primary Category",
      "detail": "Main revenue services and current Google Business Profile primary and secondary categories."
    },
    {
      "field": "Existing Citations & Website Pages",
      "detail": "Current directory listings (Yelp, Apple Maps, Bing, industry directories) and local website URLs."
    },
    {
      "field": "Review Profile",
      "detail": "Current Google review count, average rating, review velocity, and response habits."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Audit and Optimize Google Business Profile",
      "actions": [
        "Verify exact legal/brand business name (no keyword stuffing) and select the optimal primary + secondary categories.",
        "Complete all services, products, attributes, business description, UTM-tagged website URL, and high-resolution authentic photos."
      ]
    },
    {
      "stepTitle": "Build High-Converting Local Landing Pages",
      "actions": [
        "Create a dedicated page per physical location (linked from the GBP) with embedded map, exact NAP, hours, and `LocalBusiness` JSON-LD.",
        "Include unique local proof: neighborhood landmarks, local case studies, staff bios, and location-specific FAQs."
      ]
    },
    {
      "stepTitle": "Standardize NAP Citations and Suppress Duplicates",
      "actions": [
        "Audit top aggregators and industry directories to fix mismatched phone numbers, old addresses, or duplicate listings.",
        "Ensure website footer/contact page NAP matches GBP character-for-character."
      ]
    },
    {
      "stepTitle": "Systematize Review Velocity and Owner Responses",
      "actions": [
        "Design a compliant post-service SMS/email review request flow using the direct GBP review link (no gating, no incentives).",
        "Draft response templates that naturally reference the service performed and city when replying to reviews."
      ]
    },
    {
      "stepTitle": "Track Local Grid Rankings and GBP Actions",
      "actions": [
        "Monitor geogrid rank distribution across target neighborhoods rather than single-point checks.",
        "Track UTM-attributed GBP website clicks, calls, and direction requests monthly."
      ]
    }
  ],
  "rules": [
    "GBP UTM Rule: Always tag the GBP website link (`?utm_source=google&utm_medium=organic&utm_campaign=gbp`) to separate Map Pack traffic in GA4.",
    "Name Compliance: GBP name must match real-world signage and legal branding; never append '| Best Plumber Austin'.",
    "Local Page Uniqueness: Include >= 40% location-specific proof on each city/branch page."
  ],
  "pitfalls": [
    "Creating 50 thin 'Service in [Suburb]' pages with identical copy and no physical presence or local proof.",
    "Using a virtual office or PO Box to register a Google Business Profile, leading to instant suspension.",
    "Neglecting to reply to negative reviews or failing to upload fresh real photos quarterly."
  ],
  "checklist": [
    "Completed Google Business Profile optimization sheet (categories, services, description, UTM URL, photo checklist).",
    "Local landing page blueprint with `LocalBusiness` JSON-LD schema and unique local-proof modules.",
    "NAP citation audit log with duplicate suppression and correction targets.",
    "Compliant review generation workflow and owner response playbook."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
