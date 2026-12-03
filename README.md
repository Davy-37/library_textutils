# textutils

[Portfolio](https://e-portfolio.uha.fr/view/view.php?t=11033fe815f6d51bcfd9) · [PyPI page](https://pypi.org/project/textutils-davy/)

[![PyPI](https://img.shields.io/pypi/v/textutils-davy)](https://pypi.org/project/textutils-davy/)
[![CI](https://github.com/Davy-37/library_textutils/actions/workflows/ci.yml/badge.svg)](https://github.com/Davy-37/library_textutils/actions/workflows/ci.yml)

A Python text-processing library (counting, case conversion, URL slugs, text statistics), published on PyPI as `textutils-davy`.

## Context

- Course: TODO(Davy) (course name and school)
- Period: from 2 October to 24 November 2026 (first commit to the 1.0.0 release)
- Team: Davy Nziengui, with a contribution from Emilie-Th (`text_statistics()`, added through a fork and a pull request)
- Workflow: one issue per change, one branch and one pull request per issue, protected `main` branch (merged only when the CI passes)

## Features

| Function | Purpose |
|---|---|
| `word_count()` | Number of words |
| `character_count()` | Number of characters |
| `reverse()` | Reversed text |
| `capitalize_words()` | Capitalizes the first letter of each word |
| `snake_case()`, `camel_case()`, `kebab_case()` | Case conversion |
| `slugify()` | URL-friendly slug |
| `text_statistics()` | Statistics about a text (words, sentences, most frequent word, etc.) |

```python
from textutils import camel_case, kebab_case, slugify, snake_case, word_count

print(word_count("The quick brown fox"))     # 4
print(snake_case("parseHTTPResponse"))       # parse_http_response
print(camel_case("User Profile Settings"))   # userProfileSettings
print(kebab_case("User Profile Settings"))   # user-profile-settings
print(slugify("Café crème, déjà vu!"))       # cafe-creme-deja-vu
```

The distribution is named `textutils-davy`; the import name is `textutils`:

```bash
pip install textutils-davy
```

## Architecture

```
textutils/
├── __init__.py        public API
├── _validation.py     argument checks (TypeError when the text is not a string)
├── casing/            snake_case, camel_case, kebab_case, capitalize_words
├── counting/          word_count, character_count
├── statistics/        text_statistics
└── transform/         reverse, slugify
```

Each submodule has its own `tests/` folder. Modules whose name starts with `_` are internal and may change without notice.

```mermaid
flowchart LR
    issue[Issue] --> branch[Branch + pull request]
    branch --> ci["CI: pre-commit + tests on Python 3.10 to 3.13"]
    ci --> main[Merge into main]
    main --> release[GitHub release]
    release --> pypi[Publish to PyPI]
```

## Stack

- Python 3.10 to 3.13, standard library only (no runtime dependency)
- Tests: pytest, pytest-cov, doctests
- Quality: Black, Ruff, pre-commit
- Packaging: setuptools, build, twine
- CI/CD: GitHub Actions; PyPI publishing uses Trusted Publishing, with no stored token

## Run the project

```bash
git clone https://github.com/Davy-37/library_textutils.git
cd library_textutils
make install   # install the library and the development tools
make test      # tests, doctests and coverage
make lint      # Black and Ruff, without modifying files
make format    # fix the formatting
make build     # build the wheel and the sdist into dist/
make clean     # remove generated files
```

## Results

Output of `make test` on 3 December 2026 (Python 3.12): 169 tests pass, 100 % line and branch coverage.

## Limitations

- `word_count()` splits on whitespace: `"Hello,world again"` counts 2 words.
- `slugify()` drops characters with no ASCII equivalent: `slugify("北京 2026")` returns `"2026"`.
- `text_statistics()` detects sentences from punctuation: `"Mr. Smith arrives."` counts 2 sentences.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md): open an issue, work on a dedicated branch and open a pull request. The version history is in [CHANGELOG.md](CHANGELOG.md).

## License

[MIT](LICENSE)
