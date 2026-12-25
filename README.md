> **Archived:** This standalone macOS prototype has been superseded by the unified Windows & macOS monitor in [**SysDeck (Pulse)**](https://github.com/turantoprakbilge/Pulse).

# System Pulse Widget

## macOS

`macOS/` contains a native Apple-silicon-optimized menu-bar application for macOS 14+. It does not require administrator rights and features:

- **Customizable Menu Bar Modes:** Choose between `Power (W/A)`, `CPU/RAM`, `CPU/Temp`, `Network (↓/↑)`, or `All-in-One Compact`.
- **Live Sparkline Charts:** Real-time smooth trend graphs for CPU, RAM, GPU, and Network activity.
- **Top Resource Processes:** Live monitoring of top 4 CPU & Memory consumer applications.
- **CPU & GPU Telemetry:** Overall load, clock frequencies, P-Core & E-Core breakdown, and unified SoC temperature.
- **Fan & Cooling Monitor:** Real-time RPM tracking for dual Apple Silicon cooling fans.
- **Battery Diagnostics:** Live wattage (charge/discharge), amperage, estimated remaining time, battery health percentage, cycle count, and temperature.
- **Network & Ping:** Anonymized throughput (↓ / ↑) and live ping latency.
- **Launch at Login:** Built-in auto-start toggle powered by `ServiceManagement`.

Install it as a regular macOS app (appears in Applications and Launchpad):

```zsh
cd macOS
./install-app.sh
```

Or run it from Terminal without installing:

```zsh
cd macOS
./build-and-run.sh
```

Building requires `macmon` (`brew install macmon`). The installer bundles the MIT-licensed helper inside the app, so the installed `.app` has no runtime dependency on Homebrew.

## Windows

[Pulse](https://github.com/turantoprakbilge/Pulse) is the Windows desktop monitor.

## License

[MIT](LICENSE)
