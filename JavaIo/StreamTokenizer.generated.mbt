///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer>
/// java: java.io.StreamTokenizer
pub struct StreamTokenizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StreamTokenizer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StreamTokenizer with fn from_jobject(obj) {
  StreamTokenizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for StreamTokenizer with fn static_class_name() {
  Some(b"java/io/StreamTokenizer")
}

///|
pub impl Eq for StreamTokenizer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StreamTokenizer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StreamTokenizer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StreamTokenizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StreamTokenizer with Eq::{equal, not_equal}

///|
pub extend StreamTokenizer with Hash::{hash_combine, hash}

///|
pub extend StreamTokenizer with Show::{output, to_string}

///|
pub impl @debug.Debug for StreamTokenizer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StreamTokenizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StreamTokenizer with @debug.Debug::{to_repr}

///|
pub(open) trait IsStreamTokenizer {
  fn as_stream_tokenizer(Self) -> StreamTokenizer
}

///|
pub impl IsStreamTokenizer for StreamTokenizer with fn as_stream_tokenizer(self) {
  self
}

///|
pub extend StreamTokenizer with IsStreamTokenizer::{as_stream_tokenizer}

///|
pub impl @JavaLang.IsObject for StreamTokenizer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StreamTokenizer with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#TT_EOF>
pub const StreamTokenizer_TT_EOF : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#TT_EOL>
pub const StreamTokenizer_TT_EOL : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#TT_NUMBER>
pub const StreamTokenizer_TT_NUMBER : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#TT_WORD>
pub const StreamTokenizer_TT_WORD : Int32 = -3

///|
let f_stream_tokenizer__nval : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/StreamTokenizer", b"nval", b"D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#nval>
pub fn StreamTokenizer::get_nval(self : StreamTokenizer) -> Double {
  f_stream_tokenizer__nval.get_f64(self.0)
}

///|
pub fn StreamTokenizer::set_nval(
  self : StreamTokenizer,
  value : Double,
) -> Unit {
  f_stream_tokenizer__nval.set_f64(self.0, value)
}

///|
let f_stream_tokenizer__sval : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/StreamTokenizer", b"sval", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#sval>
pub fn StreamTokenizer::get_sval(self : StreamTokenizer) -> String? {
  match f_stream_tokenizer__sval.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn StreamTokenizer::set_sval(
  self : StreamTokenizer,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_stream_tokenizer__sval.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_stream_tokenizer__ttype : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/StreamTokenizer", b"ttype", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#ttype>
pub fn StreamTokenizer::get_ttype(self : StreamTokenizer) -> Int32 {
  f_stream_tokenizer__ttype.get_i32(self.0)
}

///|
pub fn StreamTokenizer::set_ttype(
  self : StreamTokenizer,
  value : Int32,
) -> Unit {
  f_stream_tokenizer__ttype.set_i32(self.0, value)
}

///|
let m_stream_tokenizer__comment_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"commentChar", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#commentChar(int)>
pub fn StreamTokenizer::comment_char(
  self : StreamTokenizer,
  ch : Int32,
) -> Unit {
  m_stream_tokenizer__comment_char.invoke_void_i32(self.0, ch)
}

///|
let m_stream_tokenizer__eol_is_significant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"eolIsSignificant", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#eolIsSignificant(boolean)>
pub fn StreamTokenizer::eol_is_significant(
  self : StreamTokenizer,
  flag : Bool,
) -> Unit {
  m_stream_tokenizer__eol_is_significant.invoke_void_bool(self.0, flag)
}

///|
let m_stream_tokenizer__lineno : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"lineno", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#lineno()>
pub fn StreamTokenizer::lineno(self : StreamTokenizer) -> Int32 {
  let value = m_stream_tokenizer__lineno.invoke_i32_0(self.0)
  value
}

///|
let m_stream_tokenizer__lower_case_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"lowerCaseMode", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#lowerCaseMode(boolean)>
pub fn StreamTokenizer::lower_case_mode(
  self : StreamTokenizer,
  fl : Bool,
) -> Unit {
  m_stream_tokenizer__lower_case_mode.invoke_void_bool(self.0, fl)
}

///|
let m_stream_tokenizer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#StreamTokenizer(java.io.InputStream)>
pub fn[T : IsInputStream] StreamTokenizer::new(is_ : T) -> StreamTokenizer {
  let made = m_stream_tokenizer__new.invoke_new_obj(
    is_.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => StreamTokenizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StreamTokenizer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_stream_tokenizer__new_reader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"<init>", b"(Ljava/io/Reader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#StreamTokenizer(java.io.Reader)>
pub fn[T : IsReader] StreamTokenizer::new_reader(r : T) -> StreamTokenizer {
  let made = m_stream_tokenizer__new_reader.invoke_new_obj(
    r.as_reader().as_jobject(),
  )
  match made {
    Some(obj) => StreamTokenizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StreamTokenizer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_stream_tokenizer__next_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"nextToken", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#nextToken()>
pub fn StreamTokenizer::next_token(
  self : StreamTokenizer,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_stream_tokenizer__next_token.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_stream_tokenizer__ordinary_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"ordinaryChar", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#ordinaryChar(int)>
pub fn StreamTokenizer::ordinary_char(
  self : StreamTokenizer,
  ch : Int32,
) -> Unit {
  m_stream_tokenizer__ordinary_char.invoke_void_i32(self.0, ch)
}

///|
let m_stream_tokenizer__ordinary_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"ordinaryChars", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#ordinaryChars(int,%20int)>
pub fn StreamTokenizer::ordinary_chars(
  self : StreamTokenizer,
  low : Int32,
  hi : Int32,
) -> Unit {
  m_stream_tokenizer__ordinary_chars.invoke_void_i32_i32(self.0, low, hi)
}

///|
let m_stream_tokenizer__parse_numbers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"parseNumbers", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#parseNumbers()>
pub fn StreamTokenizer::parse_numbers(self : StreamTokenizer) -> Unit {
  m_stream_tokenizer__parse_numbers.invoke_void_0(self.0)
}

///|
let m_stream_tokenizer__push_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"pushBack", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#pushBack()>
pub fn StreamTokenizer::push_back(self : StreamTokenizer) -> Unit {
  m_stream_tokenizer__push_back.invoke_void_0(self.0)
}

///|
let m_stream_tokenizer__quote_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"quoteChar", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#quoteChar(int)>
pub fn StreamTokenizer::quote_char(self : StreamTokenizer, ch : Int32) -> Unit {
  m_stream_tokenizer__quote_char.invoke_void_i32(self.0, ch)
}

///|
let m_stream_tokenizer__reset_syntax : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"resetSyntax", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#resetSyntax()>
pub fn StreamTokenizer::reset_syntax(self : StreamTokenizer) -> Unit {
  m_stream_tokenizer__reset_syntax.invoke_void_0(self.0)
}

///|
let m_stream_tokenizer__slash_slash_comments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"slashSlashComments", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#slashSlashComments(boolean)>
pub fn StreamTokenizer::slash_slash_comments(
  self : StreamTokenizer,
  flag : Bool,
) -> Unit {
  m_stream_tokenizer__slash_slash_comments.invoke_void_bool(self.0, flag)
}

///|
let m_stream_tokenizer__slash_star_comments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"slashStarComments", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#slashStarComments(boolean)>
pub fn StreamTokenizer::slash_star_comments(
  self : StreamTokenizer,
  flag : Bool,
) -> Unit {
  m_stream_tokenizer__slash_star_comments.invoke_void_bool(self.0, flag)
}

///|
let m_stream_tokenizer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#toString()>
pub fn StreamTokenizer::to_string_(self : StreamTokenizer) -> String? {
  let value = m_stream_tokenizer__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_stream_tokenizer__whitespace_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"whitespaceChars", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#whitespaceChars(int,%20int)>
pub fn StreamTokenizer::whitespace_chars(
  self : StreamTokenizer,
  low : Int32,
  hi : Int32,
) -> Unit {
  m_stream_tokenizer__whitespace_chars.invoke_void_i32_i32(self.0, low, hi)
}

///|
let m_stream_tokenizer__word_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamTokenizer", b"wordChars", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamTokenizer#wordChars(int,%20int)>
pub fn StreamTokenizer::word_chars(
  self : StreamTokenizer,
  low : Int32,
  hi : Int32,
) -> Unit {
  m_stream_tokenizer__word_chars.invoke_void_i32_i32(self.0, low, hi)
}

///|
pub fn[T : @JniRuntime.JavaObject] StreamTokenizer::cast(
  obj : T,
) -> StreamTokenizer? {
  @JniRuntime.cast(obj.as_jobject())
}
