# AI rules for mhabit

You are working in the `mhabit` repository, a Flutter app with a local Flutter
SDK, Melos-managed internal packages, provider-based state wiring, profile-backed
app settings, generated code, and multi-platform release workflows.

Your goal is to make the smallest correct change that preserves the repo's
existing architecture and tooling contracts.

## Interaction Guidelines

- Confirm the target path before editing and keep changes scoped to the active
  slice.
- Prefer repo-root-relative paths when describing files, commands, or plans.
- Prefer the smallest coherent edit over broad cleanup.
- Treat existing repo patterns as the first choice. Do not introduce a new
  architectural style when an established local pattern already exists.
- Reuse existing dependencies and abstractions before proposing a new package,
  new state-management layer, or new helper surface.
- Before implementing shared behavior, inspect the owning module and nearby
  providers for existing contracts, lifecycle hooks, mixins, and SDK components.
  Reuse the smallest matching capability; verify behavior and maintenance status
  before introducing a package to replace local code.
- When the request touches generated, localized, or build-managed files,
  explain which source file or generation command actually owns the result.

## Rule Maintenance And Self-Reflection

- Treat this file as a living repo contract, not as a frozen template.
- When a task reveals that the repo's stable structure, workflow, naming, or
  architecture has changed, check whether this file is now stale.
- Update this file when the new behavior is already reflected in code,
  build/config files, or nearby repo docs and is intended to be the new normal.
- Do not update this file for temporary experiments, incomplete migrations, or
  one-off local inconsistencies.
- If your code change intentionally changes the repo's stable conventions, treat
  the matching `docs/rules/rules.md` update as part of the same task unless the
  user explicitly wants code-only work.
- Keep rule updates minimal and evidence-based. Prefer adjusting the affected
  section instead of rewriting the whole document.
- Match nearby documentation in tone and detail. Rules describe durable
  constraints; Wiki pages give usage, prerequisites, and essential caveats.
  Reference authoritative config or code instead of repeating options and
  implementation details.
- When updating rules, anchor them to current repo-owned sources such as
  `Makefile`, `analysis_options.yaml`, `pubspec.yaml`, entry wiring, provider
  assembly, or stable docs under `docs/`.
- After changing this file, validate Markdown diagnostics and make sure any
  referenced commands, paths, or boundaries still match the repo.

## Repository Workflow

- This repo uses the vendored Flutter SDK under `.flutter/`.
- When upgrading Flutter or an Android native dependency, check the NDK pin
  in `android/gradle.properties`. Android CI uses it for Flutter native build hooks too.
- Windows uses native Flutter flavors (`f_generic` by default) and
  `build/windows/<arch>/<flavor>/runner/<configuration>/`; keep MSIX compatibility
  in existing CMD/CI entrypoints.
- Use `pubspec.lock` to assess dependency upgrades. Preserve existing version
  ranges when they already admit the resolved version, and keep shared dependency
  constraints consistent across the app and workspace packages.
- When upgrading `.flutter/`, also update the Flutter badge URL and alt text in
  `README.md` to match the pinned SDK version.
- Prefer the repo `Makefile` entrypoints instead of ad-hoc commands when an
  equivalent target already exists.
- Standard commands:
  - `make init` or `make bootstrap`: initialize submodules, hooks, and Melos.
  - `make format`: format Dart code in the app and internal packages, plus
    handwritten Swift on macOS.
  - `make format-swift`, `make check-swift`: format or strictly check handwritten
    Swift with the current toolchain (macOS only).
  - `make fix`: apply Dart fixes, then format Dart and, on macOS, Swift.
  - `make gen`: normalize ARB, fill native strings, and generate icons and code.
  - `make verify-generated`: verify generated and normalized outputs are current.
  - `make test`: run Dart/Flutter unit tests and, on macOS, iOS widget unit XCTest.
  - `make test-ci`: run Dart/Flutter tests with machine-readable results.
  - `make test-scripts`: run local development script tests with Poetry and pytest.
  - `make test-native`: run native tests for the current desktop host.
  - `make test-linux`, `make test-windows`, `make test-macos`: run the named
    platform's native tests on that platform (Linux needs a display or Xvfb).
  - `make test-ios`: run isolated widget unit XCTest on an iOS simulator (macOS).
  - `make test-ios-integration`: build app/extension and run widget integration
    XCTest (macOS only).
  - `make test-all`: run Python tooling and all current-host unit tests, adding
    Windows/Linux native unit tests on those hosts; on macOS it does not build
    the app.
  - `make test-integration`: run current-host integration suites. On macOS this
    runs macOS app-hosted tests and iOS widget integration checks serially. Other
    hosts currently report that no integration suites are registered. Future
    platform suites, including Android, use this aggregate entrypoint.
  - `make aio`: run `gen`, `fix`, and `verify-generated`, then `check-swift` on macOS.
  - `make aio-full`: run `aio` plus `test-all` (unit tests only).
- Python tests use the optional Poetry `test` group under `scripts/python-scripts/`.
  Install it with `poetry install --with test --no-root` from that directory.
  CI keeps its explicit test entrypoints and does not run the Python tests.
- Follow each language's conventions and formatter: use `dart format` for Dart
  and `swift format` for Swift through the shared Make/CI entrypoints.
- Swift formatting is owned by `scripts/swift_format.sh` and `.swift-format`.
  Keep the built-in rule set (`rules` omitted) and use the same Git-discovered
  handwritten sources for formatting and checks, excluding generated files,
  dependencies, and build caches. Match CI's Xcode toolchain. Aggregate commands
  skip Swift outside macOS; standalone Swift targets require macOS. Direct Melos
  formatting remains Dart-only.
- Native test ownership stays with the platform implementation: Windows/Linux
  C++ tests live in `packages/mhabit_desktop_window_chrome/{windows,linux}/test`
  and run with CMake/CTest; macOS `RunnerTests` are app-hosted XCTest and run
  through the Xcode scheme selected by `FLAVOR` with a graphical login
  session.
  The shared test flavor defaults to `FLAVOR=f_generic`; use
  `make test-macos FLAVOR=f_dev` or `FLAVOR=f_store` to test another variant.
  The same override works through `test-native` and `test-integration`.
  `test-native` retains its desktop-host dispatch; its macOS suite is an
  integration test. CI explicitly tests `f_generic` to match the
  macOS release build. They are not Melos Dart test suites.
  iOS widget unit tests live in `ios/HabitWidgetTests/` with their own native
  Xcode project, compiling production sources without Flutter or an app build.
  `ios/HabitWidgetIntegrationTests/` owns component and built-artifact checks
  against Runner and its extension; `FLAVOR` selects that app variant too.
  Both iOS modes select an installed iPhone simulator; `IOS_TEST_DESTINATION`
  accepts an explicit Xcode destination. Unit and integration results have
  separate `ios-widget-unit` and `ios-widget-integration` log/bundle names.
  Make owns both Xcode commands and integration-only Flutter preparation;
  `scripts/python-scripts/bin/select_ios_simulator.py` only resolves the default
  destination and runs through the same Poetry environment as the other scripts.
  CI invokes its existing explicit test targets and does not invoke
  `test-integration` or iOS integration.
- Native test results go to `build/test-results/native/` by default
  (`NATIVE_TEST_RESULTS_DIR` overrides it): CTest JUnit XML on Windows/Linux,
  `.xcresult` and an Xcode log on macOS. CI runs all three platform suites.
- `normalize-l10n` and `verify-generated` are intentionally Make-owned wrapper
  commands. Do not replace them with a new custom workflow.
- When a task touches generated artifacts, prefer validating with `make gen` or
  `make verify-generated` instead of editing generated outputs directly.
- Resolve `APP_DISTRIBUTION` in `lib/common/distribution.dart`, using GitHub for
  missing, empty, or unknown values. Keep channels independent of platform and
  flavor. `AppSupportOwner` owns runtime channel changes in memory. In debug,
  the selection also drives Android filing and `AppPrivacyViewModel`.
  Keep preview choices separate from the build channel's saved consent. Startup
  always uses the build channel. Profile and release previews affect support only.
  Keep support channel routing and store links in `lib/models/app_support.dart`.
  Shared cards retain GitHub and add a channel action only for stores with user
  reviews or public favorites, independently of the host platform. Download
  statistics alone do not qualify. Developer selections refresh cards and
  existing dialogs through the same owner in the current process.
  `AppSupportOwner` uses `ProfileHandlerLoadedMixin` and the registered
  `AppSupportReminderProfileHandler` to save reminder history as one typed value.
  Keep reminder thresholds in the owner and serialization in the profile handler.
  Execute
  project and store links through the shared URL launcher; opening a store page
  does not establish that a review was submitted. See
  [Release channels](../wiki/Dev꞉-Build-From-Source.md#release-channels) for build usage.

Optional WebDAV/Docker acceptance lives in `test/harness/webdav_server/`; the
tests manage Compose startup, readiness and teardown. See that directory's
`README.md` for the opt-in command and evidence paths. Ordinary unit tests do
not require Docker.

### Pull Requests

- Start PR descriptions from `.github/PULL_REQUEST_TEMPLATE.md`, or the applicable
  specialized template under `.github/PULL_REQUEST_TEMPLATE/`. Preserve its
  sections and checklist, and keep the description concise and user-facing.
- Record checks actually run and their results, including any unverified scope.
  Check only applicable checklist items. Use `Fixes` or `Closes` only for fully
  resolved issues; use `Related to` for partial or related work.
- Reuse existing repository labels. After creation, query the PR back to verify
  its base, head, description, labels, and issue references against the intended
  change.

## Project Structure

- `lib/main.dart` owns startup ordering. Finish binding, logging, app info,
  notification, and timezone initialization before mounting `AppEntry`.
  When the build channel requires a first choice, mount `PrivacyNoticeEntry`
  first. Its providers own the temporary state until the main root replaces it.
- Configure the macOS app category through Runner's Application Category setting
  in Xcode. Runner configurations enable `GENERATE_INFOPLIST_FILE` to merge
  Xcode's Info.plist values with each flavor's source plist. Keep Runner's
  `CURRENT_PROJECT_VERSION` and `MARKETING_VERSION` mapped to
  `FLUTTER_BUILD_NUMBER` and `FLUTTER_BUILD_NAME`, as in iOS.
- `lib/entries/app/entry.dart` owns high-level app assembly. It wires profile
  loading, database loading, provider injection, dynamic color, and the app
  shell.
- `lib/entries/habit_widget/entry.dart` owns iOS widget background startup.
  `lib/entries/app/habit_widget.dart` owns foreground refresh wiring. Native
  widget files live in `ios/HabitWidget/`:
  `App/` owns the Runner-only bridge, `Extension/` owns WidgetKit views and
  resources (also bundled in Runner for queries), and `Shared/` owns intents,
  snapshot types, slot resolution and shared display holds compiled by both
  targets. Native display mutations stay in the Runner queue; only Dart writes
  habit records. `pigeons/habit_widget.dart` owns the typed bridge contract; `make gen`
  generates its Dart API and Runner-only Swift API. Keep each engine's messenger
  separate. Keep record mutations in the existing Dart workflow/storage owners;
  see `docs/wiki/Dev꞉-iOS-Widgets.md`.
- Habit Widget is unreleased: snapshot and hold persistence accept only the
  current v2 structure, with required catalog fields and explicit action sources.
  Swift models declare supported wire versions with scoped raw-value Codable
  enums; do not use open-ended version ranges. Add a decoding dispatch only when
  another format is actually supported. Do not add compatibility defaults or
  migrations for development-only formats.
- `lib/entries/common/app_root_view.dart` owns the `MaterialApp` shell.
  Keep global app-level concerns such as locale, theme, navigator keys,
  localization delegates, and top-level builders there.
- Shared app-scoped provider code lives under:
  - `lib/providers/app_ui/` for app-wide UI preferences and view models.
  - `lib/providers/workflow/` for business workflow owners and access seams.
  - `lib/providers/support/` for support objects that are shared but not page
    features.
- Desktop window chrome, title-bar state, and persistence share the internal
  `DesktopWindowRuntime` in `packages/mhabit_desktop_window_chrome/`. Keep
  `window_manager` native handles and event requests inside that package;
  application owners should use its existing platform-independent interfaces.
- Page-local provider/view model code belongs close to its page under
  `lib/pages/**/_providers/` when the behavior is local to that page family.
- Models and domain-like data structures live in `lib/models/`.
- Persistence and profile-backed storage logic live in `lib/storage/`.
- Theme and generated icon/color code live in `lib/theme/`.
- Localization outputs live in `lib/l10n/`.

## Architecture Rules

- Preserve the existing owner boundary instead of flattening layers.
- Keep widgets focused on rendering and UI composition. Move persistence,
  workflow coordination, and app-level mutable state into providers, owners, or
  storage helpers.
- Prefer explicit composition over inheritance for app assembly and feature
  behavior.
- Keep startup concerns at the entry layer, not inside random pages or widgets.
- Reuse existing caller-facing seams before adding a new one. In this repo,
  that usually means reusing existing `*Access`, `*Owner`, or `*ViewModel`
  contracts.
- Prefer local ownership over generic helper extraction. If logic only serves a
  single owner or page family, keep it same-file private or page-local.
- Do not widen a page-local concern into `lib/providers/` unless it is clearly
  reused across page families.

## Provider And State Management

- The repo uses `provider` as the primary dependency-injection and state wiring
  mechanism.
- `ChangeNotifier`, `ProxyProvider`, `ListenableProxyProvider`, and repo-local
  proxy helpers are the normal patterns. Stay consistent with them.
- Use `AppProviders` in `lib/entries/app/providers.dart` as the root provider
  assembly point for app-scoped wiring.
- Keep provider ownership explicit:
  - if a proxy owns the notifier, prefer a single proxy-based creation path with
    explicit `create`;
  - avoid duplicating ownership with a same-type provider plus same-type proxy
    unless there is a real lifecycle reason.
- When an access interface is backed by a `Listenable` implementation, expose it
  through `ListenableProxyProvider` or `ListenableProvider`, not plain
  `ProxyProvider`.
- Use `context.read<T>()` for one-time access and actions, and
  `context.watch<T>()` or `context.select(...)` for reactive dependencies. Prefer
  `select` when only part of a value affects rendering. Use the existing
  `context.maybeRead<T>()` extension for optional dependencies; keep raw
  `Provider.of` calls inside the context extensions that implement such wrappers.
- When `context.select` or `context.watch` is used only to register a dependency,
  call it as a statement; do not assign the unused result to `_` or a dummy local.
- Implement existing lifecycle contracts when the role needs them:
  `AsyncInitialization` (`lib/common/async.dart`) for `init()`, and
  `ProviderMounted` (`lib/providers/support/commons.dart`) for owners or local
  notifiers that must reject work after disposal. Keep one lifetime flag,
  invalidate it before cleanup, and guard asynchronous publication with
  `mounted`. Initialization success, completion, and disposal are distinct states.
- Match nearby initialization and dependency-attachment patterns. Share an
  in-flight initialization when it must run once, preserve its failure/retry
  contract, and rebind listeners by dependency identity with matching cleanup.
  Reuse `ProfileHandlerLoadedMixin` or `DBHelperLoadedMixin` when the owner
  actually uses those dependencies; do not add unused mixins or parallel
  lifecycle interfaces merely for structural similarity.
- Keep existing mixin and interface method names such as `updateProfile` and
  `updateAppEvent`. For new proxy bindings, prefer `attachX` for a dependency
  the owner retains (e.g. `attachNotifyConfig`) and `setX` for a value.
- App-scoped UI preferences are typically profile-backed view models under
  `lib/providers/app_ui/`.
- Workflow-side mutable behavior belongs under `lib/providers/workflow/`.

## Profile-Backed Settings

- Persistent app settings are profile-backed. Prefer extending the existing
  profile-handler system over direct, scattered `SharedPreferences` calls.
- `ProfileViewModel` owns handler initialization and typed handler lookup.
- New persisted settings should usually be introduced as a dedicated profile
  handler in `lib/storage/profile/handlers/` plus the matching view model or
  owner integration.
- Keep preference serialization near the handler using a `Codec` or `Converter`
  when the value is not trivially scalar.
- Avoid leaking raw storage shapes into UI code.

## Models, Serialization, And Dynamic Data

- Prefer strong types, enums, interfaces, and generic contracts over weakly
  typed `bool`, `null`, or ad-hoc string protocols when the behavior carries
  business meaning.
- Keep dynamic JSON at the boundary. This repo already uses `JsonMap`,
  `JsonAdaptor`, `Codec`, and `Converter` patterns to contain dynamic data.
- When adding or changing structured data:
  - prefer typed model objects in `lib/models/`;
  - keep JSON conversion in the model or boundary codec;
  - avoid spreading `Map<String, dynamic>` through callers.
- Follow the existing generated-model style with `json_serializable`,
  `copy_with_extension`, and adjacent `part` files when the type already uses
  that pattern.
- For new WebDAV sync fields, preserve unknown JSON fields through the local DB
  and re-upload for habits, groups, and records. Fields with business meaning
  also need an explicit cross-version behavior plan.
- For workflow execution with meaningful outcomes, prefer explicit result
  contracts like `AppSyncTaskResult` over anonymous success flags.

## Storage And Data Access

- Keep SQLite and persistence concerns inside `lib/storage/`.
- Prefer going through existing storage helpers, handlers, and provider-backed
  owners instead of reading the database directly from UI code.
- If a feature already has an app-scoped access seam, route new reads and writes
  through that seam before introducing a lower-level dependency to a page.
- Use business-semantic names for runtime or calculation types. Avoid generic
  `Helper`, `Support`, or `Store` suffixes unless the type truly owns that role.

## Dart Style

- Follow `analysis_options.yaml` and the active `flutter_lints` baseline.
- Repo-specific enforced or preferred lints include:
  - explicit return types for methods;
  - final locals and final private fields when reassignment is unnecessary;
  - relative imports for files under `lib/`;
  - sorted directives and combinators;
  - enums instead of enum-like classes;
  - `StringBuffer` for incremental string assembly;
  - `const` constructors and declarations when possible;
  - avoiding unnecessary lambdas and closure parameter types.
- Write concise, technical Dart that stays readable.
- Use descriptive local and parameter names. Avoid keywords and syntax modifier
  names such as `async`, `sync`, `await`, and `yield`, even where the language
  permits them; prefer role-specific names such as `syncSettings`.
- Prefer exhaustive `switch` statements or switch expressions when they make the
  state space explicit.
- Use records when they make multi-value selection or transfer clearer and stay
  local in scope.
- Structure complete, multi-step layout resolution workflows as named
  resolvers with a public interface, a `const factory`, and a private
  implementation in the same file.
  The public `resolve()` method orchestrates validation, fallbacks, and steps;
  private steps inline their details or use local closures. Further private
  calls require actual reuse or a specific structural need. Keep distinct
  resolution phases explicit, while Flutter callbacks retain composition and
  child layout duties. Do not create a separate resolver for each predicate or
  formula; prefer existing geometry methods, record extensions, or member
  predicates for those calculations.
- For other local pure logic, prefer same-file private helpers or private
  extensions before introducing a new public abstraction.
- Avoid one-off generic helper layers when the real abstraction is still owned
  by a concrete model, codec, workflow, or page-local view model.

## Comments And API Documentation

- Use English comments consistent with nearby code. Follow Flutter/Dart style:
  `///` Dartdoc for public API contracts and `//` for implementation rationale.
- When adding or changing public APIs, constructors, fields, or record members,
  document non-obvious contracts: constraints, defaults, `null` semantics,
  results, fallbacks, and ownership or lifecycle requirements where relevant.
  Avoid comments that only repeat a declaration's name or type.
- Start Dartdoc with a concise summary, separate details into paragraphs, and
  use `[symbol]` references for related APIs. Reference existing contracts
  instead of copying upstream documentation or repeating inherited behavior.
- For geometry, state units, coordinate space and origin, and physical versus
  directional edges. Add a small fenced `text` ASCII diagram when it clarifies
  bounds, insets, alignment, or transforms; keep it consistent with the code.
- Explain invariants and reasons for platform workarounds near the implementation.
  Keep comments synchronized with behavior; document only guarantees the code
  actually enforces.

## Flutter Style

- Use `material_ui` and `cupertino_ui` for application design widgets, themes,
  routes, and component localizations. Keep foundation, widgets, services, and
  rendering imports on the Flutter SDK. Confine legacy design imports and
  compatibility scopes to the shared Markdown and reorder adapters; do not
  bridge the app shell to hide mismatched public UI types.
- Keep widgets immutable when possible.
- Use small, composable widgets and view models, but do not split code just to
  satisfy an arbitrary size rule.
- Keep heavy work, persistence, and workflow coordination out of `build()`.
- Drive business transitions through owner commands, initialization completion,
  dependency listeners, and action results. Bind widget-owned dependencies in
  the appropriate lifecycle methods; rendering should consume their state.
- Avoid `addPostFrameCallback` and `endOfFrame` as fixes for business ordering,
  missing readiness state, or notifications/navigation started during `build()`.
  Do not disguise the same workaround with a microtask, zero-duration delay, or
  timer. Use the event that establishes the actual precondition; for example,
  await a route's `completed` future when work requires its exit to finish.
- Use frame callbacks only for a real completed-layout/paint dependency or a
  framework phase restriction that existing lifecycle events cannot satisfy.
  Keep them local, one-shot or coalesced, and safe after disposal; explain the
  exact constraint beside the callback and cover the ordering with regression
  tests. A frame boundary alone does not establish business readiness.
- Keep app-shell concerns in the entry layer and page-specific logic in the page
  family.
- Prefer existing theme, localization, and navigation setup instead of
  introducing alternate app-shell patterns.
- This repo already uses `DynamicColorBuilder`, Material 3, and top-level app
  shell composition. Extend those patterns rather than bypassing them.

- Use `WindowSize` for adaptive layout decisions. For local width constraints,
  use `WindowSize.fromLayoutConstraints` so viewport-height policy stays
  centralized instead of being reimplemented at call sites.
- Device breakpoint constants belong in `lib/common/consts.dart`, with platform
  policy in `lib/extensions/app_info_extensions.dart` and default resolution in
  the owning root widget. The iOS Duo profile applies across design styles;
  explicit breakpoint overrides retain precedence. Keep device identification
  in `AppInfo`, not in renderers.

App-bar action width budgets use `AppBarActionBudget` from
`lib/widgets/app_bar_action_budget.dart`. Choose slots, candidate counts, or
explicit capacity in the page renderer, then pass its computed `primaryCapacity` and `maxPrimaryActions` fields
to the action host. Keep the default slot width in that config; page-specific
label allowances and overflow decisions remain explicit at the call site.

When only a few properties or decorations differ between platforms, compose the
existing adaptive widget and use an exhaustive `switch` for those properties; do
not duplicate whole Material/Apple widgets for the same structure and callback.
When platform widget structures differ, dispatch with an exhaustive `switch`
to separate Material/Apple child widgets. Keep shared semantic values and business
callbacks in the owner; platform children own layout and interaction. Put reusable
single-action control rows in `mhabit_adaptive_ui` when a confirmed consumer needs
them; keep rows with independent actions separate from single-action controls.

## Theme And Localization

- Theme setup is owned by app entry and theme-related view models.
- `AppThemeViewModel` owns the persisted UI style and Apple Sidebar appearance.
  UI style is a regular display setting on every platform. Sidebar appearance is
  shown in display settings whenever `AdaptiveStyle.of(context)` resolves to
  Apple, on every platform, and defaults to automatic.
- If a change affects theme behavior, check both the app entry wiring and the
  profile-backed theme handlers before adding new state.
- Keep custom color behavior inside the existing theme model and generated color
  pipeline.
- Flutter localization is generated. Edit the source localization inputs, not the
  generated localization outputs.
- Use `appLocalizationsDelegates` for application and test hosts. Flutter 3.47's
  generated `L10n.localizationsDelegates` still references the SDK design
  localizations; keep the generated output intact and maintain the standalone
  design delegates in `lib/common/consts.dart`.
- Use a representative locale when testing localized UI behavior. Add locale
  cases when they exercise distinct behavior, such as script resolution or
  fallback. Keep exact translations out of multilingual test expectations.
- When a new ARB key can reuse an existing translation, declare the key in
  `assets/l10n/en.arb` and map the new key to the source key in
  `configs/l10n_refs.json`. Match meaning and placeholders. Normalization
  fills only missing translations from the same locale's ARB file.
- Use the existing normalization and generation workflow when changing l10n:
  `make normalize-l10n`, then `make gen` or the narrower needed step.
- Esperanto uses `l10n_esperanto` delegates in `lib/common/consts.dart`.
  `lib/main.dart` initializes standard `intl` date tables before custom locale
  data is loaded. Keep the ARB and Widget snapshot locale as `eo`.
- Widget strings live in `ios/HabitWidget/Extension/*.lproj/Localizable.strings`
  with PascalCase `HomeWidget*` keys. Use bare keys in the English source table
  and accept quoted keys in translations saved by Weblate. `make gen` fills
  missing entries through `configs/l10n_strings_refs.json` without replacing
  existing translations.
  For localization, snapshots carry only the locale. Preserve script and region
  when matching Apple locale names (`zh-Hans` / `zh-Hant`).
  Runtime text falls back from the selected language to `en.lproj`, then to
  the exhaustive Swift `englishDefault` switch.

## Generated Code

- Do not hand-edit generated files unless the task explicitly requires it and no
  source-of-truth alternative exists.
- Common generated outputs in this repo include:
  - `*.g.dart` model, provider, and builder outputs;
  - localization outputs under `lib/l10n/`;
  - generated theme icon and color files under `lib/theme/_icons/` and
    `lib/theme/_colors/`;
  - generated asset accessors such as `lib/assets/assets.gen.dart`.
- Change the owning source file, annotation, config, or generator input first,
  then regenerate.
- Keep generation centralized in the Melos `build-runner` script. Make, shell,
  and CMD entrypoints should delegate to it; `verify-generated` additionally
  owns normalization and Git-state comparison.

## Validation

- After changes, run the narrowest useful validation first.
- Prefer this order when applicable:
  - focused test for the touched slice;
  - focused analysis or formatting check for the touched slice;
  - generation verification when generated outputs are involved;
  - broader repo commands only when the smaller check is insufficient.
- Typical validation commands are:
  - `make format`
  - `make fix`
  - `make gen`
  - `make verify-generated`
  - `make test`
- When touching app or package generation inputs, prefer validating with the
  repo wrappers rather than raw one-off tool invocations.

## Avoid

- Do not add a second state-management approach for normal app state.
- Do not bypass existing provider or access seams from pages just because a
  lower-level object is reachable.
- Do not spread raw dynamic maps through the app when an existing typed boundary
  can own the conversion.
- Do not promote page-local logic into shared layers without clear reuse.
- Do not widen a narrow user request into unrelated refactors.
- Do not edit generated files as the primary change surface.

## References

- `README.md`
- `Makefile`
- `analysis_options.yaml`
- `pubspec.yaml`
- `lib/main.dart`
- `lib/entries/app/entry.dart`
- `lib/entries/common/app_root_view.dart`
- `lib/entries/app/providers.dart`
- `docs/wiki/Dev꞉-Build-From-Source.md`
