#!/usr/bin/env bats

setup() {
  export HOME="$BATS_TMPDIR"
  mkdir -p "$HOME/.config/smart-browser"
  cat >"$HOME/.config/smart-browser/rules.json" <<EOF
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
EOF
}

@test "Routes jira.company.com to Chrome (Work profile)" {
  run bash bin/smart-browser "https://jira.company.com/board/123"
  [[ "$output" =~ /usr/bin/google-chrome-stable.*--profile-directory=\"Work\".*https://jira.company.com/board/123 ]]
}

@test "Routes youtube.com to Brave (incognito)" {
  run bash bin/smart-browser "https://youtube.com/watch?v=123"
  [[ "$output" =~ /usr/bin/brave-browser.*--incognito.*https://youtube.com/watch?v=123 ]]
}

@test "Routes mozilla.org to Firefox (dev profile)" {
  run bash bin/smart-browser "https://mozilla.org/en-US/"
  [[ "$output" =~ /usr/bin/firefox.*-P \"dev\".*https://mozilla.org/en-US/ ]]
}

@test "Unknown domain uses default browser (firefox, default profile)" {
  run bash bin/smart-browser "https://unknownsite.com"
  [[ "$output" =~ No\ matching\ rule\ found ]]
  [[ "$output" =~ /usr/bin/firefox.*https://unknownsite.com ]]
}