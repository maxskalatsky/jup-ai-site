# Jupiter AI (jup-ai.com)

Static site on GitHub Pages from this repo, main branch, root.
Pushing to main deploys live, so branch plus pull request only.
Max approves draft and gives separate publish approval, because merge is publish here.
Sarah holds context and QA, Claude builds, Max is direction, taste, and merge point.

## Hard rules, with why
- Jupiter, Florida only until proof, because geography is the test boundary.
- Inbound only, no pinging random owners, because Max ruled outreach out Dec 17, 2026.
- Plain human speak, no AI hype, no em dashes, because owner trust is the product surface.
- No invented clients, reviews, rankings, prices, or results, because proof must be earned.
- No public phone, no street address, no calendar booking link. Form asks prospect phone, hello@jup-ai.com is public email, because form-first is the contact model.
- Form source fields are load-bearing: homepage form source=homepage, follow-up page source=follow-up-and-missed-inquiries. Attribution breaks if renamed.
- Apps Script form endpoint stays as is unless Max redeploys it, because a new deployment makes a new URL the form does not point to.
- Exact chosen Beacon artwork stays exact, because Max picked that mark and simplified redraws failed his eye.

## Before any PR
- Run scripts/check.sh and show output. Do not edit a check to make it pass.
- Screenshot changed pages at phone and desktop width, inspect overlap and cropping.
- Walk simple user path: page load, internal link, form fields present, submit path labeled untested unless test email in hello@ shows Source.
- Report files changed, QA results, untested items. A feature existing in file is not done.

## Working loop: GitHub is the bus
- Sarah is chief of staff: sequencing, spec, acceptance criteria, gates, independent QA. Max is direction, taste, and merge approval.
- GitHub issue is the brief. Build from the issue, not chat memory. Standing rules live in this repo because fresh sessions start blank.
- Claude decomposes inside the task: subagents, parallel chunks, and file ownership are Claude's call within the issue boundaries.
- Branch plus pull request only. No merge, no push to main, no publish. Max approves merge in GitHub.
- Report blockers in the issue or PR thread. Do not wait for Max to notice.
- Sarah QAs independently in PR comments. Fix findings. Do not edit checks to make them pass.
- Slack is not the bus. Do not expect tasking there.
- Before PR, run scripts/check.sh, then spend a bounded pass trying to break the changed path: double submit or double tap, reload mid-flow, empty and huge input, back button, repeat the same action twice.
- Report defects found and fixed in that pass, or state none found. Sarah QA and Max UAT still follow, this pass does not replace them.
- Do not edit checks to make them pass. A feature existing in file is not done.
