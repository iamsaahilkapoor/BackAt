# BackAt. Design System (`DESIGN.md`)

Locked visual DNA extracted from the approved reference screenshots via `/design-transplant`, aligned with `/unslop`, `/apple-design`, `/magic-ui`, `/material-design-3`, and `/impeccable`.

## Core Principles
1. **Zero Domain Leakage:** Reference screenshots are geometry, proportion, surface contrast, and spacing grammar only. Banned source terms: `"Hi Desmond"`, `"How can i help you today?"`, `"Featured Agents"`, `"Reminders"`, `"Research"`, `"Meeting Notes"`, `"Dots / Opus / Muse / Fable"`, `"Ask Gritten"`, microphone icon, fake portrait avatar.
2. **Quiet Chrome, Focal Status:** Backgrounds, grouped cards, and dividers stay neutral. Saturated color appears strictly inside status pills (`Available`, `Cooling down`, `Back soon`), AI service brand icons, and the `#0087A8` brand accent.
3. **100% Local & Honest:** No fake greetings, no chat illusions. Every input and button maps directly to local SQLite/Drift state.

## Three-Layer Color Tokens

| Token | Light Mode | Dark Mode | Role |
|---|---|---|---|
| `canvas` (Level 0) | `#FFFFFF` | `#0C0D0F` | Primary viewport background |
| `surface` (Level 1) | `#F4F5F7` | `#16181C` | Grouped service card |
| `surfaceSubtle` (Level 2) | `#ECEEF1` | `#1F2329` | Nested controls, notes, inputs |
| `border` | `#E6E8EC` | `#252930` | `1px` hairline dividers & bare circle buttons |
| `textPrimary` | `#111315` | `#F3F4F6` | Hero line 1, row titles, active labels |
| `textSecondary` | `#4A5058` | `#B0B6BE` | Body copy, secondary buttons |
| `textMuted` | `#6E747C` | `#8E959E` | Hero line 2, metadata, inactive icons |
| `accent` | `#0087A8` | `#0099BD` | Brand teal: focus rings, switches, launcher/splash |
| `dockBg` | `#0D0E10` | `#1C1F24` | Bottom rounded-top dock shell |
| `dockControl` | `#1C1F24` | `#252930` | Quick-prompt input & circle buttons inside dock |
| `dockPrimary` | `#FFFFFF` | `#FFFFFF` | Elevated center `+` pill button |
| `dockPrimaryInk` | `#0D0E10` | `#0D0E10` | Icon inside elevated center `+` pill |
| `pillAvailableBg / Fg` | `#A6F556` / `#0F2A03` | `#1F3B12` / `#A6F556` | Available status pill |
| `pillCoolingBg / Fg` | `#FF9457` / `#331300` | `#3D2111` / `#FFA36B` | Cooling-down status pill |
| `pillSoonBg / Fg` | `#7CC8FF` / `#052238` | `#112A3E` / `#8DD0FF` | Back soon (`≤ 5m`) / prompt queued pill |

## Typography & Casing Lock
- **Casing:** Sentence case globally (no ALL-CAPS tracked labels).
- **Hero headline:** `32sp`, `height: 1.12`, `letterSpacing: -0.8`. Line 1: `w600 textPrimary`. Line 2: `w400 textMuted`.
- **Card section header:** `15sp`, `w600`, `letterSpacing: -0.2`.
- **Row title:** `15sp`, `w600`, `maxLines: 1`, ellipsis.
- **Row metadata:** `12.5sp`, `w400`, `textMuted`, `maxLines: 1`, ellipsis.
- **Status pills & countdowns:** `12.5sp`, `w600`, `FontFeature.tabularFigures()`, single-line locked.

## Spacing & Concentric Radii (`4px` grid)
- Outer horizontal margins: `20px` (mobile), `28px` (desktop).
- Grouped service card: `borderRadius: 26`, internal padding `18px`, row vertical padding `14px`, hairline divider `1px`.
- Peeking rim badges: up to `4` `30×30px` squircles (`borderRadius: 10`, `2px` `canvas` border), overlapping top-right card rim by `15px`.
- Service icon tiles: `38×38px` squircles (`borderRadius: 12`) inside rows and `40×40px` inside detail header.
- Bottom dark dock: top radius `28px`, horizontal padding `16px`, safe-area bottom inset respected, `3` navigation destinations (**Tracking**, center white **`+`** Add/Manage pill, **Settings**).

## Motion & Accessibility
- Instant press feedback (`scale: 0.985`, `100ms`, `Curves.easeOut`), respecting `MediaQuery.disableAnimationsOf(context)`.
- Zero animation on keyboard shortcuts (`Ctrl/Cmd+N`, `Ctrl/Cmd+K`).
- Touch targets `>= 44×44dp` on mobile for all interactive controls.
