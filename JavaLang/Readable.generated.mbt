///|
/// A `Readable` is a source of characters.
/// Docs: <https://developer.android.com/reference/java/lang/Readable>
/// java: java.lang.Readable
pub struct Readable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Readable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Readable with fn from_jobject(obj) {
  Readable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Readable with fn static_class_name() {
  Some(b"java/lang/Readable")
}

///|
pub impl Eq for Readable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Readable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Readable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Readable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Readable with Eq::{equal, not_equal}

///|
pub extend Readable with Hash::{hash_combine, hash}

///|
pub extend Readable with Show::{output, to_string}

///|
pub impl @debug.Debug for Readable with fn to_repr(self) {
  @debug.Repr::opaque_("Readable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Readable with @debug.Debug::{to_repr}

///|
pub(open) trait IsReadable {
  fn as_readable(Self) -> Readable
}

///|
pub impl IsReadable for Readable with fn as_readable(self) {
  self
}

///|
pub extend Readable with IsReadable::{as_readable}

///|
pub impl IsObject for Readable with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Readable with IsObject::{as_object}

///|
let m_readable__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Readable", b"read", b"(Ljava/nio/CharBuffer;)I", false,
)

///|
/// Attempts to read characters into the specified character buffer.
/// Docs: <https://developer.android.com/reference/java/lang/Readable#read(java.nio.CharBuffer)>
pub fn Readable::read(
  self : Readable,
  cb : @JniRuntime.JObject,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_readable__read.invoke_i32_obj(self.0, cb.as_jobject())
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Readable::cast(obj : T) -> Readable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.lang.Readable.read`.
pub fn Readable::implement(
  read : (@JniRuntime.JObject?) -> Int32 raise?,
) -> Readable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/Readable"], (
    __sig,
    __args,
  ) => {
    if __sig == "read(Ljava/nio/CharBuffer;)I" && __args.length() >= 1 {
      let __a0 : @JniRuntime.JObject? = match __args[0] {
        None => None
        Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
      }
      Some(@JniRuntime.box_int(read(__a0)))
    } else {
      None
    }
  })
  Readable::from_jobject(__proxy)
}
