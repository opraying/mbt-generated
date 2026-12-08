///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.Builder>
/// java: android.media.MediaController2$Builder
pub struct MediaController2_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaController2_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaController2_Builder with fn from_jobject(
  obj,
) {
  MediaController2_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaController2_Builder with fn static_class_name() {
  Some(b"android/media/MediaController2$Builder")
}

///|
pub impl Eq for MediaController2_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaController2_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaController2_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaController2_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaController2_Builder with Eq::{equal, not_equal}

///|
pub extend MediaController2_Builder with Hash::{hash_combine, hash}

///|
pub extend MediaController2_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaController2_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaController2_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaController2_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaController2_Builder {
  fn as_media_controller2_builder(Self) -> MediaController2_Builder
}

///|
pub impl IsMediaController2_Builder for MediaController2_Builder with fn as_media_controller2_builder(
  self,
) {
  self
}

///|
pub extend MediaController2_Builder with IsMediaController2_Builder::{
  as_media_controller2_builder,
}

///|
pub impl @JavaLang.IsObject for MediaController2_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaController2_Builder with @JavaLang.IsObject::{as_object}

///|
let m_media_controller2_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2$Builder", b"build", b"()Landroid/media/MediaController2;",
  false,
)

///|
/// Build `MediaController2`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.Builder#build()>
pub fn MediaController2_Builder::build(
  self : MediaController2_Builder,
) -> MediaController2 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_controller2_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaController2::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaController2::from_jobject(obj)
  }
}

///|
pub fn MediaController2_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2$Builder", b"<init>", b"(Landroid/content/Context;Landroid/media/Session2Token;)V",
  false,
)

///|
/// Creates a builder for `MediaController2`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.Builder#Builder(android.content.Context,%20android.media.Session2Token)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsSession2Token] MediaController2_Builder::new(
  context : T0,
  token : T1,
) -> MediaController2_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_controller2_builder__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = token.as_session2token().as_jobject()
  args.set_obj(1, held1)
  let made = m_media_controller2_builder__new.invoke_new(args)
  m_media_controller2_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MediaController2_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaController2_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaController2_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2_builder__set_connection_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2$Builder", b"setConnectionHints", b"(Landroid/os/Bundle;)Landroid/media/MediaController2$Builder;",
  false,
)

///|
/// Set the connection hints for the controller.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.Builder#setConnectionHints(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaController2_Builder::set_connection_hints(
  self : MediaController2_Builder,
  connection_hints : T,
) -> MediaController2_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_controller2_builder__set_connection_hints.invoke_obj_obj(
    self.0,
    connection_hints.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaController2_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaController2_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaController2_Builder::set_connection_hints_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2_builder__set_controller_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2$Builder", b"setControllerCallback", b"(Ljava/util/concurrent/Executor;Landroid/media/MediaController2$ControllerCallback;)Landroid/media/MediaController2$Builder;",
  false,
)

///|
/// Set callback for the controller and its executor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.Builder#setControllerCallback(java.util.concurrent.Executor,%20android.media.MediaController2.ControllerCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsMediaController2_ControllerCallback,
] MediaController2_Builder::set_controller_callback(
  self : MediaController2_Builder,
  executor : T0,
  callback : T1,
) -> MediaController2_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_controller2_builder__set_controller_callback.invoke_obj_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    callback.as_media_controller2_controller_callback().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaController2_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaController2_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaController2_Builder::set_controller_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaController2_Builder::cast(
  obj : T,
) -> MediaController2_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
