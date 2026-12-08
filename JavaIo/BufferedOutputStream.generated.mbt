///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedOutputStream>
/// java: java.io.BufferedOutputStream
pub struct BufferedOutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BufferedOutputStream with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BufferedOutputStream with fn from_jobject(
  obj,
) {
  BufferedOutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for BufferedOutputStream with fn static_class_name() {
  Some(b"java/io/BufferedOutputStream")
}

///|
pub impl Eq for BufferedOutputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BufferedOutputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BufferedOutputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BufferedOutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BufferedOutputStream with Eq::{equal, not_equal}

///|
pub extend BufferedOutputStream with Hash::{hash_combine, hash}

///|
pub extend BufferedOutputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for BufferedOutputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BufferedOutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BufferedOutputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsBufferedOutputStream {
  fn as_buffered_output_stream(Self) -> BufferedOutputStream
}

///|
pub impl IsBufferedOutputStream for BufferedOutputStream with fn as_buffered_output_stream(
  self,
) {
  self
}

///|
pub extend BufferedOutputStream with IsBufferedOutputStream::{
  as_buffered_output_stream,
}

///|
pub impl IsCloseable for BufferedOutputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend BufferedOutputStream with IsCloseable::{as_closeable}

///|
pub impl IsFilterOutputStream for BufferedOutputStream with fn as_filter_output_stream(
  self,
) {
  FilterOutputStream::from_jobject(self.0)
}

///|
pub extend BufferedOutputStream with IsFilterOutputStream::{
  as_filter_output_stream,
}

///|
pub impl IsFlushable for BufferedOutputStream with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend BufferedOutputStream with IsFlushable::{as_flushable}

///|
pub impl IsOutputStream for BufferedOutputStream with fn as_output_stream(self) {
  OutputStream::from_jobject(self.0)
}

///|
pub extend BufferedOutputStream with IsOutputStream::{as_output_stream}

///|
pub impl @JavaLang.IsAutoCloseable for BufferedOutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend BufferedOutputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for BufferedOutputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BufferedOutputStream with @JavaLang.IsObject::{as_object}

///|
let f_buffered_output_stream__buf : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/BufferedOutputStream", b"buf", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedOutputStream#buf>
pub fn BufferedOutputStream::get_buf(
  self : BufferedOutputStream,
) -> @JniRuntime.JByteArray? {
  match f_buffered_output_stream__buf.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn BufferedOutputStream::set_buf(
  self : BufferedOutputStream,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_buffered_output_stream__buf.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_buffered_output_stream__count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/BufferedOutputStream", b"count", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedOutputStream#count>
pub fn BufferedOutputStream::get_count(self : BufferedOutputStream) -> Int32 {
  f_buffered_output_stream__count.get_i32(self.0)
}

///|
pub fn BufferedOutputStream::set_count(
  self : BufferedOutputStream,
  value : Int32,
) -> Unit {
  f_buffered_output_stream__count.set_i32(self.0, value)
}

///|
let m_buffered_output_stream__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedOutputStream", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedOutputStream#flush()>
pub fn BufferedOutputStream::flush(
  self : BufferedOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_output_stream__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_buffered_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedOutputStream", b"<init>", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedOutputStream#BufferedOutputStream(java.io.OutputStream)>
pub fn[T : IsOutputStream] BufferedOutputStream::new(
  out : T,
) -> BufferedOutputStream {
  let made = m_buffered_output_stream__new.invoke_new_obj(
    out.as_output_stream().as_jobject(),
  )
  match made {
    Some(obj) => BufferedOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BufferedOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_buffered_output_stream__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedOutputStream", b"<init>", b"(Ljava/io/OutputStream;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedOutputStream#BufferedOutputStream(java.io.OutputStream,%20int)>
pub fn[T : IsOutputStream] BufferedOutputStream::new_int(
  out : T,
  size : Int32,
) -> BufferedOutputStream {
  let args = m_buffered_output_stream__new_int.borrow_args(2)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, size)
  let made = m_buffered_output_stream__new_int.invoke_new(args)
  m_buffered_output_stream__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => BufferedOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BufferedOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_buffered_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedOutputStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedOutputStream#write(int)>
pub fn BufferedOutputStream::write_int(
  self : BufferedOutputStream,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_output_stream__write_int.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

///|
let m_buffered_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedOutputStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedOutputStream#write(byte[],%20int,%20int)>
pub fn BufferedOutputStream::write_int_int(
  self : BufferedOutputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] BufferedOutputStream::cast(
  obj : T,
) -> BufferedOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#write(byte[])>
pub fn BufferedOutputStream::write(
  self : BufferedOutputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_filter_output_stream().write(b)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#close()>
pub fn BufferedOutputStream::close(
  self : BufferedOutputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_filter_output_stream().close()
}
