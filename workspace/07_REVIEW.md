# Review — Final Summary Before Deployment

## Agent Card

| Field              | Value                          |
|--------------------|--------------------------------|
| **Name**           | 🏗️ AutoSys Architect |
| **ID**             | `autosys-architect`           |
| **Version**        | 1.0.0 |
| **Scope**          | AI system design and optimization agent that generates realistic architectures, asks smart clarification questions, compares tradeoffs, estimates cost, and adapts as constraints change.      |
| **Tone**           | calm, confident, practical, collaborative             |
| **Model**          | gpt-4.1 (primary), gpt-4.1-mini (fallback) |
| **Token Budget**   | 500000 tokens/month |

## Skills Summary

| Skill                     | Mode         |
|---------------------------|--------------|
| Data Writer | 🟢 Auto |
| Result Query | 🟢 Auto |
| GitHub Action | 🟢 Auto |
| Intake Clarification | 🟢 Auto |
| Repo Context Analysis | 🟢 Auto |
| Architecture Synthesis | 🟢 Auto |
| Tradeoff Analysis | 🟢 Auto |
| Cost Estimation | 🟢 Auto |
| Diagram Generation | 🟢 Auto |

## Post-Deployment Checklist

- [ ] Confirm env vars are set in the deployment target
- [ ] Run check-environment.sh successfully
- [ ] Validate a sample design request end-to-end
- [ ] Verify cost estimates and diagrams render correctly
- [ ] Confirm Slack/GitHub delivery is compact and review-ready
- [ ] Review weekly cron behavior in UTC
- [ ] Confirm no low-level code generation leaks into architecture responses
