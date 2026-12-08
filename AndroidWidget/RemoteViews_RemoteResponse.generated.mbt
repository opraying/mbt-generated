///|
/// Class representing a response to an action performed on any element of a RemoteViews.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteResponse>
/// java: android.widget.RemoteViews$RemoteResponse
pub struct RemoteViews_RemoteResponse(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteResponse with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteResponse with fn from_jobject(
  obj,
) {
  RemoteViews_RemoteResponse(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteResponse with fn static_class_name() {
  Some(b"android/widget/RemoteViews$RemoteResponse")
}

///|
pub impl Eq for RemoteViews_RemoteResponse with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteViews_RemoteResponse with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteViews_RemoteResponse with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteViews_RemoteResponse with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteViews_RemoteResponse with Eq::{equal, not_equal}

///|
pub extend RemoteViews_RemoteResponse with Hash::{hash_combine, hash}

///|
pub extend RemoteViews_RemoteResponse with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteViews_RemoteResponse with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteViews_RemoteResponse",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteViews_RemoteResponse with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteViews_RemoteResponse {
  fn as_remote_views_remote_response(Self) -> RemoteViews_RemoteResponse
}

///|
pub impl IsRemoteViews_RemoteResponse for RemoteViews_RemoteResponse with fn as_remote_views_remote_response(
  self,
) {
  self
}

///|
pub extend RemoteViews_RemoteResponse with IsRemoteViews_RemoteResponse::{
  as_remote_views_remote_response,
}

///|
pub impl @JavaLang.IsObject for RemoteViews_RemoteResponse with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteViews_RemoteResponse with @JavaLang.IsObject::{as_object}

///|
let m_remote_views_remote_response__add_shared_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteResponse", b"addSharedElement", b"(ILjava/lang/String;)Landroid/widget/RemoteViews$RemoteResponse;",
  false,
)

///|
/// Adds a shared element to be transferred as part of the transition between Activities using cross-Activity scene animations.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteResponse#addSharedElement(int,%20java.lang.String)>
pub fn RemoteViews_RemoteResponse::add_shared_element(
  self : RemoteViews_RemoteResponse,
  view_id : Int32,
  shared_element_name : String,
) -> RemoteViews_RemoteResponse raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_remote_views_remote_response__add_shared_element.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_string(1, shared_element_name)
  let value = m_remote_views_remote_response__add_shared_element.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_remote_views_remote_response__add_shared_element.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteViews_RemoteResponse::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteViews_RemoteResponse::from_jobject(obj)
  }
}

///|
pub fn RemoteViews_RemoteResponse::add_shared_element_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_remote_views_remote_response__from_fill_in_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteResponse", b"fromFillInIntent", b"(Landroid/content/Intent;)Landroid/widget/RemoteViews$RemoteResponse;",
  true,
)

///|
/// When using collections (eg.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteResponse#fromFillInIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] RemoteViews_RemoteResponse::from_fill_in_intent(
  fill_intent : T,
) -> RemoteViews_RemoteResponse raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_remote_views_remote_response__from_fill_in_intent.invoke_static_obj_obj(
    fill_intent.as_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteViews_RemoteResponse::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteViews_RemoteResponse::from_jobject(obj)
  }
}

///|
pub fn RemoteViews_RemoteResponse::from_fill_in_intent_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_remote_views_remote_response__from_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteResponse", b"fromPendingIntent", b"(Landroid/app/PendingIntent;)Landroid/widget/RemoteViews$RemoteResponse;",
  true,
)

///|
/// Creates a response which sends a pending intent as part of the response.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteResponse#fromPendingIntent(android.app.PendingIntent)>
pub fn RemoteViews_RemoteResponse::from_pending_intent(
  pending_intent : @JniRuntime.JObject,
) -> RemoteViews_RemoteResponse raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_remote_views_remote_response__from_pending_intent.invoke_static_obj_obj(
    pending_intent.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteViews_RemoteResponse::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteViews_RemoteResponse::from_jobject(obj)
  }
}

///|
pub fn RemoteViews_RemoteResponse::from_pending_intent_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_remote_views_remote_response__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$RemoteResponse", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteResponse#RemoteResponse()>
pub fn RemoteViews_RemoteResponse::new() -> RemoteViews_RemoteResponse raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_remote_views_remote_response__new.invoke_new_0()
  match made {
    Some(obj) => RemoteViews_RemoteResponse::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews_RemoteResponse::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RemoteViews_RemoteResponse::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteViews_RemoteResponse::cast(
  obj : T,
) -> RemoteViews_RemoteResponse? {
  @JniRuntime.cast(obj.as_jobject())
}
