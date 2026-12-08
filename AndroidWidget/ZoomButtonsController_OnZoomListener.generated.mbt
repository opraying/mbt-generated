///|
/// Interface that will be called when the user performs an interaction that triggers some action, for example zooming.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController.OnZoomListener>
/// java: android.widget.ZoomButtonsController$OnZoomListener
pub struct ZoomButtonsController_OnZoomListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ZoomButtonsController_OnZoomListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ZoomButtonsController_OnZoomListener with fn from_jobject(
  obj,
) {
  ZoomButtonsController_OnZoomListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ZoomButtonsController_OnZoomListener with fn static_class_name() {
  Some(b"android/widget/ZoomButtonsController$OnZoomListener")
}

///|
pub impl Eq for ZoomButtonsController_OnZoomListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ZoomButtonsController_OnZoomListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ZoomButtonsController_OnZoomListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ZoomButtonsController_OnZoomListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ZoomButtonsController_OnZoomListener with Eq::{equal, not_equal}

///|
pub extend ZoomButtonsController_OnZoomListener with Hash::{hash_combine, hash}

///|
pub extend ZoomButtonsController_OnZoomListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ZoomButtonsController_OnZoomListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ZoomButtonsController_OnZoomListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ZoomButtonsController_OnZoomListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsZoomButtonsController_OnZoomListener {
  fn as_zoom_buttons_controller_on_zoom_listener(Self) -> ZoomButtonsController_OnZoomListener
}

///|
pub impl IsZoomButtonsController_OnZoomListener for ZoomButtonsController_OnZoomListener with fn as_zoom_buttons_controller_on_zoom_listener(
  self,
) {
  self
}

///|
pub extend ZoomButtonsController_OnZoomListener with IsZoomButtonsController_OnZoomListener::{
  as_zoom_buttons_controller_on_zoom_listener,
}

///|
pub impl @JavaLang.IsObject for ZoomButtonsController_OnZoomListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ZoomButtonsController_OnZoomListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_zoom_buttons_controller_on_zoom_listener__on_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController$OnZoomListener", b"onVisibilityChanged",
  b"(Z)V", false,
)

///|
/// Called when the zoom controls' visibility changes.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController.OnZoomListener#onVisibilityChanged(boolean)>
pub fn ZoomButtonsController_OnZoomListener::on_visibility_changed(
  self : ZoomButtonsController_OnZoomListener,
  visible : Bool,
) -> Unit {
  m_zoom_buttons_controller_on_zoom_listener__on_visibility_changed.invoke_void_bool(
    self.0,
    visible,
  )
}

///|
let m_zoom_buttons_controller_on_zoom_listener__on_zoom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ZoomButtonsController$OnZoomListener", b"onZoom", b"(Z)V", false,
)

///|
/// Called when the owner view needs to be zoomed.
/// Docs: <https://developer.android.com/reference/android/widget/ZoomButtonsController.OnZoomListener#onZoom(boolean)>
pub fn ZoomButtonsController_OnZoomListener::on_zoom(
  self : ZoomButtonsController_OnZoomListener,
  zoom_in : Bool,
) -> Unit {
  m_zoom_buttons_controller_on_zoom_listener__on_zoom.invoke_void_bool(
    self.0,
    zoom_in,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ZoomButtonsController_OnZoomListener::cast(
  obj : T,
) -> ZoomButtonsController_OnZoomListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.ZoomButtonsController$OnZoomListener`.
pub fn ZoomButtonsController_OnZoomListener::implement(
  on_visibility_changed? : (Bool) -> Unit raise?,
  on_zoom? : (Bool) -> Unit raise?,
) -> ZoomButtonsController_OnZoomListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/ZoomButtonsController$OnZoomListener"],
    (__sig, __args) => {
      if __sig == "onVisibilityChanged(Z)V" && __args.length() >= 1 {
        match on_visibility_changed {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onZoom(Z)V" && __args.length() >= 1 {
        match on_zoom {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  ZoomButtonsController_OnZoomListener::from_jobject(__proxy)
}
