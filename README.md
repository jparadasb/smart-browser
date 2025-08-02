# Smart Browser Launcher

A customizable URL handler that opens specific websites with the browser, profile, and mode (e.g., incognito or new window) you choose — all defined in a simple JSON config.

Ideal for people who:

* Use multiple browser profiles (e.g., Work vs Personal).
* Want certain URLs to always open in incognito mode.
* Like Firefox, Chrome, Brave, or anything else.

---

## 🚀 Features

* 🔗 Match URLs via wildcard patterns (`*example.com*`).
* 🌐 Launch URLs with your preferred browser.
* 👤 Support for browser profiles.
* 🕵️ Incognito / private window support.
* 🪿 Optionally open in new windows.
* 🧠 Fallback to your configured `default_browser` if no rule matches.

---

## 📦 Installation

```bash
git clone https://github.com/yourusername/smart-browser-launcher.git
cd smart-browser-launcher
./install.sh
```

> `rules.json.example` will be copied to `~/.config/smart-browser/rules.json`. A `.desktop` entry will also be created and registered as the default handler for http/https links.

---

## ⚙️ Configuration

Your config lives at:

```
~/.config/smart-browser/rules.json
```

### Example

```json
{
  "default_browser": "firefox",
  "default_profile": "default",
  "browsers": {
    "chrome": "/usr/bin/google-chrome-stable",
    "brave": "/usr/bin/brave-browser",
    "firefox": "/usr/bin/firefox"
  },
  "rules": [
    {
      "patterns": ["*jira.company.com*", "*confluence.company.com*"],
      "browser": "chrome",
      "profile": "Work",
      "incognito": false,
      "new_window": true
    },
    {
      "patterns": ["*youtube.com*", "*reddit.com*"],
      "browser": "brave",
      "incognito": true
    },
    {
      "patterns": ["*mozilla.org*"],
      "browser": "firefox",
      "profile": "dev",
      "new_window": true
    }
  ]
}
```

### Fields

* `default_browser`: Required fallback browser if no rule matches.
* `default_profile`: Optional profile for default browser.
* `browsers`: Map of browser identifiers to absolute paths.
* Each rule:

  * `patterns`: List of wildcard strings to match against the URL.
  * `browser`: Must match a key in the `browsers` section.
  * `profile` (optional): Browser profile name.
  * `incognito` (optional): Boolean, opens in private/incognito mode.
  * `new_window` (optional): Boolean, opens in a new window (if supported).

---

## 🚀 Usage

```bash
./smart-browser.sh https://jira.company.com/board/123
```

Or register it as your system's default browser.

---

## 🖇 Set as default browser

The install script **does not automatically change your default browser**. You must do it manually if desired.

The install script places a `.desktop` file in `~/.local/share/applications/`:

```
[Desktop Entry]
Name=Smart Browser
Exec=/path/to/smart-browser.sh %u
Type=Application
Terminal=false
Categories=Network;WebBrowser;
MimeType=x-scheme-handler/http;x-scheme-handler/https;
```

And registers it automatically:

```bash
# Linux users (optional)
xdg-mime default smart-browser.desktop x-scheme-handler/http
xdg-mime default smart-browser.desktop x-scheme-handler/https
xdg-settings set default-web-browser smart-browser.desktop
```

You can test it by clicking links in apps like Thunderbird or running:

```bash
xdg-open "https://example.com"
```

---

## 🍏 macOS Support

Smart Browser Launcher is compatible with macOS with a few differences:

* macOS uses different browser paths, such as:

  ```json
  {
    "chrome": "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
    "firefox": "/Applications/Firefox.app/Contents/MacOS/firefox"
  }
  ```

* It uses `open -na "App" --args ...` to launch browsers.

* `.desktop` files and `xdg-mime` do not apply.

To use it as default, go to **System Settings > General > Default Web Browser** or use tools like [`duti`](https://github.com/moretension/duti).

---

## 🔠 Requirements

* `bash`
* `jq`

On Arch Linux:

```bash
sudo pacman -S jq
```

---

## 🤝 Contributing

PRs welcome! Especially for:

* More browser support.
* Improved profile detection.
* Better DE integration.

---

## 📜 License

MIT
