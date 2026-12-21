# Changelog

## [1.2.2](https://github.com/zebbra/zebbra_credo/compare/v1.2.1...v1.2.2) (2026-12-21)


### Bug Fixes

* **deps:** upgrade erlang to 29.2.1 ([#14](https://github.com/zebbra/zebbra_credo/issues/14)) ([2db7836](https://github.com/zebbra/zebbra_credo/commit/2db78360a11426c0e53239a6f02dd3ea300b14d4))

## [1.2.1](https://github.com/zebbra/zebbra_credo/compare/v1.2.0...v1.2.1) (2026-12-10)


### Miscellaneous

* mark AddChecks.call/2 as a Credo task callback ([#5](https://github.com/zebbra/zebbra_credo/issues/5)) ([5a46eb3](https://github.com/zebbra/zebbra_credo/commit/5a46eb3a7c188ef0b3063157d4affa0c63ae9a96))

## [1.2.0](https://github.com/zebbra/zebbra_credo/compare/v1.1.0...v1.2.0) (2026-11-26)


### Features

* EnumLookup flags an enum's options built by hand ([dafceef](https://github.com/zebbra/zebbra_credo/commit/dafceefce8bd5ecd5da41d93519944ff6e7b5e14))

## [1.1.0](https://github.com/zebbra/zebbra_credo/compare/v1.0.0...v1.1.0) (2026-11-26)


### Features

* add EnumLookup ([9bd8c50](https://github.com/zebbra/zebbra_credo/commit/9bd8c50490d7f6d8fd8453e7d6135f4248e58f28))

## 1.0.0 (2026-11-25)


### Features

* add AshAiToolGuard ([0698c45](https://github.com/zebbra/zebbra_credo/commit/0698c45ad27873b6e767e493d29d867a39126657))
* add AshEntryPoints ([d481585](https://github.com/zebbra/zebbra_credo/commit/d481585632927aeb86c47653afaf843922fe2466))
* add AssignInRender ([a709a4a](https://github.com/zebbra/zebbra_credo/commit/a709a4af52bc008da49352f5bc4aefa6258d3530))
* add EnumKernel ([cfa9962](https://github.com/zebbra/zebbra_credo/commit/cfa99622197a92b299002398253f5f1c5a63eb48))
* add ForbiddenCalls with the house preset ([1e400c9](https://github.com/zebbra/zebbra_credo/commit/1e400c95c3c973df1a153d61e4fa8b5ef051fb16))
* add NoAnonymousDslFunctions ([b72accc](https://github.com/zebbra/zebbra_credo/commit/b72accca31769bd7c9544217150666e73f59dd4e))
* add RawSql ([47ef38b](https://github.com/zebbra/zebbra_credo/commit/47ef38b0ce2f5b073e14233fdfae83bafa2468f5))
* add ScopeNotActor ([8ad524f](https://github.com/zebbra/zebbra_credo/commit/8ad524f5c9d7183b0d4b0a2da705305b64d9f092))
* add SystemComment ([7d16dc4](https://github.com/zebbra/zebbra_credo/commit/7d16dc44ca5074b512986bf571bb9e77899984cf))
* add the plugin that enables the house checks ([8df538b](https://github.com/zebbra/zebbra_credo/commit/8df538b7f38add96b03893e4aab5a78f09f073a2))


### Bug Fixes

* build SystemComment line map once and skip nested test paths ([d7ff41c](https://github.com/zebbra/zebbra_credo/commit/d7ff41cd8ad648281454b8e57f2d212c96bd335f))
* check only lib/ in the four checks that had no files default ([0f2f2c1](https://github.com/zebbra/zebbra_credo/commit/0f2f2c14c39d8447e847d179b5ac653f163fe499))
* give ScopeNotActor one rule for where the system comment sits ([c9700a3](https://github.com/zebbra/zebbra_credo/commit/c9700a35b5d9f98ca2a0cda9bcb4bfa62fad056f))
* let the application's PubSub child spec name Phoenix.PubSub ([eb6032f](https://github.com/zebbra/zebbra_credo/commit/eb6032f19209443eb1dbddfaf9d123e62cdf7c20))
* match file globs at any path segment boundary ([fd9bb67](https://github.com/zebbra/zebbra_credo/commit/fd9bb679b91e58a8930bcfd2bca9e8527c802eb9))
* name the allowed: list in RawSql's fragment message ([38db65a](https://github.com/zebbra/zebbra_credo/commit/38db65aca4dde0f1ccd2a36bb0fc051c15d35beb))
* NoAnonymousDslFunctions only checks the Ash DSL and skips &1 ([dd0b788](https://github.com/zebbra/zebbra_credo/commit/dd0b788ccd5a44fd05d53b49c1815ab3498a2ed1))
* tag releases v&lt;version&gt; without the component name ([ac444c3](https://github.com/zebbra/zebbra_credo/commit/ac444c39923f2046d51eb87f55f5f8bdfebd4f55))
* validate the plugin params up front with one clear error each ([984b648](https://github.com/zebbra/zebbra_credo/commit/984b6481e4dd914b3a65af2a6b8dfd7f260ae8f4))

## Changelog
