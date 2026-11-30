# Description

A fast CLI dice roller and random sampler utility.

# Installation

`git clone https://github.com/quxio/Roll.git && cd Roll && make && sudo make install`

**prerequisites**: C++17, GNU Make

# Usage

```bash
$ roll alice bob charlotte duncan -n2  # select two random items
charlotte
alice

$ roll alice bob charlotte duncan -a  # shuffle only
bob
alice
charlotte
duncan

$ echo $PATH | roll -n3 -d:  # set a custom delimiter
/usr/local/bin
/nix/var/nix/profiles/default/bin
/sbin

$ seq 1 5 | roll -a
2
1
4
5
3

$ man bash | roll -n5  # for fun, I guess
any
this
the
An
one

$ roll 20   # when argv == 2, roll an arg[1]-sided die
4

$ cointoss  # alias for `roll -c`
HEADS
```

# License

Licensed under the [MIT License](./LICENSE)