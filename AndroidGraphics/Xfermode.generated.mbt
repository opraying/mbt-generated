///|
/// Xfermode is the base class for objects that are called to implement custom "transfer-modes" in the drawing pipeline.
/// Docs: <https://developer.android.com/reference/android/graphics/Xfermode>
/// java: android.graphics.Xfermode
pub struct Xfermode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Xfermode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Xfermode with fn from_jobject(obj) {
  Xfermode(obj)
}

///|
pub impl @JniRuntime.JavaObject for Xfermode with fn static_class_name() {
  Some(b"android/graphics/Xfermode")
}

///|
pub impl Eq for Xfermode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Xfermode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Xfermode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Xfermode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Xfermode with Eq::{equal, not_equal}

///|
pub extend Xfermode with Hash::{hash_combine, hash}

///|
pub extend Xfermode with Show::{output, to_string}

///|
pub impl @debug.Debug for Xfermode with fn to_repr(self) {
  @debug.Repr::opaque_("Xfermode", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Xfermode with @debug.Debug::{to_repr}

///|
pub(open) trait IsXfermode {
  fn as_xfermode(Self) -> Xfermode
}

///|
pub impl IsXfermode for Xfermode with fn as_xfermode(self) {
  self
}

///|
pub extend Xfermode with IsXfermode::{as_xfermode}

///|
pub impl @JavaLang.IsObject for Xfermode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Xfermode with @JavaLang.IsObject::{as_object}

///|
let m_xfermode__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Xfermode", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Xfermode#Xfermode()>
pub fn Xfermode::new() -> Xfermode {
  let made = m_xfermode__new.invoke_new_0()
  match made {
    Some(obj) => Xfermode::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Xfermode::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Xfermode::cast(obj : T) -> Xfermode? {
  @JniRuntime.cast(obj.as_jobject())
}
