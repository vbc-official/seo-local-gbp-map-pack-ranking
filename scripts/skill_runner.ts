import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
