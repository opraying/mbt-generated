///|
/// Docs: <https://developer.android.com/reference/java/io/Writer>
/// java: java.io.Writer
pub struct Writer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Writer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Writer with fn from_jobject(obj) {
  Writer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Writer with fn static_class_name() {
  Some(b"java/io/Writer")
}

///|
pub impl Eq for Writer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Writer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Writer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Writer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Writer with Eq::{equal, not_equal}

///|
pub extend Writer with Hash::{hash_combine, hash}

///|
pub extend Writer with Show::{output, to_string}

///|
pub impl @debug.Debug for Writer with fn to_repr(self) {
  @debug.Repr::opaque_("Writer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Writer with @debug.Debug::{to_repr}

///|
pub(open) trait IsWriter {
  fn as_writer(Self) -> Writer
}

///|
pub impl IsWriter for Writer with fn as_writer(self) {
  self
}

///|
pub extend Writer with IsWriter::{as_writer}

///|
pub impl IsCloseable for Writer with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend Writer with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for Writer with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend Writer with IsFlushable::{as_flushable}

///|
pub impl @JavaLang.IsAppendable for Writer with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend Writer with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsAutoCloseable for Writer with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Writer with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for Writer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Writer with @JavaLang.IsObject::{as_object}

///|
let f_writer__lock : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/Writer", b"lock", b"Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#lock>
pub fn Writer::get_lock(self : Writer) -> @JavaLang.Object? {
  match f_writer__lock.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn Writer::set_lock(self : Writer, value : @JavaLang.Object) -> Unit {
  f_writer__lock.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_writer__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"append", b"(Ljava/lang/CharSequence;)Ljava/io/Writer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Writer::append(
  self : Writer,
  csq : T,
) -> Writer? raise @JniRuntime.JniError {
  let value = m_writer__append.invoke_obj_obj(self.0, csq.to_char_sequence())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Writer::from_jobject(obj))
  }
}

///|
let m_writer__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"append", b"(C)Ljava/io/Writer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(char)>
pub fn Writer::append_char(
  self : Writer,
  c : UInt16,
) -> Writer? raise @JniRuntime.JniError {
  let args = m_writer__append_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_writer__append_char.invoke_obj(self.0, args)
  m_writer__append_char.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Writer::from_jobject(obj))
  }
}

///|
let m_writer__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"append", b"(Ljava/lang/CharSequence;II)Ljava/io/Writer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] Writer::append_int_int(
  self : Writer,
  csq : T,
  start : Int32,
  end : Int32,
) -> Writer? raise @JniRuntime.JniError {
  let args = m_writer__append_int_int.borrow_args(3)
  let held0 = csq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_writer__append_int_int.invoke_obj(self.0, args)
  m_writer__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Writer::from_jobject(obj))
  }
}

///|
let m_writer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#close()>
pub fn Writer::close(self : Writer) -> Unit raise @JniRuntime.JniError {
  m_writer__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_writer__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#flush()>
pub fn Writer::flush(self : Writer) -> Unit raise @JniRuntime.JniError {
  m_writer__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#Writer()>
pub fn Writer::new() -> Writer {
  let made = m_writer__new.invoke_new_0()
  match made {
    Some(obj) => Writer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Writer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_writer__new_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#Writer(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Writer::new_object(lock : T) -> Writer {
  let made = m_writer__new_object.invoke_new_obj(lock.as_object().as_jobject())
  match made {
    Some(obj) => Writer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Writer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_writer__null_writer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"nullWriter", b"()Ljava/io/Writer;", true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Writer#nullWriter()>
pub fn Writer::null_writer() -> Writer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_writer__null_writer.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Writer::from_jobject(obj))
  }
}

///|
pub fn Writer::null_writer_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_writer__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"write", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(java.lang.String)>
pub fn Writer::write(
  self : Writer,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_writer__write.borrow_args(1)
  args.set_string(0, str)
  m_writer__write.invoke_void(self.0, args)
  args.drop_locals()
  m_writer__write.release_args()
  @JniRuntime.check_jni()
}

///|
let m_writer__write_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"write", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(char[])>
pub fn Writer::write_array_char(
  self : Writer,
  cbuf : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  m_writer__write_array_char.invoke_void_obj(self.0, cbuf.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_writer__write_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"write", b"([CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(char[],%20int,%20int)>
pub fn Writer::write_array_char_int_int(
  self : Writer,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_writer__write_array_char_int_int.invoke_void_obj_i32_i32(
    self.0,
    cbuf.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_writer__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(int)>
pub fn Writer::write_int(
  self : Writer,
  c : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_writer__write_int.invoke_void_i32(self.0, c)
  @JniRuntime.check_jni()
}

///|
let m_writer__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Writer", b"write", b"(Ljava/lang/String;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(java.lang.String,%20int,%20int)>
pub fn Writer::write_int_int(
  self : Writer,
  str : String,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_writer__write_int_int.borrow_args(3)
  args.set_string(0, str)
  args.set_i32(1, off)
  args.set_i32(2, len)
  m_writer__write_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_writer__write_int_int.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] Writer::cast(obj : T) -> Writer? {
  @JniRuntime.cast(obj.as_jobject())
}
