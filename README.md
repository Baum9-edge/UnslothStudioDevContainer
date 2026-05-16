# About

[Unsloth Studio](https://unsloth.ai/docs/jp/xin-zhe/studio)をDevContainerから構築するためのリポジトリ。

## 留意点

sid:1000のユーザとしてubuntuが存在し、sid:1001としてunslothユーザが存在している関係で、
各種権限周りで不具合が発生する。

chmodなどでRootディレクトリの権限を変更する必要がある。
書き込み権限に問題があった場合、JupyterにはアクセスできれどUnsloth Studioにアクセスできないような状態になる。

## 使い方

|URL|起動サービス|
|:--|:--|
|localhost:8000|Unsloth Studio|
|localhost:8888|Jupyter（パスワードはunsloth） |

