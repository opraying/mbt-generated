///|
/// Reads a JSON (RFC 4627) encoded value as a stream of tokens.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader>
/// java: android.util.JsonReader
pub struct JsonReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JsonReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JsonReader with fn from_jobject(obj) {
  JsonReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for JsonReader with fn static_class_name() {
  Some(b"android/util/JsonReader")
}

///|
pub impl Eq for JsonReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JsonReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JsonReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JsonReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JsonReader with Eq::{equal, not_equal}

///|
pub extend JsonReader with Hash::{hash_combine, hash}

///|
pub extend JsonReader with Show::{output, to_string}

///|
pub impl @debug.Debug for JsonReader with fn to_repr(self) {
  @debug.Repr::opaque_("JsonReader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JsonReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsJsonReader {
  fn as_json_reader(Self) -> JsonReader
}

///|
pub impl IsJsonReader for JsonReader with fn as_json_reader(self) {
  self
}

///|
pub extend JsonReader with IsJsonReader::{as_json_reader}

///|
pub impl @JavaIo.IsCloseable for JsonReader with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend JsonReader with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for JsonReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend JsonReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for JsonReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JsonReader with @JavaLang.IsObject::{as_object}

///|
let m_json_reader__begin_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"beginArray", b"()V", false,
)

///|
/// Consumes the next token from the JSON stream and asserts that it is the beginning of a new array.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#beginArray()>
pub fn JsonReader::begin_array(
  self : JsonReader,
) -> Unit raise @JniRuntime.JniError {
  m_json_reader__begin_array.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_json_reader__begin_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"beginObject", b"()V", false,
)

///|
/// Consumes the next token from the JSON stream and asserts that it is the beginning of a new object.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#beginObject()>
pub fn JsonReader::begin_object(
  self : JsonReader,
) -> Unit raise @JniRuntime.JniError {
  m_json_reader__begin_object.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_json_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"close", b"()V", false,
)

///|
/// Closes this JSON reader and the underlying `Reader`.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#close()>
pub fn JsonReader::close(self : JsonReader) -> Unit raise @JniRuntime.JniError {
  m_json_reader__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_json_reader__end_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"endArray", b"()V", false,
)

///|
/// Consumes the next token from the JSON stream and asserts that it is the end of the current array.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#endArray()>
pub fn JsonReader::end_array(
  self : JsonReader,
) -> Unit raise @JniRuntime.JniError {
  m_json_reader__end_array.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_json_reader__end_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"endObject", b"()V", false,
)

///|
/// Consumes the next token from the JSON stream and asserts that it is the end of the current object.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#endObject()>
pub fn JsonReader::end_object(
  self : JsonReader,
) -> Unit raise @JniRuntime.JniError {
  m_json_reader__end_object.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_json_reader__has_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"hasNext", b"()Z", false,
)

///|
/// Returns true if the current array or object has another element.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#hasNext()>
pub fn JsonReader::has_next(
  self : JsonReader,
) -> Bool raise @JniRuntime.JniError {
  let value = m_json_reader__has_next.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_reader__is_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"isLenient", b"()Z", false,
)

///|
/// Returns true if this parser is liberal in what it accepts.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#isLenient()>
pub fn JsonReader::is_lenient(self : JsonReader) -> Bool {
  let value = m_json_reader__is_lenient.invoke_bool_0(self.0)
  value
}

///|
let m_json_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"<init>", b"(Ljava/io/Reader;)V", false,
)

///|
/// Creates a new instance that reads a JSON-encoded stream from `in`.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#JsonReader(java.io.Reader)>
pub fn[T : @JavaIo.IsReader] JsonReader::new(in_ : T) -> JsonReader {
  let made = m_json_reader__new.invoke_new_obj(in_.as_reader().as_jobject())
  match made {
    Some(obj) => JsonReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JsonReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_json_reader__next_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"nextBoolean", b"()Z", false,
)

///|
/// Returns the `JsonToken#BOOLEAN boolean` value of the next token, consuming it.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#nextBoolean()>
pub fn JsonReader::next_boolean(
  self : JsonReader,
) -> Bool raise @JniRuntime.JniError {
  let value = m_json_reader__next_boolean.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_reader__next_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"nextDouble", b"()D", false,
)

///|
/// Returns the `JsonToken#NUMBER double` value of the next token, consuming it.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#nextDouble()>
pub fn JsonReader::next_double(
  self : JsonReader,
) -> Double raise @JniRuntime.JniError {
  let value = m_json_reader__next_double.invoke_f64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_reader__next_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"nextInt", b"()I", false,
)

///|
/// Returns the `JsonToken#NUMBER int` value of the next token, consuming it.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#nextInt()>
pub fn JsonReader::next_int(
  self : JsonReader,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_json_reader__next_int.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_reader__next_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"nextLong", b"()J", false,
)

///|
/// Returns the `JsonToken#NUMBER long` value of the next token, consuming it.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#nextLong()>
pub fn JsonReader::next_long(
  self : JsonReader,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_json_reader__next_long.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_reader__next_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"nextName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the next token, a `JsonToken#NAME property name`, and consumes it.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#nextName()>
pub fn JsonReader::next_name(
  self : JsonReader,
) -> String? raise @JniRuntime.JniError {
  let value = m_json_reader__next_name.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_reader__next_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"nextNull", b"()V", false,
)

///|
/// Consumes the next token from the JSON stream and asserts that it is a literal null.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#nextNull()>
pub fn JsonReader::next_null(
  self : JsonReader,
) -> Unit raise @JniRuntime.JniError {
  m_json_reader__next_null.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_json_reader__next_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"nextString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the `JsonToken#STRING string` value of the next token, consuming it.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#nextString()>
pub fn JsonReader::next_string(
  self : JsonReader,
) -> String? raise @JniRuntime.JniError {
  let value = m_json_reader__next_string.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_json_reader__peek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"peek", b"()Landroid/util/JsonToken;", false,
)

///|
/// Returns the type of the next token without consuming it.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#peek()>
pub fn JsonReader::peek(
  self : JsonReader,
) -> JsonToken? raise @JniRuntime.JniError {
  let value = m_json_reader__peek.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonToken::from_jobject(obj))
  }
}

///|
let m_json_reader__set_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"setLenient", b"(Z)V", false,
)

///|
/// Configure this parser to be be liberal in what it accepts.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#setLenient(boolean)>
pub fn JsonReader::set_lenient(self : JsonReader, lenient : Bool) -> Unit {
  m_json_reader__set_lenient.invoke_void_bool(self.0, lenient)
}

///|
let m_json_reader__skip_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"skipValue", b"()V", false,
)

///|
/// Skips the next value recursively.
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#skipValue()>
pub fn JsonReader::skip_value(
  self : JsonReader,
) -> Unit raise @JniRuntime.JniError {
  m_json_reader__skip_value.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_json_reader__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonReader", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonReader#toString()>
pub fn JsonReader::to_string_(self : JsonReader) -> String? {
  let value = m_json_reader__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] JsonReader::cast(obj : T) -> JsonReader? {
  @JniRuntime.cast(obj.as_jobject())
}
