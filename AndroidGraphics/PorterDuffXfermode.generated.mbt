///|
/// Specialized implementation of `Paint`'s `Paint#setXfermode(Xfermode) transfer mode`.
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuffXfermode>
/// java: android.graphics.PorterDuffXfermode
pub struct PorterDuffXfermode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PorterDuffXfermode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PorterDuffXfermode with fn from_jobject(obj) {
  PorterDuffXfermode(obj)
}

///|
pub impl @JniRuntime.JavaObject for PorterDuffXfermode with fn static_class_name() {
  Some(b"android/graphics/PorterDuffXfermode")
}

///|
pub impl Eq for PorterDuffXfermode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PorterDuffXfermode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PorterDuffXfermode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PorterDuffXfermode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PorterDuffXfermode with Eq::{equal, not_equal}

///|
pub extend PorterDuffXfermode with Hash::{hash_combine, hash}

///|
pub extend PorterDuffXfermode with Show::{output, to_string}

///|
pub impl @debug.Debug for PorterDuffXfermode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PorterDuffXfermode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PorterDuffXfermode with @debug.Debug::{to_repr}

///|
pub(open) trait IsPorterDuffXfermode {
  fn as_porter_duff_xfermode(Self) -> PorterDuffXfermode
}

///|
pub impl IsPorterDuffXfermode for PorterDuffXfermode with fn as_porter_duff_xfermode(
  self,
) {
  self
}

///|
pub extend PorterDuffXfermode with IsPorterDuffXfermode::{
  as_porter_duff_xfermode,
}

///|
pub impl IsXfermode for PorterDuffXfermode with fn as_xfermode(self) {
  Xfermode::from_jobject(self.0)
}

///|
pub extend PorterDuffXfermode with IsXfermode::{as_xfermode}

///|
pub impl @JavaLang.IsObject for PorterDuffXfermode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PorterDuffXfermode with @JavaLang.IsObject::{as_object}

///|
let m_porter_duff_xfermode__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PorterDuffXfermode", b"<init>", b"(Landroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Create an xfermode that uses the specified porter-duff mode.
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuffXfermode#PorterDuffXfermode(android.graphics.PorterDuff.Mode)>
pub fn[T : IsPorterDuff_Mode] PorterDuffXfermode::new(
  mode : T,
) -> PorterDuffXfermode {
  let made = m_porter_duff_xfermode__new.invoke_new_obj(
    mode.as_porter_duff_mode().as_jobject(),
  )
  match made {
    Some(obj) => PorterDuffXfermode::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PorterDuffXfermode::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PorterDuffXfermode::cast(
  obj : T,
) -> PorterDuffXfermode? {
  @JniRuntime.cast(obj.as_jobject())
}
