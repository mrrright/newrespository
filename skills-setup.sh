#!/bin/bash
# Skills from katalogus.json (skills add), installed globally for Claude Code
# Each source is pinned to the commit that was reviewed (ClamAV, pattern search, Bandit) on 2026-12-04.
# To update a source: review the new commit first, then change its @<commit>.
# The installer and its dependencies are pinned in tools/skills-cli/package-lock.json (versions + sha512).
# npm ci installs exactly that tree; --ignore-scripts skips package install scripts.
cli_dir="$(cd "$(dirname "$0")" && pwd)/tools/skills-cli"
if ! timeout 300 npm ci --prefix "$cli_dir" --ignore-scripts --no-audit --no-fund >/dev/null 2>&1; then
  echo "skill install failed: npm ci (tools/skills-cli)"
  exit 0
fi
skills_bin="$cli_dir/node_modules/.bin/skills"
# Telemetry off. Per the skills docs this also turns off the skills.sh security-audit requests;
# every source is pinned to a reviewed commit instead.
export DISABLE_TELEMETRY=1
i(){ timeout 600 "$skills_bin" add "$@" -a claude-code -g -y </dev/null >/dev/null 2>&1 || echo "skill install failed: $1"; }
i anthropics/skills@6e83444ffacecd38b93d1be8381967de84a427f6 -s algorithmic-art canvas-design doc-coauthoring docx frontend-design internal-comms mcp-builder pdf pptx skill-creator slack-gif-creator theme-factory web-artifacts-builder
i anthropics/skills@6e83444ffacecd38b93d1be8381967de84a427f6 -s webapp-testing xlsx
i leonxlnx/taste-skill@952435f63acece7d2fcb4b4d3c1786c1c43603e0 -s design-taste-frontend
i nutlope/hallmark@04977e15f3dfd6ee4b74c887dac3eb52665d6c92
i garrytan/gstack@2ea5d6d838a5084cc9188be6b123fbcd2cdea56f -s design-consultation design-review office-hours plan-ceo-review qa review ship
i addyosmani/agent-skills@57d90c8b288b6d87787e6451f24af6e095ef4488 -s code-review-and-quality debugging-and-error-recovery frontend-ui-engineering idea-refine security-and-hardening shipping-and-launch spec-driven-development
i emilkowalski/skills@f2a50de0df80919bea4a498af1c7d2b38bce5ebf -s animation-vocabulary emil-design-eng review-animations
i vercel-labs/agent-skills@5a37a6329fbad3666c3207392a6a7c0110e92efb -s deploy-to-vercel vercel-react-best-practices web-design-guidelines
i cloudflare/skills@47dfc2ce969bf62acf8bc231198ade4bb02712e0 -s agents-sdk web-perf
i lottiefiles/motion-design-skill@d77a9fc8cb371cab1ba5420df5bfd232cd14c9bb -s motion-design
i jezweb/claude-skills@1260fa7439b36b18dbf16648ccc7fb44783f6c23 -s landing-page proposal-writer seo-local-business shopify-products social-media-posts
i ItsssssJack/power-design@f0c4143a38787aa33975b0e1811ccdf27d3014a1 -s power-design
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s accessibility-auditor agent-team-builder before-you-build bookkeeping-close brand-consistency-checker brand-voice-analyzer cash-flow-forecaster churn-autopsy
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s claude-design-critic claude-landing-composer client-proposal-generator cold-email-sequence-generator color-palette-extractor commercial-lease-analyzer
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s competitor-content-analyzer compliance-checker contact-hunter content-repurposer contract-analyzer contract-redliner cowork-expense-audit cowork-inbox-triage
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s cowork-invoice-chaser cowork-rfp-response cowork-sop-writer cowork-tax-prep-organizer cowork-vendor-comparison css-animation-creator csv-excel-merger
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s customer-journey-mapper customer-review-aggregator dark-mode-converter deal-closer-playbook design-system-generator devils-advocate email-subject-line-optimizer
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s email-template-generator employee-handbook-builder executive-dashboard-generator expansion-revenue-finder expert-panel financial-goal-planner font-pairing-suggester
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s gmail-to-crm-pipeline highlight-reel-scripter hiring-scorecard hyperframes-ad-director hyperframes-explainer-builder hyperframes-local-promo
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s hyperframes-sales-demo-builder hyperframes-testimonial-builder icp-deep-scanner inbound-lead-qualifier inventory-reorder-planner investor-update-writer
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s job-post-writer job-profitability-analyzer knowledge-base-builder landing-page-copywriter landing-page-optimizer lead-scoring-model linkedin-post-optimizer
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s local-seo-optimizer lookalike-customer-finder market-sizing meeting-to-tasks mvp-case-builder objection-pattern-detector okr-generator onboarding-checklist
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s personalization-at-scale pitch-deck-reviewer podcast-content-suite presentation-design-enhancer pricing-strategy product-launch-war-room prospect-research-compiler
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s responsive-layout-builder review-response-writer roi-calculator saas-replacement-planner sales-call-prep-assistant screenshot-to-code seo-keyword-cluster-builder
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s seo-optimizer sms-text-optimizer social-repurposer social-selling-content-generator sow-generator spreadsheet-model-auditor technical-writer trade-quote-builder
i OneWave-AI/claude-skills@57e9c62bc97c0e941c79811f2a460bcb109bfa72 -s typography-scale-builder utm-link-generator webinar-to-content-multiplier weekly-business-report workflow-automator
i dickwu/apple-design-skill@ab027f02f51572fcf494cbc182dd26b888a1d2bd
i whawkinsiv/solo-founder-skills@01bd10f79a4b6a741be78e3184612a90ecbd54ef -s domain-name finances first-customers go-live humanize landing-page payments pricing retention validate
i supermemoryai/skills@529d3bd632bae70651f74a75eb34eb56b6228ac2 -s svg-animations
i heygen-com/hyperframes@3ff21ebacb873d7983627f8e9da430b669cf650c -s hyperframes hyperframes-cli hyperframes-registry
i browser-use/video-use@43cfc566833548093455c9d4a46bd69913b7e552 -s manim-video video-use
i remotion-dev/skills@10b5cd071dbddba63e0cf14f651a0dea529eae53 -s remotion-best-practices remotion-captions remotion-create remotion-render
i charlie947/social-media-skills@10ca79c0ec0be0f7654d19cd4f0c86b6fa6ed23b
i charlie947/social-media-skills@10ca79c0ec0be0f7654d19cd4f0c86b6fa6ed23b -s content-matrix graphic-designer hook-generator newsletter-voice niche-research post-formatter post-writer profile-optimizer reels-scripting voice-builder
i charlie947/social-media-skills@10ca79c0ec0be0f7654d19cd4f0c86b6fa6ed23b -s youtube-thumbnail
i coreyhaines31/marketingskills@68882ca594fc09dccb6385118df4b06ded66a26e -s ab-testing ad-creative ads ai-seo analytics cold-email competitors content-strategy copy-editing copywriting cro customer-research emails image
i coreyhaines31/marketingskills@68882ca594fc09dccb6385118df4b06ded66a26e -s influencer-marketing launch lead-magnets marketing-ideas marketing-plan marketing-psychology offers pricing programmatic-seo prospecting public-relations
i coreyhaines31/marketingskills@68882ca594fc09dccb6385118df4b06ded66a26e -s referrals sales-enablement seo-audit social video
i AgriciDaniel/claude-seo@b209a0976b2bf5b1363c537c2505a53c2680316f -s seo-content seo-image-gen seo-local seo-technical
i Vincentwei1021/anything2explainer@8a2bf43cf656ee26b6b5801325f568031524896c -s anything2explainer
i digitalsamba/claude-code-video-toolkit@8938de198bd1c733e7db840b473dbf1078ff33c2 -s elevenlabs ffmpeg playwright-recording
i nicepkg/ai-workflow@d167b41af7f013d3d3c35dca87a6cc72817721d2 -s ad-copy-generator blog-post-writer buyer-persona-generator fact-checker funnel-analysis infographic-creation newsletter-coach short-form-converter sponsor-pitch-generator
i nicepkg/ai-workflow@d167b41af7f013d3d3c35dca87a6cc72817721d2 -s srt-translator thumbnail-concept-generator video-hook-generator video-script-writer video-title-optimizer youtube-seo-optimizer
i wheresryan22/anatomy@1482e8469b0a9e0d8cc18ea2740a01423d29ae80
i daymade/claude-code-skills@ef05f958d3d89ff1ab66ca1039c7d70ee79881e2 -s competitors-analysis excel-automation meeting-minutes-taker meme-creator pdf-creator ppt-creator product-growth prompt-optimizer report-with-html
i josiahsiegel/claude-plugin-marketplace@5a1b1123b9e50aa9a66a61005ca6fe012cc7442d -s viral-video-hooks-retention
i vercel-labs/agent-browser@d4dff9dfdb2656785d3e3ede9ae89f28c06b8c7d -s agent-browser
i vercel-labs/skills@71e158fd4abf3aa2f1c9d51d06e83d74a1cfa862 -s find-skills
i obra/superpowers@22f0b463e7a5e579904dd6211a520321035526f7 -s brainstorming dispatching-parallel-agents executing-plans finishing-a-development-branch receiving-code-review requesting-code-review subagent-driven-development
i obra/superpowers@22f0b463e7a5e579904dd6211a520321035526f7 -s systematic-debugging verification-before-completion writing-plans
i juliusbrussee/caveman@41d4d9afb04a62a4ced3285326998b44895493b1 -s caveman caveman-compress
i yusufkaraaslan/Skill_Seekers@4aed91194d309e0323d5a5904f09a3ef0a3bf07e
i microsoft/playwright-cli@bca79d3697a752a0b7fbfaeb09bcff18b9dab0a2 -s playwright-cli
i sanjay3290/ai-skills@c84255839a1bfaa06d681aa528f9b50d70002afb -s notebooklm
i google/agents-cli@75e3caa3ef729da3bcde6bf3cb8f572f2bd47f4d -s google-agents-cli-adk-code
i mastra-ai/skills@5e29fa16633b884bdf52d2b7d8400c7a6e78caad -s mastra
i anthropics/knowledge-work-plugins@93a4bd1e3f6d2fcdb8a826e036fe4a2c2fa006c6 -s analyze brand-review build-dashboard business-pulse call-summary campaign-plan cash-flow-snapshot compliance-check draft-response financial-statements
i anthropics/knowledge-work-plugins@93a4bd1e3f6d2fcdb8a826e036fe4a2c2fa006c6 -s handle-objection inbox-manager invoice-chase job-post-builder lead-finder legal-risk-assessment outreach-composer process-doc proposal-builder reactivate
i anthropics/knowledge-work-plugins@93a4bd1e3f6d2fcdb8a826e036fe4a2c2fa006c6 -s research-synthesis review-contract review-reputation seo-ai-visibility social-content-engine speed-to-lead triage-nda
i zubair-trabzada/geo-seo-claude@989cae01e8ebbc42a9ec798eb9e7cb423f5ec89c -s geo-audit geo-citability geo-llmstxt geo-proposal geo-prospect geo-report geo-schema
i alirezarezvani/claude-skills@40b19f35dbeb989f87fae219f700cbc7af635a61 -s campaign-analytics cfo-advisor
i BrianRWagner/ai-marketing-skills@4925f84454348cb756d979d30239b0db967d239c -s ai-discoverability-audit brand-voice-extractor case-study-builder cold-outreach-sequence competitor-intel-brief content-idea-generator homepage-audit
i BrianRWagner/ai-marketing-skills@4925f84454348cb756d979d30239b0db967d239c -s linkedin-authority-builder positioning-basics social-card-gen
i mattpocock/skills@e4d08bbd9e963d9c2ffabefe892a6b2e7f3d1ed1 -s code-review diagnosing-bugs git-guardrails-claude-code grill-me handoff improve-codebase-architecture prototype research tdd to-spec
i multica-ai/andrej-karpathy-skills@2c606141936f1eeef17fa3043a72095b4765b9c2 -s karpathy-guidelines
i DietrichGebert/ponytail@ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10 -s ponytail
i cloudflare/security-audit-skill@c1c8a8c1471069fb0e188eeaff69b8e8db6564a8 -s security-audit
i gamedev-skills/awesome-gamedev-agent-skills@523eb36dee00ab9c4c1d7a5eff1406e49ea5bc10
i expo/skills@1223b9b2e3e2081f6728369472601990515d9c58 -s expo-native-ui
i supabase/agent-skills@c9be0e931b7930f7d02126d04774d904c381e7d7 -s supabase-postgres-best-practices
i getsentry/skills@a582c51ee29d0f35e6ac321340796f77d43da733 -s find-bugs
i marcj/handover@0d8a2649c9ecdeaf0b7c8520a432e1f028b5db1f -s handover
i nexscope-ai/eCommerce-Skills@55c38c0fcc487d68041199cbd6a6c70fdd3d1f8a
i nexscope-ai/eCommerce-Skills@55c38c0fcc487d68041199cbd6a6c70fdd3d1f8a -s competitive-pricing-strategy dropshipping-product-research etsy-digital-products etsy-print-on-demand etsy-seo product-differentiation-amazon
i nexscope-ai/eCommerce-Skills@55c38c0fcc487d68041199cbd6a6c70fdd3d1f8a -s product-differentiation-tiktok product-launch-strategy product-review-analysis profit-margin-calculator-amazon profit-margin-calculator-shopify
i nexscope-ai/eCommerce-Skills@55c38c0fcc487d68041199cbd6a6c70fdd3d1f8a -s shopify-cart-abandonment shopify-conversion-optimization shopify-email-flows shopify-facebook-instagram-shop shopify-landing-page-builder shopify-loyalty-program
i nexscope-ai/eCommerce-Skills@55c38c0fcc487d68041199cbd6a6c70fdd3d1f8a -s shopify-seo shopify-store-setup shopify-upsell-cross-sell tiktok-influencer-marketing tiktok-live-selling tiktok-shop-affiliate-program
i nexscope-ai/eCommerce-Skills@55c38c0fcc487d68041199cbd6a6c70fdd3d1f8a -s tiktok-shop-content-strategy tiktok-shop-listing-optimization tiktok-shop-product-research tiktok-shop-trending-products
i phuryn/pm-skills@9af7bfd0bc47fdad43c2eaa7a43cd13918e7aaef -s competitor-analysis gtm-strategy ideal-customer-profile market-sizing pre-mortem product-name user-personas value-prop-statements
i K-Dense-AI/scientific-agent-skills@4c84072e38c381581b8217a314211d24cc20a4d3
i kepano/obsidian-skills@9c9560a870fd490b0e1a847f2c8401a50e2d931d -s defuddle
i tradermonty/claude-trading-skills@ca0a3584733b132e78c75e1149c8889c84aca1ef
i b1rdmania/hinge-profile-optimizer@cd030d781662c93ce1ac917dae62ea243a1fb8bd -s hinge-profile-optimizer
i harshitsinghbhandari/domain-expansion@a0583ddb3e9de3c97fc963753a4a042648a94799 -s resume-critic
i nexscope-ai/Amazon-Skills@2bcb8cb019cfac6a1e420b11f86209df5ea47686
# Removed after the 2026-12-04 safety scan: curl|sh installers, browser-cookie access
"$skills_bin" remove paperclip pi-agent unity-csharp-scripting -g -y </dev/null >/dev/null 2>&1 || true
true
