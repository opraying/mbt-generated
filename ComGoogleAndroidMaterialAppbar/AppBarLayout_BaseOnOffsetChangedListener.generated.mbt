///|
/// Interface definition for a callback to be invoked when an `AppBarLayout`'s vertical offset changes.
/// signature: <T:Lcom/google/android/material/appbar/AppBarLayout;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseOnOffsetChangedListener>
/// java: com.google.android.material.appbar.AppBarLayout$BaseOnOffsetChangedListener
pub struct AppBarLayout_BaseOnOffsetChangedListener[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AppBarLayout_BaseOnOffsetChangedListener[
  T,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AppBarLayout_BaseOnOffsetChangedListener[
  T,
] with fn from_jobject(obj) {
  AppBarLayout_BaseOnOffsetChangedListener(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AppBarLayout_BaseOnOffsetChangedListener[
  T,
] with fn static_class_name() {
  Some(
    b"com/google/android/material/appbar/AppBarLayout$BaseOnOffsetChangedListener",
  )
}

///|
pub impl[T] Eq for AppBarLayout_BaseOnOffsetChangedListener[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AppBarLayout_BaseOnOffsetChangedListener[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AppBarLayout_BaseOnOffsetChangedListener[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_BaseOnOffsetChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_BaseOnOffsetChangedListener with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_BaseOnOffsetChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AppBarLayout_BaseOnOffsetChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl[T] @debug.Debug for AppBarLayout_BaseOnOffsetChangedListener[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppBarLayout_BaseOnOffsetChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_BaseOnOffsetChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_BaseOnOffsetChangedListener {
  fn as_app_bar_layout_base_on_offset_changed_listener(Self) -> AppBarLayout_BaseOnOffsetChangedListener[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsAppBarLayout_BaseOnOffsetChangedListener for AppBarLayout_BaseOnOffsetChangedListener[
  T,
] with fn as_app_bar_layout_base_on_offset_changed_listener(self) {
  AppBarLayout_BaseOnOffsetChangedListener::from_jobject(self.0)
}

///|
pub extend AppBarLayout_BaseOnOffsetChangedListener with IsAppBarLayout_BaseOnOffsetChangedListener::{
  as_app_bar_layout_base_on_offset_changed_listener,
}

///|
pub impl[T] @JavaLang.IsObject for AppBarLayout_BaseOnOffsetChangedListener[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_BaseOnOffsetChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_bar_layout_base_on_offset_changed_listener__on_offset_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$BaseOnOffsetChangedListener",
  b"onOffsetChanged", b"(Lcom/google/android/material/appbar/AppBarLayout;I)V", false,
)

///|
/// signature: (TT;I)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.BaseOnOffsetChangedListener#onOffsetChanged(com.google.android.material.appbar.AppBarLayout,%20int)>
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_BaseOnOffsetChangedListener::on_offset_changed(
  self : AppBarLayout_BaseOnOffsetChangedListener[T],
  layout : T,
  verticalOffset : Int32,
) -> Unit {
  m_app_bar_layout_base_on_offset_changed_listener__on_offset_changed.invoke_void_obj_i32(
    self.0,
    layout.as_jobject(),
    verticalOffset,
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AppBarLayout_BaseOnOffsetChangedListener::cast(
  obj : W,
) -> AppBarLayout_BaseOnOffsetChangedListener[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.appbar.AppBarLayout$BaseOnOffsetChangedListener.onOffsetChanged`.
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_BaseOnOffsetChangedListener::implement(
  on_offset_changed : (T?, Int32) -> Unit raise?,
) -> AppBarLayout_BaseOnOffsetChangedListener[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/appbar/AppBarLayout$BaseOnOffsetChangedListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onOffsetChanged(Lcom/google/android/material/appbar/AppBarLayout;I)V" &&
        __args.length() >= 2 {
        let __a0 : T? = match __args[0] {
          None => None
          Some(obj) => Some(T::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_offset_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  AppBarLayout_BaseOnOffsetChangedListener::from_jobject(__proxy)
}
