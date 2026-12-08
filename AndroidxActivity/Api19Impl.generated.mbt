///|
/// Docs: <https://developer.android.com/reference/androidx/activity/Api19Impl>
/// java: androidx.activity.Api19Impl
pub struct Api19Impl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Api19Impl with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Api19Impl with fn from_jobject(obj) {
  Api19Impl(obj)
}

///|
pub impl @JniRuntime.JavaObject for Api19Impl with fn static_class_name() {
  Some(b"androidx/activity/Api19Impl")
}

///|
pub impl Eq for Api19Impl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Api19Impl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Api19Impl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Api19Impl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Api19Impl with Eq::{equal, not_equal}

///|
pub extend Api19Impl with Hash::{hash_combine, hash}

///|
pub extend Api19Impl with Show::{output, to_string}

///|
pub impl @debug.Debug for Api19Impl with fn to_repr(self) {
  @debug.Repr::opaque_("Api19Impl", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Api19Impl with @debug.Debug::{to_repr}

///|
pub(open) trait IsApi19Impl {
  fn as_api19impl(Self) -> Api19Impl
}

///|
pub impl IsApi19Impl for Api19Impl with fn as_api19impl(self) {
  self
}

///|
pub extend Api19Impl with IsApi19Impl::{as_api19impl}

///|
pub impl @JavaLang.IsObject for Api19Impl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Api19Impl with @JavaLang.IsObject::{as_object}

///|
let f_api19impl__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/Api19Impl", b"INSTANCE", b"Landroidx/activity/Api19Impl;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/Api19Impl#INSTANCE>
pub fn Api19Impl::get_instance() -> Api19Impl {
  match f_api19impl__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Api19Impl::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Api19Impl::from_jobject(obj)
  }
}

///|
let m_api19impl__is_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/Api19Impl", b"isAttachedToWindow", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/Api19Impl#isAttachedToWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] Api19Impl::is_attached_to_window(
  self : Api19Impl,
  view : T,
) -> Bool {
  let value = m_api19impl__is_attached_to_window.invoke_bool_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Api19Impl::cast(obj : T) -> Api19Impl? {
  @JniRuntime.cast(obj.as_jobject())
}
