# Analysis Lints

[![pub package](https://img.shields.io/pub/v/analysis_lints.svg)](https://pub.dev/packages/analysis_lints)
[![pub points](https://img.shields.io/pub/points/analysis_lints)](https://pub.dev/packages/analysis_lints/score)
[![license](https://img.shields.io/github/license/SunnatilloShavkatov/analysis_lints)](LICENSE)

**One strict `analysis_options.yaml` for all your Flutter and Dart projects.** Add one dependency and one
line, and every project and module gets the same rules.

- 200+ lint rules with an explicit severity, most of them `error`
- `strict-casts`, `strict-inference` and `strict-raw-types` turned on
- Builds on `flutter_lints`; formatter page width 120
- Generated files (`*.g.dart`, `*.freezed.dart`, ...) are excluded
- Ships an [`llms.txt`](llms.txt) so AI coding agents can adopt it correctly

> It is strict on purpose. Expect many findings in an existing project at first; `dart fix --apply`
> fixes most of them.

## Quick start

```bash
flutter pub add dev:analysis_lints
```

```yaml
# analysis_options.yaml
include: package:analysis_lints/analysis_options.yaml
```

```bash
dart fix --apply && dart format . && flutter analyze
```

## Installation

Or add it by hand to `dev_dependencies` in `pubspec.yaml`:

```yaml
dev_dependencies:
  analysis_lints: ^1.2.1
```

## Usage

To use these lint rules in your project, add the following to your `analysis_options.yaml` file:

```yaml
include: package:analysis_lints/analysis_options.yaml
```

### Overriding rules

You can override specific rules in your project's `analysis_options.yaml` file:

```yaml
include: package:analysis_lints/analysis_options.yaml

linter:
  rules:
    # Override specific rules for this project
    always_use_package_imports: false
    prefer_expression_function_bodies: false
    prefer_relative_imports: true
```

## Using with AI coding agents

The package ships [`llms.txt`](llms.txt): install steps, the rules that cause the most findings and how to fix them,
and override rules, written for coding agents (Claude Code, Cursor, Copilot, Codex). Point your agent at it, for example:

> Add analysis_lints to this project following its llms.txt, run `dart fix --apply`, then fix everything
> `flutter analyze` reports.

To keep agents following the rules in later work, add this to your project's `AGENTS.md` or `CLAUDE.md`:

```markdown
## Lints
- Lint rules come from `package:analysis_lints/analysis_options.yaml` (strict: most rules are errors,
  strict-casts / strict-inference / strict-raw-types on). Usage notes: `llms.txt` in the analysis_lints package
  (path via `.dart_tool/package_config.json`).
- After editing Dart code run `dart fix --apply`, `dart format .` and `flutter analyze`; the task is done only when
  analyze is clean.
- Fix code instead of adding `// ignore:`; when an ignore is unavoidable, put the reason on the line above
  (`document_ignores`).
```

## Changing the rules (maintainers)

Rules live in [`lib/analysis_options.yaml`](lib/analysis_options.yaml): each rule is in `analyzer: errors:`
(severity) and `linter: rules:` (enabled), kept alphabetical. Consumers get changes by upgrading the package.

1. Edit the rules, bump `version` in `pubspec.yaml`, add a `CHANGELOG.md` entry
2. Update [`llms.txt`](llms.txt) if a rule it mentions changes
3. `dart pub publish --dry-run`, then `dart pub publish`

## Contributing

Issues and pull requests are welcome: https://github.com/SunnatilloShavkatov/analysis_lints/issues
Working with an AI agent on this repo? See [AGENTS.md](AGENTS.md).

## License

Apache License 2.0, see [LICENSE](LICENSE).
