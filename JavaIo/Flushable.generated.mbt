///|
/// Docs: <https://developer.android.com/reference/java/io/Flushable>
/// java: java.io.Flushable
pub struct Flushable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Flushable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Flushable with fn from_jobject(obj) {
  Flushable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Flushable with fn static_class_name() {
  Some(b"java/io/Flushable")
}

///|
pub impl Eq for Flushable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Flushable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Flushable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Flushable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Flushable with Eq::{equal, not_equal}

///|
pub extend Flushable with Hash::{hash_combine, hash}

///|
pub extend Flushable with Show::{output, to_string}

///|
pub impl @debug.Debug for Flushable with fn to_repr(self) {
  @debug.Repr::opaque_("Flushable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Flushable with @debug.Debug::{to_repr}

///|
pub(open) trait IsFlushable {
  fn as_flushable(Self) -> Flushable
}

///|
pub impl IsFlushable for Flushable with fn as_flushable(self) {
  self
}

///|
pub extend Flushable with IsFlushable::{as_flushable}

///|
pub impl @JavaLang.IsObject for Flushable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Flushable with @JavaLang.IsObject::{as_object}

///|
let m_flushable__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Flushable", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Flushable#flush()>
pub fn Flushable::flush(self : Flushable) -> Unit raise @JniRuntime.JniError {
  m_flushable__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] Flushable::cast(obj : T) -> Flushable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.io.Flushable.flush`.
pub fn Flushable::implement(
  flush : () -> Unit raise?,
) -> Flushable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/io/Flushable"], (__sig, _args) => {
    if __sig == "flush()V" {
      flush()
      None
    } else {
      None
    }
  })
  Flushable::from_jobject(__proxy)
}
