///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream>
/// java: java.io.ByteArrayOutputStream
pub struct ByteArrayOutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ByteArrayOutputStream with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ByteArrayOutputStream with fn from_jobject(
  obj,
) {
  ByteArrayOutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for ByteArrayOutputStream with fn static_class_name() {
  Some(b"java/io/ByteArrayOutputStream")
}

///|
pub impl Eq for ByteArrayOutputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ByteArrayOutputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ByteArrayOutputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ByteArrayOutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ByteArrayOutputStream with Eq::{equal, not_equal}

///|
pub extend ByteArrayOutputStream with Hash::{hash_combine, hash}

///|
pub extend ByteArrayOutputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for ByteArrayOutputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ByteArrayOutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ByteArrayOutputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsByteArrayOutputStream {
  fn as_byte_array_output_stream(Self) -> ByteArrayOutputStream
}

///|
pub impl IsByteArrayOutputStream for ByteArrayOutputStream with fn as_byte_array_output_stream(
  self,
) {
  self
}

///|
pub extend ByteArrayOutputStream with IsByteArrayOutputStream::{
  as_byte_array_output_stream,
}

///|
pub impl IsCloseable for ByteArrayOutputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend ByteArrayOutputStream with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for ByteArrayOutputStream with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend ByteArrayOutputStream with IsFlushable::{as_flushable}

///|
pub impl IsOutputStream for ByteArrayOutputStream with fn as_output_stream(self) {
  OutputStream::from_jobject(self.0)
}

///|
pub extend ByteArrayOutputStream with IsOutputStream::{as_output_stream}

///|
pub impl @JavaLang.IsAutoCloseable for ByteArrayOutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ByteArrayOutputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for ByteArrayOutputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ByteArrayOutputStream with @JavaLang.IsObject::{as_object}

///|
let f_byte_array_output_stream__buf : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ByteArrayOutputStream", b"buf", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#buf>
pub fn ByteArrayOutputStream::get_buf(
  self : ByteArrayOutputStream,
) -> @JniRuntime.JByteArray {
  match f_byte_array_output_stream__buf.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn ByteArrayOutputStream::set_buf(
  self : ByteArrayOutputStream,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_byte_array_output_stream__buf.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_byte_array_output_stream__count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ByteArrayOutputStream", b"count", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#count>
pub fn ByteArrayOutputStream::get_count(self : ByteArrayOutputStream) -> Int32 {
  f_byte_array_output_stream__count.get_i32(self.0)
}

///|
pub fn ByteArrayOutputStream::set_count(
  self : ByteArrayOutputStream,
  value : Int32,
) -> Unit {
  f_byte_array_output_stream__count.set_i32(self.0, value)
}

///|
let m_byte_array_output_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#close()>
pub fn ByteArrayOutputStream::close(
  self : ByteArrayOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_byte_array_output_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_byte_array_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#ByteArrayOutputStream()>
pub fn ByteArrayOutputStream::new() -> ByteArrayOutputStream {
  let made = m_byte_array_output_stream__new.invoke_new_0()
  match made {
    Some(obj) => ByteArrayOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ByteArrayOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_byte_array_output_stream__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#ByteArrayOutputStream(int)>
pub fn ByteArrayOutputStream::new_int(size : Int32) -> ByteArrayOutputStream {
  let made = m_byte_array_output_stream__new_int.invoke_new_i32(size)
  match made {
    Some(obj) => ByteArrayOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ByteArrayOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_byte_array_output_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#reset()>
pub fn ByteArrayOutputStream::reset(self : ByteArrayOutputStream) -> Unit {
  m_byte_array_output_stream__reset.invoke_void_0(self.0)
}

///|
let m_byte_array_output_stream__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#size()>
pub fn ByteArrayOutputStream::size(self : ByteArrayOutputStream) -> Int32 {
  let value = m_byte_array_output_stream__size.invoke_i32_0(self.0)
  value
}

///|
let m_byte_array_output_stream__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"toByteArray", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#toByteArray()>
pub fn ByteArrayOutputStream::to_byte_array(
  self : ByteArrayOutputStream,
) -> @JniRuntime.JByteArray {
  let value = m_byte_array_output_stream__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_byte_array_output_stream__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#toString()>
pub fn ByteArrayOutputStream::to_string_(
  self : ByteArrayOutputStream,
) -> String {
  let value = m_byte_array_output_stream__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_byte_array_output_stream__to_string_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"toString", b"(Ljava/nio/charset/Charset;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#toString(java.nio.charset.Charset)>
pub fn[T : @JavaNioCharset.IsCharset] ByteArrayOutputStream::to_string_charset(
  self : ByteArrayOutputStream,
  charset : T,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_byte_array_output_stream__to_string_charset.invoke_string_obj(
    self.0,
    charset.as_charset().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn ByteArrayOutputStream::to_string_charset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_byte_array_output_stream__to_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"toString", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#toString(int)>
pub fn ByteArrayOutputStream::to_string_int(
  self : ByteArrayOutputStream,
  hibyte : Int32,
) -> String {
  let value = m_byte_array_output_stream__to_string_int.invoke_string_i32(
    self.0,
    hibyte,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_byte_array_output_stream__to_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"toString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#toString(java.lang.String)>
pub fn ByteArrayOutputStream::to_string_string(
  self : ByteArrayOutputStream,
  charset_name : String,
) -> String raise @JniRuntime.JniError {
  let args = m_byte_array_output_stream__to_string_string.borrow_args(1)
  args.set_string(0, charset_name)
  let value = m_byte_array_output_stream__to_string_string.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_byte_array_output_stream__to_string_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_byte_array_output_stream__write_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"writeBytes", b"([B)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#writeBytes(byte[])>
pub fn ByteArrayOutputStream::write_bytes(
  self : ByteArrayOutputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_byte_array_output_stream__write_bytes.invoke_void_obj(
    self.0,
    b.as_jobject(),
  )
}

///|
pub fn ByteArrayOutputStream::write_bytes_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_byte_array_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#write(int)>
pub fn ByteArrayOutputStream::write_int(
  self : ByteArrayOutputStream,
  b : Int32,
) -> Unit {
  m_byte_array_output_stream__write_int.invoke_void_i32(self.0, b)
}

///|
let m_byte_array_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#write(byte[],%20int,%20int)>
pub fn ByteArrayOutputStream::write_int_int(
  self : ByteArrayOutputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit {
  m_byte_array_output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
}

///|
let m_byte_array_output_stream__write_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayOutputStream", b"writeTo", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayOutputStream#writeTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] ByteArrayOutputStream::write_to(
  self : ByteArrayOutputStream,
  out : T,
) -> Unit raise @JniRuntime.JniError {
  m_byte_array_output_stream__write_to.invoke_void_obj(
    self.0,
    out.as_output_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] ByteArrayOutputStream::cast(
  obj : T,
) -> ByteArrayOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#write(byte[])>
pub fn ByteArrayOutputStream::write(
  self : ByteArrayOutputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream().write(b)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#flush()>
pub fn ByteArrayOutputStream::flush(
  self : ByteArrayOutputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream().flush()
}
