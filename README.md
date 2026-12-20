# jlox（制御フローまで）

講義「言語処理系」で使う、Lox 言語のインタプリタ jlox の、制御フローまでのコードです。
教科書 [Crafting Interpreters](https://craftinginterpreters.com/) の Java 版（jlox）のうち、
9章「Control Flow」が終わった時点のコードが入っています。

この段階の jlox は、変数、代入、ブロック、`if` 文、`while` 文、`for` 文、`and` と `or` を使った
Lox のプログラムを実行できます。関数とクラスは、まだ書けません。

このリポジトリはテンプレートです。「Use this template」で自分のリポジトリを作ってから使ってください。
使い方の詳しい説明は、授業の資料にあります。

## 動かしかた

Java 17 と Maven が要ります。Codespaces で開いたときにどちらも入るように、`.devcontainer/` で設定してあります。

まず jlox をコンパイルします。コンパイルしたものは `target/classes` に入ります。
jlox の Java のコードを書き換えたら、もう一度コンパイルしてください。

```
mvn compile
```

Lox のプログラムのファイルを実行する：

```
java -cp target/classes com.craftinginterpreters.lox.Lox examples/fib10.lox
```

ファイルを指定しないと、1行ずつ入力して実行するモード（REPL）になります。Ctrl-D で終わります。

```
java -cp target/classes com.craftinginterpreters.lox.Lox
```

テストを実行する：

```
mvn test-compile
java -cp target/classes:target/test-classes loxtest.LoxTestRunner test
```

最後の引数にはディレクトリかファイルを指定します（`test/if` など）。
最後に失敗したテストの数が表示されます。
`test/switch/` は課題（`switch` 文）のテストなので、課題を終えるまでは失敗します。

## ファイルの置き場所

- `src/main/java/com/craftinginterpreters/lox/`：jlox のコード（本のコード）
- `test/`：本のテストのうち、9章の時点の jlox で動かせるもの。
  `// expect:` の後に、その行で出力されるはずの値が書いてあります。
- `test/switch/`：課題（`switch` 文）のテスト
- `examples/`：Lox のプログラムの例
- `src/test/java/loxtest/LoxTestRunner.java`：`test/` のテストを実行するプログラム

## ライセンス

[LICENSE](LICENSE) を見てください。本のコードは Robert Nystrom によるもので、MIT License です。
