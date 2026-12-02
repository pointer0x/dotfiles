# Структура файлов:
```bash
├── common      # Общие конфиги
│   ├── home    # Конфиги из home
│   └── system  # Конфиги из системных каталогов, например /etc, /opt
│       └── etc
└── hosts       # Конфиги для разных хостов
    ├── laptop
    │   ├── home
    │   └── system
    └── pc
        ├── home
        └── system
```

# Инструкция по установке

## Установка пакетов
```bash
cat common/packages.txt hosts/$host/packages.txt \
  | grep -vE '^(#|$)' \
  | paru -S --needed -
```

## Линк общих конфигов
```bash
stow --no-folding -d common -t ~ home
sudo stow --no-folding -d common -t / system
```

## Линк файлов для разных хостов
```bash
stow --no-folding -d hosts/$host -t ~ home
sudo stow --no-folding -d hosts/$host -t / system
```

## GTK-тема

Симлинки на тему создаются вручную, после установки пакетов
(Stow не работает с абсолютными симлинками):

```bash
theme="/usr/share/themes/catppuccin-mocha-mauve-standard+default"
ln -s "$theme/gtk-3.0" ~/.config/gtk-3.0
ln -s "$theme/gtk-4.0" ~/.config/gtk-4.0
```
