# Project Overview
 
This project builds a read-only Ansible change-risk-review workflow for the EpicBook Ansible project from the previous assignment.
 
The Bash script runs ansible-playbook with --check --diff and classifies possible changes before they are applied.
 
Claude Code analyzes the generated report and explains the risk. Claude Code must not apply the playbook or make changes automatically.
 
# Change Review Workflow
 
Always follow this order:
 
1. Gather evidence with an Ansible dry run using --check --diff
2. Analyze which changes are risky and why
3. Let the human review the report
4. The human decides whether to run the real playbook
5. Verify the system again after the change
 
# Safety Rules
 
- Never run ansible-playbook without --check.
- Never apply, converge, or fix the playbook automatically.
- Never edit playbook, role, inventory, Terraform, or secret files.
- Never run ad-hoc commands that change state on the managed VM.
- Use the generated risk report as the main source of evidence.
- Recommend whether the change needs review, but do not apply it.
- Do not call a change safe unless the report supports it.
 
# Output Rules
 
When analyzing a report, show:
 
1. Overall status
2. Every changed task from the report
3. Which changed tasks are flagged risky
4. The risk category
5. The likely impact if applied
6. One clear recommendation
