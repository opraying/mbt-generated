///|
/// Behavior for `BaseTransientBottomBar`.
/// signature: Lcom/google/android/material/behavior/SwipeDismissBehavior<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.Behavior>
/// java: com.google.android.material.snackbar.BaseTransientBottomBar$Behavior
pub struct BaseTransientBottomBar_Behavior(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_Behavior with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_Behavior with fn from_jobject(
  obj,
) {
  BaseTransientBottomBar_Behavior(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_Behavior with fn static_class_name() {
  Some(b"com/google/android/material/snackbar/BaseTransientBottomBar$Behavior")
}

///|
pub impl Eq for BaseTransientBottomBar_Behavior with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaseTransientBottomBar_Behavior with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseTransientBottomBar_Behavior with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseTransientBottomBar_Behavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseTransientBottomBar_Behavior with Eq::{equal, not_equal}

///|
pub extend BaseTransientBottomBar_Behavior with Hash::{hash_combine, hash}

///|
pub extend BaseTransientBottomBar_Behavior with Show::{output, to_string}

///|
pub impl @debug.Debug for BaseTransientBottomBar_Behavior with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BaseTransientBottomBar_Behavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseTransientBottomBar_Behavior with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseTransientBottomBar_Behavior {
  fn as_base_transient_bottom_bar_behavior(Self) -> BaseTransientBottomBar_Behavior
}

///|
pub impl IsBaseTransientBottomBar_Behavior for BaseTransientBottomBar_Behavior with fn as_base_transient_bottom_bar_behavior(
  self,
) {
  self
}

///|
pub extend BaseTransientBottomBar_Behavior with IsBaseTransientBottomBar_Behavior::{
  as_base_transient_bottom_bar_behavior,
}

///|
pub impl @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior for BaseTransientBottomBar_Behavior with fn as_coordinator_layout_behavior(
  self,
) {
  @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_Behavior::from_jobject(
    self.0,
  )
}

///|
pub extend BaseTransientBottomBar_Behavior with @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior::{
  as_coordinator_layout_behavior,
}

///|
pub impl @ComGoogleAndroidMaterialBehavior.IsSwipeDismissBehavior for BaseTransientBottomBar_Behavior with fn as_swipe_dismiss_behavior(
  self,
) {
  @ComGoogleAndroidMaterialBehavior.SwipeDismissBehavior::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_Behavior with @ComGoogleAndroidMaterialBehavior.IsSwipeDismissBehavior::{
  as_swipe_dismiss_behavior,
}

///|
pub impl @JavaLang.IsObject for BaseTransientBottomBar_Behavior with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_Behavior with @JavaLang.IsObject::{as_object}

///|
let m_base_transient_bottom_bar_behavior__can_swipe_dismiss_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar$Behavior", b"canSwipeDismissView",
  b"(Landroid/view/View;)Z", false,
)

///|
/// Called when the user's input indicates that they want to swipe the given view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.Behavior#canSwipeDismissView(android.view.View)>
pub fn[T : @AndroidView.IsView] BaseTransientBottomBar_Behavior::can_swipe_dismiss_view(
  self : BaseTransientBottomBar_Behavior,
  child : T,
) -> Bool {
  let value = m_base_transient_bottom_bar_behavior__can_swipe_dismiss_view.invoke_bool_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_base_transient_bottom_bar_behavior__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar$Behavior", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.Behavior#Behavior()>
pub fn BaseTransientBottomBar_Behavior::new() -> BaseTransientBottomBar_Behavior {
  let made = m_base_transient_bottom_bar_behavior__new.invoke_new_0()
  match made {
    Some(obj) => BaseTransientBottomBar_Behavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseTransientBottomBar_Behavior::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_base_transient_bottom_bar_behavior__on_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar$Behavior", b"onInterceptTouchEvent",
  b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.Behavior#onInterceptTouchEvent(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsMotionEvent,
] BaseTransientBottomBar_Behavior::on_intercept_touch_event(
  self : BaseTransientBottomBar_Behavior,
  parent : T0,
  child : T1,
  event : T2,
) -> Bool {
  let args = m_base_transient_bottom_bar_behavior__on_intercept_touch_event.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_base_transient_bottom_bar_behavior__on_intercept_touch_event.invoke_bool(
    self.0,
    args,
  )
  m_base_transient_bottom_bar_behavior__on_intercept_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseTransientBottomBar_Behavior::cast(
  obj : T,
) -> BaseTransientBottomBar_Behavior? {
  @JniRuntime.cast(obj.as_jobject())
}
