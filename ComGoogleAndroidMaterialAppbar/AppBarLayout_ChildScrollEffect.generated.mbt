///|
/// An effect class that should be implemented and used by AppBarLayout children to be given effects when the AppBarLayout's offset changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ChildScrollEffect>
/// java: com.google.android.material.appbar.AppBarLayout$ChildScrollEffect
pub struct AppBarLayout_ChildScrollEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_ChildScrollEffect with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_ChildScrollEffect with fn from_jobject(
  obj,
) {
  AppBarLayout_ChildScrollEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_ChildScrollEffect with fn static_class_name() {
  Some(b"com/google/android/material/appbar/AppBarLayout$ChildScrollEffect")
}

///|
pub impl Eq for AppBarLayout_ChildScrollEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppBarLayout_ChildScrollEffect with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppBarLayout_ChildScrollEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_ChildScrollEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_ChildScrollEffect with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_ChildScrollEffect with Hash::{hash_combine, hash}

///|
pub extend AppBarLayout_ChildScrollEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for AppBarLayout_ChildScrollEffect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppBarLayout_ChildScrollEffect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_ChildScrollEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_ChildScrollEffect {
  fn as_app_bar_layout_child_scroll_effect(Self) -> AppBarLayout_ChildScrollEffect
}

///|
pub impl IsAppBarLayout_ChildScrollEffect for AppBarLayout_ChildScrollEffect with fn as_app_bar_layout_child_scroll_effect(
  self,
) {
  self
}

///|
pub extend AppBarLayout_ChildScrollEffect with IsAppBarLayout_ChildScrollEffect::{
  as_app_bar_layout_child_scroll_effect,
}

///|
pub impl @JavaLang.IsObject for AppBarLayout_ChildScrollEffect with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_ChildScrollEffect with @JavaLang.IsObject::{as_object}

///|
let m_app_bar_layout_child_scroll_effect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ChildScrollEffect", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ChildScrollEffect#ChildScrollEffect()>
pub fn AppBarLayout_ChildScrollEffect::new() -> AppBarLayout_ChildScrollEffect {
  let made = m_app_bar_layout_child_scroll_effect__new.invoke_new_0()
  match made {
    Some(obj) => AppBarLayout_ChildScrollEffect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_ChildScrollEffect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_child_scroll_effect__on_offset_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$ChildScrollEffect", b"onOffsetChanged",
  b"(Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.ChildScrollEffect#onOffsetChanged(com.google.android.material.appbar.AppBarLayout,%20android.view.View,%20float)>
pub fn[T0 : IsAppBarLayout, T1 : @AndroidView.IsView] AppBarLayout_ChildScrollEffect::on_offset_changed(
  self : AppBarLayout_ChildScrollEffect,
  appBarLayout : T0,
  child : T1,
  offset : Float,
) -> Unit {
  let args = m_app_bar_layout_child_scroll_effect__on_offset_changed.borrow_args(
    3,
  )
  let held0 = appBarLayout.as_app_bar_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, offset)
  m_app_bar_layout_child_scroll_effect__on_offset_changed.invoke_void(
    self.0,
    args,
  )
  m_app_bar_layout_child_scroll_effect__on_offset_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_ChildScrollEffect::cast(
  obj : T,
) -> AppBarLayout_ChildScrollEffect? {
  @JniRuntime.cast(obj.as_jobject())
}
