# Plugins

A plugin is a folder with a manifest, `plugin.toml`, that says what it adds. Colours, language servers and formatters need no code. For commands of its own it has a small Lua file, `main.lua`.

```sh
ven plugin add venule-editor/venule-plugin-php    # from GitHub; an https or ssh address works too
ven plugin add ~/code/my-plugin                   # links your own folder, for writing one
ven plugin update                                 # newer versions, only when you ask
ven plugin list
ven plugin market                                 # what the marketplaces offer
ven plugin remove venule-php
ven plugin test ~/code/my-plugin    # runs its tests
```

Plugins live in `~/.config/venule/plugins`. `plugins.toml` beside it remembers where each came from and its exact commit. `Space P` in the editor shows the same plugins in a panel, to install, update and remove them.

## Marketplaces

A marketplace is a user or an organization on GitHub. Venule offers every repository there that is public, not archived and not a fork, has a name that starts with `venule-plugin-`, and has a `plugin.toml` at the top of its default branch. There is no list to keep: a new repository shows up on its own once GitHub's search knows it, usually within minutes. The `about` and `version` in the panel are those in `plugin.toml`. Venule shows the first 100 plugins of each marketplace.

`config.toml` says which ones to look at. The default is Venule's own:

```toml
marketplaces = ["venule-editor", "your-name"]
```

A plugin from anywhere else is added by its address, with `ven plugin add owner/repo`. What a plugin may run is in the panel before you install it. Venule does not check plugins, so add a marketplace only if you trust its owner.

## Your settings

`config.toml` has the last word on every plugin:

```toml
[plugins.venule-php]
enabled = true
server = "intelephense"         # one of its servers, or "off"
strict_types = true             # the plugin's own settings

[plugins.venule-php.keys]
test_here = "at"                # Space a t; "" takes the shortcut away

[plugins.venule-php.servers.intelephense]
program = "/opt/homebrew/bin/intelephense"
args = ["--stdio"]
settings = { intelephense = { environment = { phpVersion = "8.4.0" } } }
```

If a shortcut is taken already, Venule's own stays and a message says so.

`[plugins.venule-php.keys]` is for the `Space` menu. For any other keys, use `[keys.venule-php]`, which works like `[keys]` for Venule's own actions and wins over everything else:

```toml
[keys.venule-php]
test_here = ["F5", "Space a t"]
```

The names are those of the functions in `run`, and `:keys` lists them.

## plugin.toml

```toml
name = "my-plugin"
version = "0.1.0"
about = "What it is for"
api = 1

# The only programs its Lua code may run. One with a slash is in the project.
programs = ["php", "vendor/bin/phpunit"]

# A project is the nearest folder with one of these files. Without one it is the open folder.
root = ["composer.json"]
```

| Table | Keys |
| --- | --- |
| `[[language]]` | `name`, `files` (`"*.php"` or a whole name), `syntax`, `ink` (its colour in the status line), `comment` (`"//"`, or `"<!-- -->"` for two sides), `indent_end` and `indent_start` (a line that ends or starts with one of these indents the next), `indent` (a number of spaces, or `"tab"`, for a file in which no line is indented yet; two spaces without it), `tags = true` (it has tags like HTML, see [Tags](#tags)) |
| `[[server]]` | `name`, `program`, `args`, `languages` (`{ php = "php" }`: Venule's name, then the server's), `root`, `options`, `settings`, `install` (shown if the program is missing), `with` (see [Several servers](#several-servers)) |
| `[[formatter]]` | `program`, `args`, `languages`, `config`. It gets the text as input and prints it formatted. `{file}` in `args` is the path. It is used if the project has one of the files in `config` |
| `[[command]]` | `title`, `run` (a function in `main.lua`), `name` (for `:name`), `menu` (the keys after `Space`, such as `"at"`), `hint` (the label there), `languages` (none means everywhere) |
| `[[on]]` | `event` (`open`, `save` or `create`), `languages`, `run` |
| `[[snippets]]` | `file` (see [Snippets](#snippets)), `languages` |
| `[[setting]]` | `name`, `default` |

`languages` lists names of languages. Any other name is the ending of a file, so `"py"` or `".py"` means `*.py`, whether or not a plugin knows Python.

`json`, `toml`, `yaml`, `markdown`, `lua`, `bash` and `make` are built in, so a plugin can add a server, a formatter or snippets for them without a `[[language]]` of its own. One with the same `name` and `files` takes the place of Venule's `lua`, `bash` or `make`.

The first `[[server]]` is used unless the settings name another one.

### Several servers

A file can have more than one language server, for instance because two plugins have one for it. Venule shows the problems and the names to complete of all of them. For anything else it asks one after the other until one has an answer, and starts with a server from the plugin that also has the language.

- `with = "vue"` starts a server together with the one called `vue` from the same plugin, and only if that one is in use.
- Two plugins can describe a server with the same `name`. It runs once, with the `program` of the first and the `languages`, `root`, `options` and `settings` of both. Lists are put together, and where both have a value the first one counts.
- `{package of NAME}` in `options` becomes the folder of the npm package the program `NAME` belongs to.

This is how Vue gets TypeScript's server in its files:

```toml
[[server]]
name = "vue"
program = "vue-language-server"
args = ["--stdio"]
languages = { vue = "vue" }

[[server]]
name = "typescript"
with = "vue"
program = "typescript-language-server"
args = ["--stdio"]
languages = { vue = "vue", typescript = "typescript" }

[[server.options.plugins]]
name = "@vue/typescript-plugin"
location = "{package of vue-language-server}"
languages = ["vue"]
```

Vue's server asks TypeScript's through the editor, with `tsserver/request`. Venule passes that on to the server of the same file that can run `typescript.tsserverRequest`, and brings the answer back.

## Syntax files

A syntax file is a list of contexts, such as code, a string or a comment. The first one is where a file starts.

```toml
[[context]]
name = "code"
numbers = "peach"       # and `calls`, `types` (words with a capital), `marks` (the rest)
rules = [
  { at = "//", line = true, ink = "dim" },
  { at = '"', enter = "text", ink = "green" },
  { at = "$", word = true, ink = "red" },
]
[context.words]
mauve = "if else return function"

[[context]]
name = "text"
ink = "green"
end = '"'
escape = '\'
rules = [{ at = "$", word = true, ink = "text" }]
```

A context can have `ink`, `face` (`bold`, `italic`), `end`, `end_ink`, `escape`, `line = true` (it ends with the line), `label = true` (it ends at the word it was opened with), `any_case = true` (for its words), `big_calls = true` (a word with a capital is one of `calls`, not of `types`, if a `(` follows) and `joins` (next to one of these characters a word is not one of `words`: with `"-/"` the `test` in `my-test` and `test/a` is plain). `letters = "-"` makes these characters part of a word, `comment` is the way to comment out lines that start in this context, and `tag = true` is for [tags](#tags).

A rule starts with the text in `at`. The first rule that fits counts.

| Key | Meaning |
| --- | --- |
| `ink`, `face` | the colour of what the rule takes |
| `word` | take the word after it along; without one the rule does not fit |
| `line`, `stop` | take the rest of the line along, up to `stop` |
| `enter`, `leave` | go into another context, or out of this one |
| `args` | go into this context if a `(` follows |
| `text`, `raw` | go into this context for `<<<NAME`, or for `<<<'NAME'` |
| `first` | only as the first text of a line |
| `after` | only as the first text of a line, or if one of these characters comes before it, spaces aside |
| `alone` | not right after a letter, a digit or `_` |
| `apart` | only as the first text of a line, or after a space or one of `;&\|()` |

Colours are the names of Catppuccin: `text sub dim red peach yellow green teal sky blue mauve pink`. A file can build on another one with `base = "php.toml"`: contexts with the same name replace its own.

### Tags

In a language with `tags = true`, Venule closes a tag when you type its `>`, indents what is in it, and `Enter` between the two tags opens them up. It knows a tag by its context, which goes from the `<` to the `>` and has `tag = true`:

```toml
[[context]]
name = "page"
rules = [{ at = "</", word = true, enter = "tag", ink = "blue" }, { at = "<", word = true, enter = "tag", ink = "blue" }]

[[context]]
name = "tag"
tag = true
end = ">"
rules = [{ at = '"', enter = "value", ink = "green" }]
```

A tag that ends with `/>` stays alone, and so do those that never have an end in HTML, such as `<br>`.

## Snippets

A snippet file has a table for each snippet, called like the word that brings it.

```toml
[fore]
about = "foreach"
text = '''
foreach (${1:$items} as ${2:$item}) {
    $0
}'''
```

Type `fore` and press `Tab`. `Tab` goes from `$1` to `$2` and at last to `$0`, `Shift Tab` goes back. The text after a colon is there already, and the next key replaces it. A number that is there twice gets the same text in both places.

- The indentation follows the file, whether the snippet has tabs or spaces.
- `$TM_FILENAME` and `$TM_FILENAME_BASE` are the name of the file, with and without its ending.
- Any other `$word` stays as it is. `\$`, `\}` and `\\` are the characters themselves.
- Of `${1|one,two|}` only the first is used, and changes such as `${1/a/b/}` do not work.

Your own go into `~/.config/venule/snippets`, in a file for each language, such as `php.toml`, `ts.toml` or `all.toml`. `:mysnippets` opens the one for the file on screen. Yours win over a plugin's with the same word.

## main.lua

The file returns a table with the functions that the manifest names. It is loaded when one of them is first needed. A function gets the file it is about.

```lua
local my = {}

function my.count_words(file)
  local _, n = file:text():gsub("%S+", "")
  ven.say(file.path .. " has " .. n .. " words")
end

return my
```

Rows and columns count from 1, and columns count bytes. An `end_col` is the first column after the text. Paths are given from the project's folder.

| A file | |
| --- | --- |
| `file.path`, `file.language` | |
| `file:line(row)`, `file:rows()`, `file:text()` | a line (`nil` after the last), how many there are, everything |
| `file:cursor()` | `{ row, col }` |
| `file:selection()` | `{ row, col, end_row, end_col, text }`, or `nil` |
| `file:edit(changes)` | change it, as one step for `u` |

| Everything else | |
| --- | --- |
| `ven.file()` | the file on screen |
| `ven.read(path)`, `ven.exists(path)` | the text of a file (`nil` if there is none), whether there is one |
| `ven.find(pattern)` | paths that match, such as `"tests/**/*Test.php"`, without what git ignores |
| `ven.edit({ [path] = changes })` | change several files, as one step for `u` |
| `ven.create(path, text)` | open a new file with this text, not saved yet |
| `ven.open(path, row, col)` | show a file |
| `ven.review(title, { [path] = changes }, done)` | show what the changes would do, as lines that go and lines that come. `Enter` makes them, `Esc` does not. `done`, which you can leave out, gets `true` or `false` |
| `ven.run({ program, ... }, done)` | run a program; `done` gets `{ code, out, err }`. Answers a number for `ven.stop` |
| `ven.later(seconds, done)` | call `done` once after this time |
| `ven.live(title, what, done)` | open a list that stays open while things change, see below |
| `ven.stop(number)` | end a program that `ven.run` started. Its `done` is called as if it had failed |
| `ven.problems(source, list)` | mark lines; replaces what `source` reported before |
| `ven.ask(title, done, text)` | ask for a line of text |
| `ven.pick(title, items, done)` | offer a list of texts or of `{ title, note }` |
| `ven.say(text, tone)` | a message; `tone` is `"good"`, `"bad"` or nothing |
| `ven.panel(title, lines, "keep")` | show longer text; with `"keep"` it waits for `Space o` |
| `ven.width()` | how many columns a line in the panel has |
| `ven.setting(name)` | one of the plugin's settings |
| `ven.json(text)` | JSON as Lua tables, or `nil` |

**Changes** are one or a list of these:

```lua
{ row = 3, col = 5, end_row = 3, end_col = 9, text = "new" }   -- text from here to there
{ row = 3, end_row = 5, lines = { "one", "two" } }             -- whole lines
{ row = 3, end_row = 2, lines = { "above line 3" } }           -- new lines
```

All of them count from the text as it was. They are applied after the function returns, all or none. If you changed the file in the meantime, nothing is changed and a message says so. `ven.edit` and `ven.review` count from the text that `ven.read` gave last, so read the file again after a program that took long.

**Problems** are `{ path, row, message }`, with `col`, `end_col` and `level` (`"error"`, `"warning"`, `"hint"`) if you know them.

**Programs** get no input unless the first table has `input = "..."`. With `output = "show"` in it the output goes to the panel while the program runs, and with `output = "keep"` it waits there for `Space o`. `code` is -1 if a program could not start or was stopped.

`env = { NAME = "value" }` in the first table adds to the environment of the program. It does not go together with `output`.

Programs run one after the other. One that may take long gets `beside = true`, so that a formatter does not have to wait for it. Up to four of those run at once. `ven.stop` does not end a program with `output`; `Ctrl c` in the panel does.

**A live list** shows changes or other things that come and go:

```lua
local list
list = ven.live("Changes", {
  items = { { id = "1", path = "a.txt", note = "new", diff = "@@ -1 +1 @@\n-old\n+new\n" } },
  keys = { { "a", "accept" }, { "r", "reject" } },    -- the keys and what the hints say
  note = "1 change",                                  -- at the right of the title
  empty = "Nothing yet",                              -- instead of an empty list
}, function(key, id)
  if not key then return end                          -- it was closed
  list:show({ keys = {}, empty = "Done" })            -- replaces all of it
end)
```

Venule draws the items and moves between them. `done` is called with each of your keys and the `id` of the chosen item, which is `nil` in an empty list. What is chosen stays chosen as long as its `id` is in the list, and `at = "id"` in `list:show` chooses another one. An item without `diff` shows its `note`. Your keys win over those of the list. `list:close()` closes it, and a list that was closed ignores `show`.

Only one list is open at a time. While it is, Venule does not ask about files that change on disk.

## Rules

- No plugin code runs while you type or while the screen is drawn. What is done in the meantime waits until you leave insert mode.
- Nothing waits for anything: programs, questions and lists take a function to call when they are done.
- A call that takes more than 5 million steps or 32 MB is ended, and the message names the plugin.
- A call that fails changes nothing. The message has the line in `main.lua`.
- Lua reads only files in the project and runs only the programs in `programs`. There is no `io`, `os` or `require`, and there are no coroutines.
- Before the first program starts in a folder, Venule asks. The answers are in `folders.toml` beside the settings.
- What a plugin does because of an event causes no more events.

The limits are for the Lua code. A program or a server that a plugin starts has the same rights as you.

`api = 1` stays valid: new functions are added to it, and a change that would break plugins becomes `api = 2`.

## Tests

`ven plugin test` runs every `tests/*.toml` in the plugin's folder. The files exist only in memory, and no program really runs.

```toml
[[test]]
name = "counts the words"
open = "a.txt:1"
keys = " aw"                    # like in Venule: <Enter>, <Esc>, <C-r>, and <lt> for a <
config = ""                     # a config.toml, if the test needs one

[test.files]
"a.txt" = "one two\n"

[test.expect]
message = "a.txt has 2 words"
```

`<Later>` among the keys is no key. It lets the time of every `ven.later` pass.

If the keys run programs, the test names each of them in order and says what it prints:

```toml
[[test.runs]]
command = "vendor/bin/phpunit --filter adds"
code = 1
out = "1 test failed"
```

What a program gets in `env` stands in front of its `command`, as in `NAME=value git status`.

`expect` can have `file`, `text`, `message`, `cursor` (`"3:1"`), `output` (the panel), `live` (the note of `ven.live`, then the files and lines, with `> ` in front of those of the chosen item), `review` (the lines of `ven.review`, with `- ` or `+ ` in front), `list` (what there is to pick) and `problems` (`["a.txt:3: message"]`).
