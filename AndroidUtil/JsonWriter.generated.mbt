///|
/// Writes a JSON (RFC 4627) encoded value to a stream, one token at a time.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter>
/// java: android.util.JsonWriter
pub struct JsonWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JsonWriter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JsonWriter with fn from_jobject(obj) {
  JsonWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for JsonWriter with fn static_class_name() {
  Some(b"android/util/JsonWriter")
}

///|
pub impl Eq for JsonWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JsonWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JsonWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JsonWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JsonWriter with Eq::{equal, not_equal}

///|
pub extend JsonWriter with Hash::{hash_combine, hash}

///|
pub extend JsonWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for JsonWriter with fn to_repr(self) {
  @debug.Repr::opaque_("JsonWriter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JsonWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsJsonWriter {
  fn as_json_writer(Self) -> JsonWriter
}

///|
pub impl IsJsonWriter for JsonWriter with fn as_json_writer(self) {
  self
}

///|
pub extend JsonWriter with IsJsonWriter::{as_json_writer}

///|
pub impl @JavaIo.IsCloseable for JsonWriter with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend JsonWriter with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for JsonWriter with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend JsonWriter with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for JsonWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JsonWriter with @JavaLang.IsObject::{as_object}

///|
let m_json_writer__begin_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"beginArray", b"()Landroid/util/JsonWriter;", false,
)

///|
/// Begins encoding a new array.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#beginArray()>
pub fn JsonWriter::begin_array(
  self : JsonWriter,
) -> JsonWriter? raise @JniRuntime.JniError {
  let value = m_json_writer__begin_array.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
let m_json_writer__begin_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"beginObject", b"()Landroid/util/JsonWriter;", false,
)

///|
/// Begins encoding a new object.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#beginObject()>
pub fn JsonWriter::begin_object(
  self : JsonWriter,
) -> JsonWriter? raise @JniRuntime.JniError {
  let value = m_json_writer__begin_object.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
let m_json_writer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"close", b"()V", false,
)

///|
/// Flushes and closes this writer and the underlying `Writer`.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#close()>
pub fn JsonWriter::close(self : JsonWriter) -> Unit raise @JniRuntime.JniError {
  m_json_writer__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_json_writer__end_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"endArray", b"()Landroid/util/JsonWriter;", false,
)

///|
/// Ends encoding the current array.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#endArray()>
pub fn JsonWriter::end_array(
  self : JsonWriter,
) -> JsonWriter? raise @JniRuntime.JniError {
  let value = m_json_writer__end_array.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
let m_json_writer__end_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"endObject", b"()Landroid/util/JsonWriter;", false,
)

///|
/// Ends encoding the current object.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#endObject()>
pub fn JsonWriter::end_object(
  self : JsonWriter,
) -> JsonWriter? raise @JniRuntime.JniError {
  let value = m_json_writer__end_object.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
let m_json_writer__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"flush", b"()V", false,
)

///|
/// Ensures all buffered data is written to the underlying `Writer` and flushes that writer.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#flush()>
pub fn JsonWriter::flush(self : JsonWriter) -> Unit raise @JniRuntime.JniError {
  m_json_writer__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_json_writer__is_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"isLenient", b"()Z", false,
)

///|
/// Returns true if this writer has relaxed syntax rules.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#isLenient()>
pub fn JsonWriter::is_lenient(self : JsonWriter) -> Bool {
  let value = m_json_writer__is_lenient.invoke_bool_0(self.0)
  value
}

///|
let m_json_writer__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"name", b"(Ljava/lang/String;)Landroid/util/JsonWriter;",
  false,
)

///|
/// Encodes the property name.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#name(java.lang.String)>
pub fn JsonWriter::name(
  self : JsonWriter,
  name : String,
) -> JsonWriter? raise @JniRuntime.JniError {
  let args = m_json_writer__name.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_writer__name.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_writer__name.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
let m_json_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"<init>", b"(Ljava/io/Writer;)V", false,
)

///|
/// Creates a new instance that writes a JSON-encoded stream to `out`.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#JsonWriter(java.io.Writer)>
pub fn[T : @JavaIo.IsWriter] JsonWriter::new(out : T) -> JsonWriter {
  let made = m_json_writer__new.invoke_new_obj(out.as_writer().as_jobject())
  match made {
    Some(obj) => JsonWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JsonWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_json_writer__null_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"nullValue", b"()Landroid/util/JsonWriter;", false,
)

///|
/// Encodes `null`.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#nullValue()>
pub fn JsonWriter::null_value(
  self : JsonWriter,
) -> JsonWriter? raise @JniRuntime.JniError {
  let value = m_json_writer__null_value.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
let m_json_writer__set_indent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"setIndent", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the indentation string to be repeated for each level of indentation in the encoded document.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#setIndent(java.lang.String)>
pub fn JsonWriter::set_indent(self : JsonWriter, indent : String) -> Unit {
  let args = m_json_writer__set_indent.borrow_args(1)
  args.set_string(0, indent)
  m_json_writer__set_indent.invoke_void(self.0, args)
  args.drop_locals()
  m_json_writer__set_indent.release_args()
}

///|
let m_json_writer__set_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"setLenient", b"(Z)V", false,
)

///|
/// Configure this writer to relax its syntax rules.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#setLenient(boolean)>
pub fn JsonWriter::set_lenient(self : JsonWriter, lenient : Bool) -> Unit {
  m_json_writer__set_lenient.invoke_void_bool(self.0, lenient)
}

///|
let m_json_writer__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"value", b"(Ljava/lang/Number;)Landroid/util/JsonWriter;",
  false,
)

///|
/// Encodes `value`.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#value(java.lang.Number)>
pub fn[T : @JavaLang.IsNumber] JsonWriter::value(
  self : JsonWriter,
  value : T,
) -> JsonWriter? raise @JniRuntime.JniError {
  let value = m_json_writer__value.invoke_obj_obj(
    self.0,
    value.as_number().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
let m_json_writer__value_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"value", b"(Z)Landroid/util/JsonWriter;", false,
)

///|
/// Encodes `value`.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#value(boolean)>
pub fn JsonWriter::value_bool(
  self : JsonWriter,
  value : Bool,
) -> JsonWriter? raise @JniRuntime.JniError {
  let args = m_json_writer__value_bool.borrow_args(1)
  args.set_bool(0, value)
  let value = m_json_writer__value_bool.invoke_obj(self.0, args)
  m_json_writer__value_bool.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
let m_json_writer__value_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"value", b"(D)Landroid/util/JsonWriter;", false,
)

///|
/// Encodes `value`.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#value(double)>
pub fn JsonWriter::value_double(
  self : JsonWriter,
  value : Double,
) -> JsonWriter? raise @JniRuntime.JniError {
  let args = m_json_writer__value_double.borrow_args(1)
  args.set_f64(0, value)
  let value = m_json_writer__value_double.invoke_obj(self.0, args)
  m_json_writer__value_double.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
let m_json_writer__value_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"value", b"(J)Landroid/util/JsonWriter;", false,
)

///|
/// Encodes `value`.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#value(long)>
pub fn JsonWriter::value_long(
  self : JsonWriter,
  value : Int64,
) -> JsonWriter? raise @JniRuntime.JniError {
  let value = m_json_writer__value_long.invoke_obj_i64(self.0, value)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
let m_json_writer__value_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonWriter", b"value", b"(Ljava/lang/String;)Landroid/util/JsonWriter;",
  false,
)

///|
/// Encodes `value`.
/// Docs: <https://developer.android.com/reference/android/util/JsonWriter#value(java.lang.String)>
pub fn JsonWriter::value_string(
  self : JsonWriter,
  value : String,
) -> JsonWriter? raise @JniRuntime.JniError {
  let args = m_json_writer__value_string.borrow_args(1)
  args.set_string(0, value)
  let value = m_json_writer__value_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_json_writer__value_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(JsonWriter::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JsonWriter::cast(obj : T) -> JsonWriter? {
  @JniRuntime.cast(obj.as_jobject())
}
