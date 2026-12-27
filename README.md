# Resume

One-page resume, written in HTML and built into a PDF. Needs macOS with Apple's command line tools
(`xcode-select --install`).

| File | What it is |
| --- | --- |
| `resume.html` | The content. Most changes happen here. |
| `resume.css` | Fonts, spacing and margins. |
| `build.sh` | Builds `Krishna_Yadav_Resume_<today>.pdf`. |
| `check.sh` | Checks the resume before you send or commit it. |
| `.claude/` | Claude Code hook: after a resume change, runs `check.sh` and asks Claude for the review below. |
| `topdf.swift` | Turns the HTML into a PDF. Rarely needs changing. |

## How to change it

1. Edit `resume.html`.
2. Run `./build.sh`. If it says "Too long for one page", no PDF is saved: shorten or cut text first, and
   change spacing in `resume.css` only as a last resort.
3. Open the new PDF and read all of it.
4. Delete the older dated PDF, so only the latest one is kept.
5. Run `./check.sh` and fix anything it reports.
6. Review and score it (see below).
7. Commit `resume.html`, `resume.css` and the PDF together.

## Review and score after every change

1. **Review:** read the whole PDF for typos, unclear bullets and claims you can't explain.
2. **Score it from 1 to 10:** ask someone who hasn't worked on it, or a separate AI agent, to judge only the
   PDF as a strict hiring manager.
3. **ATS check on at least two websites**, using a copy with a fake name, phone, email and links:
   - [scale.jobs](https://scale.jobs/resume-ats-score-checker): free score and missing keywords. If the
     upload box stays blank, reload the page.
   - [Enhancv](https://enhancv.com/resources/resume-checker/): shows how the resume is read. Check that no
     line is missing. Free reports are limited (the second one was refused), so save it for bigger changes.
4. **Compare with the last scores.** scale.jobs moved from 87 to 82 after only a label changed, so ignore
   small moves. Act on problems that keep coming up, and add a keyword only if it is true.

## What to take care of

**Facts**
- Every claim must be true, and you must be able to explain it in an interview: how it was measured, and
  what it was before and after.
- Never put made-up numbers in `resume.html`. Try ideas in `resume.mock.html`, which git ignores.
- Don't share confidential employer data. Check that a figure may be public before adding it.
- Say "led", "built" or "helped build" according to what you really did.
- List only skills you can discuss.

**Easy to get wrong**
- 20M+ is Upstox's total customers, not chart users.
- Keep "at 6x throttling" beside the CPU figures; without it they look like normal use.
- Update numbers that go out of date: years of experience, people mentored now, Trade Bot's test count.
- When a number appears twice (Summary and a bullet), change both.

**Layout and hiring systems (ATS)**
- Keep one page, one column, real text and standard section headings. No tables, icons or images.
- Don't use `position: absolute` or `relative` on bullets: it changes the reading order in the PDF.
- Watch for one or two words alone on a line. Shorten the bullet.

**Before sending**
- Match the Summary and Skills to the job description, using only true keywords.
- Click the email, LinkedIn and GitHub links in the PDF.
- Use only the copy with fake contact details on ATS websites; they may keep or publish uploads.
