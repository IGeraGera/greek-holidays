# Greek Holidays for Emacs

A comprehensive collection of Greek holidays for the Emacs calendar, including national holidays and Orthodox religious feasts (both fixed and movable).

## Features

- National holidays and commemorations
- Orthodox religious holidays (fixed and movable feasts)
- Supports both main holidays and an extended set

## Installation

### Manual Installation

1. Download `greek-holidays.el` to your load path
2. Add to your Emacs configuration:

```elisp
(require 'greek-holidays)
(greek-holidays-add)
```

### With use-package

```elisp
(use-package greek-holidays
  :after calendar
  :config
  (greek-holidays-add))
```

### In Doom Emacs

```elisp
(use-package! greek-holidays
  :after calendar
  :config
  (greek-holidays-add))
```

## Configuration

By default, only main holidays are added. To include all holidays:

```elisp
(setq greek-holidays-include-all t)
(greek-holidays-add)
```

To use Greek holidays exclusively (removing default holidays):

```elisp
(setq holiday-general-holidays nil
      holiday-bahai-holidays nil
      holiday-hebrew-holidays nil
      holiday-islamic-holidays nil
      holiday-oriental-holidays nil
      holiday-christian-holidays nil)
(greek-holidays-add)
```

## License

GPL-3.0
