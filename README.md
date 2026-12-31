# Capacitor Persistent Account Plugin: iOS Keychain and Android Account Storage

<a id="capgocapacitor-persistent-account"></a>

Store a user's account data in platform-specific storage from your Capacitor app. On supported native platforms, account data can still be there after a delete and reinstall when the OS keeps it: iOS uses the Keychain, and Android uses `AccountManager` (retention after uninstall on Android depends on system preservation). Install `@capgo/capacitor-persistent-account` on iOS (Keychain), Android (`AccountManager`), and Web (web uses `localStorage` under `capacitor_persistent_account`, which does not survive clearing site data). Usable in Ionic and plain Capacitor apps.

<a href="https://capgo.app/?ref=plugin_persistent_account"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-persistent-account" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_persistent_account">➡️ Get started for free</a></h2>
  <p>14-day free trial</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_persistent_account) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-persistent-account` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-persistent-account to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_persistent_account) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_persistent_account)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-persistent-account/main/assets/github-social-preview.png" alt="Capacitor persistent account plugin for Ionic and Capacitor: native secure storage on iOS Keychain and Android AccountManager" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Save**: `saveAccount()` stores any serializable account data.
- **Read**: `readAccount()` returns it, including after a reinstall when the platform kept the data.
- **iOS**: stored in the Keychain.
- **Android**: stored with `AccountManager`.
- **Platforms**: iOS, Android and Web. Web uses `localStorage`, which does not survive clearing site data.

## Documentation

The most complete doc is the [Capacitor Persistent Account plugin documentation](https://capgo.app/docs/plugins/persistent-account/) (native secure storage on iOS Keychain and Android `AccountManager`, persist data after reinstall on those platforms; Web falls back to unencrypted JSON in `localStorage`).

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-persistent-account` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-persistent-account
npx cap sync
```

## Migrating from v8 to v9

v9 of `@capgo/capacitor-persistent-account` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-persistent-account@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Need more features? Full-suite Capgo plugins

This plugin is a focused, lightweight package. If you need a broader native feature set in one plugin:

- [`@capgo/capacitor-native-biometric`](https://github.com/Cap-go/capacitor-native-biometric) ([docs](https://capgo.app/docs/plugins/native-biometric/)): Need more than Storing user account data securely in native Keychain / persistent storage so it survives app reinstalls? `@capgo/capacitor-native-biometric` includes this plus Biometric authentication prompts and multi-key encrypted credential/data APIs (`capacitor-native-biometric`), or general multi-key KV storage with prefixing/listing (`capacitor-secure-storage`).

### Complementary Capgo plugins

- [`@capgo/capacitor-secure-storage`](https://github.com/Cap-go/capacitor-secure-storage) ([docs](https://capgo.app/docs/plugins/secure-storage/)): `capacitor-persistent-account` is a minimal two-method (`saveAccount`/`readAccount`) wrapper for one reinstall-persisted account payload; use `capacitor-secure-storage` for general multi-key encrypted KV storage.
<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`readAccount()`](#readaccount)
* [`saveAccount(...)`](#saveaccount)
* [`getPluginVersion()`](#getpluginversion)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor Persistent Account Plugin

Provides persistent storage for account data across app sessions using platform-specific
secure storage mechanisms. On iOS, this uses the Keychain. On Android, this uses
AccountManager. This ensures account data persists even after app reinstallation.

### readAccount()

```typescript
readAccount() => Promise<{ data: unknown | null; }>
```

Reads the stored account data from persistent storage.

Retrieves account data that was previously saved using saveAccount(). The data
persists across app sessions and survives app reinstallation on supported platforms.

**Returns:** <code>Promise&lt;{ data: unknown; }&gt;</code>

--------------------


### saveAccount(...)

```typescript
saveAccount(options: { data: unknown; }) => Promise<void>
```

Saves account data to persistent storage.

Stores the provided account data using platform-specific secure storage mechanisms.
The data will persist across app sessions and survive app reinstallation.
Any existing account data will be overwritten.

| Param         | Type                            | Description                                       |
| ------------- | ------------------------------- | ------------------------------------------------- |
| **`options`** | <code>{ data: unknown; }</code> | - The options object containing the data to save. |

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version

Returns the version string of the native plugin implementation. Useful for
debugging and ensuring compatibility between the JavaScript and native layers.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

--------------------

</docgen-api>
