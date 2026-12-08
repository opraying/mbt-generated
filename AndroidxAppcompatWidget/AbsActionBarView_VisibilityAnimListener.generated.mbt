///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AbsActionBarView.VisibilityAnimListener>
/// java: androidx.appcompat.widget.AbsActionBarView$VisibilityAnimListener
pub struct AbsActionBarView_VisibilityAnimListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbsActionBarView_VisibilityAnimListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbsActionBarView_VisibilityAnimListener with fn from_jobject(
  obj,
) {
  AbsActionBarView_VisibilityAnimListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbsActionBarView_VisibilityAnimListener with fn static_class_name() {
  Some(b"androidx/appcompat/widget/AbsActionBarView$VisibilityAnimListener")
}

///|
pub impl Eq for AbsActionBarView_VisibilityAnimListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AbsActionBarView_VisibilityAnimListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbsActionBarView_VisibilityAnimListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbsActionBarView_VisibilityAnimListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbsActionBarView_VisibilityAnimListener with Eq::{equal, not_equal}

///|
pub extend AbsActionBarView_VisibilityAnimListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AbsActionBarView_VisibilityAnimListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AbsActionBarView_VisibilityAnimListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AbsActionBarView_VisibilityAnimListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbsActionBarView_VisibilityAnimListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbsActionBarView_VisibilityAnimListener {
  fn as_abs_action_bar_view_visibility_anim_listener(Self) -> AbsActionBarView_VisibilityAnimListener
}

///|
pub impl IsAbsActionBarView_VisibilityAnimListener for AbsActionBarView_VisibilityAnimListener with fn as_abs_action_bar_view_visibility_anim_listener(
  self,
) {
  self
}

///|
pub extend AbsActionBarView_VisibilityAnimListener with IsAbsActionBarView_VisibilityAnimListener::{
  as_abs_action_bar_view_visibility_anim_listener,
}

///|
pub impl @AndroidxCoreView.IsViewPropertyAnimatorListener for AbsActionBarView_VisibilityAnimListener with fn as_view_property_animator_listener(
  self,
) {
  @AndroidxCoreView.ViewPropertyAnimatorListener::from_jobject(self.0)
}

///|
pub extend AbsActionBarView_VisibilityAnimListener with @AndroidxCoreView.IsViewPropertyAnimatorListener::{
  as_view_property_animator_listener,
}

///|
pub impl @JavaLang.IsObject for AbsActionBarView_VisibilityAnimListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbsActionBarView_VisibilityAnimListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_abs_action_bar_view_visibility_anim_listener__on_animation_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AbsActionBarView$VisibilityAnimListener", b"onAnimationCancel",
  b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AbsActionBarView.VisibilityAnimListener#onAnimationCancel(android.view.View)>
pub fn[T : @AndroidView.IsView] AbsActionBarView_VisibilityAnimListener::on_animation_cancel(
  self : AbsActionBarView_VisibilityAnimListener,
  view : T,
) -> Unit {
  m_abs_action_bar_view_visibility_anim_listener__on_animation_cancel.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_abs_action_bar_view_visibility_anim_listener__on_animation_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AbsActionBarView$VisibilityAnimListener", b"onAnimationEnd",
  b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AbsActionBarView.VisibilityAnimListener#onAnimationEnd(android.view.View)>
pub fn[T : @AndroidView.IsView] AbsActionBarView_VisibilityAnimListener::on_animation_end(
  self : AbsActionBarView_VisibilityAnimListener,
  view : T,
) -> Unit {
  m_abs_action_bar_view_visibility_anim_listener__on_animation_end.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_abs_action_bar_view_visibility_anim_listener__on_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AbsActionBarView$VisibilityAnimListener", b"onAnimationStart",
  b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AbsActionBarView.VisibilityAnimListener#onAnimationStart(android.view.View)>
pub fn[T : @AndroidView.IsView] AbsActionBarView_VisibilityAnimListener::on_animation_start(
  self : AbsActionBarView_VisibilityAnimListener,
  view : T,
) -> Unit {
  m_abs_action_bar_view_visibility_anim_listener__on_animation_start.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_abs_action_bar_view_visibility_anim_listener__with_final_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AbsActionBarView$VisibilityAnimListener", b"withFinalVisibility",
  b"(Landroidx/core/view/ViewPropertyAnimatorCompat;I)Landroidx/appcompat/widget/AbsActionBarView$VisibilityAnimListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AbsActionBarView.VisibilityAnimListener#withFinalVisibility(androidx.core.view.ViewPropertyAnimatorCompat,%20int)>
pub fn[T : @AndroidxCoreView.IsViewPropertyAnimatorCompat] AbsActionBarView_VisibilityAnimListener::with_final_visibility(
  self : AbsActionBarView_VisibilityAnimListener,
  animation : T,
  visibility : Int32,
) -> AbsActionBarView_VisibilityAnimListener? {
  let args = m_abs_action_bar_view_visibility_anim_listener__with_final_visibility.borrow_args(
    2,
  )
  let held0 = animation.as_view_property_animator_compat().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, visibility)
  let value = m_abs_action_bar_view_visibility_anim_listener__with_final_visibility.invoke_obj(
    self.0,
    args,
  )
  m_abs_action_bar_view_visibility_anim_listener__with_final_visibility.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) =>
      Some(AbsActionBarView_VisibilityAnimListener::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AbsActionBarView_VisibilityAnimListener::cast(
  obj : T,
) -> AbsActionBarView_VisibilityAnimListener? {
  @JniRuntime.cast(obj.as_jobject())
}
