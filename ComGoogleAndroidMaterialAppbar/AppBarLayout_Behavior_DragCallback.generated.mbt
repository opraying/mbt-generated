///|
/// Callback to allow control over any `AppBarLayout` dragging.
/// signature: Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback<Lcom/google/android/material/appbar/AppBarLayout;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.Behavior.DragCallback>
/// java: com.google.android.material.appbar.AppBarLayout$Behavior$DragCallback
pub struct AppBarLayout_Behavior_DragCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_Behavior_DragCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_Behavior_DragCallback with fn from_jobject(
  obj,
) {
  AppBarLayout_Behavior_DragCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_Behavior_DragCallback with fn static_class_name() {
  Some(b"com/google/android/material/appbar/AppBarLayout$Behavior$DragCallback")
}

///|
pub impl Eq for AppBarLayout_Behavior_DragCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppBarLayout_Behavior_DragCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppBarLayout_Behavior_DragCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_Behavior_DragCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_Behavior_DragCallback with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_Behavior_DragCallback with Hash::{hash_combine, hash}

///|
pub extend AppBarLayout_Behavior_DragCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for AppBarLayout_Behavior_DragCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppBarLayout_Behavior_DragCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_Behavior_DragCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_Behavior_DragCallback {
  fn as_app_bar_layout_behavior_drag_callback(Self) -> AppBarLayout_Behavior_DragCallback
}

///|
pub impl IsAppBarLayout_Behavior_DragCallback for AppBarLayout_Behavior_DragCallback with fn as_app_bar_layout_behavior_drag_callback(
  self,
) {
  self
}

///|
pub extend AppBarLayout_Behavior_DragCallback with IsAppBarLayout_Behavior_DragCallback::{
  as_app_bar_layout_behavior_drag_callback,
}

///|
pub impl IsAppBarLayout_BaseBehavior_BaseDragCallback for AppBarLayout_Behavior_DragCallback with fn as_app_bar_layout_base_behavior_base_drag_callback(
  self,
) {
  AppBarLayout_BaseBehavior_BaseDragCallback::from_jobject(self.0)
}

///|
pub extend AppBarLayout_Behavior_DragCallback with IsAppBarLayout_BaseBehavior_BaseDragCallback::{
  as_app_bar_layout_base_behavior_base_drag_callback,
}

///|
pub impl @JavaLang.IsObject for AppBarLayout_Behavior_DragCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_Behavior_DragCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_bar_layout_behavior_drag_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$Behavior$DragCallback", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.Behavior.DragCallback#DragCallback()>
pub fn AppBarLayout_Behavior_DragCallback::new() -> AppBarLayout_Behavior_DragCallback {
  let made = m_app_bar_layout_behavior_drag_callback__new.invoke_new_0()
  match made {
    Some(obj) => AppBarLayout_Behavior_DragCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_Behavior_DragCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_Behavior_DragCallback::cast(
  obj : T,
) -> AppBarLayout_Behavior_DragCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Allows control over whether the given `AppBarLayout` can be dragged or not.
/// signature: (TT;)Z
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior.BaseDragCallback#canDrag(com.google.android.material.appbar.AppBarLayout)>
pub fn[T : IsAppBarLayout] AppBarLayout_Behavior_DragCallback::can_drag(
  self : AppBarLayout_Behavior_DragCallback,
  app_bar_layout : T,
) -> Bool {
  let super_ : AppBarLayout_BaseBehavior_BaseDragCallback[AppBarLayout] = AppBarLayout_BaseBehavior_BaseDragCallback::from_jobject(
    self.0,
  )
  super_.can_drag(app_bar_layout.as_app_bar_layout())
}
