///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream>
/// java: java.io.FilterOutputStream
pub struct FilterOutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FilterOutputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FilterOutputStream with fn from_jobject(obj) {
  FilterOutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for FilterOutputStream with fn static_class_name() {
  Some(b"java/io/FilterOutputStream")
}

///|
pub impl Eq for FilterOutputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FilterOutputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FilterOutputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FilterOutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FilterOutputStream with Eq::{equal, not_equal}

///|
pub extend FilterOutputStream with Hash::{hash_combine, hash}

///|
pub extend FilterOutputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for FilterOutputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FilterOutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FilterOutputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsFilterOutputStream {
  fn as_filter_output_stream(Self) -> FilterOutputStream
}

///|
pub impl IsFilterOutputStream for FilterOutputStream with fn as_filter_output_stream(
  self,
) {
  self
}

///|
pub extend FilterOutputStream with IsFilterOutputStream::{
  as_filter_output_stream,
}

///|
pub impl IsCloseable for FilterOutputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend FilterOutputStream with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for FilterOutputStream with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend FilterOutputStream with IsFlushable::{as_flushable}

///|
pub impl IsOutputStream for FilterOutputStream with fn as_output_stream(self) {
  OutputStream::from_jobject(self.0)
}

///|
pub extend FilterOutputStream with IsOutputStream::{as_output_stream}

///|
pub impl @JavaLang.IsAutoCloseable for FilterOutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend FilterOutputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for FilterOutputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FilterOutputStream with @JavaLang.IsObject::{as_object}

///|
let f_filter_output_stream__out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/FilterOutputStream", b"out", b"Ljava/io/OutputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#out>
pub fn FilterOutputStream::get_out(self : FilterOutputStream) -> OutputStream? {
  match f_filter_output_stream__out.get_obj(self.0) {
    None => None
    Some(obj) => Some(OutputStream::from_jobject(obj))
  }
}

///|
pub fn FilterOutputStream::set_out(
  self : FilterOutputStream,
  value : OutputStream,
) -> Unit {
  f_filter_output_stream__out.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_filter_output_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterOutputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#close()>
pub fn FilterOutputStream::close(
  self : FilterOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_filter_output_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_filter_output_stream__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterOutputStream", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#flush()>
pub fn FilterOutputStream::flush(
  self : FilterOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_filter_output_stream__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_filter_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterOutputStream", b"<init>", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#FilterOutputStream(java.io.OutputStream)>
pub fn[T : IsOutputStream] FilterOutputStream::new(
  out : T,
) -> FilterOutputStream {
  let made = m_filter_output_stream__new.invoke_new_obj(
    out.as_output_stream().as_jobject(),
  )
  match made {
    Some(obj) => FilterOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FilterOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_filter_output_stream__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterOutputStream", b"write", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#write(byte[])>
pub fn FilterOutputStream::write(
  self : FilterOutputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_filter_output_stream__write.invoke_void_obj(self.0, b.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_filter_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterOutputStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#write(int)>
pub fn FilterOutputStream::write_int(
  self : FilterOutputStream,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_filter_output_stream__write_int.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

///|
let m_filter_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterOutputStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#write(byte[],%20int,%20int)>
pub fn FilterOutputStream::write_int_int(
  self : FilterOutputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_filter_output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] FilterOutputStream::cast(
  obj : T,
) -> FilterOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}
