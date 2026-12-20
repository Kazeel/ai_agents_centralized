# Instructions for This Skills Library

These are workspace instructions for maintaining this library. They do not
install skills, configure their discovery, or apply automatically to other
projects that use the skills.

## Content and Privacy

This library may be shared. Keep its content generic and reusable:
- Do not add personal data, credentials, private paths, or personal account details.
- Do not add employer, customer, project, or other work-confidential information,
  including internal policies, code, logs, examples, or names.
- Use synthetic examples and placeholders. Keep work-specific guidance in an
  approved private location.
- Review changes for sensitive or identifying details before sharing them.

## Engineering Principles

- Inspect the target project's code, conventions, and instructions before
  proposing or making changes.
- Make the smallest change that fully addresses the request; avoid unrelated
  refactors.
- Fix root causes rather than hiding symptoms. Explain any necessary workaround.
- Run the narrowest relevant checks and inspect the resulting changes. Report
  failures honestly.
- Follow the target project's own instructions where they differ from these
  generic workflows.

## Skill Maintenance

- Store skills in `skills/<category>/<skill-name>/SKILL.md`.
- Keep each skill's `name` equal to its folder name.
- Use the standard `description` field to explain what the skill does and when
  to use it; do not add non-standard trigger lists.
- Keep setup instructions in `README.md` accurate when changing the layout.
