///|
/// This class contains the list of alpha compositing and blending modes that can be passed to `PorterDuffXfermode`, a specialized implementation of `Paint`'s `Paint#setXfermode(Xfermode) transfer mode`.
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff>
/// java: android.graphics.PorterDuff
pub struct PorterDuff(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PorterDuff with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PorterDuff with fn from_jobject(obj) {
  PorterDuff(obj)
}

///|
pub impl @JniRuntime.JavaObject for PorterDuff with fn static_class_name() {
  Some(b"android/graphics/PorterDuff")
}

///|
pub impl Eq for PorterDuff with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PorterDuff with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PorterDuff with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PorterDuff with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PorterDuff with Eq::{equal, not_equal}

///|
pub extend PorterDuff with Hash::{hash_combine, hash}

///|
pub extend PorterDuff with Show::{output, to_string}

///|
pub impl @debug.Debug for PorterDuff with fn to_repr(self) {
  @debug.Repr::opaque_("PorterDuff", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PorterDuff with @debug.Debug::{to_repr}

///|
pub(open) trait IsPorterDuff {
  fn as_porter_duff(Self) -> PorterDuff
}

///|
pub impl IsPorterDuff for PorterDuff with fn as_porter_duff(self) {
  self
}

///|
pub extend PorterDuff with IsPorterDuff::{as_porter_duff}

///|
pub impl @JavaLang.IsObject for PorterDuff with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PorterDuff with @JavaLang.IsObject::{as_object}

///|
let m_porter_duff__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PorterDuff", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuff#PorterDuff()>
pub fn PorterDuff::new() -> PorterDuff {
  let made = m_porter_duff__new.invoke_new_0()
  match made {
    Some(obj) => PorterDuff::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PorterDuff::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PorterDuff::cast(obj : T) -> PorterDuff? {
  @JniRuntime.cast(obj.as_jobject())
}
