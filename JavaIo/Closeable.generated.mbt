///|
/// Docs: <https://developer.android.com/reference/java/io/Closeable>
/// java: java.io.Closeable
pub struct Closeable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Closeable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Closeable with fn from_jobject(obj) {
  Closeable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Closeable with fn static_class_name() {
  Some(b"java/io/Closeable")
}

///|
pub impl Eq for Closeable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Closeable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Closeable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Closeable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Closeable with Eq::{equal, not_equal}

///|
pub extend Closeable with Hash::{hash_combine, hash}

///|
pub extend Closeable with Show::{output, to_string}

///|
pub impl @debug.Debug for Closeable with fn to_repr(self) {
  @debug.Repr::opaque_("Closeable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Closeable with @debug.Debug::{to_repr}

///|
pub(open) trait IsCloseable {
  fn as_closeable(Self) -> Closeable
}

///|
pub impl IsCloseable for Closeable with fn as_closeable(self) {
  self
}

///|
pub extend Closeable with IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for Closeable with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Closeable with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for Closeable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Closeable with @JavaLang.IsObject::{as_object}

///|
let m_closeable__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Closeable", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Closeable#close()>
pub fn Closeable::close(self : Closeable) -> Unit raise @JniRuntime.JniError {
  m_closeable__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] Closeable::cast(obj : T) -> Closeable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.io.Closeable.close`.
pub fn Closeable::implement(
  close : () -> Unit raise?,
) -> Closeable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/io/Closeable"], (__sig, _args) => {
    if __sig == "close()V" {
      close()
      None
    } else {
      None
    }
  })
  Closeable::from_jobject(__proxy)
}
