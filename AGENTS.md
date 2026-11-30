# Repository Guidelines

## Project Structure & Module Organization

This UTFPR functional programming assignment uses Haskell. `src/Analisador.hs` contains pure word tokenization and frequency counting; `app/Main.hs` runs the demonstration. `test/Spec.hs` holds regression tests. `docs/programa1.md` and `docs/programa2.md` track requirements and functional concepts. The assignment specification is `Trabalho 2 (2026-2).pdf`. Conway's Game of Life is planned but not implemented; add its logic under `src/` when development starts.

## Build, Test, and Development Commands

Use GHC 9.4 or newer and Cabal. Run commands from the repository root:

- `cabal build`: compile the library and executable with `-Wall`.
- `cabal run trabalho2-alp`: print tokenization and frequency results for the sample text.
- `cabal test --test-show-details=direct`: run the analyzer regression suite.
- `cabal repl lib:trabalho2-alp`: explore the pure functions interactively.

Declare dependencies and modules in `trabalho2-alp.cabal`; `cabal.project` selects the local package. Generated files belong in `dist-newstyle/` and must stay untracked.

## Coding Style & Naming Conventions

Use four spaces, no tabs, and explicit type signatures for top-level functions. Match the existing Portuguese `camelCase` names, such as `separarPalavras`; use `PascalCase` for modules and types. Keep transformations pure and isolate input/output in `app/`. Use immutable lists and maps, explicit imports, and qualified imports for `Map` and `Text`. No formatter or linter is configured; resolve compiler warnings before submitting changes.

## Testing Guidelines

Tests use a small assertion runner with `base` and `containers`, without an external framework or coverage threshold. Add named cases to `test/Spec.hs`. Cover empty input, Unicode case folding, accented letters, separators, and repeated words. Preserve the assignment example's counts. Add tests for Conway's rules when implementing the game.

## Commit & Pull Request Guidelines

Existing commits use brief, informal subjects; no strict convention is established. Prefer descriptive imperative subjects, for example `Migra analisador para Haskell`. Keep changes focused. Pull requests should describe behavior changes, mention related requirements or issues, include validation commands and results, and update documentation when features change. Include terminal output for CLI changes.
