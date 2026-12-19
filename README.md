# Typst Templates

## Requirements

- [Typst](https://typst.app) CLI
- The **Times New Roman** font installed on the system (used by every
  template, Typst silently falls back to another font if it is missing)
- Internet access the first time a template is compiled on a machine, to
  download the `@preview` packages it uses: `linguify` (all templates),
  `glossarium` (`report`, `specification`) and `timeliney`
  (`specification`). They are cached afterwards.

## Quick start

1. (Optional) Set up your personal profile.

   ```sh
   cp profile.example.toml profile.toml
   $EDITOR profile.toml
   ```

   It holds the language (`en` or `fr`), author, institutions with their
   programme and logo, used by every new document. Without a `profile.toml`, documents get
   the example values.

   Put your logo files in `logos/` (ignored by Git, see `logos_dir`), preferably
   as SVG, otherwise as high-resolution PNG.

   A profile can list several institutions (`[[entities]]`), each with its
   logo. A document names all of them by default and shows their logos, up to
   5; to keep only some, edit `entities` in its `data/metadata.typ`. If each
   document concerns only one of them, you can also keep one profile per
   institution and choose it at creation:

   ```sh
   PROFILE=profile.unitbv.toml ./script/new-project.sh report <dest>
   ```

2. Create a document.

   ```sh
   ./script/new-project.sh <template> ~/path/to/my/new/document
   ```

   The document is compiled once right away, to `main.pdf` (`agenda.pdf` and
   `minutes.pdf` for a meeting). If anything fails, nothing is created.

   For several documents about the same project, list their templates:

   ```sh
   ./script/new-project.sh report meeting specification ~/path/to/my/project/docs
   ```

   Each document gets its own folder (`report/`, `meeting/`...) and they all use
   one `shared/` folder: same project details, persons, profile, logos, glossary
   and bibliography.

3. Fill in `shared/project.typ` and `data/metadata.typ`, then write the content.

4. Compile.

   ```sh
   typst compile ~/path/to/my/new/document/main.typ
   ```

   A meeting has two documents: `agenda.typ`, sent before the meeting, and
   `minutes.typ`, written after it.

   ```sh
   typst compile ~/path/to/my/new/meeting/agenda.typ
   typst compile ~/path/to/my/new/meeting/minutes.typ
   ```

   Documents created together read `shared/` next to their folder, so pass the
   project folder as root:

   ```sh
   cd ~/path/to/my/project/docs
   typst compile --root . report/main.typ
   ```

Every document has the same layout:

| Path | Content |
|---|---|
| `main.typ` | Entry point, lists the chapters (`agenda.typ` and `minutes.typ` for a meeting) |
| `data/metadata.typ` | What is specific to the document: type, dates, versions... |
| `shared/project.typ` | Project name, scope and repository, authors, supervisors... |
| `shared/profile.toml` | Copy of your profile |
| `shared/common.typ` | Entities and logos, read from the profile |
| `shared/glossary.typ` | Terms, each document lists those it cites (`report`, `specification`) |
| `shared/bibliography.bib` | Sources, listed by `shared/references.typ` (`report`, `specification`) |
| `shared/assets/logos/` | Logos of the entities in `profile.toml` |
| `shared/lib/` | Copy of the package, not meant to be edited |

Thanks to that copy, a document doesn't need this package to be installed and
keeps its appearance: later changes to the templates don't affect it. Its
imports are relative, so it can also live inside a larger repository.

## Available templates

| Template | Command | Use case |
|---|---|---|
| `report` | `./script/new-project.sh report <dest>` | Full academic/project report |
| `practicalWork` | `./script/new-project.sh practicalWork <dest>` | Simplified practical work report |
| `meeting` | `./script/new-project.sh meeting <dest>` | Meeting agenda and minutes (PV), from the same data |
| `specification` | `./script/new-project.sh specification <dest>` | Project specification |

### Examples

New documents as generated, before any editing. Click for the full PDF.

| [report] | [practicalWork] | [specification] | [agenda] | [minutes] |
|---|---|---|---|---|
| ![report][img1] | ![practicalWork][img2] | ![specification][img3] | ![agenda][img4] | ![minutes][img5] |

[report]: examples/report.pdf
[img1]: examples/report.png
[practicalWork]: examples/practicalWork.pdf
[img2]: examples/practicalWork.png
[specification]: examples/specification.pdf
[img3]: examples/specification.png
[agenda]: examples/meeting-agenda.pdf
[img4]: examples/meeting-agenda.png
[minutes]: examples/meeting-minutes.pdf
[img5]: examples/meeting-minutes.png

## Package API

In a document created with `new-project.sh`, import from the bundled copy:

```typst
#import "shared/lib/lib.typ": <name>
```

The path is relative to the importing file, e.g. `../shared/lib/lib.typ` from
`section/`, with one more `../` when the project has several documents.

The scaffolds in this repo import the installed package instead
(`#import "@local/hezel-templates:0.1.0": <name>`), see
[Working on the templates](#working-on-the-templates).

Exported names (see [lib.typ](lib.typ)):

| Name | What it is |
|---|---|
| `report`, `practical-work`, `specification`, `minutes-meeting`, `minutes-agenda` | Document templates |
| `chapter-header` | Unnumbered chapter title styled like a level-1 heading |
| `colors` | Shared color palette |
| `logo-row` | Row of logos, as rendered on cover pages |
| `ruled-table`, `versions-table`, `acronyms-table` | Tables, see [components.typ](common/components.typ) |
| `question-box`, `appendix` | See [components.typ](common/components.typ) |
| `phases`, `week-date` | See [activities.typ](common/activities.typ) |
| `deliverables-table`, `risks-table`, `signatures` | See [activities.typ](common/activities.typ) |
| `tr` | Text depending on the document language: `#tr(en: [Goal], fr: [But])` |
| `gender`, `lang`, `title` | Helpers from [common/utils.typ](common/utils.typ) |
| `linguify` | Re-export of `@preview/linguify`, for translated labels |

## Working on the templates

Package source lives in [lib.typ](lib.typ), [common/](common/) and
[templates/](templates/); [scaffolds/](scaffolds/) holds the starting point
of each document type and [shared/](shared/) what they have in common, linked
from each scaffold.

- `./script/install.sh` installs the package where Typst looks for local
  packages. Re-run it after modifying the package source, to compile or
  preview the scaffolds in place.
- `./script/test.sh` compiles every scaffold, then generates documents with
  `new-project.sh` using various profiles. It works in a temporary directory
  and leaves the installed package alone.
- `./script/examples.sh` regenerates [examples/](examples/). Run it after
  changing how documents look.
- `./script/bump-version.sh <new-version>` updates the version everywhere in
  this repo, then installs the package and runs the tests.

`shared/profile.toml` is a symbolic link to
[profile.example.toml](profile.example.toml).

## License

- The package (`lib.typ`, `common/`, `templates/`) and the scripts are under
  [GPL-2.0-or-later](LICENCE). So is the copy of the package in each document.
- The [scaffolds](scaffolds/) and [shared/](shared/), i.e. the files you edit in
  your documents, are under [MIT-0](scaffolds/LICENCE): use them freely, without attribution.
