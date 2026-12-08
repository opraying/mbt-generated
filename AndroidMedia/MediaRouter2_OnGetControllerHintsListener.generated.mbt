///|
/// A listener interface to send optional app-specific hints when creating a RoutingController}.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.OnGetControllerHintsListener>
/// java: android.media.MediaRouter2$OnGetControllerHintsListener
pub struct MediaRouter2_OnGetControllerHintsListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_OnGetControllerHintsListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_OnGetControllerHintsListener with fn from_jobject(
  obj,
) {
  MediaRouter2_OnGetControllerHintsListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_OnGetControllerHintsListener with fn static_class_name() {
  Some(b"android/media/MediaRouter2$OnGetControllerHintsListener")
}

///|
pub impl Eq for MediaRouter2_OnGetControllerHintsListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter2_OnGetControllerHintsListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter2_OnGetControllerHintsListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter2_OnGetControllerHintsListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter2_OnGetControllerHintsListener with Eq::{equal, not_equal}

///|
pub extend MediaRouter2_OnGetControllerHintsListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaRouter2_OnGetControllerHintsListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaRouter2_OnGetControllerHintsListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaRouter2_OnGetControllerHintsListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter2_OnGetControllerHintsListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaRouter2_OnGetControllerHintsListener {
  fn as_media_router2_on_get_controller_hints_listener(Self) -> MediaRouter2_OnGetControllerHintsListener
}

///|
pub impl IsMediaRouter2_OnGetControllerHintsListener for MediaRouter2_OnGetControllerHintsListener with fn as_media_router2_on_get_controller_hints_listener(
  self,
) {
  self
}

///|
pub extend MediaRouter2_OnGetControllerHintsListener with IsMediaRouter2_OnGetControllerHintsListener::{
  as_media_router2_on_get_controller_hints_listener,
}

///|
pub impl @JavaLang.IsObject for MediaRouter2_OnGetControllerHintsListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter2_OnGetControllerHintsListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_router2_on_get_controller_hints_listener__on_get_controller_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$OnGetControllerHintsListener", b"onGetControllerHints",
  b"(Landroid/media/MediaRoute2Info;)Landroid/os/Bundle;", false,
)

///|
/// Called when the `MediaRouter2` or the system is about to request a media route provider service to create a controller with the given route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.OnGetControllerHintsListener#onGetControllerHints(android.media.MediaRoute2Info)>
pub fn[T : IsMediaRoute2Info] MediaRouter2_OnGetControllerHintsListener::on_get_controller_hints(
  self : MediaRouter2_OnGetControllerHintsListener,
  route : T,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_router2_on_get_controller_hints_listener__on_get_controller_hints.invoke_obj_obj(
    self.0,
    route.as_media_route2info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn MediaRouter2_OnGetControllerHintsListener::on_get_controller_hints_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter2_OnGetControllerHintsListener::cast(
  obj : T,
) -> MediaRouter2_OnGetControllerHintsListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaRouter2$OnGetControllerHintsListener.onGetControllerHints`.
pub fn MediaRouter2_OnGetControllerHintsListener::implement(
  on_get_controller_hints : (MediaRoute2Info) -> @AndroidOs.Bundle? raise?,
) -> MediaRouter2_OnGetControllerHintsListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaRouter2$OnGetControllerHintsListener"],
    (__sig, __args) => {
      if __sig ==
        "onGetControllerHints(Landroid/media/MediaRoute2Info;)Landroid/os/Bundle;" &&
        __args.length() >= 1 {
        let __a0 : MediaRoute2Info = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MediaRoute2Info::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaRoute2Info::from_jobject(obj)
        }
        match on_get_controller_hints(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  MediaRouter2_OnGetControllerHintsListener::from_jobject(__proxy)
}
