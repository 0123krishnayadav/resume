# Rules for AI agents

`CLAUDE.md` is a symbolic link to this file. Read [README.md](README.md) first: it has the steps for a
change and what to take care of. These rules add to it.

- Never invent or estimate a fact, number, tool or result. If one is missing, ask, or leave it out.
- Don't make a claim stronger than what the user confirmed ("we built" is not "I built").
- Made-up sample values go only in `resume.mock.html`, inside `<mark>[...]</mark>`, never in `resume.html`.
- Don't remove or merge existing content to make room without telling the user what went.
- Don't raise a review score by adding unproven claims or keywords. Report scores as they are.
- Never upload the real resume to a website. For online checks, use a copy with a placeholder name, phone,
  email and links, and search it for the real ones before uploading. Keep the copy outside this repo.
- On those websites, don't create an account, accept terms, pay, or work around a free limit.

After every change:

1. Run `./build.sh`, then look at the PDF itself: one page, nothing clipped, no stray words on a line.
2. Run `./check.sh` and fix what it reports.
3. When `resume.html` or `resume.css` changed, once all edits are finished:
   - Review the whole PDF for typos, unclear wording and unproven claims.
   - Have a separate agent score the placeholder copy from 1 to 10 as a strict hiring manager. Don't tell it
     earlier scores.
   - Run the ATS check on at least two websites (listed in the README). If one is unavailable, try another
     or say it was skipped.
   - Do this once per set of changes. Don't loop to raise a score.
4. Tell the user what changed, what was removed, what they still need to confirm, and every score next to
   the last one. Include links to any result pages the websites made.
5. Commit, push or delete files only when the user asks.
