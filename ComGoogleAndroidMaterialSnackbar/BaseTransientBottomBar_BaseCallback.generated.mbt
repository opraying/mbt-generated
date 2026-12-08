///|
/// Base class for `BaseTransientBottomBar` callbacks.
/// signature: <B:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BaseCallback>
/// java: com.google.android.material.snackbar.BaseTransientBottomBar$BaseCallback
pub struct BaseTransientBottomBar_BaseCallback[B](@JniRuntime.JObject)

///|
pub impl[B] @JniRuntime.JavaObject for BaseTransientBottomBar_BaseCallback[B] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[B] @JniRuntime.JavaObject for BaseTransientBottomBar_BaseCallback[B] with fn from_jobject(
  obj,
) {
  BaseTransientBottomBar_BaseCallback(obj)
}

///|
pub impl[B] @JniRuntime.JavaObject for BaseTransientBottomBar_BaseCallback[B] with fn static_class_name() {
  Some(
    b"com/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback",
  )
}

///|
pub impl[B] Eq for BaseTransientBottomBar_BaseCallback[B] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[B] Hash for BaseTransientBottomBar_BaseCallback[B] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[B] Show for BaseTransientBottomBar_BaseCallback[B] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseTransientBottomBar_BaseCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseTransientBottomBar_BaseCallback with Eq::{equal, not_equal}

///|
pub extend BaseTransientBottomBar_BaseCallback with Hash::{hash_combine, hash}

///|
pub extend BaseTransientBottomBar_BaseCallback with Show::{output, to_string}

///|
pub impl[B] @debug.Debug for BaseTransientBottomBar_BaseCallback[B] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BaseTransientBottomBar_BaseCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseTransientBottomBar_BaseCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseTransientBottomBar_BaseCallback {
  fn as_base_transient_bottom_bar_base_callback(Self) -> BaseTransientBottomBar_BaseCallback[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[B] IsBaseTransientBottomBar_BaseCallback for BaseTransientBottomBar_BaseCallback[
  B,
] with fn as_base_transient_bottom_bar_base_callback(self) {
  BaseTransientBottomBar_BaseCallback::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_BaseCallback with IsBaseTransientBottomBar_BaseCallback::{
  as_base_transient_bottom_bar_base_callback,
}

///|
pub impl[B] @JavaLang.IsObject for BaseTransientBottomBar_BaseCallback[B] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_BaseCallback with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BaseCallback#DISMISS_EVENT_ACTION>
pub const BaseTransientBottomBar_BaseCallback_DISMISS_EVENT_ACTION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BaseCallback#DISMISS_EVENT_CONSECUTIVE>
pub const BaseTransientBottomBar_BaseCallback_DISMISS_EVENT_CONSECUTIVE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BaseCallback#DISMISS_EVENT_MANUAL>
pub const BaseTransientBottomBar_BaseCallback_DISMISS_EVENT_MANUAL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BaseCallback#DISMISS_EVENT_SWIPE>
pub const BaseTransientBottomBar_BaseCallback_DISMISS_EVENT_SWIPE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BaseCallback#DISMISS_EVENT_TIMEOUT>
pub const BaseTransientBottomBar_BaseCallback_DISMISS_EVENT_TIMEOUT : Int32 = 2

///|
let m_base_transient_bottom_bar_base_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BaseCallback#BaseCallback()>
pub fn[B] BaseTransientBottomBar_BaseCallback::new() -> BaseTransientBottomBar_BaseCallback[
  B,
] {
  let made = m_base_transient_bottom_bar_base_callback__new.invoke_new_0()
  match made {
    Some(obj) => BaseTransientBottomBar_BaseCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseTransientBottomBar_BaseCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_base_transient_bottom_bar_base_callback__on_dismissed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback", b"onDismissed",
  b"(Ljava/lang/Object;I)V", false,
)

///|
/// Called when the given `BaseTransientBottomBar` has been dismissed, either through a time-out, having been manually dismissed, or an action being clicked.
/// signature: (TB;I)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BaseCallback#onDismissed(java.lang.Object,%20int)>
pub fn[B : @JniRuntime.JavaObject] BaseTransientBottomBar_BaseCallback::on_dismissed(
  self : BaseTransientBottomBar_BaseCallback[B],
  transient_bottom_bar : B,
  event : Int32,
) -> Unit {
  m_base_transient_bottom_bar_base_callback__on_dismissed.invoke_void_obj_i32(
    self.0,
    transient_bottom_bar.as_jobject(),
    event,
  )
}

///|
let m_base_transient_bottom_bar_base_callback__on_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback", b"onShown",
  b"(Ljava/lang/Object;)V", false,
)

///|
/// Called when the given `BaseTransientBottomBar` is visible.
/// signature: (TB;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.BaseCallback#onShown(java.lang.Object)>
pub fn[B : @JniRuntime.JavaObject] BaseTransientBottomBar_BaseCallback::on_shown(
  self : BaseTransientBottomBar_BaseCallback[B],
  transient_bottom_bar : B,
) -> Unit {
  m_base_transient_bottom_bar_base_callback__on_shown.invoke_void_obj(
    self.0,
    transient_bottom_bar.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject, B] BaseTransientBottomBar_BaseCallback::cast(
  obj : T,
) -> BaseTransientBottomBar_BaseCallback[B]? {
  @JniRuntime.cast(obj.as_jobject())
}
