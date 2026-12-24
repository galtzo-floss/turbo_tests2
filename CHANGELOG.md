# Changelog

[![SemVer 2.0.0][📌semver-img]][📌semver] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog]

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog][📗keep-changelog],
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html),
and [yes][📌major-versions-not-sacred], platform and engine support are part of the [public API][📌semver-breaking].
Please file a bug if you notice a violation of semantic versioning.

[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-FFDD67.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-FFDD67.svg?style=flat

## [Unreleased]

### Added

- kettle-jem-template-20261206-002 - New optional `templates.include` / `templates.exclude` config keys layer durable per-project deviations over the template profile's default entries; both are re-applied on every templating run. Typical use: monorepos that lint at the root can exclude member RuboCop configs (`exclude: [.rubocop, .rubocop.yml, .rubocop_rspec.yml]`) without the profile sync restoring them.

- kettle-jem-template-20261214-001 - Templating now adds new template defaults to `patterns` and `license_eye.dependency_licenses` in `.structuredmerge/kettle-jem.yml`, keeps project-added items, and drops only items the template itself removed (tracked under `config_defaults` in `.structuredmerge/kettle-jem.lock`). Empty `.github/FUNDING.yml` platform values (`open_collective`, `ko_fi`, `liberapay`, `buy_me_a_coffee`) are filled from configured funding values; existing values are never overwritten.

### Changed

- [kc] kettle-jem/template: updated 50 project files since the last release:
  - code and tests (1)
  - configuration (2)
  - dependencies (15)
  - documentation (2)
  - other (5)
  - workflows (25)

- kettle-jem-template-20261206-001 - The modular templating Gemfile now admits `tree_sitter_language_pack` 2.x
  (default requirements `"< 3", ">= 1.16.2"`, was `"~> 1.16", ">= 1.16.2"`), so bundles resolve the TSLP 2.0 alef-generated native binding; TSLP 2.0 requires Ruby >= 3.3, so older Rubies keep resolving 1.x.
- kettle-jem-template-20261207-001 - Documented the changelog and release policy in `AGENTS.md`: user-facing changes require an `## [Unreleased]` entry in `CHANGELOG.md` in the same PR (added via `bundle exec kettle-changelog --add-unreleased-entry`, the only approved method), purely internal changes need no entry, and no release should be proposed or cut when `## [Unreleased]` is empty.
- kettle-jem-template-20261210-003 - Gated `.github/workflows/platforms.yml` pull requests (macOS and Windows) on branch names (`platforms/*`, `macos/*`, `windows/*`, `feature/release*`) or `Release ` PR titles — matching JRuby and TruffleRuby workflows — and documented the branch conventions in `CONTRIBUTING.md`.

- kettle-jem-template-20261212-003 - Update the generated Discord notifier workflow to pin sarisia/actions-status-discord v1.17.0.

- kettle-jem-template-20261215-001 - Default CI platforms to Linux for projects without a platform selection; macOS and Windows can be enabled in kettle-jem configuration.
- kettle-jem-template-20261216-002 - Duel performance regression guards are now enabled by default for `full`-profile gems (opt out with `workflows.duel: false`), seeding a starter `duel/boot_duel.rb` (`duel_process` using `code:` for Duel 0.4.0+) when no `duel/**/*_duel.rb` benchmarks exist yet; existing projects with custom `duel_process` benchmarks should rename `ruby:` to `code:` for Duel 0.4.0.

### Deprecated

### Removed

### Fixed

- kettle-jem-template-20261207-002 - Direct-sibling dependency blocks in generated `Gemfile`s indent the nomono bootstrap consistently with the enclosing `if` block; previously only its first line inherited indentation and the rest rendered flush-left, producing `Layout/IndentationConsistency` and `Layout/CommentIndentation` findings.

- kettle-jem-template-20261207-003 - Generated `gemfiles/modular/templating.gemfile` aligns the TSLP requirement branch with the project layout style (indented bodies, aligned `else`/`end`, no space inside hash braces).

- kettle-jem-template-20261207-004 - Generated `gemfiles/modular/style_local.gemfile` no longer ends its `local_gem_requirements` hash with a trailing comma (`Style/TrailingCommaInHashLiteral`).

- kettle-jem-template-20261207-005 - Generated `.simplecov` uses `SimpleCov::Configuration.method_defined?(:cover)`, satisfying RuboCop's `Style/ModuleMemberExistenceCheck`.

- kettle-jem-template-20261209-001 - Materialized every Ruby-series bucket and transitive modular gemfile referenced by static modular loaders (`gemfiles/modular/x_std_libs.gemfile`, `gemfiles/modular/rspec.gemfile`, `gemfiles/modular/runtime_heads.gemfile`, etc.), preventing Dependabot `dependency_file_not_found` errors on static `eval_gemfile` scans.

- kettle-jem-template-20261210-001 - Updated `.github/workflows/perf.yml` to pass HEAD's exact version-file Ruby (`steps.baseline.outputs.head_ruby`) to `setup-ruby-flash`, preventing Duel `c.ruby = :version_file` mismatches from floating minor caches or `mise.toml` task lines.

- kettle-jem-template-20261210-002 - Generated env-switched direct-sibling `eval_nomono_gems` wiring into `Appraisal.root.gemfile` (guarded by `!respond_to?(:generator_only)` so Appraisal2 skips it), allowing Bundler updates on `Appraisal.root.gemfile` to resolve unreleased sibling gems when `<FAMILY>_DEV` is set.

- kettle-jem-template-20261212-001 - License links in generated `LICENSE.md` and `README.md` percent-encode spaces in license file names (e.g. `Apache%20Software%20License%202.0.md`); raw spaces made the link target an invalid URI and crashed `rake yard` via `yard-relative_markdown_links`.

- kettle-jem-template-20261212-002 - The generated gemspec packages the RBS signature at `sig/<entrypoint_require>.rbs`, the path kettle-jem writes it to; gems whose name differs from their entrypoint (e.g. `ruby-openid` -> `openid`) no longer silently drop the signature from the package.

- kettle-jem-template-20261212-004 - Refresh the appraisal-root lockfile after templating changes direct sibling wiring so release tooling can find the locked nomono bootstrap gem.

- kettle-jem-template-20261212-005 - Generated `Appraisal.root.gemfile` now declares `gem "nomono"` outside the env-gated direct-sibling block (guarded by `!respond_to?(:generator_only)` and skipped below Ruby 3.2, nomono's own floor), so Bundler keeps nomono registry-locked in `Appraisal.root.gemfile.lock` across rewrites in every env while old-Ruby compatibility lanes can still bundle; previously the first plain-env `bundle` run dropped it and release bootstrap isolation failed with `Cannot isolate Gemfile bootstrap "nomono"`.

- kettle-jem-template-20261212-006 - Generated `Appraisal.root.gemfile` loads `gemfiles/modular/templating.gemfile` under plain Bundler (`bundle check`/`install`/`update`) when `K_JEM_TEMPLATING=true` or `STRUCTUREDMERGE_DEV` is set, not only inside `generator_only`, so unreleased StructuredMerge siblings resolve outside Appraisal generation.

- kettle-jem-template-20261213-001 - `.gitignore` no longer ignores the main `Gemfile.lock`: templating removes legacy `Gemfile.lock`, `/Gemfile.lock`, and `**/Gemfile.lock` rules, because the lockfile must be committed.

- kettle-jem-template-20261213-002 - Direct-sibling Gemfile wiring now covers sibling gems checked out in a directory with a different name (for example the `ruby-openid` gem in `ruby-openid2/`), passing nomono a `subdirs:` map, so the family `*_DEV` variable resolves them locally.

- kettle-jem-template-20261216-001 - `README.md` templating removes a stale duplicate `## 🦷 FLOSS Funding` section (with its dangling `OPENCOLLECTIVE-ORGANIZATIONS:END` marker and duplicate `[kettle-readme-backers]` reference) left by kettle-jem 8.0.0, and separates headings glued to a closing HTML tag so they are recognized.
- kettle-jem-template-20261217-001 - Copyright notices (`LICENSE.md` and related files) collapse author name aliases from kettle-jem's packaged defaults even when this project's `.structuredmerge/kettle-jem.yml` predates them, removing duplicate holder lines for the same person.
- kettle-jem-template-20261222-001 - `.gitignore` now ignores `Gemfile.local.lock` unanchored at any depth so local-path Bundler lockfiles in standalone gems and monorepo subgems are not accidentally committed.
- kettle-jem-template-20261223-001 - Ignore Combustion internal application test logs.

### Security

## [4.0.4] - 2026-12-05

- TAG: [v4.0.4][4.0.4t]
- COVERAGE: 96.13% -- 1117/1162 lines in 12 files
- BRANCH COVERAGE: 83.20% -- 307/369 branches in 12 files
- 36.67% documented

### Changed

- [kc] kettle-jem/template: updated 29 project files since the last release:
  - code and tests (1)
  - dependencies (6)
  - documentation (1)
  - other (2)
  - workflows (19)

- kettle-jem-template-20261204-002 - Gated the `AGENTS.md` `autoload` loading
  guidance on Ruby `>= 3.2` (and single-threaded CLIs), recommending eager `require_relative` (`require` on `< 1.9.2`) for multi-threaded `< 3.2` or TruffleRuby libraries.

## [4.0.3] - 2026-12-04

- TAG: [v4.0.3][4.0.3t]
- COVERAGE: 96.13% -- 1117/1162 lines in 12 files
- BRANCH COVERAGE: 83.20% -- 307/369 branches in 12 files
- 36.67% documented

### Added

- Support negative integer values for `TURBO_TESTS2_MAX_PROCESSES` to subtract from the default available processor count (clamped to a minimum of `1`), e.g. `TURBO_TESTS2_MAX_PROCESSES=-2` leaves 2 cores free (#64)

- kettle-jem-template-20261025-001 - Duel performance regression guards: the
  Perf workflow compares each pull request, each push to main, and, on a
  schedule, the last release, and `rake duel` compares local changes, with
  the benchmarks in `duel/`.

### Changed

- [kc] kettle-jem/template: updated 69 project files since the last release:
  - code and tests (2)
  - configuration (1)
  - dependencies (28)
  - documentation (3)
  - other (10)
  - workflows (25)

- kettle-jem-template-20261203-002 - Updated `CODE_OF_CONDUCT.md` and README
  badges from Contributor Covenant 2.1 to Contributor Covenant 3.0.
- kettle-jem-template-20261203-004 - Development Gemfiles now pass
  `relative_paths: true` to `nomono` (`>= 1.1.20`) so sibling `Gemfile.lock`
  PATH remotes stay relative and checkout-independent.
- kettle-jem-template-20261203-006 - Trimmed generated `AGENTS.md` to ~4k
  characters by removing duplicate sections, a hardcoded local path, and
  IDE-specific tool names.
- kettle-jem-template-20261203-007 - Split non-Linux CI lanes (macOS and
  Windows) out of `.github/workflows/current.yml` into `.github/workflows/platforms.yml`
  (with `fail-fast: false` and `Jitujoshi71/soft-fail`) so macOS runner starvation does not turn the Current MRI badge red.

- kettle-jem-template-20261204-001 - Documented the `autoload` library-loading
  convention and the `kettle-jem`-managed `version.rb` `require_relative` exception in `AGENTS.md`.

### Removed

- kettle-jem-template-20261203-005 - Removed retired Tidelift funding links
  and badges; `SECURITY.md` now directs vulnerability reports to GitHub Private
  Vulnerability Reporting.

## [4.0.2] - 2026-11-14

- TAG: [v4.0.2][4.0.2t]
- COVERAGE: 96.04% -- 1115/1161 lines in 12 files
- BRANCH COVERAGE: 82.83% -- 304/367 branches in 12 files
- 36.67% documented

### Added

- Opt-in `KETTLE_TEST_EVENTS=1` live `test_progress` NDJSON events (throttled ticks, immediate failure events, final) emitted from the parent process via `Kettle::Ndjson::TestProgress` (kettle-ndjson >= 0.1.24)

### Changed

- [kc] kettle-jem/prepare: updated 5 project files:
  - dependencies (5)

- [kc] kettle-jem/template: updated 4 project files:
  - code and tests (1)
  - documentation (1)
  - other (1)
  - workflows (1)

## [4.0.1] - 2026-11-10

- TAG: [v4.0.1][4.0.1t]
- COVERAGE: 95.15% -- 1099/1155 lines in 12 files
- BRANCH COVERAGE: 84.12% -- 302/359 branches in 12 files
- 36.67% documented

### Changed

- [kc] kettle-jem/prepare: updated 24 project files:
  - configuration (1)
  - dependencies (23)
- [kc] kettle-jem/template: updated 37 project files:
  - code and tests (3)
  - dependencies (8)
  - documentation (1)
  - other (5)
  - workflows (20)

### Added

- Stall diagnostics: the watchdog report now has one line per worker (pid, whether it exited, examples finished, age of its last message, last finished example, open groups, and `/proc` state on Linux). Each worker also dumps every thread's backtrace to a private duplicate of stderr when no example finishes for half the watchdog time; `TURBO_TESTS2_STACK_DUMP_SECONDS` overrides the delay and `0` disables it. (#58, #61)

### Fixed

- A worker's exit message is no longer skipped when reader teardown raises. Force-closing a pipe under a blocked reader raises `Errno::EBADF` on TruffleRuby (`IOError` on MRI); the readers now rescue `SystemCallError` too, and the exit message is queued in an `ensure`. This caused a rare indefinite stall on TruffleRuby 33.0. (#58, #59)

## [4.0.0] - 2026-10-15

- TAG: [v4.0.0][4.0.0t]
- COVERAGE: 96.01% -- 1034/1077 lines in 12 files
- BRANCH COVERAGE: 82.42% -- 272/330 branches in 12 files
- 37.39% documented

### Changed

- Breaking: replace the parallel_tests runtime dependency with runtime_groups (~> 0.1, >= 0.1.2) for process counts, pid bookkeeping, options-file discovery, and runtime-weighted grouping; turbo_tests2 now owns a TurboTests::RuntimeLogger RSpec formatter and reimplements the Rails db:create bootstrap directly on Process.spawn

- Breaking: the stall watchdog is now ON by default (TURBO_TESTS2_WATCHDOG_SECONDS defaults to 900, killing silent workers and failing the run with a stall report); set TURBO_TESTS2_WATCHDOG_SECONDS=0 to restore the 3.x wait-forever behavior. The 3.x deprecation notice is replaced by a provider-neutral one-time warning when the watchdog is disabled and workers go silent 900s, naming the most common cause of total silence in a parallel lane (silently OOM-killed workers) and the fix (cap workers x per-worker memory)

### Fixed

- --allowed-missing now actually bounds the share of files allowed to miss the runtime log when grouping (parallel_tests silently ignored the option); runtime log is now written by the first-party TurboTests::RuntimeLogger through RuntimeGroups::RuntimeLog, and the watchdog's tracked-pid fallback reads the read-before-write pid ledger correctly

## [3.2.17] - 2026-10-14

- TAG: [v3.2.17][3.2.17t]
- COVERAGE: 95.94% -- 993/1035 lines in 11 files
- BRANCH COVERAGE: 83.86% -- 265/316 branches in 11 files
- 39.42% documented

### Changed

- README: document the spawn-based (fork-free) worker architecture that makes parallel workers engine-portable to JRuby and TruffleRuby, and add a Resource-Constrained CI (JVM Engines) section with the canonical 2-worker + capped-heap + raised-watchdog setup, matching the kettle-jem CI templates

- Stall diagnostics and in-code docs now explain silent worker death: the 900s silence warning and the watchdog stall path point at the OOM killer as the most common cause of total silence in a parallel lane (spawned workers, JVM engines defaulting to 1/4 RAM heap each), with the fix inline (TURBO_TESTS2_MAX_PROCESSES=2 + capped heap); start_subprocess and max_processes_from_environment document the spawn-based engine-portable architecture

## [3.2.16] - 2026-10-14

- TAG: [v3.2.16][3.2.16t]
- COVERAGE: 95.94% -- 993/1035 lines in 11 files
- BRANCH COVERAGE: 83.86% -- 265/316 branches in 11 files
- 39.42% documented

### Fixed

- Watchdog kills now actually end the run: kill_remaining_workers takes pids from the live wait_threads (the parallel_tests pid file was unreliable — each track/untrack built a fresh Pids instance, so any normal worker exit wiped the file and the watchdog killed nothing), handle_messages stops at the watchdog sentinel instead of waiting for per-worker exits that can never arrive, and post-kill joins are bounded so a wedged worker can no longer hold the run past the watchdog (observed: CI job printed the stall report, then hung 14 more minutes until cancellation)

### Changed

- [kc] kettle-jem/template: updated 32 project files:
  - code and tests (1)
  - dependencies (3)
  - other (1)
  - workflows (27)

## [3.2.15] - 2026-10-13

- TAG: [v3.2.15][3.2.15t]
- COVERAGE: 96.67% -- 988/1022 lines in 11 files
- BRANCH COVERAGE: 85.06% -- 262/308 branches in 11 files
- 39.42% documented

### Changed

- [kc] kettle-jem/prepare: updated 13 project files:
  - configuration (1)
  - dependencies (12)
- [kc] kettle-jem/template: updated 12 project files:
  - code and tests (2)
  - documentation (1)
  - other (2)
  - workflows (7)

### Fixed

- The “Runtime and Platform Support” table in the README listed TruffleRuby 22.3, 23.0 and TruffleRuby-head as covered by CI, and described `rspec-pending_for` spec exclusions for 22.3/23.0. No workflow runs those engines (CI covers TruffleRuby 23.1, 24.2, 25.0, 33.0 and current), `heads.yml` runs `ruby-head` and `jruby-head` only, and `rspec-pending_for` is neither a dependency nor referenced by any spec. The badge rows for 22.3/23.0 had already been removed by templating, leaving the prose table describing CI that no longer runs.

- Watchdog on the worker message queue: if no worker message arrives within TURBO_TESTS2_WATCHDOG_SECONDS (default 900), remaining workers are killed, unfinished groups reported, and the run fails — instead of blocking forever when a worker dies without an exit message (the parallel-worker CI hang class on 4-core runners)

## [3.2.14] - 2026-10-08

- TAG: [v3.2.14][3.2.14t]
- COVERAGE: 96.93% -- 947/977 lines in 11 files
- BRANCH COVERAGE: 85.57% -- 255/298 branches in 11 files
- 39.42% documented

### Changed

- [kc] kettle-jem/prepare: updated 6 project files:
  - dependencies (6)

- [kc] kettle-jem/template: updated 4 project files:
  - code and tests (1)
  - documentation (1)
  - other (1)
  - workflows (1)

### Fixed

- rspec_configured_files_to_run: normalize discovered spec paths against the root cwd instead of the nearest ancestor .rspec. In stacked monorepos (root .rspec aggregating gems/*/spec via --pattern, where each gem also has its own .rspec), the nearest-ancestor walk stripped aggregated specs to bare member-relative spec/... paths that do not exist at the root, crashing parallel_tests File.stat during group sizing and aborting the whole run. Regression introduced in 3.2.13.

- Fix a teardown race that intermittently dropped a worker's results. The exit-watcher thread previously signaled process exit as soon as the child was reaped, before the stdout/stderr readers had drained the pipe. Under CI contention handle_messages could reach process_count exits and stop while that worker's rows were still queued behind the exit signal, so they were never reported. Symptom was a nested run reporting "1 example, 0 failures" instead of "4 examples, 0 failures, 3 pending", with which worker vanished varying run to run (spec/integration/multi_process_spec.rb failed at :46 on one run and :52-54 on the next). Readers are now drained to EOF before the watcher signals exit, and the exit/error messages are a deduped fallback for a reader force-stopped before EOF. Drain uses one shared monotonic deadline across both streams (READER_DRAIN_TIMEOUT) so a wedged pipe whose write end stays open cannot double teardown time or hang; force-stop still closes the pipe and kills the reader as before.

- Fix spec discovery returning absolute paths on Windows, which crashed parallel_tests' File.stat during group sizing. rspec_configured_files_to_run made discovered paths relative to the cwd with a string prefix check. On Windows the cwd and the discovered files can name the same directory with two different spellings: Dir.pwd and ENV["TEMP"] report the 8.3 short name (C:/Users/RUNNER~1/AppData/Local/Temp) while Dir.glob, which RSpec uses to expand --pattern, reports the long name (C:/Users/runneradmin/AppData/Local/Temp). The prefix therefore never matched and the absolute temp path leaked through. File.realpath does not expand 8.3 short names, so canonicalizing first cannot reconcile the two spellings, and Pathname#relative_path_from returns nonsense such as "../../../../../runneradmin/...". The same class of mismatch arises from a symlinked ancestor on any platform, e.g. a Dir.pwd of /var/home/u/proj against a path spelled /home/u/proj/... Discovered paths are now made relative by walking up from the file and comparing each ancestor with File.identical?, which compares by filesystem identity (inode on Unix, file index on Windows) and so treats every spelling of one directory as equal. Extracted as TurboTests::Utils::Paths.relative_from/.within?.

- [kc] license-eye-workflow-retry: The Apache SkyWalking Eyes workflow retries the license check once before failing. The pinned `apache/skywalking-eyes/dependency` action is a composite that builds license-eye from source on every run, and its own dependency cache is broken upstream: `dependency/action.yml` passes `cache-dependency-path: ${{ github.action_path }}/go.sum`, but `go.sum` lives at the action's repository root rather than in `dependency/` (404 versus 200). setup-go therefore logs "Restore cache failed: Some specified paths were not resolved", the module cache never restores, and each run re-downloads roughly 35 Go modules and re-runs `make`. Every run is consequently exposed to a transient `proxy.golang.org` error — one such run failed with `stream error: stream ID 133; INTERNAL_ERROR; received from peer` after eleven consecutive successes. The retry follows the existing `[Attempt 1]`/`[Attempt 2]` idiom used by the Ruby matrix workflows.

## [3.2.13] - 2026-10-01

- TAG: [v3.2.13][3.2.13t]
- COVERAGE: 96.83% -- 917/947 lines in 10 files
- BRANCH COVERAGE: 84.59% -- 247/292 branches in 10 files
- 36.36% documented

### Changed

- [kc] kettle-jem/prepare: updated 15 project files:
  - dependencies (15)
- [kc] kettle-jem/template: updated 35 project files:
  - code and tests (2)
  - dependencies (1)
  - other (3)
  - workflows (29)

- Documented runtime and platform support tiers, including the TruffleRuby single-worker CI exception and skipped process-spec groups.

### Fixed

- Cap the TruffleRuby 23.0 compatibility workflow at one test worker after an intermittent parallel-run hang; maintained runtimes retain parallel test coverage.

## [3.2.12] - 2026-09-26

- TAG: [v3.2.12][3.2.12t]
- COVERAGE: 96.83% -- 917/947 lines in 10 files
- BRANCH COVERAGE: 84.59% -- 247/292 branches in 10 files
- 36.36% documented

### Changed

- [kc] kettle-jem/prepare: updated 7 project files:
  - dependencies (7)

- [kc] kettle-jem/template: updated 33 project files:
  - code and tests (2)
  - other (1)
  - workflows (30)

### Fixed

- Windows runs use size-based worker grouping and skip the runtime logger that requires file locking.

## [3.2.11] - 2026-09-23

- TAG: [v3.2.11][3.2.11t]
- COVERAGE: 96.83% -- 916/946 lines in 10 files
- BRANCH COVERAGE: 84.83% -- 246/290 branches in 10 files
- 36.36% documented

### Changed

- Current MRI CI now exercises turbo_tests2 through kettle-test on Ubuntu, macOS, and Windows.

- [kc] kettle-jem/prepare: updated 11 project files:
  - dependencies (11)

- [kc] kettle-jem/template: updated 5 project files:
  - code and tests (1)
  - dependencies (2)
  - other (1)
  - workflows (1)

### Added

- kettle-jem-template-20260913-001 - Templating now also surfaces a review
  entry in `dependency_conflicts.resolve` when a direct development
  dependency doesn't support one or more of this project's declared
  `engines:` and has no template-managed modular home (e.g. `sqlite3` on
  `jruby`). Review each entry and pick a resolution per the project's own
  engine support needs.

### Fixed

- The multi-process integration summary assertion now supports RSpec's Ruby 3.0-compatible pending-example totals.

- Windows turbo_tests2 workers now invoke Bundler through RubyGems using the
  Ruby executable and Bundler's resolved executable path, avoiding direct
  execution of the Windows command shim from `BUNDLE_BIN_PATH`.

## [3.2.10] - 2026-09-15

- TAG: [v3.2.10][3.2.10t]
- COVERAGE: 96.79% -- 906/936 lines in 10 files
- BRANCH COVERAGE: 84.86% -- 241/284 branches in 10 files
- 36.73% documented

## [3.2.9] - 2026-09-13

- TAG: [v3.2.9][3.2.9t]
- COVERAGE: 96.79% -- 905/935 lines in 10 files
- BRANCH COVERAGE: 84.75% -- 239/282 branches in 10 files
- 36.73% documented

### Fixed

- Workers that exit unsuccessfully before reporting any results (for example
  after crashing while loading) are now reported as errors outside of examples,
  instead of silently dropping out of the summary.
- JSON rows are serialized with `JSON.generate`, so ActiveSupport's `#to_json`
  override (which fails for ActiveSupport < 8.1 with json >= 3.0) can no longer
  crash workers.

## [3.2.8] - 2026-09-11

- TAG: [v3.2.8][3.2.8t]
- COVERAGE: 96.75% -- 892/922 lines in 10 files
- BRANCH COVERAGE: 84.98% -- 232/273 branches in 10 files
- 36.73% documented

### Added

- Support TURBO_TESTS2_MAX_PROCESSES as an orchestration process ceiling.

### Changed

- [kc] kettle-jem/prepare: updated 8 project files:
  - dependencies (8)

- [kc] kettle-jem/template: updated 5 project files:
  - code and tests (1)
  - dependencies (3)
  - other (1)

## [3.2.7] - 2026-08-29

- TAG: [v3.2.7][3.2.7t]
- COVERAGE: 96.83% -- 885/914 lines in 10 files
- BRANCH COVERAGE: 85.50% -- 230/269 branches in 10 files
- 36.73% documented

### Added

- Added `--no-rake-hooks` to run without loading a discoverable Rakefile or
  invoking the `turbo_tests2:setup` and `turbo_tests2:cleanup` hooks.

### Changed

- [kc] kettle-jem/prepare: updated 40 project files:
  - configuration (1)
  - dependencies (35)
  - other (4)
- [kc] kettle-jem/template: updated 6 project files:
  - code and tests (1)
  - dependencies (2)
  - other (2)
  - workflows (1)

### Fixed

- Running `turbo_tests2` no longer requires a Rakefile merely because the
  `rake` gem is installed; Rake hooks are skipped when no Rakefile is
  discoverable.

## [3.2.6] - 2026-08-13

- TAG: [v3.2.6][3.2.6t]
- COVERAGE: 96.81% -- 880/909 lines in 10 files
- BRANCH COVERAGE: 85.17% -- 224/263 branches in 10 files
- 36.73% documented

### Changed

- [kc] kettle-jem/prepare: updated 11 project files:
  - dependencies (11)

- [kc] kettle-jem/template: updated 7 project files:
  - code and tests (1)
  - configuration (1)
  - dependencies (1)
  - documentation (1)
  - other (3)

## [3.2.5] - 2026-08-08

- TAG: [v3.2.5][3.2.5t]
- COVERAGE: 96.81% -- 880/909 lines in 10 files
- BRANCH COVERAGE: 85.17% -- 224/263 branches in 10 files
- 36.73% documented

### Changed

- kettle-jem-template-20260801-001 - Generated README gem dashboard links now
  use ClickGems instead of BestGems.

### Fixed

- kettle-jem-template-20260801-002 - Generated RSpec helpers now normalize
  managed configuration block bindings structurally, preventing mixed block
  parameter names from producing invalid configuration after a merge.
- kettle-jem-template-20260801-003 - Generated project metadata and
  documentation now normalize configured underscore hostnames to valid
  hyphenated hostnames.
- kettle-jem-template-20260801-004 - Generated organization README logos now
  use GitHub's stable organization avatar endpoint instead of assuming a
  matching Galtzo-hosted asset exists.

- kettle-jem-template-20260802-001 - Devcontainer JSON files now merge as JSONC,
  preserving comments and trailing commas during template updates.

## [3.2.4] - 2026-07-31

- TAG: [v3.2.4][3.2.4t]
- COVERAGE: 96.81% -- 880/909 lines in 10 files
- BRANCH COVERAGE: 85.17% -- 224/263 branches in 10 files
- 36.73% documented

### Added

- kettle-jem-template-20260727-001 - Spec harness documentation now lists the
  RSpec helpers provided by `kettle-test`.

- kettle-jem-template-20260729-005 - Gemspec metadata now publishes this
  project's RubyForum tag as `mailing_list_uri`, and support docs link to the
  tagged RubyForum community alongside Discord.

### Changed

- kettle-jem-template-20260728-001 - Generated Ruby workflows now use clearer
  setup-ruby-flash planning and can prepare appraisal-only jobs without
  installing the main Gemfile bundle.

### Fixed

- kettle-jem-template-20260728-002 - Generated RuboCop configs now ignore the
  same `gemfiles/vendor/bundle` tree as `.gitignore`, so vendored dependency
  installs are not reported as project lint debt.
- kettle-jem-template-20260728-003 - Generated dep-heads workflows now run
  TruffleRuby jobs with current RubyGems and Bundler, avoiding setup failures
  before the test suite starts.

- kettle-jem-template-20260728-004 - Generated dep-heads workflows now use the
  setup-ruby Bundler install path for direct appraisal Gemfiles, avoiding rv
  lockfile parser failures on Git and path dependencies.

- kettle-jem-template-20260728-005 - VersionGem bootstrap now creates the
  missing canonical version spec when a project only has shim namespace version
  specs.

- kettle-jem-template-20260730-001 - Gemspec package file enumeration now runs
  relative to the gemspec directory, so packaged template assets are included
  even when the gemspec is loaded from another working directory.

## [3.2.3] - 2026-07-26

- TAG: [v3.2.3][3.2.3t]
- COVERAGE: 96.81% -- 880/909 lines in 10 files
- BRANCH COVERAGE: 85.17% -- 224/263 branches in 10 files
- 36.73% documented

### Added

- Documentation linting now has its generated `yard-lint` dependency and severity config available in the local bundle.

- kettle-jem-template-20260726-001 - Projects now include YARD lint
  configuration and documentation dependencies so documentation issues fail
  before generated docs are refreshed.

### Fixed

- Worker stdout that happens to contain `RSPEC_FORMATTER_OUTPUT_ID` is now kept
  as ordinary output instead of being parsed as an internal formatter message.
- kettle-jem-template-20260726-002 - Generated version files now document their
  version namespace and constants, reducing warning-only YARD lint output.

- kettle-jem-template-20260726-003 - Coverage upload steps now treat Coveralls,
  QLTY, and Codecov as optional, so provider outages do not fail CI when local
  coverage thresholds still pass.

### Changed

- README guidance now distinguishes the `TurboTests` namespace from the
  published `turbo_tests2` gem and executable names, and its Rake/SimpleCov
  examples now use `turbo_tests2` task filenames while keeping SimpleCov's
  default `coverage/` base directory.

## [3.2.2] - 2026-07-25

- TAG: [v3.2.2][3.2.2t]
- COVERAGE: 96.88% -- 869/897 lines in 10 files
- BRANCH COVERAGE: 84.44% -- 217/257 branches in 10 files
- 34.69% documented

### Changed

- The `turbo_tests2` executable startup header is now shown only when
  `--verbose` is passed; `-v` and `--version` still print just the executable
  version and exit.

- kettle-jem-template-20260725-002 - Generated gemspec templates now include
  `anonymous_loader` as a development dependency, and version specs use it to
  execute generated `version.rb` files for coverage without redefining package
  constants. Managed version specs are removed when `version_gem` is disabled
  or incompatible with the project's runtime Ruby floor.

## [3.2.1] - 2026-07-25

- TAG: [v3.2.1][3.2.1t]
- COVERAGE: 96.88% -- 869/897 lines in 10 files
- BRANCH COVERAGE: 84.44% -- 217/257 branches in 10 files
- 34.69% documented

### Changed

- The `turbo_tests2` executable now supports `-v` / `--version` and prints a
  standard startup header on normal runs.

- kettle-jem-template-20260716-002 - Generated gemspec manifests now ship fewer
  repository-only files by default to reduce downstream distro packaging churn.
- kettle-jem-template-20260720-002 - Generated development Gemfiles now use the
  released `tree_sitter_language_pack` gem 1.13.3 or newer by default.
- kettle-jem-template-20260720-003 - Generated StructuredMerge Git diff driver
  config now uses the installed `smorg-rb` Ruby driver name.
- kettle-jem-template-20260720-005 - Generated README Support & Community rows
  now include a RubyForum help badge.
- kettle-jem-template-20260725-001 - Generated JRuby and TruffleRuby workflow
  files now run when pull request head branches start with `feature/release`,
  so release CI monitoring does not report intentionally skipped engine
  workflows as failures.

### Fixed

- Worker commands now drop project `.rspec` presentation formatter and output
  options after preserving the behavioral options needed by each shard,
  preventing direct-RSpec formatter output from being replayed alongside the
  turbo summary.
- Runtime-based runs now silence the preliminary sizing probe, so
  `Using recorded test runtime` is printed once by the actual grouping pass.

## [3.2.0] - 2026-07-18

- TAG: [v3.2.0][3.2.0t]
- COVERAGE: 96.88% -- 869/897 lines in 10 files
- BRANCH COVERAGE: 84.44% -- 217/257 branches in 10 files
- 34.69% documented

### Added

- `--count` is now accepted as an alias for `-n`, matching the
  `parallel_tests` process-count option while keeping the existing
  `-w` / `--workers` aliases.
- Documented the supported `parallel_tests` option subset and clarified that
  unsupported flags are not blindly passed through after `--`.
- Added `--worker-output MODE` and `TURBO_TESTS2_WORKER_OUTPUT` support for
  selecting raw worker stdout/stderr handling: `warnings`, `stream`, `buffered`,
  or `quiet`.
- `--group-by runtime|filesize|found` is now parsed explicitly and mapped to
  `parallel_tests` grouping modes, including when supplied after the
  compatibility `--` separator.
- `--allowed-missing PERCENT` and `--unknown-runtime SECONDS` are now parsed
  explicitly and mapped to `parallel_tests` runtime grouping tuning options,
  including when supplied after the compatibility `--` separator.

### Changed

- Pull request engine workflows now keep JRuby and TruffleRuby coverage
  available via branch opt-in prefixes: `jruby/*` runs JRuby workflows,
  `truffleruby/*` runs TruffleRuby workflows, and `engines/*` runs all engine
  workflows. Other pull request branches continue to run MRI checks without the
  alternate engine jobs.
- The delayed documentation formatter spec now lives under fixtures so the
  normal suite does not pay its fixed load-time delay.

### Fixed

- Successful non-verbose runs now surface warning and deprecation lines emitted
  as raw worker stdout/stderr without dumping all buffered worker output.
- `heads.yml` and `dep-heads.yml` now gate JRuby and TruffleRuby PR coverage
  at the job level, so non-matching PR branches skip those engine jobs before a
  runner is provisioned.
- Direct `turbo_tests2` runs now refresh the default
  `tmp/turbo_rspec_runtime.log` timing log, and `--runtime-log` writes the
  requested timing log even when the run groups by filesize.
- `--only-group GROUP_INDEX[,GROUP_INDEX]` is now parsed explicitly and runs
  only the selected 1-based `parallel_tests` group index(es), using filesize
  grouping by default for selected-group reruns.
- `--pattern PATTERN` is now parsed explicitly and mapped to `parallel_tests`
  file discovery instead of being treated as a spec file when supplied after
  `--`.
- `--exclude-pattern PATTERN` is now parsed explicitly and mapped to
  `parallel_tests` file discovery instead of being treated as a spec file when
  supplied after `--`.

## [3.1.14] - 2026-07-17

- TAG: [v3.1.14][3.1.14t]
- COVERAGE: 97.30% -- 758/779 lines in 10 files
- BRANCH COVERAGE: 88.26% -- 188/213 branches in 10 files
- 35.11% documented

### Fixed

- Worker commands now override RSpec's default options file, then explicitly
  pass filtered project `.rspec` options. File-discovery options such as
  `--pattern` are dropped after `turbo_tests2` has already selected each shard,
  preventing aggregate suite patterns from making every worker run the full
  suite while preserving options like `--require spec_helper`.

## [3.1.13] - 2026-07-16

- TAG: [v3.1.13][3.1.13t]
- COVERAGE: 97.50% -- 741/760 lines in 10 files
- BRANCH COVERAGE: 88.35% -- 182/206 branches in 10 files
- 35.87% documented

### Fixed

- Duplicate RSpec `Run options:` messages from parallel workers are now
  collapsed so they no longer interrupt progress formatter output repeatedly.

## [3.1.12] - 2026-07-16

- TAG: [v3.1.12][3.1.12t]
- COVERAGE: 97.04% -- 722/744 lines in 10 files
- BRANCH COVERAGE: 85.50% -- 171/200 branches in 10 files
- 35.87% documented

### Fixed

- `file:line` RSpec selectors are now supported when passed to `turbo_tests2`;
  files are grouped by real path and workers receive the original line-filtered
  selectors.

## [3.1.11] - 2026-07-16

- TAG: [v3.1.11][3.1.11t]
- COVERAGE: 97.37% -- 704/723 lines in 10 files
- BRANCH COVERAGE: 88.42% -- 168/190 branches in 10 files
- 36.67% documented

### Fixed

- No-argument runs once again discover the default `spec` tree while still
  honoring `.rspec` pattern overrides.

- Default RSpec file discovery now uses Ruby 2.4-compatible path handling.

## [3.1.10] - 2026-07-15

- TAG: [v3.1.10][3.1.10t]
- COVERAGE: 97.65% -- 706/723 lines in 10 files
- BRANCH COVERAGE: 88.95% -- 169/190 branches in 10 files
- 36.67% documented

### Fixed

- No-argument runs now use RSpec configuration for file discovery, including
  `.rspec` `--pattern` settings, instead of assuming a top-level `spec/`
  directory.

## [3.1.9] - 2026-07-14

- TAG: [v3.1.9][3.1.9t]
- COVERAGE: 97.60% -- 692/709 lines in 10 files
- BRANCH COVERAGE: 89.13% -- 164/184 branches in 10 files
- 37.08% documented

### Fixed

- Buffered non-RSpec worker stdout/stderr so successful parallel runs no longer
  leak interleaved coverage formatter output, while still reporting a single
  concise coverage summary.
- Prevented invalid UTF-8 bytes in worker output from crashing the parent
  runner on JRuby after the underlying RSpec examples pass.

## [3.1.8] - 2026-07-14

- TAG: [v3.1.8][3.1.8t]
- COVERAGE: 97.40% -- 636/653 lines in 10 files
- BRANCH COVERAGE: 89.47% -- 136/152 branches in 10 files
- 37.08% documented

## [3.1.7] - 2026-07-11

- TAG: [v3.1.7][3.1.7t]
- COVERAGE: 97.40% -- 636/653 lines in 10 files
- BRANCH COVERAGE: 89.47% -- 136/152 branches in 10 files
- 37.08% documented

### Changed

- Clarified project metadata, README, and CLI help to describe `turbo_tests2`
  as an RSpec parallel runner built on `parallel_tests`.

### Fixed

- Fixed generated README metadata backticks around `turbo_tests2` in the
  package description.

## [3.1.6] - 2026-07-02

- TAG: [v3.1.6][3.1.6t]
- COVERAGE: 97.40% -- 636/653 lines in 10 files
- BRANCH COVERAGE: 89.47% -- 136/152 branches in 10 files
- 37.08% documented

### Fixed

- Package configured license files in gem release file lists.

## [3.1.5] - 2026-06-23

- TAG: [v3.1.5][3.1.5t]
- COVERAGE: 97.09% -- 634/653 lines in 10 files
- BRANCH COVERAGE: 88.82% -- 135/152 branches in 10 files
- 37.08% documented

### Added

- Added support for JRuby 10.1 and TruffleRuby 34.0.

### Changed

- Retemplated project metadata and CI/development automation with `kettle-jem` v7.0.0.

### Fixed

- Fixed subprocess coverage setup for SimpleCov v1 by starting coverage
  explicitly in the spawn shim and detecting active coverage via Ruby's
  `Coverage.running?` API.
- Fixed SimpleCov boot order so kettle-soup-cover formatter configuration loads
  after SimpleCov finishes requiring its defaults.

- Added `PARALLEL_PID_FILE` to `turbo_tests2 fan` worker environments so
  SimpleCov parallel result collation does not fail when workers inherit
  `PARALLEL_TEST_GROUPS`.
- Made CLI integration specs assert combined stdout/stderr output so older
  Ruby engines that emit warnings or RSpec load errors on stderr are covered.
- Relaxed CLI load-error detail expectations only on TruffleRuby, where some
  supported versions exit nonzero but omit the RSpec load-error summary.

## [3.1.4] - 2026-06-17

- TAG: [v3.1.4][3.1.4t]
- COVERAGE: 94.33% -- 666/706 lines in 16 files
- BRANCH COVERAGE: 79.11% -- 125/158 branches in 16 files
- 37.08% documented

### Fixed

- Prevented parallel test runs from hanging when a worker process exits but its
  stdout or stderr pipe remains open, a failure mode observed on JRuby
  current/head jobs.

- Ensured worker stdout/stderr reader threads are force-stopped after worker
  process exit if an engine keeps them blocked after pipe closure, fixing
  TruffleRuby 25.0 CI failures in the worker pipe cleanup regression spec.

## [3.1.3] - 2026-06-14

- TAG: [v3.1.3][3.1.3t]
- COVERAGE: 94.62% -- 651/688 lines in 16 files
- BRANCH COVERAGE: 79.33% -- 119/150 branches in 16 files
- 37.08% documented

### Fixed

- Restored `docs/CNAME` so the generated documentation site keeps its custom domain.

## [3.1.2] - 2026-06-08

- TAG: [v3.1.2][3.1.2t]
- COVERAGE: 94.62% -- 651/688 lines in 16 files
- BRANCH COVERAGE: 79.33% -- 119/150 branches in 16 files
- 37.08% documented

### Fixed

- `turbo_tests2` now generates and reports a global random seed by default,
  passes it to every worker process, and supports `--order defined` /
  `--no-random` for ordered runs without a seed.
- Worker PID cleanup now uses the `parallel_tests` pid file path captured when the subprocess starts, avoiding JRuby failures after the pid-file environment is restored.

## [3.1.1] - 2026-06-02

- TAG: [v3.1.1][3.1.1t]
- COVERAGE: 94.63% -- 634/670 lines in 16 files
- BRANCH COVERAGE: 78.17% -- 111/142 branches in 16 files
- 36.78% documented

### Fixed

- The CLI now honors documented `turbo_tests2:setup` and `turbo_tests2:cleanup`
  Rake hooks, while still falling back to legacy `turbo_tests:*` hooks.
- Worker processes now receive the full `parallel_tests` environment metadata, so SimpleCov
  defers minimum coverage enforcement to the combined final result instead of checking each
  shard independently.

- Restored Ruby 2.4 compatibility for worker wait-thread cleanup.
- The coverage workflow now runs `kettle-test` through direct RSpec execution,
  so hard coverage thresholds are checked against the complete suite result
  while other gems can still use `turbo_tests2` under `kettle-test`.

## [3.1.0] - 2026-05-28

- TAG: [v3.1.0][3.1.0t]
- COVERAGE: 95.01% -- 609/641 lines in 16 files
- BRANCH COVERAGE: 77.54% -- 107/138 branches in 16 files
- 36.78% documented

### Added

- `-w` / `--workers` aliases for `-n`, matching the worker-count terminology used by other
  parallel test runners.
- `turbo_tests2 fan`, a generic worker fan-out command that runs an arbitrary command once per
  worker with `TEST_ENV_NUMBER` and `PARALLEL_TEST_GROUPS` set.
- `--example-status-log FILE`, which converts RSpec example-status persistence data into a
  `parallel_tests`-compatible runtime log so grouping can use example-level timing history.

### Changed

- Worker subprocess JSON now forwards RSpec deprecation notifications to the parent reporter.
- Worker subprocess JSON now forwards RSpec profile output to the parent reporter.
- Fail-fast runs now report spec groups that were stopped before execution.
- Interrupted runs now report spec groups that had not finished before shutdown.

### Fixed

- Reconstructed failure backtraces now filter internal `turbo_tests2` frames.
- Coverage was refreshed by adding focused specs for the new CLI, reporting, formatter, and
  grouping behaviors.

- RSpec deprecation notification reconstruction now uses the public `from_hash` API so CI passes
  with RSpec versions where `.new` is private.
- The shim command result object no longer depends on `Struct#keyword_init`, restoring Ruby 2.4
  compatibility.
- Backtrace output specs now accept JRuby 9.2's legacy `block in <main>` frame wording.
- GitHub Actions test jobs now force `kettle-test` to use its direct RSpec runner so coverage
  aggregation remains stable while testing `turbo_tests2` itself.
- GitHub Actions appraisal jobs now pass explicit parent-directory RSpec paths so direct RSpec
  runs execute the real suite instead of finding zero examples from `gemfiles/`.
- Spawned-process coverage setup now locates `.simplecov_spawn.rb` from the working directory
  instead of `Bundler.root`, so appraisal gemfiles do not point it at `gemfiles/`.
- The coverage workflow now uses the same hard coverage thresholds as local development.
- The dedicated coverage workflow now runs RSpec directly so coverage artifacts are written under
  the repository root for upload steps.
- Removed the advanced CodeQL workflow because GitHub CodeQL default setup is enabled and rejects
  SARIF uploads from advanced configurations.

### Security

- Refreshed pinned GitHub Action SHAs.
- Added checksums for the `v3.0.0` release artifacts.

## [3.0.0] - 2026-05-22

- TAG: [v3.0.0][3.0.0t]
- COVERAGE: 96.94% -- 538/555 lines in 17 files
- BRANCH COVERAGE: 90.35% -- 103/114 branches in 17 files
- 37.97% documented

### Added

- Initial release

[Unreleased]: https://github.com/galtzo-floss/turbo_tests2/compare/v4.0.4...HEAD
[4.0.4]: https://github.com/galtzo-floss/turbo_tests2/compare/v4.0.3...v4.0.4
[4.0.4t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v4.0.4
[4.0.3]: https://github.com/galtzo-floss/turbo_tests2/compare/v4.0.2...v4.0.3
[4.0.3t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v4.0.3
[4.0.2]: https://github.com/galtzo-floss/turbo_tests2/compare/v4.0.1...v4.0.2
[4.0.2t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v4.0.2
[4.0.1]: https://github.com/galtzo-floss/turbo_tests2/compare/v4.0.0...v4.0.1
[4.0.1t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v4.0.1
[4.0.0]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.17...v4.0.0
[4.0.0t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v4.0.0
[3.2.17]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.16...v3.2.17
[3.2.17t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.17
[3.2.16]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.15...v3.2.16
[3.2.16t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.16
[3.2.15]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.14...v3.2.15
[3.2.15t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.15
[3.2.14]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.13...v3.2.14
[3.2.14t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.14
[3.2.13]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.12...v3.2.13
[3.2.13t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.13
[3.2.12]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.11...v3.2.12
[3.2.12t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.12
[3.2.11]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.10...v3.2.11
[3.2.11t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.11
[3.2.10]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.9...v3.2.10
[3.2.10t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.10
[3.2.9]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.8...v3.2.9
[3.2.9t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.9
[3.2.8]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.7...v3.2.8
[3.2.8t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.8
[3.2.7]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.6...v3.2.7
[3.2.7t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.7
[3.2.6]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.5...v3.2.6
[3.2.6t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.6
[3.2.5]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.4...v3.2.5
[3.2.5t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.5
[3.2.4]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.3...v3.2.4
[3.2.4t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.4
[3.2.3]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.2...v3.2.3
[3.2.3t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.3
[3.2.2]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.1...v3.2.2
[3.2.2t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.2
[3.2.1]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.2.0...v3.2.1
[3.2.1t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.1
[3.2.0]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.14...v3.2.0
[3.2.0t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.2.0
[3.1.14]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.13...v3.1.14
[3.1.14t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.14
[3.1.13]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.12...v3.1.13
[3.1.13t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.13
[3.1.12]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.11...v3.1.12
[3.1.12t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.12
[3.1.11]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.10...v3.1.11
[3.1.11t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.11
[3.1.10]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.9...v3.1.10
[3.1.10t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.10
[3.1.9]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.8...v3.1.9
[3.1.9t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.9
[3.1.8]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.7...v3.1.8
[3.1.8t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.8
[3.1.7]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.6...v3.1.7
[3.1.7t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.7
[3.1.6]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.5...v3.1.6
[3.1.6t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.6
[3.1.5]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.4...v3.1.5
[3.1.5t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.5
[3.1.4]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.3...v3.1.4
[3.1.4t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.4
[3.1.3]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.2...v3.1.3
[3.1.3t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.3
[3.1.2]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.1...v3.1.2
[3.1.2t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.2
[3.1.1]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.1.0...v3.1.1
[3.1.1t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.1
[3.1.0]: https://github.com/galtzo-floss/turbo_tests2/compare/v3.0.0...v3.1.0
[3.1.0t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.1.0
[3.0.0]: https://github.com/galtzo-floss/turbo_tests2/compare/7d4064e5b8acc2f53929fccf7be3eb63f8a9f140...v3.0.0
[3.0.0t]: https://github.com/galtzo-floss/turbo_tests2/releases/tag/v3.0.0
