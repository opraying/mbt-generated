///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.Builder>
/// java: android.media.MediaSession2$Builder
pub struct MediaSession2_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSession2_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSession2_Builder with fn from_jobject(
  obj,
) {
  MediaSession2_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSession2_Builder with fn static_class_name() {
  Some(b"android/media/MediaSession2$Builder")
}

///|
pub impl Eq for MediaSession2_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSession2_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSession2_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSession2_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSession2_Builder with Eq::{equal, not_equal}

///|
pub extend MediaSession2_Builder with Hash::{hash_combine, hash}

///|
pub extend MediaSession2_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSession2_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaSession2_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSession2_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSession2_Builder {
  fn as_media_session2_builder(Self) -> MediaSession2_Builder
}

///|
pub impl IsMediaSession2_Builder for MediaSession2_Builder with fn as_media_session2_builder(
  self,
) {
  self
}

///|
pub extend MediaSession2_Builder with IsMediaSession2_Builder::{
  as_media_session2_builder,
}

///|
pub impl @JavaLang.IsObject for MediaSession2_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSession2_Builder with @JavaLang.IsObject::{as_object}

///|
let m_media_session2_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$Builder", b"build", b"()Landroid/media/MediaSession2;",
  false,
)

///|
/// Build `MediaSession2`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.Builder#build()>
pub fn MediaSession2_Builder::build(
  self : MediaSession2_Builder,
) -> MediaSession2 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaSession2::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaSession2::from_jobject(obj)
  }
}

///|
pub fn MediaSession2_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$Builder", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Creates a builder for `MediaSession2`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.Builder#Builder(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaSession2_Builder::new(
  context : T,
) -> MediaSession2_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_media_session2_builder__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => MediaSession2_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaSession2_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaSession2_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroid/media/MediaSession2$Builder;",
  false,
)

///|
/// Set extras for the session token.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaSession2_Builder::set_extras(
  self : MediaSession2_Builder,
  extras : T,
) -> MediaSession2_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2_builder__set_extras.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaSession2_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaSession2_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaSession2_Builder::set_extras_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_builder__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$Builder", b"setId", b"(Ljava/lang/String;)Landroid/media/MediaSession2$Builder;",
  false,
)

///|
/// Set ID of the session.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.Builder#setId(java.lang.String)>
pub fn MediaSession2_Builder::set_id(
  self : MediaSession2_Builder,
  id : String,
) -> MediaSession2_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session2_builder__set_id.borrow_args(1)
  args.set_string(0, id)
  let value = m_media_session2_builder__set_id.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_session2_builder__set_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaSession2_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaSession2_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaSession2_Builder::set_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_builder__set_session_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$Builder", b"setSessionActivity", b"(Landroid/app/PendingIntent;)Landroid/media/MediaSession2$Builder;",
  false,
)

///|
/// Set an intent for launching UI for this Session.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.Builder#setSessionActivity(android.app.PendingIntent)>
pub fn MediaSession2_Builder::set_session_activity(
  self : MediaSession2_Builder,
  pi : @JniRuntime.JObject?,
) -> MediaSession2_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match pi {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  let value = m_media_session2_builder__set_session_activity.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaSession2_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaSession2_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaSession2_Builder::set_session_activity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_builder__set_session_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$Builder", b"setSessionCallback", b"(Ljava/util/concurrent/Executor;Landroid/media/MediaSession2$SessionCallback;)Landroid/media/MediaSession2$Builder;",
  false,
)

///|
/// Set callback for the session and its executor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.Builder#setSessionCallback(java.util.concurrent.Executor,%20android.media.MediaSession2.SessionCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsMediaSession2_SessionCallback,
] MediaSession2_Builder::set_session_callback(
  self : MediaSession2_Builder,
  executor : T0,
  callback : T1,
) -> MediaSession2_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2_builder__set_session_callback.invoke_obj_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    callback.as_media_session2_session_callback().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaSession2_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaSession2_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaSession2_Builder::set_session_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSession2_Builder::cast(
  obj : T,
) -> MediaSession2_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
