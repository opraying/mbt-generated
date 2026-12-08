///|
/// Callback to allow control over any `AppBarLayout` dragging.
/// signature: <T:Lcom/google/android/material/appbar/AppBarLayout;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior.BaseDragCallback>
/// java: com.google.android.material.appbar.AppBarLayout$BaseBehavior$BaseDragCallback
pub struct AppBarLayout_BaseBehavior_BaseDragCallback[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AppBarLayout_BaseBehavior_BaseDragCallback[
  T,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AppBarLayout_BaseBehavior_BaseDragCallback[
  T,
] with fn from_jobject(obj) {
  AppBarLayout_BaseBehavior_BaseDragCallback(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AppBarLayout_BaseBehavior_BaseDragCallback[
  T,
] with fn static_class_name() {
  Some(
    b"com/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback",
  )
}

///|
pub impl[T] Eq for AppBarLayout_BaseBehavior_BaseDragCallback[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AppBarLayout_BaseBehavior_BaseDragCallback[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AppBarLayout_BaseBehavior_BaseDragCallback[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_BaseBehavior_BaseDragCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_BaseBehavior_BaseDragCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend AppBarLayout_BaseBehavior_BaseDragCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AppBarLayout_BaseBehavior_BaseDragCallback with Show::{
  output,
  to_string,
}

///|
pub impl[T] @debug.Debug for AppBarLayout_BaseBehavior_BaseDragCallback[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppBarLayout_BaseBehavior_BaseDragCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_BaseBehavior_BaseDragCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAppBarLayout_BaseBehavior_BaseDragCallback {
  fn as_app_bar_layout_base_behavior_base_drag_callback(Self) -> AppBarLayout_BaseBehavior_BaseDragCallback[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsAppBarLayout_BaseBehavior_BaseDragCallback for AppBarLayout_BaseBehavior_BaseDragCallback[
  T,
] with fn as_app_bar_layout_base_behavior_base_drag_callback(self) {
  AppBarLayout_BaseBehavior_BaseDragCallback::from_jobject(self.0)
}

///|
pub extend AppBarLayout_BaseBehavior_BaseDragCallback with IsAppBarLayout_BaseBehavior_BaseDragCallback::{
  as_app_bar_layout_base_behavior_base_drag_callback,
}

///|
pub impl[T] @JavaLang.IsObject for AppBarLayout_BaseBehavior_BaseDragCallback[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_BaseBehavior_BaseDragCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_bar_layout_base_behavior_base_drag_callback__can_drag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback",
  b"canDrag", b"(Lcom/google/android/material/appbar/AppBarLayout;)Z", false,
)

///|
/// Allows control over whether the given `AppBarLayout` can be dragged or not.
/// signature: (TT;)Z
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior.BaseDragCallback#canDrag(com.google.android.material.appbar.AppBarLayout)>
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_BaseBehavior_BaseDragCallback::can_drag(
  self : AppBarLayout_BaseBehavior_BaseDragCallback[T],
  app_bar_layout : T,
) -> Bool {
  let value = m_app_bar_layout_base_behavior_base_drag_callback__can_drag.invoke_bool_obj(
    self.0,
    app_bar_layout.as_jobject(),
  )
  value
}

///|
let m_app_bar_layout_base_behavior_base_drag_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseBehavior.BaseDragCallback#BaseDragCallback()>
pub fn[T] AppBarLayout_BaseBehavior_BaseDragCallback::new() -> AppBarLayout_BaseBehavior_BaseDragCallback[
  T,
] {
  let made = m_app_bar_layout_base_behavior_base_drag_callback__new.invoke_new_0()
  match made {
    Some(obj) => AppBarLayout_BaseBehavior_BaseDragCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_BaseBehavior_BaseDragCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AppBarLayout_BaseBehavior_BaseDragCallback::cast(
  obj : W,
) -> AppBarLayout_BaseBehavior_BaseDragCallback[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
