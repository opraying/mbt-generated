/// Docs: <https://developer.android.com/reference/java/io/PipedOutputStream>
/// java: java.io.PipedOutputStream
pub struct PipedOutputStream(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for PipedOutputStream with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for PipedOutputStream with from_jobject(obj) {
  PipedOutputStream(obj)
}

pub impl @JniRuntime.JavaObject for PipedOutputStream with static_class_name() {
  Some(b"java/io/PipedOutputStream")
}

pub impl Eq for PipedOutputStream with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for PipedOutputStream with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for PipedOutputStream with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend PipedOutputStream with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend PipedOutputStream with Eq::{equal, not_equal}

pub extend PipedOutputStream with Hash::{hash_combine, hash}

pub extend PipedOutputStream with Show::{output, to_string}

pub impl @debug.Debug for PipedOutputStream with to_repr(self) {
  @debug.Repr::opaque_("PipedOutputStream", @debug.Repr::literal(self.0.to_string()))
}

pub extend PipedOutputStream with @debug.Debug::{to_repr}

pub(open) trait IsPipedOutputStream {
  as_piped_output_stream(Self) -> PipedOutputStream
}

pub impl IsPipedOutputStream for PipedOutputStream with as_piped_output_stream(self) {
  self
}

pub extend PipedOutputStream with IsPipedOutputStream::{as_piped_output_stream}

pub impl IsCloseable for PipedOutputStream with as_closeable(self) {
  Closeable::from_jobject(self.0)
}

pub extend PipedOutputStream with IsCloseable::{as_closeable}

pub impl IsFlushable for PipedOutputStream with as_flushable(self) {
  Flushable::from_jobject(self.0)
}

pub extend PipedOutputStream with IsFlushable::{as_flushable}

pub impl IsOutputStream for PipedOutputStream with as_output_stream(self) {
  OutputStream::from_jobject(self.0)
}

pub extend PipedOutputStream with IsOutputStream::{as_output_stream}

pub impl @JavaLang.IsAutoCloseable for PipedOutputStream with as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

pub extend PipedOutputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

pub impl @JavaLang.IsObject for PipedOutputStream with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend PipedOutputStream with @JavaLang.IsObject::{as_object}

let m_piped_output_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/PipedOutputStream", b"close", b"()V", false)
/// Docs: <https://developer.android.com/reference/java/io/PipedOutputStream#close()>
pub fn PipedOutputStream::close(self : PipedOutputStream) -> Unit raise @JniRuntime.JniError {
  m_piped_output_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

let m_piped_output_stream__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/PipedOutputStream", b"connect", b"(Ljava/io/PipedInputStream;)V", false)
/// Docs: <https://developer.android.com/reference/java/io/PipedOutputStream#connect(java.io.PipedInputStream)>
pub fn[T : IsPipedInputStream] PipedOutputStream::connect(self : PipedOutputStream, snk : T) -> Unit raise @JniRuntime.JniError {
  m_piped_output_stream__connect.invoke_void_obj(self.0, snk.as_piped_input_stream().as_jobject())
  @JniRuntime.check_jni()
}

let m_piped_output_stream__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/PipedOutputStream", b"flush", b"()V", false)
/// Docs: <https://developer.android.com/reference/java/io/PipedOutputStream#flush()>
pub fn PipedOutputStream::flush(self : PipedOutputStream) -> Unit raise @JniRuntime.JniError {
  m_piped_output_stream__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

let m_piped_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/PipedOutputStream", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/java/io/PipedOutputStream#PipedOutputStream()>
pub fn PipedOutputStream::new() -> PipedOutputStream {
  let made = m_piped_output_stream__new.invoke_new_0()
  match made {
    Some(obj) => PipedOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PipedOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_piped_output_stream__new_piped_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/PipedOutputStream", b"<init>", b"(Ljava/io/PipedInputStream;)V", false)
/// Docs: <https://developer.android.com/reference/java/io/PipedOutputStream#PipedOutputStream(java.io.PipedInputStream)>
pub fn[T : IsPipedInputStream] PipedOutputStream::new_piped_input_stream(snk : T) -> PipedOutputStream raise @JniRuntime.JniError {
  let made = m_piped_output_stream__new_piped_input_stream.invoke_new_obj(snk.as_piped_input_stream().as_jobject())
  match made {
    Some(obj) => PipedOutputStream::from_jobject(obj)
    None => { @JniRuntime.check_jni()
      raise @JniRuntime.Missing }
  }
}

let m_piped_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/PipedOutputStream", b"write", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/java/io/PipedOutputStream#write(int)>
pub fn PipedOutputStream::write_int(self : PipedOutputStream, b : Int) -> Unit raise @JniRuntime.JniError {
  m_piped_output_stream__write_int.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

let m_piped_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/io/PipedOutputStream", b"write", b"([BII)V", false)
/// Docs: <https://developer.android.com/reference/java/io/PipedOutputStream#write(byte[],%20int,%20int)>
pub fn PipedOutputStream::write_int_int(self : PipedOutputStream, b : @JniRuntime.JByteArray, off : Int, len : Int) -> Unit raise @JniRuntime.JniError {
  let args = m_piped_output_stream__write_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  m_piped_output_stream__write_int_int.invoke_void(self.0, args)
  m_piped_output_stream__write_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

pub fn[T : @JniRuntime.JavaObject] PipedOutputStream::cast(obj : T) -> PipedOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Docs: <https://developer.android.com/reference/java/io/OutputStream#write(byte[])>
pub fn PipedOutputStream::write(self : PipedOutputStream, b : @JniRuntime.JByteArray) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream().write(b)
}

