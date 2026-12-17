# WebDataGrid UnboundCheckBoxField を JavaScript で動的にチェック/アンチェックする

WebDataGrid の UnboundCheckBoxField を、JavaScript で全行まとめてチェック、またはチェック解除するサンプルです。
クライアント側で `$find("WebDataGrid1")` から行を順にたどり、`IsChecked` 列のセルに対して `set_value()` を呼び出すことで、チェック状態を切り替えます。

詳しい解説は、KB 記事「[WebDataGrid UnboundCheckBoxField を JavaScript で動的にチェック/アンチェックする](https://kb.jp.infragistics.com/?p=6950)」を参照してください。

## ポイント

- [Default.aspx](Default.aspx): `checkAll()` と `uncheckAll()` が、全行の `IsChecked` 列のセルに `set_value(true)` または `set_value(false)` を呼び出します。2 つのボタンから呼び出します。
- [Default.aspx.cs](Default.aspx.cs): グリッドにバインドするデータ (`DataTable`) を作り、Session に保持します。

## 実行方法

Visual Studio で、このフォルダーを Web サイトとして開いて実行してください (Web サイト形式のため、ソリューションファイルはありません)。
ターゲットフレームワークは .NET Framework 4.5 です。Infragistics の ASP.NET コントロール (バージョン 21.1) がインストールされている必要があります。

## ライセンス

このリポジトリは Unlicense で公開されています。詳細は [LICENSE](LICENSE) を参照してください。
