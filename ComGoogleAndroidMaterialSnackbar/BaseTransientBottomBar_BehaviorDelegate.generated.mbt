///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BehaviorDelegate>
/// java: com.google.android.material.snackbar.BaseTransientBottomBar$BehaviorDelegate
pub struct BaseTransientBottomBar_BehaviorDelegate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_BehaviorDelegate with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_BehaviorDelegate with fn from_jobject(
  obj,
) {
  BaseTransientBottomBar_BehaviorDelegate(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_BehaviorDelegate with fn static_class_name() {
  Some(
    b"com/google/android/material/snackbar/BaseTransientBottomBar$BehaviorDelegate",
  )
}

///|
pub impl Eq for BaseTransientBottomBar_BehaviorDelegate with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for BaseTransientBottomBar_BehaviorDelegate with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseTransientBottomBar_BehaviorDelegate with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseTransientBottomBar_BehaviorDelegate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseTransientBottomBar_BehaviorDelegate with Eq::{equal, not_equal}

///|
pub extend BaseTransientBottomBar_BehaviorDelegate with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BaseTransientBottomBar_BehaviorDelegate with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BaseTransientBottomBar_BehaviorDelegate with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BaseTransientBottomBar_BehaviorDelegate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseTransientBottomBar_BehaviorDelegate with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseTransientBottomBar_BehaviorDelegate {
  fn as_base_transient_bottom_bar_behavior_delegate(Self) -> BaseTransientBottomBar_BehaviorDelegate
}

///|
pub impl IsBaseTransientBottomBar_BehaviorDelegate for BaseTransientBottomBar_BehaviorDelegate with fn as_base_transient_bottom_bar_behavior_delegate(
  self,
) {
  self
}

///|
pub extend BaseTransientBottomBar_BehaviorDelegate with IsBaseTransientBottomBar_BehaviorDelegate::{
  as_base_transient_bottom_bar_behavior_delegate,
}

///|
pub impl @JavaLang.IsObject for BaseTransientBottomBar_BehaviorDelegate with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_BehaviorDelegate with @JavaLang.IsObject::{
  as_object,
}

///|
let m_base_transient_bottom_bar_behavior_delegate__can_swipe_dismiss_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar$BehaviorDelegate",
  b"canSwipeDismissView", b"(Landroid/view/View;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BehaviorDelegate#canSwipeDismissView(android.view.View)>
pub fn[T : @AndroidView.IsView] BaseTransientBottomBar_BehaviorDelegate::can_swipe_dismiss_view(
  self : BaseTransientBottomBar_BehaviorDelegate,
  child : T,
) -> Bool {
  let value = m_base_transient_bottom_bar_behavior_delegate__can_swipe_dismiss_view.invoke_bool_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_base_transient_bottom_bar_behavior_delegate__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar$BehaviorDelegate",
  b"<init>", b"(Lcom/google/android/material/behavior/SwipeDismissBehavior;)V", false,
)

///|
/// signature: (Lcom/google/android/material/behavior/SwipeDismissBehavior<*>;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BehaviorDelegate#BehaviorDelegate(com.google.android.material.behavior.SwipeDismissBehavior)>
pub fn[T : @ComGoogleAndroidMaterialBehavior.IsSwipeDismissBehavior] BaseTransientBottomBar_BehaviorDelegate::new(
  behavior : T,
) -> BaseTransientBottomBar_BehaviorDelegate {
  let made = m_base_transient_bottom_bar_behavior_delegate__new.invoke_new_obj(
    behavior.as_swipe_dismiss_behavior().as_jobject(),
  )
  match made {
    Some(obj) => BaseTransientBottomBar_BehaviorDelegate::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseTransientBottomBar_BehaviorDelegate::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_base_transient_bottom_bar_behavior_delegate__on_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar$BehaviorDelegate",
  b"onInterceptTouchEvent", b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BehaviorDelegate#onInterceptTouchEvent(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsMotionEvent,
] BaseTransientBottomBar_BehaviorDelegate::on_intercept_touch_event(
  self : BaseTransientBottomBar_BehaviorDelegate,
  parent : T0,
  child : T1,
  event : T2,
) -> Unit {
  let args = m_base_transient_bottom_bar_behavior_delegate__on_intercept_touch_event.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  m_base_transient_bottom_bar_behavior_delegate__on_intercept_touch_event.invoke_void(
    self.0,
    args,
  )
  m_base_transient_bottom_bar_behavior_delegate__on_intercept_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_base_transient_bottom_bar_behavior_delegate__set_base_transient_bottom_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar$BehaviorDelegate",
  b"setBaseTransientBottomBar", b"(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V",
  false,
)

///|
/// signature: (Lcom/google/android/material/snackbar/BaseTransientBottomBar<*>;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BehaviorDelegate#setBaseTransientBottomBar(com.google.android.material.snackbar.BaseTransientBottomBar)>
pub fn[T : IsBaseTransientBottomBar] BaseTransientBottomBar_BehaviorDelegate::set_base_transient_bottom_bar(
  self : BaseTransientBottomBar_BehaviorDelegate,
  base_transient_bottom_bar : T,
) -> Unit {
  m_base_transient_bottom_bar_behavior_delegate__set_base_transient_bottom_bar.invoke_void_obj(
    self.0,
    base_transient_bottom_bar.as_base_transient_bottom_bar().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseTransientBottomBar_BehaviorDelegate::cast(
  obj : T,
) -> BaseTransientBottomBar_BehaviorDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}
