# Evidence comment template

Post on the implementation issue before requesting merge:

```markdown
## Evidence
- Commands: <gates run> (pass counts)
- Proving test: <test name>
- Notes: <decisions / follow-ups>
```

Playbook **Test** stage: the comment is the feedback-loop artifact — if a gate fails or the plan was wrong, go back to Research/Plan instead of stacking fixes on the PR.
