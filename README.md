# COM5020 Object Oriented Analysis and Design

The report is written in [COM5020 Project Report.md](COM5020%20Project%20Report.md). That file is the consolidated source. Edit it, then push to `main`.

GitHub Actions runs [Build report](.github/workflows/build-docx.yml) on that push. The workflow uses Pandoc to build a Word file and replaces the `report` release. The `.docx` is not committed. `git pull` does not contain it.

Download the latest Word file from the release:

https://github.com/COM5020-Object-Oriented-Analysis/Object-Oriented-Analysis-and-Design/releases/download/report/COM5020%20Project%20Report.docx

The release updates only when the push is to `main` and it changes `COM5020 Project Report.md` or the workflow file. A push of an image alone does not rebuild it. Pushes to other branches do not change the release.

Diagrams and the cover logo live in [media/](media/). Link them from the markdown with a path from the repo root, for example `media/figures/fig1-consumer-argouml.png`.

[.gitattributes](.gitattributes) stores Markdown with LF line endings. [.editorconfig](.editorconfig) sets tabs for Markdown indentation. Word files already in the repo stay binary and are not the input to this release.
