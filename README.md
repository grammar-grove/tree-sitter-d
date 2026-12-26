# tree-sitter-d

[![CI](https://github.com/grammar-grove/tree-sitter-d/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-d/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for D (up to 2.114), maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [gdamore/tree-sitter-d](https://github.com/gdamore/tree-sitter-d) and detached from its fork network. Upstream changes are
merged in by hand; the [polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Known limitations

- Block comments that nest (`/+ /+ +/ +/`) are limited to five levels.
- Inline assembler is read as a token stream.
- Many unterminated `q"(` strings in one file parse in quadratic time: the scanner reads to the end of the file for each.
- The whole file is parsed, including code behind `version` and `static if` that the compiler would skip.
- Integer `version` and `debug` identifiers and `delete` expressions, removed from the language, are not accepted.
  `delete p;` gives no error: it reads as a declaration of `p`.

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
