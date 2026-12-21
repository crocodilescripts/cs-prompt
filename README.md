# CS Prompt

Interaction prompt next to the radar, made by Crocodile Scripts. Free.

## Install

1. Put the `cs-prompt` folder in your resources.
2. In server.cfg add `ensure cs-prompt` before the scripts that use it.

## Use

```lua
exports['cs-prompt']:Show('shop', { key = 'E', text = 'Open the shop', color = '#29d9c8' })
exports['cs-prompt']:Hide('shop')
```

Several prompts can be active at once; the last one shown is displayed. `color` is optional (`#rrggbb`).

## Credit

Made by Crocodile Scripts (byCrocodile), https://cs-script-s.tebex.store. Free to use and modify under CC BY-NC 4.0 (see LICENSE): keep the credit, do not sell it or any copy of it.
