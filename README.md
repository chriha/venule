# Venule

A small modal editor for the terminal, written in [Blood](https://github.com/anomalyco/blood). It works like vim and shows you the keys as you go.

## Install

You need a Mac with Apple Silicon (macOS 15 or newer) and the Xcode command line tools, or Linux.

```sh
git clone --depth 1 https://github.com/anomalyco/blood /tmp/blood
sh /tmp/blood/tools/install/install.sh --version 0.0.23
export PATH="$HOME/.blood/bin:$PATH"

blood pkg fetch                                # once, for the libraries
blood build venule.main -o ~/.local/bin/ven    # any folder on your PATH
```

Blood is young and changes quickly, so stay on 0.0.23 until Venule is updated.

## Use

```sh
ven                 # start with the file search
ven config/app.toml # open files
ven README.md:42    # open at line 42 (:42:7 for the column too)
ven src             # start in a folder's file tree
```

Press `Space` and wait a moment for the menu. Keys drawn in colour with a `›` are groups: they open more keys, and `Backspace` goes back. Press `:` to search every command. Commands show their shortcut and their `:` name.

| Keys | What they do |
| --- | --- |
| `h j k l`, `w b e`, `0 ^ $`, `gg G`, `{ }`, `%`, `f t F T ; ,` | move |
| `d c y > <` with a motion or `i`/`a` + `w p " ' ( [ {` | change text |
| `x s r ~ J D C S Y p P o O i a I A` | as in vim |
| `v V` | select text or lines |
| `/ ? n N *` | search; capitals make it exact |
| `u`, `Ctrl r`, `.` | undo, redo, repeat |
| `jj` | leaves insert mode, like `Esc` |
| `Space f` then `f b p n s a x` | files: find, list the open ones, previous, next, save, save all, close |
| `Space a` then `f` | actions for the text under the cursor: format JSON or TOML, also in a Markdown code block |
| `]d [d`, `K`, `Space d` | next and previous problem, its whole message, all problems in the open files |
| `Space /`, `Space e`, `Space ,` | search in all files, file tree, settings |
| `Space !`, `Space o` | run a shell command, show its output again |
| `:w :q :wq :wa :qa :e name :42 :s/a/b/ :%s/a/b/g` | as in vim |

`/` looks for plain text. `:s` takes a regular expression, with `$1` or `\1` for groups.

## Problems

Venule checks JSON, TOML and YAML itself while you edit. A line with an error gets a red `●`, one with a warning a yellow `▲`, and the message shows when the cursor is on that line. A new problem waits until you leave insert mode.

The checks look at the format, not at which keys a program knows. After the first error the rest of the file is not checked. Comments and a comma after the last item are fine in `.jsonc` files, `tsconfig.json`, `.vscode` folders and a few others. YAML templates such as Helm's and `.json5` files are not checked. Files over 200 KB are checked when you pause, and files over 32 MB not at all.

## Shell commands

`:! cargo test` runs a command in your shell and shows what it prints in a panel you can scroll. `Ctrl c` stops it, `Esc` hides the panel while it goes on, and `r` runs it again. A `%` on its own stands for the open file, so `:! wc -l %` works. Open files that the command changed are read again, unless they have unsaved changes. Programs that ask questions do not work here, because they get no input.

## Settings

They live in `~/.config/venule/config.toml` (or under `$XDG_CONFIG_HOME`) and nowhere else. `Space ,` opens the file, or a new one with every setting in it, and saving it applies it.

```toml
theme = "mocha"             # mocha, macchiato, frappe or latte
line_numbers = "relative"   # relative, absolute or off
center_cursor = false       # true keeps the cursor's line in the middle
key_hints = true            # the line of keys at the bottom, and the menu
leave_insert = "jj"         # typed quickly it works like Esc; "" turns it off
```

## Not there yet

Plugins, split windows, macros and the system clipboard for `y` and `p`. Pasting from the terminal works.

## Code

| File | What is in it |
| --- | --- |
| `text.blood` | the lines of a file, the one way to change them, undo |
| `motion.blood` | motions and text objects |
| `editor.blood` | modes, and what each key does |
| `commands.blood` | the table of commands, files, replace |
| `pickers.blood` | file, text and command search, the file tree |
| `check.blood` | the checks for JSON, TOML and YAML, and the list of problems |
| `shell.blood` | shell commands and the panel with their output |
| `settings.blood` | the settings file |
| `highlight.blood` | colours for JSON, TOML, YAML and Markdown |
| `theme.blood`, `view.blood` | Catppuccin, and drawing the screen |
| `main.blood` | the terminal, and starting shell commands |

Run the tests with `blood test`.
