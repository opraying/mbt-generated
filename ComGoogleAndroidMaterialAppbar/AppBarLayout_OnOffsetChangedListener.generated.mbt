///|
/// Interface definition for a callback to be invoked when an `AppBarLayout`'s vertical offset changes.
/// signature: Ljava/lang/Object;Lcom/google/android/material/appbar/AppBarLayout$BaseOnOffsetChangedListener<Lcom/google/android/material/appbar/AppBarLayout;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.OnOffsetChangedListener>
/// java: com.google.android.material.appbar.AppBarLayout$OnOffsetChangedListener
pub struct AppBarLayout_OnOffsetChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_OnOffsetChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_OnOffsetChangedListener with fn from_jobject(
  obj,
) {
  AppBarLayout_OnOffsetChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_OnOffsetChangedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener",
  )
}

///|
pub impl Eq for AppBarLayout_OnOffsetChangedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppBarLayout_OnOffsetChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppBarLayout_OnOffsetChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_OnOffsetChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_OnOffsetChangedListener with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_OnOffsetChangedListener with Hash::{hash_combine, hash}

///|
pub extend AppBarLayout_OnOffsetChangedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AppBarLayout_OnOffsetChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppBarLayout_OnOffsetChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_OnOffsetChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_OnOffsetChangedListener {
  fn as_app_bar_layout_on_offset_changed_listener(Self) -> AppBarLayout_OnOffsetChangedListener
}

///|
pub impl IsAppBarLayout_OnOffsetChangedListener for AppBarLayout_OnOffsetChangedListener with fn as_app_bar_layout_on_offset_changed_listener(
  self,
) {
  self
}

///|
pub extend AppBarLayout_OnOffsetChangedListener with IsAppBarLayout_OnOffsetChangedListener::{
  as_app_bar_layout_on_offset_changed_listener,
}

///|
pub impl IsAppBarLayout_BaseOnOffsetChangedListener for AppBarLayout_OnOffsetChangedListener with fn as_app_bar_layout_base_on_offset_changed_listener(
  self,
) {
  AppBarLayout_BaseOnOffsetChangedListener::from_jobject(self.0)
}

///|
pub extend AppBarLayout_OnOffsetChangedListener with IsAppBarLayout_BaseOnOffsetChangedListener::{
  as_app_bar_layout_base_on_offset_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AppBarLayout_OnOffsetChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_OnOffsetChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_app_bar_layout_on_offset_changed_listener__on_offset_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener", b"onOffsetChanged",
  b"(Lcom/google/android/material/appbar/AppBarLayout;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.OnOffsetChangedListener#onOffsetChanged(com.google.android.material.appbar.AppBarLayout,%20int)>
pub fn[T : IsAppBarLayout] AppBarLayout_OnOffsetChangedListener::on_offset_changed(
  self : AppBarLayout_OnOffsetChangedListener,
  layout : T,
  verticalOffset : Int32,
) -> Unit {
  m_app_bar_layout_on_offset_changed_listener__on_offset_changed.invoke_void_obj_i32(
    self.0,
    layout.as_app_bar_layout().as_jobject(),
    verticalOffset,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_OnOffsetChangedListener::cast(
  obj : T,
) -> AppBarLayout_OnOffsetChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.appbar.AppBarLayout$OnOffsetChangedListener.onOffsetChanged`.
pub fn AppBarLayout_OnOffsetChangedListener::implement(
  on_offset_changed : (AppBarLayout?, Int32) -> Unit raise?,
) -> AppBarLayout_OnOffsetChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener"],
    (__sig, __args) => {
      if __sig ==
        "onOffsetChanged(Lcom/google/android/material/appbar/AppBarLayout;I)V" &&
        __args.length() >= 2 {
        let __a0 : AppBarLayout? = match __args[0] {
          None => None
          Some(obj) => Some(AppBarLayout::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_offset_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  AppBarLayout_OnOffsetChangedListener::from_jobject(__proxy)
}
