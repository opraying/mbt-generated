///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ScrollingTabContainerView.VisibilityAnimListener>
/// java: androidx.appcompat.widget.ScrollingTabContainerView$VisibilityAnimListener
pub struct ScrollingTabContainerView_VisibilityAnimListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScrollingTabContainerView_VisibilityAnimListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScrollingTabContainerView_VisibilityAnimListener with fn from_jobject(
  obj,
) {
  ScrollingTabContainerView_VisibilityAnimListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScrollingTabContainerView_VisibilityAnimListener with fn static_class_name() {
  Some(
    b"androidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener",
  )
}

///|
pub impl Eq for ScrollingTabContainerView_VisibilityAnimListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ScrollingTabContainerView_VisibilityAnimListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScrollingTabContainerView_VisibilityAnimListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScrollingTabContainerView_VisibilityAnimListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScrollingTabContainerView_VisibilityAnimListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ScrollingTabContainerView_VisibilityAnimListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ScrollingTabContainerView_VisibilityAnimListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ScrollingTabContainerView_VisibilityAnimListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ScrollingTabContainerView_VisibilityAnimListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScrollingTabContainerView_VisibilityAnimListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsScrollingTabContainerView_VisibilityAnimListener {
  fn as_scrolling_tab_container_view_visibility_anim_listener(Self) -> ScrollingTabContainerView_VisibilityAnimListener
}

///|
pub impl IsScrollingTabContainerView_VisibilityAnimListener for ScrollingTabContainerView_VisibilityAnimListener with fn as_scrolling_tab_container_view_visibility_anim_listener(
  self,
) {
  self
}

///|
pub extend ScrollingTabContainerView_VisibilityAnimListener with IsScrollingTabContainerView_VisibilityAnimListener::{
  as_scrolling_tab_container_view_visibility_anim_listener,
}

///|
pub impl @AndroidAnimation.IsAnimator_AnimatorListener for ScrollingTabContainerView_VisibilityAnimListener with fn as_animator_animator_listener(
  self,
) {
  @AndroidAnimation.Animator_AnimatorListener::from_jobject(self.0)
}

///|
pub extend ScrollingTabContainerView_VisibilityAnimListener with @AndroidAnimation.IsAnimator_AnimatorListener::{
  as_animator_animator_listener,
}

///|
pub impl @AndroidAnimation.IsAnimator_AnimatorPauseListener for ScrollingTabContainerView_VisibilityAnimListener with fn as_animator_animator_pause_listener(
  self,
) {
  @AndroidAnimation.Animator_AnimatorPauseListener::from_jobject(self.0)
}

///|
pub extend ScrollingTabContainerView_VisibilityAnimListener with @AndroidAnimation.IsAnimator_AnimatorPauseListener::{
  as_animator_animator_pause_listener,
}

///|
pub impl @AndroidAnimation.IsAnimatorListenerAdapter for ScrollingTabContainerView_VisibilityAnimListener with fn as_animator_listener_adapter(
  self,
) {
  @AndroidAnimation.AnimatorListenerAdapter::from_jobject(self.0)
}

///|
pub extend ScrollingTabContainerView_VisibilityAnimListener with @AndroidAnimation.IsAnimatorListenerAdapter::{
  as_animator_listener_adapter,
}

///|
pub impl @JavaLang.IsObject for ScrollingTabContainerView_VisibilityAnimListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScrollingTabContainerView_VisibilityAnimListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_scrolling_tab_container_view_visibility_anim_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener",
  b"<init>", b"(Landroidx/appcompat/widget/ScrollingTabContainerView;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ScrollingTabContainerView.VisibilityAnimListener#VisibilityAnimListener(androidx.appcompat.widget.ScrollingTabContainerView)>
pub fn[T : IsScrollingTabContainerView] ScrollingTabContainerView_VisibilityAnimListener::new(
  arg0 : T,
) -> ScrollingTabContainerView_VisibilityAnimListener {
  let made = m_scrolling_tab_container_view_visibility_anim_listener__new.invoke_new_obj(
    arg0.as_scrolling_tab_container_view().as_jobject(),
  )
  match made {
    Some(obj) =>
      ScrollingTabContainerView_VisibilityAnimListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScrollingTabContainerView_VisibilityAnimListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_scrolling_tab_container_view_visibility_anim_listener__on_animation_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener",
  b"onAnimationCancel", b"(Landroid/animation/Animator;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ScrollingTabContainerView.VisibilityAnimListener#onAnimationCancel(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] ScrollingTabContainerView_VisibilityAnimListener::on_animation_cancel(
  self : ScrollingTabContainerView_VisibilityAnimListener,
  animator : T,
) -> Unit {
  m_scrolling_tab_container_view_visibility_anim_listener__on_animation_cancel.invoke_void_obj(
    self.0,
    animator.as_animator().as_jobject(),
  )
}

///|
let m_scrolling_tab_container_view_visibility_anim_listener__on_animation_end_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener",
  b"onAnimationEnd", b"(Landroid/animation/Animator;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ScrollingTabContainerView.VisibilityAnimListener#onAnimationEnd(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] ScrollingTabContainerView_VisibilityAnimListener::on_animation_end_ret_void(
  self : ScrollingTabContainerView_VisibilityAnimListener,
  animator : T,
) -> Unit {
  m_scrolling_tab_container_view_visibility_anim_listener__on_animation_end_ret_void.invoke_void_obj(
    self.0,
    animator.as_animator().as_jobject(),
  )
}

///|
let m_scrolling_tab_container_view_visibility_anim_listener__on_animation_start_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener",
  b"onAnimationStart", b"(Landroid/animation/Animator;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ScrollingTabContainerView.VisibilityAnimListener#onAnimationStart(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] ScrollingTabContainerView_VisibilityAnimListener::on_animation_start_ret_void(
  self : ScrollingTabContainerView_VisibilityAnimListener,
  animator : T,
) -> Unit {
  m_scrolling_tab_container_view_visibility_anim_listener__on_animation_start_ret_void.invoke_void_obj(
    self.0,
    animator.as_animator().as_jobject(),
  )
}

///|
let m_scrolling_tab_container_view_visibility_anim_listener__with_final_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener",
  b"withFinalVisibility", b"(Landroid/view/ViewPropertyAnimator;I)Landroidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ScrollingTabContainerView.VisibilityAnimListener#withFinalVisibility(android.view.ViewPropertyAnimator,%20int)>
pub fn[T : @AndroidView.IsViewPropertyAnimator] ScrollingTabContainerView_VisibilityAnimListener::with_final_visibility(
  self : ScrollingTabContainerView_VisibilityAnimListener,
  animation : T,
  visibility : Int32,
) -> ScrollingTabContainerView_VisibilityAnimListener? {
  let args = m_scrolling_tab_container_view_visibility_anim_listener__with_final_visibility.borrow_args(
    2,
  )
  let held0 = animation.as_view_property_animator().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, visibility)
  let value = m_scrolling_tab_container_view_visibility_anim_listener__with_final_visibility.invoke_obj(
    self.0,
    args,
  )
  m_scrolling_tab_container_view_visibility_anim_listener__with_final_visibility.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) =>
      Some(ScrollingTabContainerView_VisibilityAnimListener::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ScrollingTabContainerView_VisibilityAnimListener::cast(
  obj : T,
) -> ScrollingTabContainerView_VisibilityAnimListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter#onAnimationRepeat(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] ScrollingTabContainerView_VisibilityAnimListener::on_animation_repeat(
  self : ScrollingTabContainerView_VisibilityAnimListener,
  animation : T,
) -> Unit {
  self.as_animator_listener_adapter().on_animation_repeat(animation)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter#onAnimationPause(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] ScrollingTabContainerView_VisibilityAnimListener::on_animation_pause(
  self : ScrollingTabContainerView_VisibilityAnimListener,
  animation : T,
) -> Unit {
  self.as_animator_listener_adapter().on_animation_pause(animation)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter#onAnimationResume(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] ScrollingTabContainerView_VisibilityAnimListener::on_animation_resume(
  self : ScrollingTabContainerView_VisibilityAnimListener,
  animation : T,
) -> Unit {
  self.as_animator_listener_adapter().on_animation_resume(animation)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationStart(android.animation.Animator,%20boolean)>
pub fn[T : @AndroidAnimation.IsAnimator] ScrollingTabContainerView_VisibilityAnimListener::on_animation_start_bool(
  self : ScrollingTabContainerView_VisibilityAnimListener,
  animation : T,
  is_reverse : Bool,
) -> Unit {
  self
  .as_animator_animator_listener()
  .on_animation_start_bool(animation, is_reverse)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationEnd(android.animation.Animator,%20boolean)>
pub fn[T : @AndroidAnimation.IsAnimator] ScrollingTabContainerView_VisibilityAnimListener::on_animation_end_bool(
  self : ScrollingTabContainerView_VisibilityAnimListener,
  animation : T,
  is_reverse : Bool,
) -> Unit {
  self
  .as_animator_animator_listener()
  .on_animation_end_bool(animation, is_reverse)
}
