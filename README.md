# tree-sitter-syzlang

[![CI](https://github.com/grammar-grove/tree-sitter-syzlang/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-syzlang/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for syzkaller's syscall descriptions, maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [FlorentRevest/tree-sitter-syzlang](https://github.com/FlorentRevest/tree-sitter-syzlang) and detached from its fork network. Upstream changes are
merged in by hand; the [polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Known limitations

- syzkaller keeps its descriptions in `.txt` files, so an editor has to map them to this grammar itself.
- `define` takes the rest of the line, a trailing comment included.
- A definition or field has to fit on one line, as in syzkaller.
- Condition operators are limited to `==`, `!=`, `&`, `|`, `||` and `&&`, and attributes that syzkaller adds are read as
  plain names.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained.
