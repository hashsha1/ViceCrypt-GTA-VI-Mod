![ViceCrypt — Native 3D In-Phone Crypto Exchange for GTA VI](thumbnail.jpg)

# ViceCrypt — CryptoTrade (GTA VI / VODKA)

A standalone **C++ ASI mod** for **GTA VI (VODKA + ViceHook)** that adds a full **native 3D in-phone cryptocurrency exchange ("ViceCrypt")** to your smartphone — featuring **6 Leonida coins**, live **24-hour price charts** driven strictly by **in-game time**, and direct **BuckMe checking account** deposits & withdrawals (**bank account only, zero cash**).

---

## Features

- **100% Standalone ASI + Built-in Multi-App Phone Hub:**
  - Only depends on `ViceHook.dll` and built-in Windows libraries (`KERNEL32.dll`, `USER32.dll`, `gdiplus.dll`) — zero dependency on Kerosene or any external helper DLL.
  - **Built-in VicePhoneHub:** Compiled directly into `CryptoTrade.asi` (and `VehicleTax.asi`). If you install ViceCrypt by itself, it appears directly on the 3D phone home screen. If you also run **VehicleTax** (or other compatible phone mods alongside **Homestead**), it automatically combines them into a sleek **Apps Hub** tile on slot 16 so no app ever disappears or collides on hooks.
- **Native 3D Smartphone UI:**
  - Renders directly **inside GTA VI's 3D smartphone display** via D3D12 with custom PNG icon and header artwork — no external 2D overlay window.
- **6 Leonida Cryptocurrencies & Live Charts:**
  - Trade 6 lore-friendly coins with distinct volatility profiles, average buy-in tracking, unrealized P&L, and real-time 24-hour sparkline/detail charts.
- **100% In-Game Time Driven Market:**
  - Prices evolve strictly with **GTA VI's in-game clock** (`UpdateIntervalGameMinutes=10` by default) — sleeping, advancing time, or playing normally moves the market realistically with mean-reverting trends, momentum, and occasional market shocks.
- **BuckMe Bank Account Only (No Cash):**
  - Deposit directly from your **BuckMe checking account** into your ViceCrypt USD wallet and withdraw profits straight back to **BuckMe** as real bank transactions. Cash is never touched.
- **Multilingual Support:**
  - Automatically adapts to your GTA VI language (**English, German, French, Spanish** — or override manually in `CryptoTrade.ini`).
- **Persistent Portfolio & Clean Hot-Reload (`Insert`):**
  - Your portfolio, USD balance, average entry prices, and full price history are saved automatically in `CryptoTrade_state.dat`.

---

## Available Coins

| Ticker | Name | Risk / Volatility |
|---|---|---|
| **`VTC`** | ViceToken | Blue-chip, steady swings |
| **`LEO`** | LeonidaCoin | Large-cap, moderate volatility |
| **`SOL`** | SolChain | Mid-cap, high growth & swings |
| **`GTR`** | GatorByte | Speculative altcoin |
| **`FLM`** | FlamingoFi | DeFi token, sharp moves |
| **`PUG`** | VicePug | High-volatility meme coin |

---

## Requirements

- **GTA VI** running via **VODKA**
- **ViceHook** (`ViceHook.dll` installed in VODKA's `mods` folder)

---

## Installation

### Automatic (Recommended)

1. Extract this package.
2. Double-click **`Install.bat`**.
3. Enter your VODKA folder path (e.g., `C:\Users\YourName\AppData\Local\VODKA`) — or press **`Enter`** to accept the auto-detected default path.
4. `CryptoTrade.asi`, `CryptoTrade.ini`, and `CryptoTrade\assets\` will be installed into `<VODKA>\mods\`.

> **Note on Multi-App Compatibility (Phone Hub):** No separate PhoneHub file is required — the shared `VicePhoneHub` is built directly into both `CryptoTrade.asi` and the latest `VehicleTax.asi`. Simply make sure both `.asi` files are up to date.

### Manual

Copy the contents of the `files\` folder into your VODKA `mods` folder (default: `%LOCALAPPDATA%\VODKA\mods\`):

- `files\CryptoTrade.asi` → `<VODKA>\mods\CryptoTrade.asi`
- `files\CryptoTrade.ini` → `<VODKA>\mods\CryptoTrade.ini`
- `files\CryptoTrade\assets\app_icon.png` → `<VODKA>\mods\CryptoTrade\assets\app_icon.png`
- `files\CryptoTrade\assets\app_banner.png` → `<VODKA>\mods\CryptoTrade\assets\app_banner.png`

### Uninstall

Run **`Uninstall.bat`** and enter your VODKA folder path, or manually remove `CryptoTrade.asi`, `CryptoTrade.ini`, `CryptoTrade_state.dat`, and the `CryptoTrade\` folder from `<VODKA>\mods\`.

---

## Controls

### Inside ViceCrypt (3D Phone App)

| Input (Keyboard / Controller) | Action |
|---|---|
| **`↑` / `↓`** or **D-Pad Up / Down** | Navigate coins / trade actions / bank actions |
| **`←` / `→`** or **D-Pad Left / Right** | Switch between Market & Bank view, or change USD / % preset amount |
| **`Enter`** or **`A`** | Open coin trade chart / execute Buy, Sell, Deposit, or Withdraw |
| **`Space`** or **`X`** | Quick-toggle BuckMe Bank transfer screen |
| **`Esc` / `Backspace`** or **`B`** | Go back / return to the 3D phone home screen |

### Inside the Apps Hub (when multiple compatible phone mods are installed)

| Input (Keyboard / Controller) | Action |
|---|---|
| **`↑` / `↓`** or **D-Pad Up / Down** | Select app (**ViceCrypt**, **VehicleTax**, etc.) |
| **`Enter` / `Space`** or **`A`** | Launch selected app |
| **`Esc` / `Backspace`** or **`B`** | Return to the 3D phone home screen |

---

## Configuration (`CryptoTrade.ini`)

### `[General]`

| Option | Default | Description |
|---|---|---|
| `RegisterPhoneTile` | `1` | `1` = register ViceCrypt on the 3D phone home screen / Apps Hub |
| `PhoneTileIconHash` | `0` | Leave `0` to use the custom `app_icon.png` |
| `ShowNotification` | `1` | `1` = show in-game toast on BuckMe deposits and withdrawals |
| `Language` | `auto` | `auto` (matches game language) or `en`, `de`, `fr`, `es` |
| `DebugLog` | `0` | `0` = quiet (default), `1` = verbose diagnostics in `ViceHook.log` |

### `[Market]`

| Option | Default | Description |
|---|---|---|
| `UpdateIntervalGameMinutes` | `10` | In-game minutes per market price tick (`5`–`60`) |
| `TradingFeePercent` | `0.5` | Trading fee per buy/sell in percent (`0.0`–`5.0`) |
| `VolatilityScale` | `1.0` | Global volatility multiplier (`0.5` calmer, `1.8` wilder) |

---

## Notes

- Intended for **offline single-player** only.
- Uses **BuckMe checking account only** — never touches cash.
- Coexists seamlessly with **Homestead** and **VehicleTax** via the built-in **VicePhoneHub**.

---

## Author & Sharing

- **Author:** **Integer**
- **Redistribution / Sharing:** If you share, showcase, or redistribute this mod anywhere, you **must credit Integer as the author** and **include a link/reference back to the original repository**.
