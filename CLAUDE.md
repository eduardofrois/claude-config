# graphify
- **graphify** (`~/.claude/skills/graphify/SKILL.md`) - any input to knowledge graph. Trigger: `/graphify`
When the user types `/graphify`, use the installed graphify skill or instructions before doing anything else.

# Design skills
Pick one lead design skill per task; don't stack competing house styles.
- Landing pages, marketing sites, portfolios, public web pages: `design-taste-frontend`.
- Product UI, app screens (including native iOS/Android and Expo), UX critique, audits, polish, design systems: `impeccable`.
- Motion: `animate-expo` for React Native/Expo, `animate` for web; `animation-performance` for jank; `emil-design-eng` and `apple-design` as supporting references, not as the lead.
- When a skill or flow (e.g. savvy-flow) asks for `frontend-design`, use `impeccable` instead.

# Prosa: back end é somente leitura
`/Users/eduardofrois/lab/prosa/prosa-api` (Laravel) é de outro desenvolvedor. NUNCA edite, crie ou apague arquivos ali, e NUNCA rode git commit/push/tag/branch/reset/checkout nesse repositório. Só leitura, para entender o contrato. Nossa responsabilidade é apenas o front end (`prosa-app`). Divergência no contrato: avise o usuário, não corrija no back end.
