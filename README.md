# Local SEO, Google Business Profile, and Map Pack Optimization (Tối ưu Local SEO, Google Business Profile và thứ hạng Map Pack)

> **Category / Danh mục:** SEO, Content & Copywriting | **Repository:** `vbc-official/seo-local-gbp-map-pack-ranking` | **License:** MIT

- **EN:** Optimizes Google Business Profile listings, local landing pages, NAP citation consistency, and review velocity workflows to win Google Map Pack and localized organic rankings.
- **VI:** **Tối ưu Local SEO, Google Business Profile và thứ hạng Map Pack** - Tối ưu hồ sơ Google Business Profile, trang đích địa phương, tính nhất quán NAP và quy trình thu thập đánh giá để dẫn đầu Google Map Pack và tìm kiếm theo khu vực.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Local SEO, Google Business Profile, and Map Pack Optimization** (**Tối ưu Local SEO, Google Business Profile và thứ hạng Map Pack**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Launching or auditing local visibility for brick-and-mortar stores, clinics, restaurants, or service-area businesses.
- Diagnosing why a verified business fails to appear in the top-3 Google Map Pack for core city + service queries.
- Scaling multi-location landing pages without triggering duplicate doorway-page penalties.
- Building a compliant, repeatable customer review acquisition and response system.

**Sample Prompts (EN / VI):**
- *"Use `seo-local-gbp-map-pack-ranking` to execute Local SEO, Google Business Profile, and Map Pack Optimization for my current project."*
- *"Áp dụng skill `seo-local-gbp-map-pack-ranking` (Tối ưu Local SEO, Google Business Profile và thứ hạng Map Pack) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Local SEO, Google Business Profile, and Map Pack Optimization."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Primary GBP category selection is the single strongest local ranking lever; choose the most specific accurate category.
- Maintain exact NAP (Name, Address, Phone) consistency across the website, GBP, Apple Business Connect, and core directories.
- Never stuff keywords into the GBP business name; violation risks suspension.
- Multi-location website pages need genuinely local proof (team photos, local projects, neighborhood directions, local reviews), not city-name swaps.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Business Locations & Service Areas** | Physical street addresses (or service-area boundaries), local phone numbers, hours, and storefront vs. SAB status. |
| **Core Services & Primary Category** | Main revenue services and current Google Business Profile primary and secondary categories. |
| **Existing Citations & Website Pages** | Current directory listings (Yelp, Apple Maps, Bing, industry directories) and local website URLs. |
| **Review Profile** | Current Google review count, average rating, review velocity, and response habits. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Business Locations & Service Areas": "<Physical street addresses (or service-area bound>",
  "Core Services & Primary Category": "<Main revenue services and current Google Busines>",
  "Existing Citations & Website Pages": "<Current directory listings (Yelp, Apple Maps, Bi>",
  "Review Profile": "<Current Google review count, average rating, rev>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Audit and Optimize Google Business Profile
  - Verify exact legal/brand business name (no keyword stuffing) and select the optimal primary + secondary categories.
  - Complete all services, products, attributes, business description, UTM-tagged website URL, and high-resolution authentic photos.

### Step 2: Build High-Converting Local Landing Pages
  - Create a dedicated page per physical location (linked from the GBP) with embedded map, exact NAP, hours, and `LocalBusiness` JSON-LD.
  - Include unique local proof: neighborhood landmarks, local case studies, staff bios, and location-specific FAQs.

### Step 3: Standardize NAP Citations and Suppress Duplicates
  - Audit top aggregators and industry directories to fix mismatched phone numbers, old addresses, or duplicate listings.
  - Ensure website footer/contact page NAP matches GBP character-for-character.

### Step 4: Systematize Review Velocity and Owner Responses
  - Design a compliant post-service SMS/email review request flow using the direct GBP review link (no gating, no incentives).
  - Draft response templates that naturally reference the service performed and city when replying to reviews.

### Step 5: Track Local Grid Rankings and GBP Actions
  - Monitor geogrid rank distribution across target neighborhoods rather than single-point checks.
  - Track UTM-attributed GBP website clicks, calls, and direction requests monthly.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- GBP UTM Rule: Always tag the GBP website link (`?utm_source=google&utm_medium=organic&utm_campaign=gbp`) to separate Map Pack traffic in GA4.
- Name Compliance: GBP name must match real-world signage and legal branding; never append '| Best Plumber Austin'.
- Local Page Uniqueness: Include >= 40% location-specific proof on each city/branch page.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Creating 50 thin 'Service in [Suburb]' pages with identical copy and no physical presence or local proof.
- [!] Using a virtual office or PO Box to register a Google Business Profile, leading to instant suspension.
- [!] Neglecting to reply to negative reviews or failing to upload fresh real photos quarterly.

### Verification Checklist
- [ ] Completed Google Business Profile optimization sheet (categories, services, description, UTM URL, photo checklist).
- [ ] Local landing page blueprint with `LocalBusiness` JSON-LD schema and unique local-proof modules.
- [ ] NAP citation audit log with duplicate suppression and correction targets.
- [ ] Compliant review generation workflow and owner response playbook.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/seo-local-gbp-map-pack-ranking.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\seo-local-gbp-map-pack-ranking` (Windows) or `~/.gemini/config/plugins/seo-local-gbp-map-pack-ranking` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/seo-local-gbp-map-pack-ranking/` into `.agents/skills/seo-local-gbp-map-pack-ranking` or `.claude/skills/seo-local-gbp-map-pack-ranking`.

### Repository Layout / Cấu trúc tệp
```text
seo-local-gbp-map-pack-ranking/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/seo-local-gbp-map-pack-ranking/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
