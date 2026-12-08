///|
/// Listener for apps to implement handling for insertion of content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/OnReceiveContentListener>
/// java: android.view.OnReceiveContentListener
pub struct OnReceiveContentListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnReceiveContentListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnReceiveContentListener with fn from_jobject(
  obj,
) {
  OnReceiveContentListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnReceiveContentListener with fn static_class_name() {
  Some(b"android/view/OnReceiveContentListener")
}

///|
pub impl Eq for OnReceiveContentListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnReceiveContentListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnReceiveContentListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnReceiveContentListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnReceiveContentListener with Eq::{equal, not_equal}

///|
pub extend OnReceiveContentListener with Hash::{hash_combine, hash}

///|
pub extend OnReceiveContentListener with Show::{output, to_string}

///|
pub impl @debug.Debug for OnReceiveContentListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnReceiveContentListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnReceiveContentListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnReceiveContentListener {
  fn as_on_receive_content_listener(Self) -> OnReceiveContentListener
}

///|
pub impl IsOnReceiveContentListener for OnReceiveContentListener with fn as_on_receive_content_listener(
  self,
) {
  self
}

///|
pub extend OnReceiveContentListener with IsOnReceiveContentListener::{
  as_on_receive_content_listener,
}

///|
pub impl @JavaLang.IsObject for OnReceiveContentListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnReceiveContentListener with @JavaLang.IsObject::{as_object}

///|
let m_on_receive_content_listener__on_receive_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OnReceiveContentListener", b"onReceiveContent", b"(Landroid/view/View;Landroid/view/ContentInfo;)Landroid/view/ContentInfo;",
  false,
)

///|
/// Receive the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/OnReceiveContentListener#onReceiveContent(android.view.View,%20android.view.ContentInfo)>
pub fn[T0 : IsView, T1 : IsContentInfo] OnReceiveContentListener::on_receive_content(
  self : OnReceiveContentListener,
  view : T0,
  payload : T1,
) -> ContentInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_on_receive_content_listener__on_receive_content.invoke_obj_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    payload.as_content_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ContentInfo::from_jobject(obj))
  }
}

///|
pub fn OnReceiveContentListener::on_receive_content_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] OnReceiveContentListener::cast(
  obj : T,
) -> OnReceiveContentListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.OnReceiveContentListener.onReceiveContent`.
pub fn OnReceiveContentListener::implement(
  on_receive_content : (View, ContentInfo) -> ContentInfo? raise?,
) -> OnReceiveContentListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/OnReceiveContentListener"],
    (__sig, __args) => {
      if __sig ==
        "onReceiveContent(Landroid/view/View;Landroid/view/ContentInfo;)Landroid/view/ContentInfo;" &&
        __args.length() >= 2 {
        let __a0 : View = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            View::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => View::from_jobject(obj)
        }
        let __a1 : ContentInfo = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            ContentInfo::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => ContentInfo::from_jobject(obj)
        }
        match on_receive_content(__a0, __a1) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  OnReceiveContentListener::from_jobject(__proxy)
}
