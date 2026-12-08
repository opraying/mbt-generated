///|
/// An object that may hold resources (such as file or socket handles) until it is closed.
/// Docs: <https://developer.android.com/reference/java/lang/AutoCloseable>
/// java: java.lang.AutoCloseable
pub struct AutoCloseable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutoCloseable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutoCloseable with fn from_jobject(obj) {
  AutoCloseable(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutoCloseable with fn static_class_name() {
  Some(b"java/lang/AutoCloseable")
}

///|
pub impl Eq for AutoCloseable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutoCloseable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutoCloseable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutoCloseable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutoCloseable with Eq::{equal, not_equal}

///|
pub extend AutoCloseable with Hash::{hash_combine, hash}

///|
pub extend AutoCloseable with Show::{output, to_string}

///|
pub impl @debug.Debug for AutoCloseable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AutoCloseable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AutoCloseable with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutoCloseable {
  fn as_auto_closeable(Self) -> AutoCloseable
}

///|
pub impl IsAutoCloseable for AutoCloseable with fn as_auto_closeable(self) {
  self
}

///|
pub extend AutoCloseable with IsAutoCloseable::{as_auto_closeable}

///|
pub impl IsObject for AutoCloseable with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend AutoCloseable with IsObject::{as_object}

///|
let m_auto_closeable__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AutoCloseable", b"close", b"()V", false,
)

///|
/// Closes this resource, relinquishing any underlying resources.
/// Docs: <https://developer.android.com/reference/java/lang/AutoCloseable#close()>
pub fn AutoCloseable::close(
  self : AutoCloseable,
) -> Unit raise @JniRuntime.JniError {
  m_auto_closeable__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] AutoCloseable::cast(
  obj : T,
) -> AutoCloseable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.lang.AutoCloseable.close`.
pub fn AutoCloseable::implement(
  close : () -> Unit raise?,
) -> AutoCloseable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/AutoCloseable"], (
    __sig,
    _args,
  ) => {
    if __sig == "close()V" {
      close()
      None
    } else {
      None
    }
  })
  AutoCloseable::from_jobject(__proxy)
}
