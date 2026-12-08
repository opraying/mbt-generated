///|
/// Interface for widgets to implement default behavior for receiving content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/OnReceiveContentViewBehavior>
/// java: androidx.core.view.OnReceiveContentViewBehavior
pub struct OnReceiveContentViewBehavior(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnReceiveContentViewBehavior with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnReceiveContentViewBehavior with fn from_jobject(
  obj,
) {
  OnReceiveContentViewBehavior(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnReceiveContentViewBehavior with fn static_class_name() {
  Some(b"androidx/core/view/OnReceiveContentViewBehavior")
}

///|
pub impl Eq for OnReceiveContentViewBehavior with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnReceiveContentViewBehavior with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnReceiveContentViewBehavior with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnReceiveContentViewBehavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnReceiveContentViewBehavior with Eq::{equal, not_equal}

///|
pub extend OnReceiveContentViewBehavior with Hash::{hash_combine, hash}

///|
pub extend OnReceiveContentViewBehavior with Show::{output, to_string}

///|
pub impl @debug.Debug for OnReceiveContentViewBehavior with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnReceiveContentViewBehavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnReceiveContentViewBehavior with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnReceiveContentViewBehavior {
  fn as_on_receive_content_view_behavior(Self) -> OnReceiveContentViewBehavior
}

///|
pub impl IsOnReceiveContentViewBehavior for OnReceiveContentViewBehavior with fn as_on_receive_content_view_behavior(
  self,
) {
  self
}

///|
pub extend OnReceiveContentViewBehavior with IsOnReceiveContentViewBehavior::{
  as_on_receive_content_view_behavior,
}

///|
pub impl @JavaLang.IsObject for OnReceiveContentViewBehavior with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnReceiveContentViewBehavior with @JavaLang.IsObject::{as_object}

///|
let m_on_receive_content_view_behavior__on_receive_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/OnReceiveContentViewBehavior", b"onReceiveContent", b"(Landroidx/core/view/ContentInfoCompat;)Landroidx/core/view/ContentInfoCompat;",
  false,
)

///|
/// Implements a view's default behavior for receiving content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/OnReceiveContentViewBehavior#onReceiveContent(androidx.core.view.ContentInfoCompat)>
pub fn[T : IsContentInfoCompat] OnReceiveContentViewBehavior::on_receive_content(
  self : OnReceiveContentViewBehavior,
  payload : T,
) -> ContentInfoCompat? {
  let value = m_on_receive_content_view_behavior__on_receive_content.invoke_obj_obj(
    self.0,
    payload.as_content_info_compat().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ContentInfoCompat::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OnReceiveContentViewBehavior::cast(
  obj : T,
) -> OnReceiveContentViewBehavior? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.OnReceiveContentViewBehavior.onReceiveContent`.
pub fn OnReceiveContentViewBehavior::implement(
  on_receive_content : (ContentInfoCompat) -> ContentInfoCompat? raise?,
) -> OnReceiveContentViewBehavior raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/OnReceiveContentViewBehavior"],
    (__sig, __args) => {
      if __sig ==
        "onReceiveContent(Landroidx/core/view/ContentInfoCompat;)Landroidx/core/view/ContentInfoCompat;" &&
        __args.length() >= 1 {
        let __a0 : ContentInfoCompat = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            ContentInfoCompat::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => ContentInfoCompat::from_jobject(obj)
        }
        match on_receive_content(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  OnReceiveContentViewBehavior::from_jobject(__proxy)
}
