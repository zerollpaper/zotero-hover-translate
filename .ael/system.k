import ael
import ael.impl
import ael.ref

ael.Component("fulltext") {
    title = "全文翻訳の進行"
    statement = "PDFの文を翻訳し、キャンセルや失敗のあとに未完了分から再開できるようにする。"
    preserves = [ref.invariant("cancelled_requests_do_not_complete")]
}

impl.Bind(ref.component("fulltext")) {
    owns = [impl.glob("fulltext.js")]
    code = [impl.file("fulltext.js")]
}

ael.Component("cache") {
    title = "翻訳結果のキャッシュ"
    statement = "翻訳結果をメモリとローカルの保存先で再利用できるようにする。"
    preserves = [ref.invariant("cache_clear_wins")]
}

impl.Bind(ref.component("cache")) {
    owns = [impl.glob("cache.js")]
    code = [impl.file("cache.js")]
}

ael.Component("outside_scope") {
    title = "設計ルールの対象外"
    statement = "対象のコンポーネントに指定したファイル以外を、ファイル所有の判定のためにまとめる。"
}

impl.Bind(ref.component("outside_scope")) {
    owns = [impl.glob("**")]
}

ael.Invariant("cancelled_requests_do_not_complete") {
    title = "キャンセル後の再開"
    statement = "キャンセル後は待機中の翻訳を開始せず、遅れて返った結果を完了扱いせず、再開時は完了済みの文を再利用する。"
    category = "consistency"
    scope = [ref.component("fulltext")]
}

impl.Bind(ref.invariant("cancelled_requests_do_not_complete")) {
    verified_by = [impl.file("tests/fulltext.test.cjs", purpose = "実行中の中断、遅い応答の無視、完了済み文を再利用する再開を確認する。")]
}

ael.Invariant("cache_clear_wins") {
    title = "キャッシュ消去の順序"
    statement = "キャッシュの消去を要求したあと、先に始まった書き込みで消去済みの結果を復元しない。"
    category = "consistency"
    scope = [ref.component("cache")]
}

impl.Bind(ref.invariant("cache_clear_wins")) {
    verified_by = [impl.file("tests/cache.test.cjs", purpose = "書き込み中の消去が先行する書き込みより後に確定することを確認する。")]
}
