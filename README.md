<a href="https://github.com/galtzo-floss/turbo_tests2"><img alt="turbo_tests2 Logo by Aboling0, CC BY-SA 4.0" src="https://logos.galtzo.com/assets/images/galtzo-floss/turbo_tests2/avatar-128px.svg" width="20%" align="right"/></a>

# 🚀 turbo_tests2 / TurboTests

[![Version][👽versioni]][👽version] [![Ruby Users Forum][✉️ruby-forum-top-img]][✉️ruby-forum] [![GitHub tag (latest SemVer)][⛳️tag-img]][⛳️tag] [![License: MIT][📄license-img]][📄license] [![Total downloads][👽dl-ranki]][👽dl-rank] [![CodeCov Test Coverage][🏀codecovi]][🏀codecov] [![Coveralls Test Coverage][🏀coveralls-img]][🏀coveralls] [![QLTY Test Coverage][🏀qlty-covi]][🏀qlty-cov] [![QLTY Maintainability][🏀qlty-mnti]][🏀qlty-mnt] [![CI Heads][🚎3-hd-wfi]][🚎3-hd-wf] [![CI Runtime Dependencies @ HEAD][🚎12-crh-wfi]][🚎12-crh-wf] [![CI Current][🚎11-c-wfi]][🚎11-c-wf] [![CI Truffle Ruby][🚎9-t-wfi]][🚎9-t-wf] [![CI JRuby][🚎10-j-wfi]][🚎10-j-wf] [![Deps Locked][🚎13-🔒️-wfi]][🚎13-🔒️-wf] [![Deps Unlocked][🚎14-🔓️-wfi]][🚎14-🔓️-wf] [![CI Test Coverage][🚎2-cov-wfi]][🚎2-cov-wf] [![CI Style][🚎5-st-wfi]][🚎5-st-wf] [![Apache SkyWalking Eyes License Compatibility Check][🚎15-🪪-wfi]][🚎15-🪪-wf] [![Duel][⚔️duel-img]][⚔️duel]

`if ci_badges.map(&:color).detect { it != "green"}` ☝️ [let me know on Discord][✉️discord-invite] or [RubyForum][✉️ruby-forum], as I may have missed the notification.

`if ci_badges.map(&:color).all? { it == "green"}` 👇️ send money so I can do more of this. FLOSS maintenance is now my full-time job.

[![OpenCollective Backers][🖇osc-backers-i]][🖇osc-backers] [![OpenCollective Sponsors][🖇osc-sponsors-i]][🖇osc-sponsors] [![Sponsor Me on Github][🖇sponsor-img]][🖇sponsor] [![Liberapay Goal Progress][⛳liberapay-img]][⛳liberapay] [![Donate on PayPal][🖇paypal-img]][🖇paypal] [![Buy me a coffee][🖇buyme-small-img]][🖇buyme] [![Donate at ko-fi.com][🖇kofi-img]][🖇kofi]

<!-- kettle-sponsors:shields:start -->

<a href="#corporate-sponsorship"><img src="https://logos.galtzo.com/assets/images/sponsors/shield/github.svg" alt="services: GitHub"></a> <a href="#corporate-sponsorship"><img src="https://logos.galtzo.com/assets/images/sponsors/shield/healthsherpa.svg" alt="sponsor: HealthSherpa"></a> <a href="#corporate-sponsorship"><img src="https://logos.galtzo.com/assets/images/sponsors/shield/microsoft.svg" alt="compute: Microsoft"></a>

<!-- kettle-sponsors:shields:end -->

## 🌻 Synopsis <a href="https://discord.gg/3qme4XHNKN"><img alt="Galtzo FLOSS Logo by Aboling0, CC BY-SA 4.0" src="https://logos.galtzo.com/assets/images/galtzo-floss/avatar-128px.svg" width="8%" align="right"/></a> <a href="https://ruby-toolbox.com"><img alt="ruby-lang Logo, Yukihiro Matsumoto, Ruby Visual Identity Team, CC BY-SA 2.5" src="https://logos.galtzo.com/assets/images/ruby-lang/avatar-128px.svg" width="8%" align="right"/></a>

| Hard Fork Note                                                                                                                                                                                                                                                                                                                                                    |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| I ([@pboling](https://github.com/pboling)) discussed merging this project back into the original `turbo_tests` with [@ilyazub](https://github.com/ilyazub). Since then this project has diverged substantially (no `parallel_tests` dependency, new grouping and reporting architecture), so it is maintained as a separate gem/project, and a merge is unlikely. |

`turbo_tests2` is an RSpec parallel test runner. It uses [runtime_groups](https://github.com/galtzo-floss/runtime_groups) for process counts, pid bookkeeping, file grouping, and runtime balancing, then replaces interleaved worker output with incremental summarized RSpec reporting. Source code of this gem is based on [Discourse](https://github.com/discourse/discourse/blob/6b9784cf8a18636bce281a7e4d18e65a0cbc6290/lib/turbo_tests.rb) and [RubyGems](https://github.com/rubygems/rubygems/tree/390335ceb351668cd433bd5bb9823dd021f82533/bundler/tool) work in this area. As of v4.0.0 the `parallel_tests` dependency is gone; the CLI keeps compatibility with the `parallel_tests` grouping surface documented below.
The project namespace remains `TurboTests`; the published gem and executable are `turbo_tests2`.

Incremental summarized output doesn't [fit the vision](https://github.com/grosser/parallel_tests/issues/708) of the `parallel_tests` author, and [RSpec doesn't support built-in parallel testing yet](https://github.com/rspec/rspec-rails/issues/2104#issuecomment-658474900). Both issues remain open. Even if they are resolved, this gem is no longer just an output wrapper: it has dropped the `parallel_tests` dependency (v4.0.0) and owns its own runtime-based grouping, worker output modes, stall watchdog, live progress events, and SimpleCov/Rake integration. It targets RSpec only, not every framework supported by `parallel_tests`. It would only become unnecessary if RSpec itself gained equivalent incremental summarized output, runtime-balanced grouping, and these operational features.

### Runtime and Platform Support

Support tiers describe what this project's CI actually exercises, not what may
work in an untested environment:

- **Parallel support**: CI runs the test suite with multiple workers available.
- **Single-worker support**: CI runs the suite with one worker; parallel runner
  behavior is not validated for that combination.
- **Unsupported**: the engine/platform combination is not covered by CI and is
  not a project compatibility claim.

| Ruby engine/version                | Linux            | macOS            | Windows          | Notes                                                      |
| ---------------------------------- | ---------------- | ---------------- | ---------------- | ---------------------------------------------------------- |
| MRI 2.4-3.4                        | Parallel support | Unsupported      | Unsupported      | Versioned Ruby workflows run on Linux.                     |
| MRI current                        | Parallel support | Parallel support | Parallel support | Current Ruby workflow covers all three platforms.          |
| MRI head                           | Parallel support | Unsupported      | Unsupported      | CI is allowed to fail while Ruby is in development.        |
| JRuby 9.2-9.4                      | Parallel support | Unsupported      | Unsupported      | Versioned JRuby workflows run on Linux.                    |
| JRuby 10.0/current/head            | Parallel support | Unsupported      | Unsupported      | Experimental/current and head jobs are non-blocking in CI. |
| TruffleRuby 23.1                   | Parallel support | Unsupported      | Unsupported      | Experimental.                                              |
| TruffleRuby 24.2/25.0/33.0/current | Parallel support | Unsupported      | Unsupported      | Linux workflows run the suite with parallel workers.       |

The Windows current-Ruby job runs in parallel, but runtime-log recording is
disabled there because the runtime logger needs file locking that Windows does
not provide reliably (`record_runtime = !Gem.win_platform?`); see below.

TruffleRuby 22.3, 23.0 and TruffleRuby-head are not listed because no workflow
covers them. `heads.yml` runs `ruby-head` and `jruby-head` only, and
`dep-heads.yml` runs the released `truffleruby` engine against head-of-branch
dependencies, which is not a head engine build.

### Why incremental output?

`parallel_tests` is great, but parallel RSpec output is hard to read:

```bash

$ bundle exec rake parallel_tests:spec[^spec/search]
.................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................

Finished in 1 minute 6.92 seconds (files took 6.95 seconds to load)
2616 examples, 0 failures

.........................................................................................................................................F........................................................................................................................................F..............................................................................................................................................................................................................................................................................................

Finished in 1 minute 35.05 seconds (files took 6.26 seconds to load)
2158 examples, 2 failures

.................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................

Finished in 1 minute 35.05 seconds (files took 6.26 seconds to load)
2158 examples, 0 failures
```

`turbo_tests2` output looks like regular `rspec`:

```bash
$ bundle exec turbo_tests2
..........................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................F........................................................................................................................................F..............................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................

Finished in 2 minute 25.15 seconds (files took 0 seconds to load)
6873 examples, 2 failures
```

## ✨ Installation

Install the gem and add to the application's Gemfile by executing:

```console
bundle add turbo_tests2
```

If bundler is not being used to manage dependencies, install the gem by executing:

```console
gem install turbo_tests2
```

## ⚙️ Configuration

`turbo_tests2` ships the `turbo_tests2` executable by default.

If you want an opt-in compatibility command for a specific project, generate a local shim:

```bash
$ bundle exec turbo_tests2 shim install
Installed turbo_tests shim at bin/turbo_tests.
```

That creates `bin/turbo_tests`, which delegates to `bundle exec turbo_tests2 "$@"`.
Remove it with:

```bash
$ bundle exec turbo_tests2 shim remove
Removed turbo_tests shim at bin/turbo_tests.
```

Create test databases

```bash
$ bundle exec turbo_tests2 --create
```

## 🔧 Basic Usage

Show help:

```bash
$ bundle exec turbo_tests2 -h
Usage: turbo_tests2 [options]

[optional] Only selected files & folders:
  turbo_tests2 spec/bar spec/baz/xxx_spec.rb

Options:
    -n, --count [PROCESSES]          How many processes to use, default: available CPUs
    -w, --workers [PROCESSES]        Alias for -n, --count
    -r, --require PATH               Require a file.
    -f, --format FORMATTER           Choose a formatter. Available formatters: progress (p), documentation (d). Default: progress
    -t, --tag TAG                    Run examples with the specified tag.
    -o, --out FILE                   Write output to a file instead of $stdout
        --runtime-log FILE           Location of previously recorded test runtimes
        --example-status-log FILE    Use RSpec example status persistence timings for grouping
        --pattern PATTERN            Run spec files matching this regex pattern
        --exclude-pattern PATTERN    Exclude spec files matching this regex pattern
        --only-group GROUP_INDEX[,GROUP_INDEX]
                                      Run only the selected 1-based parallel_tests group index(es)
        --group-by MODE              Group files by runtime, filesize, or found order
        --allowed-missing PERCENT    Allowed percentage of missing runtimes for runtime grouping
        --unknown-runtime SECONDS    Runtime in seconds to assign files missing runtime history
    -v, --verbose                    More output
        --worker-output MODE         Raw worker output mode: warnings, stream, buffered, or quiet; env: TURBO_TESTS2_WORKER_OUTPUT
        --fail-fast=[N]
        --seed SEED                  Seed for RSpec
        --order ORDER                RSpec example order: random (default) or defined
        --no-random                  Run examples in defined order without passing a seed
        --create                     Create databases
        --print_failed_group         Prints group that had failures in it
        --no-rake-hooks              Do not load a Rakefile or invoke setup and cleanup hooks
        --nice                       execute test commands with low priority
```

By default, `turbo_tests2` generates one random RSpec seed, prints it, and passes
that same seed to every worker process. Use `--seed SEED` to replay a run, or
`--order defined` / `--no-random` when you want ordered examples without a seed.

`turbo_tests2` supports selected `parallel_tests` options explicitly. It does
not invoke the `parallel_tests` CLI directly, and it does not blindly pass
unknown `parallel_tests` flags through after `--`. Options after `--` are parsed
only when listed as supported below.

To select or exclude files matching a regex:

```bash
bundle exec turbo_tests2 -n 4 --pattern spec/system
bundle exec turbo_tests2 -n 4 --exclude-pattern spec/system
```

The compatibility separator also accepts supported options:

```bash
bundle exec turbo_tests2 -n 4 -- --pattern spec/system
bundle exec turbo_tests2 -n 4 -- --exclude-pattern spec/system
```

To rerun one or more selected 1-based groups from a prior parallel split:

```bash
bundle exec turbo_tests2 -n 4 --only-group 2
bundle exec turbo_tests2 -n 4 -- --only-group 1,3
```

To choose a supported `parallel_tests` grouping mode explicitly:

```bash
bundle exec turbo_tests2 -n 4 --group-by runtime
bundle exec turbo_tests2 -n 4 --group-by filesize
bundle exec turbo_tests2 -n 4 --group-by found
bundle exec turbo_tests2 -n 4 -- --group-by runtime
```

`runtime` grouping uses the configured runtime log. On platforms other than
Windows, `turbo_tests2` records runtimes by default. `filesize` and `found` do
not use runtime history for the initial split, but worker runtime recording
still runs so future runtime-based runs can use the updated log.

On Windows, default file discovery uses filesize grouping and runtime recording
is disabled because the runtime logger requires file locking that is not
supported reliably there. An existing runtime log can still be selected
explicitly with `--group-by runtime`, but Windows runs will not update it.

Runtime grouping also supports the explicit `parallel_tests` tuning flags
`--allowed-missing PERCENT` and `--unknown-runtime SECONDS`:

```bash
bundle exec turbo_tests2 -n 4 --group-by runtime --allowed-missing 25
bundle exec turbo_tests2 -n 4 --group-by runtime --unknown-runtime 0.5
bundle exec turbo_tests2 -n 4 -- --allowed-missing 25 --unknown-runtime 0.5
```

Selected group runs default to filesize grouping unless `--group-by` is
provided.

### Supported `parallel_tests` Options

| `parallel_tests` option                                                                                                                                                  | Status                        | `turbo_tests2` equivalent                  | Notes                                                                                                                                 |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------- | ------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------- |
| `-n`, `--count PROCESSES`                                                                                                                                                | Supported natively            | `-n`, `--count`; `-w`, `--workers` aliases | Parsed as a `turbo_tests2` option before any `--` separator.                                                                          |
| `-p`, `--pattern PATTERN`                                                                                                                                                | Supported                     | `--pattern PATTERN`                        | May be supplied before or after `--`; mapped to `parallel_tests` file discovery.                                                      |
| `--exclude-pattern PATTERN`                                                                                                                                              | Supported                     | `--exclude-pattern PATTERN`                | May be supplied before or after `--`; mapped to `parallel_tests` file discovery.                                                      |
| `--only-group GROUP_INDEX[,GROUP_INDEX]`                                                                                                                                 | Supported                     | `--only-group GROUP_INDEX[,GROUP_INDEX]`   | May be supplied before or after `--`; uses 1-based `parallel_tests` group indexes.                                                    |
| `--group-by runtime`                                                                                                                                                     | Supported                     | `--group-by runtime`                       | May be supplied before or after `--`; uses runtime-log grouping.                                                                      |
| `--group-by filesize`                                                                                                                                                    | Supported                     | `--group-by filesize`                      | May be supplied before or after `--`; groups by file size.                                                                            |
| `--group-by found`                                                                                                                                                       | Supported                     | `--group-by found`                         | May be supplied before or after `--`; keeps discovered file order.                                                                    |
| `--allowed-missing PERCENT`                                                                                                                                              | Supported                     | `--allowed-missing PERCENT`                | May be supplied before or after `--`; validates `0..100`.                                                                             |
| `--unknown-runtime SECONDS`                                                                                                                                              | Supported                     | `--unknown-runtime SECONDS`                | May be supplied before or after `--`; validates finite non-negative seconds.                                                          |
| `--runtime-log PATH`                                                                                                                                                     | Supported natively            | `--runtime-log FILE`                       | Parsed as a `turbo_tests2` option before any `--` separator.                                                                          |
| `--nice`                                                                                                                                                                 | Supported natively            | `--nice`                                   | Parsed as a `turbo_tests2` option before any `--` separator.                                                                          |
| `--fail-fast`                                                                                                                                                            | Supported natively            | `--fail-fast[=N]`                          | Uses `turbo_tests2` fail-fast handling and RSpec worker arguments.                                                                    |
| `--verbose`                                                                                                                                                              | Supported natively            | `-v`, `--verbose`                          | Enables `turbo_tests2` verbose output.                                                                                                |
| `--test-options`, `-o`                                                                                                                                                   | Not supported as pass-through | Use `turbo_tests2` RSpec-facing flags      | `turbo_tests2` exposes selected RSpec options directly, such as `--seed`, `--order`, `--no-random`, `--tag`, `--format`, and `--out`. |
| `--group-by default`, `steps`, `scenarios`                                                                                                                               | Not supported                 | None                                       | `turbo_tests2` targets RSpec file grouping, not every `parallel_tests` framework mode.                                                |
| `--single`, `--isolate`, `--isolate-n`                                                                                                                                   | Not supported                 | None                                       | No first-class mapping yet.                                                                                                           |
| `--specify-groups`                                                                                                                                                       | Not supported                 | None                                       | No first-class mapping yet.                                                                                                           |
| `-m`, `--multiply-processes`                                                                                                                                             | Not supported                 | None                                       | Use an explicit `-n`/`--count` value.                                                                                                 |
| `-e`, `--exec`, `--exec-args`, `--non-parallel`                                                                                                                          | Not supported                 | None                                       | `turbo_tests2` runs RSpec workers, not arbitrary command groups.                                                                      |
| `--suffix`, `--type`, `--ignore-tags`                                                                                                                                    | Not supported                 | None                                       | `turbo_tests2` currently targets RSpec.                                                                                               |
| `--serialize-stdout`, `--prefix-output-with-test-env-number`, `--combine-stderr`, `--quiet`, `--verbose-command`, `--verbose-process-command`, `--verbose-rerun-command` | Not supported                 | None                                       | `turbo_tests2` owns worker output collection and formatter reporting.                                                                 |
| `--no-symlinks`, `--allow-duplicates`, `--first-is-1`, `--highest-exit-status`, `--failure-exit-code`, `--test-file-limit`                                               | Not supported                 | None                                       | These need explicit design and tests before they can be accepted.                                                                     |

### Worker Output Modes

Raw worker stdout/stderr is separate from the parent process formatter output.
The progress dot parade is reconstructed from JSON formatter events and already
streams from the parent process as workers report examples. Use
`--worker-output MODE`, or `TURBO_TESTS2_WORKER_OUTPUT=MODE`, to choose how raw
worker stdout/stderr is handled. A CLI flag takes precedence over the
environment variable.

`TURBO_TESTS2_MAX_PROCESSES=N` supplies a non-zero integer process ceiling
when neither `--count` nor `--workers` is present. Positive values set an
absolute inclusive ceiling (intended for an outer orchestrator such as
`kettle-family` or resource-constrained CI); negative values subtract from the
default available processor count (`RuntimeGroups.process_count`, clamped to a
minimum of `1`) — e.g. `TURBO_TESTS2_MAX_PROCESSES=-2` leaves 2 cores free for
interactive local work. Explicit CLI process counts always take precedence, and
as with `--count`, the runner also caps the actual process count at the number
of discovered test groups.

| Mode       | Behavior                                                                                                                                  |
| ---------- | ----------------------------------------------------------------------------------------------------------------------------------------- |
| `warnings` | Default. Buffer raw worker output, print warning/deprecation lines after successful runs, and print full buffered raw output on failures. |
| `stream`   | Stream raw worker stdout/stderr immediately without enabling verbose command logging. Buffered output is not replayed at the end.         |
| `buffered` | Buffer raw worker output and print all buffered output after the run completes.                                                           |
| `quiet`    | Suppress raw worker output on successful runs. Failed runs still print buffered raw output.                                               |

Known coverage formatter chatter remains collapsed into the concise coverage
summary.

### Resource-Constrained CI (JVM Engines)

Worker parallelism is spawn-based, not fork-based: each worker is started as a
real subprocess (`Process.spawn` / `Open3.popen3`), never `Kernel#fork`. That
makes parallel workers engine-portable — MRI, JRuby, and TruffleRuby all run
the same spawn-based pool, and the default worker count is the machine's core
count (`Etc.nprocessors`) on every engine. There is no serial-only mode for
JVM engines unless you ask for one with `TURBO_TESTS2_MAX_PROCESSES=1`.

The cost of that portability on JVM engines is memory: each JRuby or
TruffleRuby worker is a full JVM subprocess, and JRuby defaults its heap to
one quarter of machine RAM. On a CI runner, `Etc.nprocessors` workers each
grabbing a quarter of RAM is a recipe for the kernel's OOM killer, which kills
workers **silently** — every worker stops messaging at once, and the stall
watchdog then reports total silence. This is a resource problem, not a
parallelism problem.

The fix is to run fewer, smaller workers. This is the canonical
resource-constrained setup, and the `kettle-jem` CI templates bake it into
every JRuby workflow they generate:

```bash
TURBO_TESTS2_MAX_PROCESSES=2 \
JRUBY_OPTS="-J-Xmx1280m" \
TURBO_TESTS2_WATCHDOG_SECONDS=1500 \
bundle exec turbo_tests2
```

Or in a GitHub Actions workflow:

```yaml
env:
  # Fewer, smaller JVM workers on constrained runners.
  TURBO_TESTS2_MAX_PROCESSES: 2
  # Cap each worker JVM's heap (JRuby default: 1/4 of runner RAM).
  JRUBY_OPTS: "-J-Xmx1280m"
  # JVM lanes are slow; give the watchdog room without hitting the job timeout.
  TURBO_TESTS2_WATCHDOG_SECONDS: 1500
```

Guidance:

- **Cap workers** (`TURBO_TESTS2_MAX_PROCESSES=2`) when each worker is a heavy
  process: JVM engines, large test suites, or shared/undersized runners. Two
  JVM workers still roughly halve wall-clock time versus one.
- **Cap the heap** (`JRUBY_OPTS="-J-Xmx1280m"`, or your engine's equivalent)
  so total memory is bounded regardless of runner size.
- **Raise the watchdog** (1500s) on slow engines: JIT warmup and heavy GC make
  silence windows longer, and you want the watchdog report, not the provider
  timeout, when something genuinely hangs.
- The same knobs apply to any engine where a worker process is expensive —
  the principle is: bound `workers × per-worker memory` under the runner's
  capacity.

### Stall watchdog

If the worker message queue goes silent — every worker alive but none
producing example/group messages — a run can otherwise hang until the CI
provider kills the job (GitHub Actions: 6 hours).

`TURBO_TESTS2_WATCHDOG_SECONDS=N` (integer, `0` = disabled) bounds that
silence. **Default is `900` as of 4.0.** (3.x defaulted to `0` — disabled —
with a one-time deprecation notice; set `0` to keep the old wait-forever
behavior.)

When the watchdog fires it kills the remaining worker processes, prints the
unfinished groups and worker pids, and fails the run.

Setting it:

```bash
TURBO_TESTS2_WATCHDOG_SECONDS=900 bundle exec turbo_tests2
```

Notes:

- The clock measures **silence across all workers**, not per-test duration.
  In parallel lanes any other worker finishing an example keeps the run
  alive; only serial lanes (`TURBO_TESTS2_MAX_PROCESSES=1`) can trip on a
  single long test. Raise the value there if you have legitimately long,
  silent tests.
- CI jobs that hang despite the watchdog will still hit the provider
  limit; also set `timeout-minutes` on the CI job. Locally, an outer
  supervisor (process watcher, container timeout) plays the same role.
- When the watchdog is disabled (`0`), a 900s silence prints a one-time
  provider-neutral notice: with the watchdog off, whatever outer process
  watcher exists — a CI job timeout, a container orchestrator, or a local
  supervisor — is what will eventually end a hung run, usually without a
  useful stall report. The notice also names the most common cause of total
  silence in a parallel lane (silently OOM-killed workers) and the fix (cap
  `workers x per-worker memory`).

`turbo_tests2` supports custom formatter such as Fuubar, but you might need to require it:

```bash
bundle exec turbo_tests2 -r fuubar -f Fuubar spec/whatever
```

### Live test progress events

Opt-in, off by default. Set `KETTLE_TEST_EVENTS=1` (also `true`/`yes`/`on`) and the
`turbo_tests2` parent process aggregates every worker's results and writes
[kettle-ndjson](https://github.com/kettle-dev/kettle-ndjson) `test_progress` events,
one JSON object per line, to stdout. It never emits one event per example.

```json
{"kind":"tick","source":"turbo_tests2","examples":120,"failures":1,"pending":2,"elapsed":8.31,"type":"test_progress","event_version":1}
{"kind":"failure","source":"turbo_tests2","examples":57,"failures":1,"pending":0,"elapsed":4.02,"location":"./spec/a_spec.rb:3","description":"A fails","type":"test_progress","event_version":1}
```

| Field                             | Meaning                                                                                                |
| --------------------------------- | ------------------------------------------------------------------------------------------------------ |
| `type`                            | always `test_progress`                                                                                 |
| `event_version`                   | `1`                                                                                                    |
| `kind`                            | `tick` (throttled, at most 1/s), `failure` (immediate, one per failed example), `final` (once, at end) |
| `source`                          | `turbo_tests2` (the `kettle-test` formatter emits `kettle-test`)                                       |
| `examples`, `failures`, `pending` | running totals across all workers                                                                      |
| `elapsed`                         | seconds since the run started (float)                                                                  |
| `location`, `description`         | `failure` only: example location and full description                                                  |

`KETTLE_TEST_EVENTS_INTERVAL` (seconds, default `1`) tunes the tick throttle. Each event is
preceded by a newline so it starts on its own line even amid progress dots.

### Rake Hooks

If Rake and a Rakefile are present, the CLI will invoke the tasks `turbo_tests2:setup` and
`turbo_tests2:cleanup` before and after running the test suite. If no Rakefile is discoverable,
the test suite runs without hooks. These tasks can be used to do work that should only happen
once, such as removing files or collating coverage:

```ruby
# lib/tasks/turbo_tests2.rake
namespace :turbo_tests2 do
  task setup: :environment do
    # precompile assets once, to avoid doing it per each process
    Rake::Tasks["assets:precompile"]
  end

  task cleanup: :environment do
    # keep things nice and tidy
    Rake::Tasks["assets:clobber"]
  end
end
```

Projects with a discoverable Rakefile can disable this integration explicitly:

```bash
bundle exec turbo_tests2 --no-rake-hooks
```

This prevents the Rakefile from being loaded and skips both hooks.

### SimpleCov

You can get accurate coverage reporting by having SimpleCov write the results for each process into a different directory
and then have the results collated as part of cleanup:

```ruby
# spec/spec_helper.rb
require "simplecov"

# Configure minimum test coverage levels
#
# Details of default values for these configuration options can be seen at
# https://github.com/simplecov-ruby/simplecov/blob/master/lib/simplecov/profiles/rails.rb
SimpleCov.start("rails") do
  enable_coverage :branch

  coverage_dir "coverage/#{ENV["TEST_ENV_NUMBER"]}"

  formatter SimpleCov::Formatter::SimpleFormatter
end

# lib/tasks/turbo_tests2.rake
namespace :turbo_tests2 do
  task setup: :environment do
    # remove any existing coverage files to avoid false reporting
    FileUtils.rm_rf("coverage")
  end

  task cleanup: :environment do
    require "simplecov"

    # report coverage usage based on the results of all tests
    SimpleCov.collate(Dir["coverage/*/.resultset.json"]) do
      enable_coverage :branch

      minimum_coverage line: 100, branch: 100
    end
  end
end
```

## 🦷 FLOSS Funding

While galtzo-floss tools are free software and will always be, the project would benefit immensely from some funding.
Raising a monthly budget of... "dollars" would make the project more sustainable.

We welcome both individual and corporate sponsors! We also offer a
wide array of funding channels to account for your preferences.
Currently, [Open Collective][🖇osc] is our preferred funding platform.

### Individual Support

You can support the development of galtzo-floss tools via
[GitHub Sponsors][🖇sponsor],
[Liberapay][⛳liberapay],
[Open Collective][🖇osc],
and [PayPal][🖇paypal].

### Open Collective for Individuals

Support us with a monthly donation and help us continue our activities. [[Become a backer](https://opencollective.com/galtzo-floss#backer)]

NOTE: [kettle-readme-backers][kettle-readme-backers] updates this list every day, automatically.

<!-- OPENCOLLECTIVE-INDIVIDUALS:START -->

No backers yet. Be the first!

<!-- OPENCOLLECTIVE-INDIVIDUALS:END -->

### Open Collective for Organizations

Become a sponsor and get your logo on our README on GitHub with a link to your site. [[Become a sponsor](https://opencollective.com/galtzo-floss#sponsor)]

NOTE: [kettle-readme-backers][kettle-readme-backers] updates this list every day, automatically.

<!-- OPENCOLLECTIVE-ORGANIZATIONS:START -->

No sponsors yet. Be the first!

<!-- OPENCOLLECTIVE-ORGANIZATIONS:END -->

[kettle-readme-backers]: https://github.com/galtzo-floss/turbo_tests2/blob/main/bin/kettle-readme-backers

### Another way to support open-source

I’m driven by a passion to foster a thriving open-source community – a space where people can tackle complex problems, no matter how small. Revitalizing libraries that have fallen into disrepair, and building new libraries focused on solving real-world challenges, are my passions. Maintainers have teeth and need to pay their dentists; after getting laid off in an RIF, I began spending most of my time building open source tools full-time. Your support significantly aids my efforts to provide for my family (including health insurance) and my farm (11 🐔 chickens, 2 🐶 dogs, 3 🐰 rabbits, 8 🐈‍ cats).

If you work at a company that uses my work, please encourage them to support me as a corporate sponsor. My work on gems you use might show up in `bundle fund`.

I’m developing a new library, [floss_funding][🖇floss-funding-gem], designed to empower open-source developers like myself to get paid for the work we do, in a sustainable way. Please give it a look.

**[Floss-Funding.dev][🖇floss-funding.dev]: 👉️ No network calls. 👉️ No tracking. 👉️ No oversight. 👉️ Minimal crypto hashing. 💡 Easily disabled nags**

To join the community or get help, use the RubyForum or Discord. You can send support with the sponsor buttons at the end of this README.

[![Ruby Users Forum][✉️ruby-forum-img]][✉️ruby-forum] [![Live Chat on Discord][✉️discord-invite-img-ftb]][✉️discord-invite]

## 🏢 Corporate Sponsorship

<!-- kettle-sponsors:cards:start -->

<a href="https://github.com"><picture><source media="(max-width: 600px)" srcset="https://logos.galtzo.com/assets/images/sponsors/phone/github.svg"><img src="https://logos.galtzo.com/assets/images/sponsors/github.svg" align="top" alt="Sponsor: GitHub - Copilot Max"></picture></a> <a href="https://healthsherpa.com"><picture><source media="(max-width: 600px)" srcset="https://logos.galtzo.com/assets/images/sponsors/phone/healthsherpa.svg"><img src="https://logos.galtzo.com/assets/images/sponsors/healthsherpa.svg" align="top" alt="Sponsor: HealthSherpa - GitHub Sponsors =&gt; @pboling (maintainer)"></picture></a> <a href="https://opensource.microsoft.com"><picture><source media="(max-width: 600px)" srcset="https://logos.galtzo.com/assets/images/sponsors/phone/microsoft.svg"><img src="https://logos.galtzo.com/assets/images/sponsors/microsoft.svg" align="top" alt="Sponsor: Microsoft - Azure compute resources"></picture></a>

<sub>Create sponsorship badges for your project with [kettle-sponsors](https://github.com/kettle-dev/kettle-sponsors).</sub>

<!-- kettle-sponsors:cards:end -->

**If you're working in a company that's making significant use of galtzo-floss tools we'd
appreciate it if you suggest to your company to become a galtzo-floss sponsor.**

## 💡 Info you can shake a stick at

| Tokens to Remember      | [![Gem name][⛳️name-img]][⛳️gem-name] [![Gem namespace][⛳️namespace-img]][⛳️gem-namespace]                                                                                                                                                                                                                                                                             |
| ----------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Works with JRuby        | [![JRuby 10.0 Compat][💎jruby-10.0i]][🚎jruby-10.0-wf] [![JRuby current Compat][💎jruby-c-i]][🚎10-j-wf] [![JRuby HEAD Compat][💎jruby-headi]][🚎3-hd-wf]                                                                                                                                                                                                              |
| Works with Truffle Ruby | [![Truffle Ruby 33.0 Compat][💎truby-33.0i]][🚎truby-33.0-wf] [![Truffle Ruby current Compat][💎truby-c-i]][🚎9-t-wf]                                                                                                                                                                                                                                                  |
| Works with MRI Ruby 4   | [![Ruby current Compat][💎ruby-c-i]][🚎11-c-wf] [![Ruby HEAD Compat][💎ruby-headi]][🚎3-hd-wf]                                                                                                                                                                                                                                                                         |
| Works with MRI Ruby 3   | [![Ruby 3.0 Compat][💎ruby-3.0i]][🚎ruby-3.0-wf] [![Ruby 3.1 Compat][💎ruby-3.1i]][🚎ruby-3.1-wf] [![Ruby 3.2 Compat][💎ruby-3.2i]][🚎ruby-3.2-wf] [![Ruby 3.3 Compat][💎ruby-3.3i]][🚎ruby-3.3-wf] [![Ruby 3.4 Compat][💎ruby-3.4i]][🚎ruby-3.4-wf]                                                                                                                   |
| Works with MRI Ruby 2   | [![Ruby 2.4 Compat][💎ruby-2.4i]][🚎ruby-2.4-wf] [![Ruby 2.5 Compat][💎ruby-2.5i]][🚎ruby-2.5-wf] [![Ruby 2.6 Compat][💎ruby-2.6i]][🚎ruby-2.6-wf] [![Ruby 2.7 Compat][💎ruby-2.7i]][🚎ruby-2.7-wf]                                                                                                                                                                    |
| Support & Community     | [![Join Me on Daily.dev's RubyFriends][✉️ruby-friends-img]][✉️ruby-friends] [![Get help from RubyForum][✉️ruby-forum-img]][✉️ruby-forum] [![Live Chat on Discord][✉️discord-invite-img-ftb]][✉️discord-invite] [![Get help from me on Upwork][👨🏼‍🏫expsup-upwork-img]][👨🏼‍🏫expsup-upwork] [![Get help from me on Codementor][👨🏼‍🏫expsup-codementor-img]][👨🏼‍🏫expsup-codementor] |
| Source                  | [![Source on GitLab.com][📜src-gl-img]][📜src-gl] [![Source on CodeBerg.org][📜src-cb-img]][📜src-cb] [![Source on GitHub.com][📜src-gh-img]][📜src-gh] [![The best SHA: dQw4w9WgXcQ!][🧮kloc-img]][🧮kloc]                                                                                                                                                            |
| Documentation           | [![Current release on RubyDoc.info][📜docs-cr-rd-img]][🚎yard-current] [![YARD on Galtzo.com][📜docs-head-rd-img]][🚎yard-head] [![Maintainer Blog][🚂maint-blog-img]][🚂maint-blog] [![GitLab Wiki][📜gl-wiki-img]][📜gl-wiki] [![GitHub Wiki][📜gh-wiki-img]][📜gh-wiki]                                                                                             |
| Compliance              | [![License: MIT][📄license-img]][📄license] [![Apache license compatibility: Category A][📄license-compat-img]][📄license-compat] [![📄ilo-declaration-img]][📄ilo-declaration] [![Security Policy][🔐security-img]][🔐security] [![Contributor Covenant 3.0][🪇conduct-img]][🪇conduct] [![SemVer 2.0.0][📌semver-img]][📌semver]                                     |
| Style                   | [![Enforced Code Style Linter][💎rlts-img]][💎rlts] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog] [![Gitmoji Commits][📌gitmoji-img]][📌gitmoji] [![Compatibility appraised by: appraisal2][💎appraisal2-img]][💎appraisal2]                                                                                                                     |
| Maintainer 🎖️           | [![Follow Me on LinkedIn][💖🖇linkedin-img]][💖🖇linkedin] [![Follow Me on Ruby.Social][💖🐘ruby-mast-img]][💖🐘ruby-mast] [![Follow Me on Bluesky][💖🦋bluesky-img]][💖🦋bluesky] [![Contact Maintainer][🚂maint-contact-img]][🚂maint-contact] [![My technical writing][💖💁🏼‍♂️devto-img]][💖💁🏼‍♂️devto]                                                                   |
| `...` 💖                | [![Find Me on WellFound:][💖✌️wellfound-img]][💖✌️wellfound] [![Find Me on CrunchBase][💖💲crunchbase-img]][💖💲crunchbase] [![My LinkTree][💖🌳linktree-img]][💖🌳linktree] [![More About Me][💖💁🏼‍♂️aboutme-img]][💖💁🏼‍♂️aboutme] [🧊][💖🧊berg] [🐙][💖🐙hub] [🛖][💖🛖hut] [🧪][💖🧪lab]                                                                                 |

### Compatibility

The gem's declared runtime compatibility floor is MRI Ruby 2.4.0+, with concordant releases of JRuby and TruffleRuby.
CI workflows and Appraisals are generated for MRI Ruby 2.4+.
The current MRI CI lane runs on Linux and macOS.
The test floor is configured by `ruby.test_minimum` in `.structuredmerge/kettle-jem.yml`.
When it is higher than the runtime floor, older runtime-compatible Rubies are
not covered by the generated CI or Appraisal matrix.

<a href="https://github.com/kettle-dev"><img alt="kettle-dev Logo by Aboling0, CC BY-SA 4.0" src="https://logos.galtzo.com/assets/images/kettle-dev/avatar-128px.svg" width="14%" align="right"/></a>

The _amazing_ test matrix is powered by the kettle-dev stack.

<details markdown="1">
<summary>How kettle-dev manages complexity in tests</summary>

| Gem                                                                                 | Source                                                       | Role                                          | Total downloads                                                                                                                                                                    |
| ----------------------------------------------------------------------------------- | ------------------------------------------------------------ | --------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [appraisal2](https://clickgems.clickhouse.com/dashboard/appraisal2)                 | [GitHub](https://github.com/appraisal-rb/appraisal2)         | multi-dependency Appraisal matrix generation  | [![Total downloads for appraisal2](https://img.shields.io/gem/dt/appraisal2.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/appraisal2)                         |
| [appraisal2-rubocop](https://clickgems.clickhouse.com/dashboard/appraisal2-rubocop) | [GitHub](https://github.com/appraisal-rb/appraisal2-rubocop) | RuboCop Appraisal generator integration       | [![Total downloads for appraisal2-rubocop](https://img.shields.io/gem/dt/appraisal2-rubocop.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/appraisal2-rubocop) |
| [kettle-dev](https://clickgems.clickhouse.com/dashboard/kettle-dev)                 | [GitHub](https://github.com/kettle-dev/kettle-dev)           | development, release, and CI workflow tooling | [![Total downloads for kettle-dev](https://img.shields.io/gem/dt/kettle-dev.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/kettle-dev)                         |
| [kettle-jem](https://clickgems.clickhouse.com/dashboard/kettle-jem)                 | [GitHub](https://github.com/kettle-dev/kettle-jem)           | Appraisals & CI workflow templates            | [![Total downloads for kettle-jem](https://img.shields.io/gem/dt/kettle-jem.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/kettle-jem)                         |
| [kettle-soup-cover](https://clickgems.clickhouse.com/dashboard/kettle-soup-cover)   | [GitHub](https://github.com/kettle-dev/kettle-soup-cover)    | SimpleCov coverage policy and reporting       | [![Total downloads for kettle-soup-cover](https://img.shields.io/gem/dt/kettle-soup-cover.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/kettle-soup-cover)    |
| [kettle-test](https://clickgems.clickhouse.com/dashboard/kettle-test)               | [GitHub](https://github.com/kettle-dev/kettle-test)          | standard test runner and coverage harness     | [![Total downloads for kettle-test](https://img.shields.io/gem/dt/kettle-test.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/kettle-test)                      |
| [rubocop-lts](https://clickgems.clickhouse.com/dashboard/rubocop-lts)               | [GitHub](https://github.com/rubocop-lts/rubocop-lts)         | Ruby-version-aware linting                    | [![Total downloads for rubocop-lts](https://img.shields.io/gem/dt/rubocop-lts.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/rubocop-lts)                      |

</details>

### Federated DVCS

<details markdown="1">
 <summary>Find this repo on federated forges (Coming soon!)</summary>

| Federated [DVCS][💎d-in-dvcs] Repository             | Status                                    | Issues            | PRs              | Wiki            | CI             |
| ---------------------------------------------------- | ----------------------------------------- | ----------------- | ---------------- | --------------- | -------------- |
| 🧪 [galtzo-floss/turbo_tests2 on GitLab][📜src-gl]   | The Truth                                 | [💚][🤝gl-issues] | [💚][🤝gl-pulls] | [💚][📜gl-wiki] | 🐭 Tiny Matrix |
| 🧊 [galtzo-floss/turbo_tests2 on CodeBerg][📜src-cb] | An Ethical Mirror ([Donate][🤝cb-donate]) | [💚][🤝cb-issues] | [💚][🤝cb-pulls] | ➖              | ⭕️ No Matrix   |
| 🐙 [galtzo-floss/turbo_tests2 on GitHub][📜src-gh]   | Another Mirror                            | [💚][🤝gh-issues] | [💚][🤝gh-pulls] | [💚][📜gh-wiki] | 💯 Full Matrix |

</details>

<details markdown="1">
 <summary>👣 How will this project approach the September 2025 hostile takeover of RubyGems? 🚑️</summary>

I've summarized my thoughts in [this blog post](https://dev.to/galtzo/hostile-takeover-of-rubygems-my-thoughts-5hlo).

</details>

### Enterprise Support

For enterprise support from the maintainer, use [Upwork][👨🏼‍🏫expsup-upwork] or [CodeMentor][👨🏼‍🏫expsup-codementor].

Other support channels:

- [![Ruby Users Forum][✉️ruby-forum-img]][✉️ruby-forum]
- [![Live Chat on Discord][✉️discord-invite-img-ftb]][✉️discord-invite]

## 🔐 Security

See [SECURITY.md][🔐security].

## 🤝 Contributing

If you need some ideas of where to help, you could work on adding more code coverage,
check [issues][🤝gh-issues] or [PRs][🤝gh-pulls], or use the gem and think about how it could be better.

We [![Keep A Changelog][📗keep-changelog-img]][📗keep-changelog] so if you make changes, remember to update it.

See [CONTRIBUTING.md][🤝contributing] for more detailed instructions.

Want to contribute with AI coding agents? This project is developed with [Cloudroom][🖇cloudroom] and ships an `AGENTS.md` with repo conventions so agents can jump straight in. Signing up with [my referral link][🖇cloudroom] also supports ongoing maintenance at no extra cost to you.

### 🚀 Release Instructions

See [CONTRIBUTING.md][🤝contributing].

### Code Coverage

<details markdown="1">
<summary>Coverage service badges</summary>

[![Coverage Graph][🏀codecov-g]][🏀codecov]

[![Coveralls Test Coverage][🏀coveralls-img]][🏀coveralls]

[![QLTY Test Coverage][🏀qlty-covi]][🏀qlty-cov]

</details>

### 🪇 Code of Conduct

Everyone interacting with this project's codebases, issue trackers,
chat rooms and mailing lists agrees to follow the [![Contributor Covenant 3.0][🪇conduct-img]][🪇conduct].

## 🌈 Contributors

[![Contributors][🖐contributors-img]][🖐contributors]

Made with [contributors-img][🖐contrib-rocks].

Also see GitLab Contributors: [https://gitlab.com/galtzo-floss/turbo_tests2/-/graphs/main][🚎contributors-gl]

## 📌 Versioning

This library follows [![Semantic Versioning 2.0.0][📌semver-img]][📌semver] for its public API where practical.
For most applications, prefer the [Pessimistic Version Constraint][📌pvc] with two digits of precision.

For example:

```ruby
spec.add_dependency("turbo_tests2", "~> 4.0")
```

<details markdown="1">
<summary>📌 Is "Platform Support" part of the public API? More details inside.</summary>

Dropping support for a platform can be a breaking change for affected users.
If a release changes supported platforms, it should be called out clearly in the changelog and versioned with that impact in mind.

To get a better understanding of how SemVer is intended to work over a project's lifetime,
read this article from the creator of SemVer:

- ["Major Version Numbers are Not Sacred"][📌major-versions-not-sacred]

</details>

See [CHANGELOG.md][📌changelog] for a list of releases.

## 📄 License

The gem is available as open source under the terms of
the [MIT](https://github.com/galtzo-floss/turbo_tests2/blob/main/MIT.md) [![License: MIT][📄license-img]][📄license-ref].

### © Copyright

See [LICENSE.md][📄license] for the official copyright notice.

<details markdown="1">
<summary>Copyright holders</summary>

- Copyright (c) 2020 Ilya Zub
- Copyright (c) 2020-2025 ilyazub
- Copyright (c) 2021 AMHOL
- Copyright (c) 2021 Serge Bedzhyk
- Copyright (c) 2023 Bo Anderson
- Copyright (c) 2023-2024 David Rodriguez
- Copyright (c) 2023 Dmitiry Zub☀️
- Copyright (c) 2023 Franz Liedke
- Copyright (c) 2023-2024 Hiroshi SHIBATA
- Copyright (c) 2023 mrudzki
- Copyright (c) 2023 Peter Goldstein
- Copyright (c) 2023-2024 Sebastien Savater
- Copyright (c) 2024 Javier Julio
- Copyright (c) 2024 Lucas Mendelowski
- Copyright (c) 2025-2026 Gareth Jones
- Copyright (c) 2025-2026 Peter H. Boling
- Copyright (c) 2026 Jeff Widman

</details>

### Please give the project a star ⭐ ♥.

Many parts of this project are actively managed by a [kettle-jem](https://github.com/structuredmerge/structuredmerge-ruby/tree/main/gems/kettle-jem) smart template utilizing [StructuredMerge.org](https://structuredmerge.org) merge contracts.

If this project helps you, please consider supporting the maintainer. This is not gated on the project's license; it appears in every README:

[![Sponsor galtzo-floss/turbo_tests2 on Open Source Collective][🖇osc-all-bottom-img]][🖇osc] 💌 [![Sponsor me on GitHub Sponsors][🖇sponsor-bottom-img]][🖇sponsor] 💌 [![Sponsor me on Liberapay][⛳liberapay-bottom-img]][⛳liberapay] 💌 [![Donate on PayPal][🖇paypal-bottom-img]][🖇paypal] 💌 [![Buy me a coffee][🖇buyme-small-img]][🖇buyme] 💌 [![Donate at ko-fi.com][🖇kofi-img]][🖇kofi]

I use [Cloudroom][🖇cloudroom], an agentic AI coding environment, every day. It's the first AI product that made me say "shut up and take my money."
If you sign up with [my referral link][🖇cloudroom], I receive a share of your subscription for as long as you stay subscribed, at no extra cost to you.

[🖇cloudroom]: https://go.cloudroom.dev/u9f53f181a

Thanks for RTFM. ☺️

[⛳liberapay-img]: https://img.shields.io/liberapay/goal/pboling.svg?logo=liberapay&color=a51611&style=flat
[⛳liberapay-bottom-img]: https://img.shields.io/liberapay/goal/pboling.svg?style=for-the-badge&logo=liberapay&color=a51611
[⛳liberapay]: https://liberapay.com/pboling/donate
[🖇osc-all-img]: https://img.shields.io/opencollective/all/galtzo-floss
[🖇osc-sponsors-img]: https://img.shields.io/opencollective/sponsors/galtzo-floss
[🖇osc-backers-img]: https://img.shields.io/opencollective/backers/galtzo-floss
[🖇osc-backers]: https://opencollective.com/galtzo-floss#backer
[🖇osc-backers-i]: https://opencollective.com/galtzo-floss/backers/badge.svg?style=flat
[🖇osc-sponsors]: https://opencollective.com/galtzo-floss#sponsor
[🖇osc-sponsors-i]: https://opencollective.com/galtzo-floss/sponsors/badge.svg?style=flat
[🖇osc-all-bottom-img]: https://img.shields.io/opencollective/all/galtzo-floss?style=for-the-badge
[🖇osc-sponsors-bottom-img]: https://img.shields.io/opencollective/sponsors/galtzo-floss?style=for-the-badge
[🖇osc-backers-bottom-img]: https://img.shields.io/opencollective/backers/galtzo-floss?style=for-the-badge
[🖇osc]: https://opencollective.com/galtzo-floss
[🖇sponsor-img]: https://img.shields.io/badge/Sponsor_Me!-pboling.svg?style=social&logo=github
[🖇sponsor-bottom-img]: https://img.shields.io/badge/Sponsor_Me!-pboling-blue?style=for-the-badge&logo=github
[🖇sponsor]: https://github.com/sponsors/pboling
[🖇kofi-img]: https://img.shields.io/badge/ko--fi-%E2%9C%93-a51611.svg?style=flat
[🖇kofi]: https://ko-fi.com/pboling
[🖇buyme-small-img]: https://img.shields.io/badge/buy_me_a_coffee-%E2%9C%93-a51611.svg?style=flat
[🖇buyme-img]: https://img.buymeacoffee.com/button-api/?text=Buy%20me%20a%20latte&emoji=&slug=pboling&button_colour=FFDD00&font_colour=000000&font_family=Cookie&outline_colour=000000&coffee_colour=ffffff
[🖇buyme]: https://www.buymeacoffee.com/pboling
[🖇paypal-img]: https://img.shields.io/badge/donate-paypal-a51611.svg?style=flat&logo=paypal
[🖇paypal-bottom-img]: https://img.shields.io/badge/donate-paypal-a51611.svg?style=for-the-badge&logo=paypal&color=0A0A0A
[🖇paypal]: https://www.paypal.com/paypalme/peterboling
[🖇floss-funding.dev]: https://floss-funding.dev
[🖇floss-funding-gem]: https://github.com/galtzo-floss/floss_funding
[✉️discord-invite]: https://discord.gg/3qme4XHNKN
[✉️discord-invite-img-ftb]: https://img.shields.io/discord/1373797679469170758?style=for-the-badge&logo=discord
[✉️ruby-friends-img]: https://img.shields.io/badge/daily.dev-%F0%9F%92%8E_Ruby_Friends-0A0A0A?style=for-the-badge&logo=dailydotdev&logoColor=white
[✉️ruby-friends]: https://app.daily.dev/squads/rubyfriends
[✉️ruby-forum-top-img]: https://img.shields.io/discourse/topics?server=https%3A%2F%2Fwww.rubyforum.org&style=flat&logo=discourse&label=Ruby%20Users%20Forum
[✉️ruby-forum-img]: https://img.shields.io/discourse/topics?server=https%3A%2F%2Fwww.rubyforum.org&style=for-the-badge&logo=discourse&label=Ruby%20Users%20Forum
[✉️ruby-forum]: https://www.rubyforum.org/tag/turbo-tests2
[✇bundle-group-pattern]: https://gist.github.com/pboling/4564780
[⛳️gem-namespace]: https://github.com/galtzo-floss/turbo_tests2
[⛳️namespace-img]: https://img.shields.io/badge/namespace-TurboTests-3C2D2D.svg?style=square&logo=ruby&logoColor=white
[⛳️gem-name]: https://clickgems.clickhouse.com/dashboard/turbo_tests2
[⛳️name-img]: https://img.shields.io/badge/name-turbo__tests2-3C2D2D.svg?style=square&logo=rubygems&logoColor=red
[⛳️tag-img]: https://img.shields.io/github/tag/galtzo-floss/turbo_tests2.svg
[⛳️tag]: https://github.com/galtzo-floss/turbo_tests2/releases
[🚂maint-blog]: http://www.railsbling.com/tags/turbo_tests2
[🚂maint-blog-img]: https://img.shields.io/badge/blog-railsbling-0093D0.svg?style=for-the-badge&logo=rubyonrails&logoColor=orange
[🚂maint-contact]: http://www.railsbling.com/contact
[🚂maint-contact-img]: https://img.shields.io/badge/Contact-Maintainer-0093D0.svg?style=flat&logo=rubyonrails&logoColor=red
[💖🖇linkedin]: http://www.linkedin.com/in/peterboling
[💖🖇linkedin-img]: https://img.shields.io/badge/LinkedIn-Profile-0B66C2?style=flat&logo=newjapanprowrestling
[💖✌️wellfound]: https://wellfound.com/u/peter-boling
[💖✌️wellfound-img]: https://img.shields.io/badge/peter--boling-orange?style=flat&logo=wellfound
[💖💲crunchbase]: https://www.crunchbase.com/person/peter-boling
[💖💲crunchbase-img]: https://img.shields.io/badge/peter--boling-purple?style=flat&logo=crunchbase
[💖🐘ruby-mast]: https://ruby.social/@galtzo
[💖🐘ruby-mast-img]: https://img.shields.io/mastodon/follow/109447111526622197?domain=https://ruby.social&style=flat&logo=mastodon&label=Ruby%20@galtzo
[💖🦋bluesky]: https://bsky.app/profile/galtzo.com
[💖🦋bluesky-img]: https://img.shields.io/badge/@galtzo.com-0285FF?style=flat&logo=bluesky&logoColor=white
[💖🌳linktree]: https://linktr.ee/galtzo
[💖🌳linktree-img]: https://img.shields.io/badge/galtzo-purple?style=flat&logo=linktree
[💖💁🏼‍♂️devto]: https://dev.to/galtzo
[💖💁🏼‍♂️devto-img]: https://img.shields.io/badge/dev.to-0A0A0A?style=flat&logo=devdotto&logoColor=white
[💖💁🏼‍♂️aboutme]: https://about.me/peter.boling
[💖💁🏼‍♂️aboutme-img]: https://img.shields.io/badge/about.me-0A0A0A?style=flat&logo=aboutme&logoColor=white
[💖🧊berg]: https://codeberg.org/pboling
[💖🐙hub]: https://github.org/pboling
[💖🛖hut]: https://sr.ht/~galtzo/
[💖🧪lab]: https://gitlab.com/pboling
[👨🏼‍🏫expsup-upwork]: https://www.upwork.com/freelancers/~014942e9b056abdf86?mp_source=share
[👨🏼‍🏫expsup-upwork-img]: https://img.shields.io/badge/UpWork-13544E?style=for-the-badge&logo=Upwork&logoColor=white
[👨🏼‍🏫expsup-codementor]: https://www.codementor.io/peterboling?utm_source=github&utm_medium=button&utm_term=peterboling&utm_campaign=github
[👨🏼‍🏫expsup-codementor-img]: https://img.shields.io/badge/CodeMentor-Get_Help-1abc9c?style=for-the-badge&logo=CodeMentor&logoColor=white
[💁🏼‍♂️peterboling]: http://www.peterboling.com
[🚂railsbling]: http://www.railsbling.com
[📜src-gl-img]: https://img.shields.io/badge/GitLab-FBA326?style=for-the-badge&logo=Gitlab&logoColor=orange
[📜src-gl]: https://gitlab.com/galtzo-floss/turbo_tests2
[📜src-cb-img]: https://img.shields.io/badge/CodeBerg-4893CC?style=for-the-badge&logo=CodeBerg&logoColor=blue
[📜src-cb]: https://codeberg.org/galtzo-floss/turbo_tests2
[📜src-gh-img]: https://img.shields.io/badge/GitHub-238636?style=for-the-badge&logo=GitHub&logoColor=green
[📜src-gh]: https://github.com/galtzo-floss/turbo_tests2
[📜docs-cr-rd-img]: https://img.shields.io/badge/RubyDoc-Current_Release-943CD2?style=for-the-badge&logo=readthedocs&logoColor=white
[📜docs-head-rd-img]: https://img.shields.io/badge/YARD_on_Galtzo.com-HEAD-943CD2?style=for-the-badge&logo=readthedocs&logoColor=white
[📜gl-wiki]: https://gitlab.com/galtzo-floss/turbo_tests2/-/wikis/home
[📜gh-wiki]: https://github.com/galtzo-floss/turbo_tests2/wiki
[📜gl-wiki-img]: https://img.shields.io/badge/wiki-gitlab-943CD2.svg?style=for-the-badge&logo=gitlab&logoColor=white
[📜gh-wiki-img]: https://img.shields.io/badge/wiki-github-943CD2.svg?style=for-the-badge&logo=github&logoColor=white
[👽dl-rank]: https://clickgems.clickhouse.com/dashboard/turbo_tests2
[👽dl-ranki]: https://img.shields.io/gem/dt/turbo_tests2.svg
[👽version]: https://clickgems.clickhouse.com/dashboard/turbo_tests2
[👽versioni]: https://img.shields.io/gem/v/turbo_tests2.svg
[🏀qlty-mnt]: https://qlty.sh/gh/galtzo-floss/projects/turbo_tests2
[🏀qlty-mnti]: https://qlty.sh/gh/galtzo-floss/projects/turbo_tests2/maintainability.svg
[🏀qlty-cov]: https://qlty.sh/gh/galtzo-floss/projects/turbo_tests2/metrics/code?sort=coverageRating
[🏀qlty-covi]: https://qlty.sh/gh/galtzo-floss/projects/turbo_tests2/coverage.svg
[🏀codecov]: https://codecov.io/gh/galtzo-floss/turbo_tests2
[🏀codecovi]: https://codecov.io/gh/galtzo-floss/turbo_tests2/graph/badge.svg
[🏀coveralls]: https://coveralls.io/github/galtzo-floss/turbo_tests2?branch=main
[🏀coveralls-img]: https://coveralls.io/repos/github/galtzo-floss/turbo_tests2/badge.svg?branch=main
[🚎ruby-2.4-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/ruby-2.4.yml
[🚎ruby-2.5-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/ruby-2.5.yml
[🚎ruby-2.6-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/ruby-2.6.yml
[🚎ruby-2.7-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/ruby-2.7.yml
[🚎ruby-3.0-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/ruby-3.0.yml
[🚎ruby-3.1-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/ruby-3.1.yml
[🚎ruby-3.2-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/ruby-3.2.yml
[🚎ruby-3.3-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/ruby-3.3.yml
[🚎ruby-3.4-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/ruby-3.4.yml
[🚎jruby-10.0-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/jruby-10.0.yml
[🚎truby-33.0-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/truffleruby-33.0.yml
[🚎2-cov-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/coverage.yml
[🚎2-cov-wfi]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/coverage.yml/badge.svg
[🚎3-hd-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/heads.yml
[🚎3-hd-wfi]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/heads.yml/badge.svg
[🚎5-st-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/style.yml
[🚎5-st-wfi]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/style.yml/badge.svg
[🚎9-t-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/truffle.yml
[🚎9-t-wfi]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/truffle.yml/badge.svg
[🚎10-j-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/jruby.yml
[🚎10-j-wfi]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/jruby.yml/badge.svg
[🚎11-c-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/current.yml
[🚎11-c-wfi]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/current.yml/badge.svg
[🚎12-crh-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/dep-heads.yml
[🚎12-crh-wfi]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/dep-heads.yml/badge.svg
[🚎13-🔒️-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/locked_deps.yml
[🚎13-🔒️-wfi]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/locked_deps.yml/badge.svg
[🚎14-🔓️-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/unlocked_deps.yml
[🚎14-🔓️-wfi]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/unlocked_deps.yml/badge.svg
[🚎15-🪪-wf]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/license-eye.yml
[🚎15-🪪-wfi]: https://github.com/galtzo-floss/turbo_tests2/actions/workflows/license-eye.yml/badge.svg
[💎ruby-2.4i]: https://img.shields.io/badge/Ruby-2.4-DF00CA?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-2.5i]: https://img.shields.io/badge/Ruby-2.5-DF00CA?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-2.6i]: https://img.shields.io/badge/Ruby-2.6-DF00CA?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-2.7i]: https://img.shields.io/badge/Ruby-2.7-DF00CA?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-3.0i]: https://img.shields.io/badge/Ruby-3.0-CC342D?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-3.1i]: https://img.shields.io/badge/Ruby-3.1-CC342D?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-3.2i]: https://img.shields.io/badge/Ruby-3.2-CC342D?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-3.3i]: https://img.shields.io/badge/Ruby-3.3-CC342D?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-3.4i]: https://img.shields.io/badge/Ruby-3.4-CC342D?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-c-i]: https://img.shields.io/badge/Ruby-current-CC342D?style=for-the-badge&logo=ruby&logoColor=green
[💎ruby-headi]: https://img.shields.io/badge/Ruby-HEAD-CC342D?style=for-the-badge&logo=ruby&logoColor=blue
[💎truby-33.0i]: https://img.shields.io/badge/Truffle_Ruby-33.0-34BCB1?style=for-the-badge&logo=ruby&logoColor=pink
[💎truby-c-i]: https://img.shields.io/badge/Truffle_Ruby-current-34BCB1?style=for-the-badge&logo=ruby&logoColor=green
[💎jruby-10.0i]: https://img.shields.io/badge/JRuby-10.0-FBE742?style=for-the-badge&logo=ruby&logoColor=red
[💎jruby-c-i]: https://img.shields.io/badge/JRuby-current-FBE742?style=for-the-badge&logo=ruby&logoColor=green
[💎jruby-headi]: https://img.shields.io/badge/JRuby-HEAD-FBE742?style=for-the-badge&logo=ruby&logoColor=blue
[🤝gh-issues]: https://github.com/galtzo-floss/turbo_tests2/issues
[🤝gh-pulls]: https://github.com/galtzo-floss/turbo_tests2/pulls
[🤝gl-issues]: https://gitlab.com/galtzo-floss/turbo_tests2/-/issues
[🤝gl-pulls]: https://gitlab.com/galtzo-floss/turbo_tests2/-/merge_requests
[🤝cb-issues]: https://codeberg.org/galtzo-floss/turbo_tests2/issues
[🤝cb-pulls]: https://codeberg.org/galtzo-floss/turbo_tests2/pulls
[🤝cb-donate]: https://donate.codeberg.org/
[🤝contributing]: https://github.com/galtzo-floss/turbo_tests2/blob/main/CONTRIBUTING.md
[🏀codecov-g]: https://codecov.io/gh/galtzo-floss/turbo_tests2/graph/badge.svg
[🖐contrib-rocks]: https://contrib.rocks
[🖐contributors]: https://github.com/galtzo-floss/turbo_tests2/graphs/contributors
[🖐contributors-img]: https://contrib.rocks/image?repo=galtzo-floss/turbo_tests2
[🚎contributors-gl]: https://gitlab.com/galtzo-floss/turbo_tests2/-/graphs/main
[🪇conduct]: https://github.com/galtzo-floss/turbo_tests2/blob/main/CODE_OF_CONDUCT.md
[🪇conduct-img]: https://img.shields.io/badge/Contributor_Covenant-3.0-259D6C.svg
[📌pvc]: http://guides.rubygems.org/patterns/#pessimistic-version-constraint
[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-259D6C.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📌changelog]: https://github.com/galtzo-floss/turbo_tests2/blob/main/CHANGELOG.md
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-34495e.svg?style=flat
[📌gitmoji]: https://gitmoji.dev
[📌gitmoji-img]: https://img.shields.io/badge/gitmoji_commits-%20%F0%9F%98%9C%20%F0%9F%98%8D-34495e.svg?style=flat-square
[🧮kloc]: https://www.youtube.com/watch?v=dQw4w9WgXcQ
[🧮kloc-img]: https://img.shields.io/badge/KLOC-1.161-FFDD67.svg?style=for-the-badge&logo=YouTube&logoColor=blue
[🔐security]: https://github.com/galtzo-floss/turbo_tests2/blob/main/SECURITY.md
[🔐security-img]: https://img.shields.io/badge/security-policy-259D6C.svg?style=flat
[📄copyright-notice-explainer]: https://opensource.stackexchange.com/questions/5778/why-do-licenses-such-as-the-mit-license-specify-a-single-year
[📄license]: LICENSE.md
[📄license-ref]: https://github.com/galtzo-floss/turbo_tests2/blob/main/MIT.md
[📄license-img]: https://img.shields.io/badge/License-MIT-259D6C.svg
[📄license-compat]: https://www.apache.org/legal/resolved.html#category-a
[📄license-compat-img]: https://img.shields.io/badge/Apache_Compatible:_Category_A-%E2%9C%93-259D6C.svg?style=flat&logo=Apache
[⚔️duel]: https://github.com/sferik/duel-ruby
[⚔️duel-img]: https://raw.githubusercontent.com/sferik/duel-ruby/main/assets/badge.svg
[📄ilo-declaration]: https://www.ilo.org/declaration/lang--en/index.htm
[📄ilo-declaration-img]: https://img.shields.io/badge/ILO_Fundamental_Principles-✓-259D6C.svg?style=flat
[🚎yard-current]: http://rubydoc.info/gems/turbo_tests2
[🚎yard-head]: https://turbo-tests2.galtzo.com
[💎stone_checksums]: https://github.com/galtzo-floss/stone_checksums
[💎SHA_checksums]: https://gitlab.com/galtzo-floss/turbo_tests2/-/tree/main/checksums
[💎rlts]: https://github.com/rubocop-lts/rubocop-lts
[💎rlts-img]: https://img.shields.io/badge/code_style_&_linting-rubocop--lts-34495e.svg?plastic&logo=ruby&logoColor=white
[💎appraisal2]: https://github.com/appraisal-rb/appraisal2
[💎appraisal2-img]: https://img.shields.io/badge/appraised_by-appraisal2-34495e.svg?plastic&logo=ruby&logoColor=white
[💎d-in-dvcs]: https://railsbling.com/posts/dvcs/put_the_d_in_dvcs/

<!-- kettle-jem:metadata:start -->

| Field       | Value                                                                                                                                                                                                                                                                                                                                         |
| ----------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Package     | turbo_tests2                                                                                                                                                                                                                                                                                                                                  |
| Description | 🚀 turbo_tests2`is an RSpec parallel test runner. It uses runtime_groups for process counts, pid bookkeeping, file grouping, and runtime balancing, and replaces interleaved worker output with incremental summarized RSpec reporting. Source code of`turbo_test2` gem is based on Discourse and Rubygems work in this area (see README.md). |
| Homepage    | https://github.com/galtzo-floss/turbo_tests2                                                                                                                                                                                                                                                                                                  |
| Source      | https://github.com/galtzo-floss/turbo_tests2                                                                                                                                                                                                                                                                                                  |
| License     | `MIT`                                                                                                                                                                                                                                                                                                                                         |
| Funding     | https://github.com/sponsors/pboling, https://ko-fi.com/pboling, https://liberapay.com/pboling/donate, https://opencollective.com/galtzo-floss, https://thanks.dev/u/gh/pboling, https://www.buymeacoffee.com/pboling                                                                                                                          |

<!-- kettle-jem:metadata:end -->
