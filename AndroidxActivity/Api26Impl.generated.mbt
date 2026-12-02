/// Docs: <https://developer.android.com/reference/androidx/activity/Api26Impl>
/// java: androidx.activity.Api26Impl
pub struct Api26Impl(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Api26Impl with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Api26Impl with from_jobject(obj) {
  Api26Impl(obj)
}

pub impl @JniRuntime.JavaObject for Api26Impl with static_class_name() {
  Some(b"androidx/activity/Api26Impl")
}

pub impl Eq for Api26Impl with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Api26Impl with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Api26Impl with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Api26Impl with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Api26Impl with Eq::{equal, not_equal}

pub extend Api26Impl with Hash::{hash_combine, hash}

pub extend Api26Impl with Show::{output, to_string}

pub impl @debug.Debug for Api26Impl with to_repr(self) {
  @debug.Repr::opaque_("Api26Impl", @debug.Repr::literal(self.0.to_string()))
}

pub extend Api26Impl with @debug.Debug::{to_repr}

pub(open) trait IsApi26Impl {
  as_api26impl(Self) -> Api26Impl
}

pub impl IsApi26Impl for Api26Impl with as_api26impl(self) {
  self
}

pub extend Api26Impl with IsApi26Impl::{as_api26impl}

pub impl @JavaLang.IsObject for Api26Impl with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Api26Impl with @JavaLang.IsObject::{as_object}

let f_api26impl__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/activity/Api26Impl", b"INSTANCE", b"Landroidx/activity/Api26Impl;", true)
/// Docs: <https://developer.android.com/reference/androidx/activity/Api26Impl#INSTANCE>
pub fn Api26Impl::get_instance() -> Api26Impl {
  match f_api26impl__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Api26Impl::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Api26Impl::from_jobject(obj)
  }
}

let m_api26impl__set_pip_params_source_rect_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/Api26Impl", b"setPipParamsSourceRectHint", b"(Landroid/app/Activity;Landroid/graphics/Rect;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/Api26Impl#setPipParamsSourceRectHint(android.app.Activity,%20android.graphics.Rect)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidGraphics.IsRect] Api26Impl::set_pip_params_source_rect_hint(self : Api26Impl, activity : T0, hint : T1) -> Unit {
  let args = m_api26impl__set_pip_params_source_rect_hint.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = hint.as_rect().as_jobject()
  args.set_obj(1, held1)
  m_api26impl__set_pip_params_source_rect_hint.invoke_void(self.0, args)
  m_api26impl__set_pip_params_source_rect_hint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] Api26Impl::cast(obj : T) -> Api26Impl? {
  @JniRuntime.cast(obj.as_jobject())
}

