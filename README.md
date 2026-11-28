# Pass input to another process (WinAPI)

Передача ввода в дочерний процесс (`printer.exe`) через анонимный pipe (`CreatePipe` + `CreateProcessA` с подменой `hStdInput`).

Для сборки под Linux нужен `x86_64-w64-mingw32-g++`, для запуска - `wine`:

```bash
make re
```

Пересобирает `printer.exe` и `win_test.exe`, после чего запускает в wine.
