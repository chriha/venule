<img src="assets/icon.svg" alt="" width="96">

# Venule

A small modal editor for the terminal, written in [Blood](https://github.com/anomalyco/blood). It works like vim and shows you the keys as you go.

![The menu that opens with Space, below a TOML file](assets/screenshots/menu.png)

## Install

With [Homebrew](https://brew.sh), on a Mac with Apple Silicon (macOS 15 or newer) or on Linux:

```sh
brew install venule-editor/venule/venule
```

On Linux without Homebrew, take the archive for your computer from the [latest release](https://github.com/venule-editor/venule/releases/latest) and put `ven` from it into a folder on your `PATH`. It needs glibc 2.34 or newer, as in Ubuntu 22.04 or Debian 12.

### From source

You need the Xcode command line tools on a Mac, or Clang 16 or newer on Linux.

```sh
git clone --depth 1 https://github.com/anomalyco/blood /tmp/blood
sh /tmp/blood/tools/install/install.sh --version 0.0.23
export PATH="$HOME/.blood/bin:$PATH"

make install    # builds ven and puts it into ~/.local/bin
```

That folder has to be on your `PATH`, or choose another one: `make install PREFIX="$HOME"` puts `ven` into `~/bin`. After a `git pull`, `make install` brings the new version. `make` alone only builds `out/ven`, to try it first, and `make help` lists the rest.

Blood is young and changes quickly, so stay on 0.0.23 until Venule is updated.

## Use

```sh
ven                 # open what was open here the last time, or start with the file search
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
| `v V Ctrl v` | select text, lines, or a block of columns. In a block `I` and `A` type in all its lines, and `$` reaches their ends |
| `y s i w "`, `y s s )`, `S` | put quotes, brackets or a tag (`<`) around text, a line or the selection |
| `c s " '`, `d s )`, `d s t` | change or take away what is around the cursor |
| `/ ? n N *` | search with regular expressions; capitals make it exact |
| `g s`, then what you see | jump to any text on the screen, see below |
| `m a`, `' a`, `` ` a `` | set a mark, go to its line, or to the exact place. `m A` to `m Z` work across files, `:marks` lists them |
| `Ctrl o`, `Ctrl i` | back to before a jump, and forward again, also across files |
| `g c` | comment the line or the selected lines out, or back in |
| `u`, `Ctrl r`, `.` | undo, redo, repeat |
| `Space u` | undo history, with everything the text ever was |
| `jj` | leaves insert mode, like `Esc` |
| `Space 1` to `Space 9`, `Space f i` | go to a pinned file, pin this one |
| `Space f` then `f b p n s a x` | files: find, list the open ones, previous, next, save, save all, close |
| `Space a` then `f` | actions for the text under the cursor: format JSON or TOML, also in a Markdown code block, or the file if a plugin or a language server can |
| `Space y p`, `Space y l` | copy the path of the file, or the path with the line: `src/main.rs:42` |
| `]d [d`, `K`, `Space d` | next and previous problem, its whole message, all problems in the open files |
| `K`, `gd`, `gr`, `Space l` | with a language server: documentation, definition, uses, and more in the menu |
| `Space /`, `Space *` | search in all files: for what you type, or for the word under the cursor or the selected text |
| `Space e`, `Space ,` | file tree, settings |
| `Space s`, `Space S` | switch to another project, back to the last one, see below |
| `Space !`, `Space o` | run a shell command, show its output again |
| `Space r` | list the shell commands, also hidden ones, look into them and stop them, see below |
| `Space P` | plugins: install, update and remove them, see below |
| `Space i` | debug and system info: the processor time and memory Venule uses, see below |
| `Ctrl w` or `Space w`, then a key | split panes, see below |
| `:w :q :wq :wa :qa :e name :42 :s/a/b/ :%s/a/b/g` | as in vim |

`/`, `Space /` and `:s` take the same regular expressions, and `:s` has `$1` or `\1` for groups. In the searches you can also write `\<` and `\>` for the edges of a word, `\c` or `\C` to ignore or match case, and `\V` in front to search for plain text. Something that is not a valid expression, such as `f(`, is searched for as it is.

In insert mode an opening bracket or quote brings the closing one along. Typing the closing one goes over it, `Backspace` between the two takes both, and `Enter` between brackets opens a line of its own. Nothing is added right before text, or when the line has a closing one that waits. `auto_close = false` turns this off.

`y` also copies to the system clipboard, and `p` pastes whatever was copied last, in Venule or elsewhere. What you delete or change stays in Venule, so it never replaces what you copied in another program. On Linux this needs `wl-clipboard` or `xclip`. Over SSH, copying goes through your terminal if it allows that, and for text from elsewhere use the terminal's own paste.

The search in all files leaves out what `.gitignore` lists, binary files and files over 2 MB. It shows one row for each line, and the first 300 of them.

## Getting around

**Jump to what you see.** `g s` and the first letters of any text on the screen, in any pane, put a coloured letter beside each match. That letter takes you there, and `Enter` goes to the next match. It works as a motion too: `d g s` deletes up to the match, and `.` repeats that with the next one. `Space j` is the same.

**Pinned files.** `Space f i` pins the file you are in, and `Space 1` opens it from anywhere, at the line you left. The menu shows which number is which. `Space f 3` gives a file number 3, and `Space f i` again takes its number away. Every folder has its own pins.

**Undo history.** `Space u` lists every state of the text with its age and what changed, also what you undid before you typed something else, which `Ctrl r` cannot bring back. Type to find the state in which some text came or went, and press `Enter` to go there. The history ends when the file closes.

**Sessions.** `ven` without a file name opens the files and panes that were open when you last quit it in this folder. An editor started with a file name leaves that alone, and `Space f r` brings the session in there. `sessions = false` turns it off. Pins and sessions are in `~/.local/state/venule` (or under `$XDG_STATE_HOME`).

## Projects

`Space s` lists your projects, the last used ones next to the prompt. Type a part of the name or the path, and `Enter` goes there: `Space s`, `Enter` is the project before this one, and so is `Space S`. It is as if you had started `ven` in that folder, with its own files, panes, pins, search, git and shell commands. Only what you copied comes along.

A git folder comes into the list when you start `ven` in it, and any other with `:project ~/some/folder`. `Ctrl x` in the list takes a project out. The list is `projects.toml` beside the settings file, and `:editprojects` opens it, for instance to give a project another name. It holds folders and names only: Venule never moves a project or puts anything into it.

The project you leave stays open, with its unsaved changes and its undo history, and commands that run there go on. Its language servers stop after five minutes and start again when you come back. Five projects stay open. After that the one you left the longest ago closes, unless it has unsaved changes or something still runs in it, and it opens from its session the next time. `open_projects` and `background_servers` in the settings change both numbers.

Before Venule quits it asks about the unsaved changes in all open projects. `:q!` and `:qa!` drop the ones in the project you see, and still ask about the others.

Commands and language servers get the environment that `ven` was started with. If a tool such as direnv sets variables for each folder, start a `ven` of its own there.

## Files that change on disk

When another program changes a file you have open, Venule asks whether to load it again. `Enter` loads it, and `n` keeps what you see. If you had unsaved changes, `u` brings them back after loading. With several changed files the question lists all of them, and `s` loads only the ones without unsaved changes.

Venule looks every two seconds, and at once when you come back to its window. It waits with the question until you are in normal mode and your keys rest. After a no it asks again only when you come back to the window and the file has changed once more. Until then `:w` refuses to save over the other version, `:w!` does it anyway, and `:e!` loads the file.

## Unsaved changes after a crash

While you type, Venule keeps a copy of every text with unsaved changes, also of one without a name. If the terminal, the computer or Venule itself dies, it asks whether to bring them back: when you open the file again, or for everything from the folder when you start `ven` there without a file name.

`Enter` brings them back, still unsaved, and `u` shows what is on disk. `D` deletes them, and `Esc` asks again the next time. If the file has changed since, the question says so.

A copy is written when your keys rest for a second, and after four seconds of typing without a pause, so that is the most you can lose. With a huge file or a slow disk it can take longer. The copies are in `~/.local/state/venule/unsaved`, only you can read them, and they go away when you save, or close without saving. `keep_unsaved = false` turns this off.

## Panes

`Ctrl w` works as in vim, and `Space w` opens the same keys as a menu.

| Keys after `Ctrl w` | What they do |
| --- | --- |
| `v`, `s`, `n` | split into left and right, into top and bottom, or for a new file. `:vs name` and `:sp name` open a file in the new pane |
| `h j k l`, `w W p t b` | go to another pane: by direction, next, previous, the last one, first, final |
| `c`, `o` | close this pane, or all others. Their files stay open |
| `+ - < >`, `_ \|`, `=` | change the size, as large as possible, all the same. `10 Ctrl w >` makes it 10 columns wider |
| `H J K L`, `x` | move the pane to an edge, swap it with the next one |

A click goes to a pane, and the wheel scrolls the one under the pointer. When there is no room for all panes, only the one you are in shows.

`:q` closes the pane, or the editor in the last one. Before the editor closes it asks whether to save every file with unsaved changes, also the ones that are not on screen. `Space f x` closes a file and its panes. `:q!` closes the editor without asking, but with several panes only the pane.

### Two files side by side

![Two settings files beside each other, with the changed words marked and the same lines folded](assets/screenshots/side-by-side.png)

`Space f d` compares the file you are in with another one, with its last commit, or with what is saved on disk. `ven -d one two` does it from the shell, and `:diff name` from inside. Both sides are normal panes that you can edit. They scroll together, and lines that belong together are next to each other.

| Keys | What they do |
| --- | --- |
| `]h [h` | next, previous change |
| `do` | take the change under the cursor from the other side |
| `dp` | copy it to the other side |
| `Enter` | show the same lines that are folded here |
| `Space f d` | end the comparison |

## Languages

Venule colours JSON, TOML, YAML, Markdown, Lua, Bash and Makefiles without a plugin, also in the code blocks of a Markdown file. In Lua and Bash a new line inside a block is a step further in, and `end`, `else`, `fi`, `done` and the like move out to where their block began. `g c` comments lines out.

Bash means every shell script: `.sh`, `.bash`, `.zsh`, `.bashrc` and similar files, and files without an ending that start with a line such as `#!/bin/sh`. Makefiles are `Makefile`, `GNUmakefile`, `Makefile.*`, `*.mk` and `*.mak`. They always get tabs, and the line after a rule starts with one.

Other languages come from plugins, and a plugin for Lua, Bash or Makefiles takes the place of the built-in one.

## Problems

![A missing comma in a JSON file, with its message beside the line](assets/screenshots/problem.png)

Venule checks JSON, TOML, YAML, Lua and Makefiles itself while you edit. A line with an error gets a red `●`, one with a warning a yellow `▲`, and the message shows when the cursor is on that line. A new problem waits until you leave insert mode.

The checks look at the format, not at which keys a program knows. After the first error the rest of the file is not checked. Comments and a comma after the last item are fine in `.jsonc` files, `tsconfig.json`, `.vscode` folders and a few others. In Lua it finds blocks, brackets, strings and comments that are not closed, in every version of the language. In a Makefile it finds commands that start with spaces instead of a tab, and `ifeq` or `define` without their ends. YAML templates such as Helm's and `.json5` files are not checked. Files over 200 KB are checked when you pause, and files over 32 MB not at all.

## Language servers

A plugin can name a language server for its language. With one, Venule also shows the server's problems, completes names while you type, shows the arguments of the call you are typing, and finds definitions and uses. Venule never installs a server. If one is missing it tells you the command to get it.

A server runs on your computer and may run code from your project, so Venule asks once per folder before it starts one. `n` means never here, and `Esc` means not now. The answers are in `folders.toml` beside the settings file. `Space l s` starts or restarts the server, also after a no, `Space l x` stops it, and `Space l g` shows what it logged.

In the list of names `Tab` takes the marked one, and the arrows or `Ctrl n` and `Ctrl p` move. `Enter` is a new line unless you moved. If a name comes with gaps, such as the arguments of a call, `Tab` goes from one to the next as in a [snippet](#snippets). A name that needs an import brings it along, and one `u` takes back both.

`Space l n` renames what is under the cursor in all files, and `Space l f` lists the quick fixes for the problem there. Both change every file or none. The files stay unsaved until `:wa`, and one `u` takes the change back in all of them. Venule refuses fixes that ask it to create, rename or delete files.

`Space l o` lists what is in the file, `Space l i` finds implementations, and `Space a f` formats through the server if no plugin does it. What works depends on the server. A file can have several servers: Venule shows the problems and names of all of them, and asks the next one if the first has no answer.

## Git

![The git status panel with staged and changed files, and the changes in one of them](assets/screenshots/git-status.png)

In a git repository Venule marks the lines you changed beside their numbers: green for new ones, yellow for changed ones, and a red line where some were deleted. Paler marks are staged already. The status line shows the counts, the branch, and how many commits are waiting to be pushed (`↑`) or pulled (`↓`).

| Keys | What they do |
| --- | --- |
| `]h [h` | next, previous change |
| `Space g d` | show the change under the cursor with its old lines |
| `Space g s`, `Space g x` | stage or discard it, or only the selected lines |
| `Space g g` | every changed file. `s` stages or takes back, `S` stages all, `l` picks single changes and lines, `x` discards, `u` undoes a discard |
| `Space g c`, `Space g C` | write a commit message, or change the last commit. `Enter` in normal mode commits, `Esc` keeps the text for later |
| `Space g h` | every version of this file, or of the selected lines. `Enter` opens one, `=` compares it with now, `o` shows the whole commit, `/` filters |
| `Space g l` | all commits of the branch |
| `Space g b` | who wrote each line. `h` goes to the text before that commit, `l` comes back, `Enter` shows the commit |
| `Space g D` | [compare branches](#comparing-branches), like a pull request |
| `Space g w` | switch to another branch, or type a new name to make one |
| `Space g p`, `Space g P` | pull and push. They run beside your work; `Ctrl c` in `Space g g` stops them |

A discard in the open file is an edit like any other, so `u` brings the lines back. In the status panel the discarded text is stored in the repository first. Venule runs the `git` you have installed, in the background, so your hooks, filters and signing work as they do in the shell.

Pulling merges or rebases as your git settings say, and asks if they say nothing. When both sides changed the same lines, Venule shows them next to each other: `o` keeps yours, `t` theirs, `a` both, `i` lets you edit, and `s` saves and stages the file and goes on to the next. `Space g c` then commits the merge or goes on with the rebase, and `A` in `Space g g` gives it up. In a rebase, yours are the lines of your own commit.

Git cannot ask for a password from inside Venule, so use a key agent or a credential helper. There is no force push, stash or cherry-pick; `:! git …` does those. `line_author = true` in the settings shows who wrote the cursor's line at its end.

### Comparing branches

![What a branch would bring into main: its files and commits on the left, all changes in one text on the right](assets/screenshots/compare.png)

`Space g D` shows what your branch would bring into the main one, as a pull request does: every changed file in one long text, and beside it the files and the commits. Only what the branch added counts, not what the main one got since. Venule compares with the main branch of the server if there is one, and `f` fetches its latest state.

| Keys | What they do |
| --- | --- |
| `n p`, `] [` | next, previous file or change |
| `m` | mark the file as seen and go on to the next one. The mark goes away when the file changes, or when you quit |
| `Enter` | open the file at this line. If its branch is not checked out, you get that version to read |
| `t` | old and new text in two columns, or in one |
| `b` | compare another branch, also one that is only on the server, without switching to it. `Tab` in that list chooses what to compare with |
| `u` | add the changes that are not committed |
| `Tab` | go to the list. `Enter` on a commit shows only that one |

`:compare main` and `:compare v1.0 v1.1` take branches, tags and commits by name.

## Shell commands

`:! cargo test` runs a command in your shell and shows what it prints in a panel you can scroll. `x` or `Ctrl c` stops it, `Esc` hides the panel while it goes on, and `r` runs it again. A `%` on its own stands for the open file, so `:! wc -l %` works. Open files that the command changed are read again, and Venule asks first if they have unsaved changes. Programs that ask questions do not work here, because they get no input.

Several commands can run at once: hide one and start the next. The status line says how many run hidden, and `Space r` or `:ps` lists all of them, the running ones first. For each it shows how much of the processor and how much memory it uses together with what it started itself, how long it has been running, its process number, its processor time, and the last line it printed. For the ones that are over it shows how they ended.

| Keys in the list | What they do |
| --- | --- |
| `j k` | move |
| `l` or `Enter`, `h` | show the output of the command, go back to the list |
| `x` or `Ctrl c` | stop it, with everything it started |
| `r`, `d` | run one that is over again, take it off the list |

The list keeps the last ten or so commands that are over. Leaving Venule stops the ones that still run.

## Debug and system info

`Space i` or `:info` opens a panel that stays there while you work, and closes it again. It shows how much of the processor and how much memory `ven` uses, and the same for every program it started, such as language servers, together with what they started themselves. Below are the time from the last key to the screen, the open files, the version and the computer.

100 % is one processor core, so a program that keeps two of them busy shows 200 %. On a Mac the memory is the number that Activity Monitor shows. The panel looks once per second, and while it is closed nothing is measured.

## Settings

They live in `~/.config/venule/config.toml` (or under `$XDG_CONFIG_HOME`) and nowhere else. `Space ,` opens the file, or a new one with every setting in it, and saving it applies it.

```toml
theme = "mocha"             # mocha, macchiato, frappe or latte
line_numbers = "relative"   # relative, absolute or off
center_cursor = false       # true keeps the cursor's line in the middle
key_hints = true            # the line of keys at the bottom, and the menu
clipboard = true            # y and p use the system clipboard
auto_close = true           # ( [ { and quotes bring the closing one along
sessions = true             # ven without a file name opens what was open here
keep_unsaved = true         # copies of unsaved changes, for after a crash
open_projects = 5           # so many projects stay open while you switch
background_servers = 5      # minutes until the language servers of a project you left stop
leave_insert = "jj"         # typed quickly it works like Esc; "" turns it off
marketplaces = ["venule-editor"]    # whose plugins on GitHub the plugin panel offers
```

### Shortcuts

Every action in the command search can have other keys, also the ones of plugins:

```toml
[keys]
find_file = "Ctrl p"
undo = ["u", "U"]               # several
file_tree = ""                  # none
split_right = "Space |"         # in the Space menu

[keys.venule-php]               # the commands of a plugin
test_here = "F5"
```

`:keys` lists every action with its name and its keys, ready to copy. What you set replaces all shortcuts the action had, so name the old one too if you want to keep it. The menu, the key hints and the command search show the new keys.

- Write keys with spaces between them: `Space f f`, `Ctrl w v`, `g d`, `Alt x`, `F1` to `F12`, `Enter`, `Tab`, `Shift Tab`, `Backspace`, `Delete`, `Home`, `End`, `Up`, `Down`, `Left`, `Right`. On a Mac, `Alt` works if your terminal sends Option as Alt or Meta.
- Your shortcuts win over the ones that are there. If `s` or `s f` is yours, `s` no longer does what it does in vim, and the same goes for a group in the menu.
- They work in normal mode and, where the action makes sense there, with a selection. Motions such as `last_line` also work after `d`, `c` and `y`, and with a count.
- vim's keys that are not in the list, such as `w`, `d` or `i`, cannot move, but you can use them for something else. `Esc` and `Ctrl c` always cancel, and panels such as the file tree and git keep their own keys.

## Plugins

![The plugin panel with an update for an installed plugin, and the plugins of the marketplace](assets/screenshots/plugins.png)

`Space P` or `:plugins` lists the plugins you have and the ones there are. `i` installs the marked one, `u` updates it, `U` updates all, `x` twice removes it, and `o` opens its repository in the browser. Venule tells you about newer versions while the panel is open, and changes a plugin only when you say so.

The list is every repository called `venule-plugin-…` in [venule-editor](https://github.com/venule-editor), read from GitHub when you open the panel and at most every ten minutes; `r` looks again at once. `marketplaces = ["venule-editor", "someone"]` in the settings adds the plugins of other users or organizations. This needs `git` and `curl`. In the shell, `ven plugin` does the same.

A plugin can add languages with their colours, a language server, a formatter and commands of its own, which show up in the `Space` menu and the command search like Venule's. [docs/plugins.md](docs/plugins.md) says how to set them up and how to write one.

## Snippets

Type a short word such as `fore`, press `Tab`, and it becomes a whole loop. `Tab` goes on to the next gap and `Shift Tab` back. They are in the list while you type, and `:snippets` shows all of them for the file on screen.

Snippets come from plugins, or you write them: `:mysnippets` opens the file with yours for this language. [docs/plugins.md](docs/plugins.md#snippets) says what they can do.

## Not there yet

Macros.

## Code

| File | What is in it |
| --- | --- |
| `text.blood` | the lines of a file, the one way to change them, undo |
| `motion.blood` | motions and text objects |
| `editor.blood` | modes, and what each key does |
| `search.blood` | what a search means, and finding and counting matches |
| `marks.blood` | marks and jumps |
| `labels.blood` | jumping to labels |
| `pins.blood` | pinned files |
| `sessions.blood` | what stays from one time to the next |
| `projects.blood` | the list of projects, and those that are open but not on screen |
| `past.blood` | the undo history |
| `pairs.blood` | closing brackets and quotes |
| `tags.blood` | closing and indenting tags, and comments that depend on the place |
| `block.blood` | block selection |
| `surround.blood` | quotes, brackets and tags around text |
| `clipboard.blood` | the system clipboard |
| `panes.blood` | split panes: their layout, keys and names |
| `commands.blood` | the table of commands, files, replace |
| `grep.blood` | the search in all files |
| `pickers.blood` | file and command search, the file tree |
| `check.blood` | the checks for JSON, TOML and YAML, and the list of problems |
| `languages.blood` | Lua and Bash: colours, indentation, and the check for Lua |
| `makefiles.blood` | Makefiles: colours, tabs, and their check |
| `servers.blood` | what language servers are told and what they say |
| `snippets.blood` | snippets and the gaps in them |
| `names.blood` | completion, documentation and the places a server finds |
| `server_edits.blood` | renaming, quick fixes, formatting and the list of what is in a file |
| `serve.blood` | starting language servers and moving bytes |
| `folders.blood` | which folders may start programs |
| `disk.blood` | files that another program changed |
| `recover.blood` | copies of unsaved changes, and bringing them back after a crash |
| `shell.blood` | shell commands and the panel with their output |
| `procs.blood` | several shell commands at once, and the list of them |
| `info.blood` | the panel with debug and system info |
| `usage.blood` | what the system knows about running programs |
| `git.blood` | what is known about the repository, and what git gets asked |
| `git_panel.blood` | keys and looks of the git panels, and the marks |
| `git_log.blood` | file history, all commits, one commit, and who wrote each line |
| `git_sync.blood` | branches, pulling and pushing, and choosing between both sides |
| `beside.blood` | two files side by side |
| `compare.blood` | comparing two branches |
| `changes.blood` | what differs between two texts, and taking part of it |
| `settings.blood` | the settings file |
| `shortcuts.blood` | shortcuts from the settings |
| `highlight.blood` | colours for JSON, TOML, YAML and Markdown |
| `syntax.blood` | colours from syntax files, the built-in ones and those of plugins |
| `plugin.blood`, `script.blood` | what plugins add, and running their Lua code |
| `market.blood` | the plugin panel, and the marketplaces on GitHub |
| `plugin_cli.blood` | `ven plugin`, and the tests of a plugin |
| `review.blood` | a change that a plugin proposes, to accept or drop |
| `live.blood` | a list that a plugin keeps open and up to date, and its timers |
| `across.blood` | changes in several files at once, and problems that programs report |
| `folders.blood` | in which folders programs may start |
| `lua/` | a copy of Blood's Lua, with line numbers in errors |
| `theme.blood`, `view.blood` | Catppuccin, and drawing the screen |
| `main.blood` | the terminal, and starting shell commands and git |
| `assets/` | icon, logo and screenshots |

Run the tests with `make test`.

## Release

`make release VERSION=0.2.0` on a clean `main` runs the tests, sets the version, tags it, and pushes. It needs [`gh`](https://cli.github.com).

The tag starts the release workflow. It builds Venule for macOS and Linux, creates the release on GitHub, and pushes the formula to the tap [venule-editor/homebrew-venule](https://github.com/venule-editor/homebrew-venule). If it fails halfway, run the failed jobs again: `gh run rerun --failed`. That happens when GitHub has no free Mac for 15 minutes, and nothing is published until all builds are done.

The push to the tap needs the secret `HOMEBREW_TAP_TOKEN` in this repository: a fine-grained personal access token with *Contents: read and write* on the tap only. Set it with `gh secret set HOMEBREW_TAP_TOKEN`.

## License

[MIT](LICENSE)
