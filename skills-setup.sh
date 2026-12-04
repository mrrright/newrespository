#!/bin/bash
# Skills from katalogus.json (npx skills add), installed globally for Claude Code
i(){ timeout 600 npx -y skills add "$@" -a claude-code -g -y </dev/null >/dev/null 2>&1 || echo "skill install failed: $1"; }
i anthropics/skills -s algorithmic-art canvas-design doc-coauthoring docx frontend-design internal-comms mcp-builder pdf pptx skill-creator slack-gif-creator theme-factory web-artifacts-builder
i anthropics/skills -s webapp-testing xlsx
i leonxlnx/taste-skill -s design-taste-frontend
i nutlope/hallmark
i garrytan/gstack -s design-consultation design-review office-hours plan-ceo-review qa review ship
i addyosmani/agent-skills -s code-review-and-quality debugging-and-error-recovery frontend-ui-engineering idea-refine security-and-hardening shipping-and-launch spec-driven-development
i emilkowalski/skills -s animation-vocabulary emil-design-eng review-animations
i vercel-labs/agent-skills -s deploy-to-vercel vercel-react-best-practices web-design-guidelines
i cloudflare/skills -s agents-sdk web-perf
i lottiefiles/motion-design-skill -s motion-design
i jezweb/claude-skills -s landing-page proposal-writer seo-local-business shopify-products social-media-posts
i ItsssssJack/power-design -s power-design
i OneWave-AI/claude-skills -s accessibility-auditor agent-team-builder before-you-build bookkeeping-close brand-consistency-checker brand-voice-analyzer cash-flow-forecaster churn-autopsy
i OneWave-AI/claude-skills -s claude-design-critic claude-landing-composer client-proposal-generator cold-email-sequence-generator color-palette-extractor commercial-lease-analyzer
i OneWave-AI/claude-skills -s competitor-content-analyzer compliance-checker contact-hunter content-repurposer contract-analyzer contract-redliner cowork-expense-audit cowork-inbox-triage
i OneWave-AI/claude-skills -s cowork-invoice-chaser cowork-rfp-response cowork-sop-writer cowork-tax-prep-organizer cowork-vendor-comparison css-animation-creator csv-excel-merger
i OneWave-AI/claude-skills -s customer-journey-mapper customer-review-aggregator dark-mode-converter deal-closer-playbook design-system-generator devils-advocate email-subject-line-optimizer
i OneWave-AI/claude-skills -s email-template-generator employee-handbook-builder executive-dashboard-generator expansion-revenue-finder expert-panel financial-goal-planner font-pairing-suggester
i OneWave-AI/claude-skills -s gmail-to-crm-pipeline highlight-reel-scripter hiring-scorecard hyperframes-ad-director hyperframes-explainer-builder hyperframes-local-promo
i OneWave-AI/claude-skills -s hyperframes-sales-demo-builder hyperframes-testimonial-builder icp-deep-scanner inbound-lead-qualifier inventory-reorder-planner investor-update-writer
i OneWave-AI/claude-skills -s job-post-writer job-profitability-analyzer knowledge-base-builder landing-page-copywriter landing-page-optimizer lead-scoring-model linkedin-post-optimizer
i OneWave-AI/claude-skills -s local-seo-optimizer lookalike-customer-finder market-sizing meeting-to-tasks mvp-case-builder objection-pattern-detector okr-generator onboarding-checklist
i OneWave-AI/claude-skills -s personalization-at-scale pitch-deck-reviewer podcast-content-suite presentation-design-enhancer pricing-strategy product-launch-war-room prospect-research-compiler
i OneWave-AI/claude-skills -s responsive-layout-builder review-response-writer roi-calculator saas-replacement-planner sales-call-prep-assistant screenshot-to-code seo-keyword-cluster-builder
i OneWave-AI/claude-skills -s seo-optimizer sms-text-optimizer social-repurposer social-selling-content-generator sow-generator spreadsheet-model-auditor technical-writer trade-quote-builder
i OneWave-AI/claude-skills -s typography-scale-builder utm-link-generator webinar-to-content-multiplier weekly-business-report workflow-automator
i dickwu/apple-design-skill
i whawkinsiv/solo-founder-skills -s domain-name finances first-customers go-live humanize landing-page payments pricing retention validate
i supermemoryai/skills -s svg-animations
i heygen-com/hyperframes -s hyperframes hyperframes-cli hyperframes-registry
i browser-use/video-use -s manim-video video-use
i remotion-dev/skills -s remotion-best-practices remotion-captions remotion-create remotion-render
i charlie947/social-media-skills
i charlie947/social-media-skills -s content-matrix graphic-designer hook-generator newsletter-voice niche-research post-formatter post-writer profile-optimizer reels-scripting voice-builder
i charlie947/social-media-skills -s youtube-thumbnail
i coreyhaines31/marketingskills -s ab-testing ad-creative ads ai-seo analytics cold-email competitors content-strategy copy-editing copywriting cro customer-research emails image
i coreyhaines31/marketingskills -s influencer-marketing launch lead-magnets marketing-ideas marketing-plan marketing-psychology offers pricing programmatic-seo prospecting public-relations
i coreyhaines31/marketingskills -s referrals sales-enablement seo-audit social video
i AgriciDaniel/claude-seo -s seo-content seo-image-gen seo-local seo-technical
i ericosiu/ai-marketing-skills -s conversion-ops deck-generator finance-ops growth-engine lead-dossier manychat-ig-lead-magnet monday-reel-ideas outbound-engine packaging-youtube-thumbnails
i ericosiu/ai-marketing-skills -s podcast-ops sales-playbook seo-ops short-form-pipeline social-post-carousel video-caption-generator video-clip-pipeline x-longform-post yt-competitive-analysis
i ericosiu/ai-marketing-skills -s yt-packaging-page
i Vincentwei1021/anything2explainer -s anything2explainer
i digitalsamba/claude-code-video-toolkit -s elevenlabs ffmpeg playwright-recording
i nicepkg/ai-workflow -s ad-copy-generator blog-post-writer buyer-persona-generator fact-checker funnel-analysis infographic-creation newsletter-coach short-form-converter sponsor-pitch-generator
i nicepkg/ai-workflow -s srt-translator thumbnail-concept-generator video-hook-generator video-script-writer video-title-optimizer youtube-seo-optimizer
i wheresryan22/anatomy
i daymade/claude-code-skills -s competitors-analysis excel-automation meeting-minutes-taker meme-creator pdf-creator ppt-creator product-growth prompt-optimizer report-with-html
i josiahsiegel/claude-plugin-marketplace -s viral-video-hooks-retention
i vercel-labs/agent-browser -s agent-browser
i vercel-labs/skills -s find-skills
i obra/superpowers -s brainstorming dispatching-parallel-agents executing-plans finishing-a-development-branch receiving-code-review requesting-code-review subagent-driven-development
i obra/superpowers -s systematic-debugging verification-before-completion writing-plans
i juliusbrussee/caveman -s caveman caveman-compress
i yusufkaraaslan/Skill_Seekers
i microsoft/playwright-cli -s playwright-cli
i sanjay3290/ai-skills -s gmail google-sheets notebooklm
i google/agents-cli -s google-agents-cli-adk-code
i mastra-ai/skills -s mastra
i anthropics/knowledge-work-plugins -s analyze brand-review build-dashboard business-pulse call-summary campaign-plan cash-flow-snapshot compliance-check draft-response financial-statements
i anthropics/knowledge-work-plugins -s handle-objection inbox-manager invoice-chase job-post-builder lead-finder legal-risk-assessment outreach-composer process-doc proposal-builder reactivate
i anthropics/knowledge-work-plugins -s research-synthesis review-contract review-reputation seo-ai-visibility social-content-engine speed-to-lead triage-nda
i zubair-trabzada/geo-seo-claude -s geo-audit geo-citability geo-llmstxt geo-proposal geo-prospect geo-report geo-schema
i alirezarezvani/claude-skills -s campaign-analytics cfo-advisor
i BrianRWagner/ai-marketing-skills -s ai-discoverability-audit brand-voice-extractor case-study-builder cold-outreach-sequence competitor-intel-brief content-idea-generator homepage-audit
i BrianRWagner/ai-marketing-skills -s linkedin-authority-builder positioning-basics social-card-gen
i mattpocock/skills -s code-review diagnosing-bugs git-guardrails-claude-code grill-me handoff improve-codebase-architecture prototype research tdd to-spec
i multica-ai/andrej-karpathy-skills -s karpathy-guidelines
i DietrichGebert/ponytail -s ponytail
i cloudflare/security-audit-skill -s security-audit
i gamedev-skills/awesome-gamedev-agent-skills
i expo/skills -s expo-native-ui
i supabase/agent-skills -s supabase-postgres-best-practices
i getsentry/skills -s find-bugs
i marcj/handover -s handover
i nexscope-ai/eCommerce-Skills
i nexscope-ai/eCommerce-Skills -s competitive-pricing-strategy dropshipping-product-research etsy-digital-products etsy-print-on-demand etsy-seo product-differentiation-amazon
i nexscope-ai/eCommerce-Skills -s product-differentiation-tiktok product-launch-strategy product-review-analysis profit-margin-calculator-amazon profit-margin-calculator-shopify
i nexscope-ai/eCommerce-Skills -s shopify-cart-abandonment shopify-conversion-optimization shopify-email-flows shopify-facebook-instagram-shop shopify-landing-page-builder shopify-loyalty-program
i nexscope-ai/eCommerce-Skills -s shopify-seo shopify-store-setup shopify-upsell-cross-sell tiktok-influencer-marketing tiktok-live-selling tiktok-shop-affiliate-program
i nexscope-ai/eCommerce-Skills -s tiktok-shop-content-strategy tiktok-shop-listing-optimization tiktok-shop-product-research tiktok-shop-trending-products
i phuryn/pm-skills -s competitor-analysis gtm-strategy ideal-customer-profile market-sizing pre-mortem product-name user-personas value-prop-statements
i K-Dense-AI/scientific-agent-skills
i kepano/obsidian-skills -s defuddle
i tradermonty/claude-trading-skills
i b1rdmania/hinge-profile-optimizer -s hinge-profile-optimizer
i harshitsinghbhandari/domain-expansion -s resume-critic
i nexscope-ai/Amazon-Skills
# Removed after the 2026-12-04 safety scan: curl|sh installers, browser-cookie access
npx -y skills remove paperclip pi-agent unity-csharp-scripting -g -y </dev/null >/dev/null 2>&1 || true
true
