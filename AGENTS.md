# Document Authoring & PDF Build Rules (for AI Agents)

1. **Single Source of Truth**: Only edit `.md` source files (e.g., `paper_zh.md`, `paper_en.md`). Never edit PDFs manually or modify `template/report.typ` unless explicitly asked.
2. **YAML Frontmatter**: Every paper `.md` must start with `title`, `subtitle`, `author`, `date`, `version`, `repo`, `lang` (`zh` or `en`), and `abstract`.
3. **No Manual Numbering**:
   - Do not write section numbers in headings (`# 引言` instead of `# 1. 引言`).
   - Wrap theorems, corollaries, lemmas, conjectures, remarks, proofs, and disclosures in Pandoc fenced divs:
     ```markdown
     ::: {.theorem title="基本几何障碍定理"}
     正文与公式...
     :::

     ::: {.proof}
     证明过程...
     :::
     ```
4. **Wide Tables**: Keep table cells concise (short phrases, not full sentences). If a table has more than 5 columns, abbreviate headers and move long explanations to footnotes or text below the table.
5. **Figures**: Reference images via relative paths (`![图注](figures/fig1.png){width=95%}`). Never use raw HTML `<img>` tags.
6. **Mandatory Build Check**: After every `.md` edit, run `./template/build.sh <file>.md` and verify zero errors before finishing the task.
7. **CI & Release**: Pushing `paper*.md` to `main` automatically compiles PDFs as GitHub Actions artifacts. Pushing a version tag (e.g., `git tag v2.3 && git push --tags`) automatically publishes a GitHub Release with all compiled PDFs attached.
