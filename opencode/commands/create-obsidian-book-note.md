---
description: "Create an Obsidian book note from its title, ISBN, publisher, or other edition details."
---

Create one book note in the `jkko-notes` Obsidian vault using the following user-supplied book details and instructions:

$ARGUMENTS

## Identify the book and edition

- If no book-identifying information was provided, use the question tool to ask for a title or ISBN before proceeding.
- Locate the vault and read `zMisc/Templates/Books template.md` at execution time. The current template is the source of truth for property names, property order, tags, and body structure; do not use a stale copy. If the vault or template cannot be found, stop and ask the user rather than inventing a replacement.
- Research the work and the exact edition the user read using reliable bibliographic sources, such as publisher, national library, book industry, or bookseller records. Match ISBN, title, author, publisher, translator, format, and publication date where available. The user may supply any combination of details, not necessarily in a fixed order. Respect supplied information, but verify it rather than assuming it identifies a unique edition.
- If multiple plausible editions remain, information conflicts, an ISBN identifies a different edition, or the user's intended edition cannot be established, use the question tool to present the relevant distinguishing details and wait for the answer. Do not silently choose an edition. If a nonessential field cannot be verified, leave it blank and report that fact rather than inventing it.
- Distinguish the edition's publication year from the original work's publication year. Use the selected edition's ISBN, publisher, translator, and publication year. Preserve ISBN as a quoted string. Do not invent personal impressions, reading dates, or ratings.

## Naming and metadata

- For a foreign book, use its established English title as the Markdown filename, even when the original language is not English. For a Korean book, use its Korean title as the filename. Apply this convention to fiction and nonfiction. Preserve spaces; replace only characters that are invalid or unsafe in filenames. If the English title for a foreign book is unavailable or genuinely ambiguous, ask the user what filename to use rather than inventing a translation.
- Set `title` to the title of the edition the user read. Set `original_title` to the work's title in the language in which the author actually wrote it, not automatically to the English title or the translated edition title. Verify it; if it cannot be determined reliably, ask the user.
- Add the original-language title to `aliases`, together with the read edition's title and any verified English title that aids discovery. Do not duplicate aliases. Do not conflate an English filename with the original title when the original language is not English.
- Populate the template's applicable bibliographic properties with verified values, preserving their expected YAML types. Use a WikiLink for an author only after checking the vault for an existing matching author note or alias; reuse the existing target if found. If none is found, use an appropriately named prospective WikiLink without creating an author note. Use arrays for list properties and quote strings as needed for valid YAML.
- Keep `date_started`, `date_finished`, `one_line`, and `rating` empty unless the user explicitly supplies their values. In particular, the template's example stars are not a user's rating. Do not add removed properties such as `category`, `reading_status`, or `zotero` unless the current template or user explicitly requests them.

## Cover and note creation

- Find the cover for the confirmed edition, preferably from the edition's publisher or a bibliographic listing with the matching ISBN. Save the actual image locally, using the attachment folder configured in `.obsidian/app.json`; if no attachment folder is configured, use `zMisc/Attachments`. Make sure the path stays inside the vault. Use a descriptive filename including the ISBN where available, detect the actual image format, verify the downloaded file is an image, and do not overwrite an existing attachment without permission. Reuse an existing verified matching cover if present.
- If a matching cover cannot be confirmed or downloaded, do not substitute another edition's cover. Leave the cover property and image placeholder empty and report the limitation.
- Set `cover` to a quoted Obsidian WikiLink to the saved image, and replace the template's cover placeholder with an embed displayed at approximately 200 pixels wide. Include a source link for the edition metadata and cover in the template's `서평과 자료` section.
- Create the note at the vault root using the filename rules above, as in `Stoner.md`. Before writing, search the vault for an existing matching book note or filename, including aliases where practical. If one exists, do not overwrite or silently modify it; ask the user how to proceed. Never overwrite any existing file without explicit authorization.
- Preserve the current template's body headings and structure. Replace the Templater filename expression in the H1 with the edition's display title, so that the note is readable even when created outside Templater. Write a brief factual Korean overview, without inventing the user's opinion. Leave personal reflection and review fields blank unless supplied by the user.

## Verify and report

- Read the created note back and verify valid YAML, the current template's properties and structure, the filename and original-title rules, matching ISBN and edition metadata, and the local cover link and image embed. Ensure an empty line follows the closing frontmatter delimiter. If any check fails, fix it before reporting success.
- Open the verified note in Obsidian using an `obsidian://open` URI with URL-encoded vault and vault-relative file parameters and the platform's default URI handler. Wait no more than 8 seconds for the launcher. A successful launch confirms only dispatch, not that the note visibly opened; report failures or an unconfirmed request without retrying.
- Respond in the language of the user's actual request, preserving the user's original language preference rather than treating this command's English instructions as their preference. Report the note path, selected edition and ISBN, cover source, unverified or unavailable fields, and the Obsidian open-request result.
