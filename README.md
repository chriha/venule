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
ven +42 README.md   # open at line 42
ven src             # start in a folder's file tree
```

Press `Space` and wait a moment for the menu, or `:` to search every command. Commands show their shortcut and their `:` name.

| Keys | What they do |
| --- | --- |
| `h j k l`, `w b e`, `0 ^ $`, `gg G`, `{ }`, `%`, `f t F T ; ,` | move |
| `d c y > <` with a motion or `i`/`a` + `w p " ' ( [ {` | change text |
| `x s r ~ J D C S Y p P o O i a I A` | as in vim |
| `v V` | select text or lines |
| `/ ? n N *` | search; capitals make it exact |
| `u`, `Ctrl r`, `.` | undo, redo, repeat |
| `Space f`, `Space /`, `Space e`, `Space b` | find file, search in all files, file tree, open files |
| `Space s`, `Space x`, `Space t`, `Space m` | save, close, next theme, format JSON |
| `:w :q :wq :wa :qa :e name :42 :s/a/b/ :%s/a/b/g` | as in vim |

`/` looks for plain text. `:s` takes a regular expression, with `$1` or `\1` for groups.

## Not there yet

Plugins, a config file (the theme is Mocha again after a restart), split windows, macros and the system clipboard for `y` and `p`. Pasting from the terminal works.

## Code

| File | What is in it |
| --- | --- |
| `text.blood` | the lines of a file, the one way to change them, undo |
| `motion.blood` | motions and text objects |
| `editor.blood` | modes, and what each key does |
| `commands.blood` | the table of commands, files, replace |
| `pickers.blood` | file, text and command search, the file tree |
| `highlight.blood` | colours for JSON, TOML, YAML and Markdown |
| `theme.blood`, `view.blood` | Catppuccin, and drawing the screen |
| `main.blood` | the terminal |

Run the tests with `blood test`.
