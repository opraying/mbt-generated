///|
/// Manages rendering the preview of media items on given instances of `Surface`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController>
/// java: android.provider.CloudMediaProvider$CloudMediaSurfaceController
pub struct CloudMediaProvider_CloudMediaSurfaceController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CloudMediaProvider_CloudMediaSurfaceController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProvider_CloudMediaSurfaceController with fn from_jobject(
  obj,
) {
  CloudMediaProvider_CloudMediaSurfaceController(obj)
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProvider_CloudMediaSurfaceController with fn static_class_name() {
  Some(b"android/provider/CloudMediaProvider$CloudMediaSurfaceController")
}

///|
pub impl Eq for CloudMediaProvider_CloudMediaSurfaceController with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CloudMediaProvider_CloudMediaSurfaceController with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CloudMediaProvider_CloudMediaSurfaceController with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceController with Eq::{
  equal,
  not_equal,
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceController with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceController with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CloudMediaProvider_CloudMediaSurfaceController with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CloudMediaProvider_CloudMediaSurfaceController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceController with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCloudMediaProvider_CloudMediaSurfaceController {
  fn as_cloud_media_provider_cloud_media_surface_controller(Self) -> CloudMediaProvider_CloudMediaSurfaceController
}

///|
pub impl IsCloudMediaProvider_CloudMediaSurfaceController for CloudMediaProvider_CloudMediaSurfaceController with fn as_cloud_media_provider_cloud_media_surface_controller(
  self,
) {
  self
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceController with IsCloudMediaProvider_CloudMediaSurfaceController::{
  as_cloud_media_provider_cloud_media_surface_controller,
}

///|
pub impl @JavaLang.IsObject for CloudMediaProvider_CloudMediaSurfaceController with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceController with @JavaLang.IsObject::{
  as_object,
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"<init>",
  b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#CloudMediaSurfaceController()>
pub fn CloudMediaProvider_CloudMediaSurfaceController::new() -> CloudMediaProvider_CloudMediaSurfaceController raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_cloud_media_provider_cloud_media_surface_controller__new.invoke_new_0()
  match made {
    Some(obj) =>
      CloudMediaProvider_CloudMediaSurfaceController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CloudMediaProvider_CloudMediaSurfaceController::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__on_config_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"onConfigChange",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Changes the configuration parameters for the CloudMediaSurfaceController.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#onConfigChange(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CloudMediaProvider_CloudMediaSurfaceController::on_config_change(
  self : CloudMediaProvider_CloudMediaSurfaceController,
  config : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_cloud_media_provider_cloud_media_surface_controller__on_config_change.invoke_void_obj(
    self.0,
    config.as_bundle().as_jobject(),
  )
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_config_change_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"onDestroy",
  b"()V", false,
)

///|
/// Indicates destruction of this CloudMediaSurfaceController object.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#onDestroy()>
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_destroy(
  self : CloudMediaProvider_CloudMediaSurfaceController,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_cloud_media_provider_cloud_media_surface_controller__on_destroy.invoke_void_0(
    self.0,
  )
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_destroy_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__on_media_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"onMediaPause",
  b"(I)V", false,
)

///|
/// Pauses the playback of the media associated with the given surface id.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#onMediaPause(int)>
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_media_pause(
  self : CloudMediaProvider_CloudMediaSurfaceController,
  surface_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_cloud_media_provider_cloud_media_surface_controller__on_media_pause.invoke_void_i32(
    self.0,
    surface_id,
  )
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_media_pause_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__on_media_play : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"onMediaPlay",
  b"(I)V", false,
)

///|
/// Start playing the preview of the media associated with the given surface id.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#onMediaPlay(int)>
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_media_play(
  self : CloudMediaProvider_CloudMediaSurfaceController,
  surface_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_cloud_media_provider_cloud_media_surface_controller__on_media_play.invoke_void_i32(
    self.0,
    surface_id,
  )
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_media_play_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__on_media_seek_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"onMediaSeekTo",
  b"(IJ)V", false,
)

///|
/// Seeks the media associated with the given surface id to specified timestamp.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#onMediaSeekTo(int,%20long)>
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_media_seek_to(
  self : CloudMediaProvider_CloudMediaSurfaceController,
  surface_id : Int32,
  timestamp_millis : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider_cloud_media_surface_controller__on_media_seek_to.borrow_args(
    2,
  )
  args.set_i32(0, surface_id)
  args.set_i64(1, timestamp_millis)
  m_cloud_media_provider_cloud_media_surface_controller__on_media_seek_to.invoke_void(
    self.0,
    args,
  )
  m_cloud_media_provider_cloud_media_surface_controller__on_media_seek_to.release_args()
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_media_seek_to_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__on_player_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"onPlayerCreate",
  b"()V", false,
)

///|
/// Creates any player resource(s) needed for rendering.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#onPlayerCreate()>
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_player_create(
  self : CloudMediaProvider_CloudMediaSurfaceController,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_cloud_media_provider_cloud_media_surface_controller__on_player_create.invoke_void_0(
    self.0,
  )
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_player_create_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__on_player_release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"onPlayerRelease",
  b"()V", false,
)

///|
/// Releases any player resource(s) used for rendering.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#onPlayerRelease()>
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_player_release(
  self : CloudMediaProvider_CloudMediaSurfaceController,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_cloud_media_provider_cloud_media_surface_controller__on_player_release.invoke_void_0(
    self.0,
  )
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_player_release_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__on_surface_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"onSurfaceChanged",
  b"(IIII)V", false,
)

///|
/// Indicates structural changes (format or size) in the `Surface` for rendering.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#onSurfaceChanged(int,%20int,%20int,%20int)>
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_surface_changed(
  self : CloudMediaProvider_CloudMediaSurfaceController,
  surface_id : Int32,
  format : Int32,
  width : Int32,
  height : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_cloud_media_provider_cloud_media_surface_controller__on_surface_changed.invoke_void_i32_i32_i32_i32(
    self.0,
    surface_id,
    format,
    width,
    height,
  )
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_surface_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__on_surface_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"onSurfaceCreated",
  b"(ILandroid/view/Surface;Ljava/lang/String;)V", false,
)

///|
/// Indicates creation of the given `Surface` with given `surfaceId` for rendering the preview of a media item with given `mediaId`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#onSurfaceCreated(int,%20android.view.Surface,%20java.lang.String)>
pub fn[T : @AndroidView.IsSurface] CloudMediaProvider_CloudMediaSurfaceController::on_surface_created(
  self : CloudMediaProvider_CloudMediaSurfaceController,
  surface_id : Int32,
  surface : T,
  media_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider_cloud_media_surface_controller__on_surface_created.borrow_args(
    3,
  )
  args.set_i32(0, surface_id)
  let held1 = surface.as_surface().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, media_id)
  m_cloud_media_provider_cloud_media_surface_controller__on_surface_created.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_cloud_media_provider_cloud_media_surface_controller__on_surface_created.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_surface_created_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cloud_media_provider_cloud_media_surface_controller__on_surface_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceController", b"onSurfaceDestroyed",
  b"(I)V", false,
)

///|
/// Indicates destruction of a `Surface` with given `surfaceId`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceController#onSurfaceDestroyed(int)>
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_surface_destroyed(
  self : CloudMediaProvider_CloudMediaSurfaceController,
  surface_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_cloud_media_provider_cloud_media_surface_controller__on_surface_destroyed.invoke_void_i32(
    self.0,
    surface_id,
  )
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceController::on_surface_destroyed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] CloudMediaProvider_CloudMediaSurfaceController::cast(
  obj : T,
) -> CloudMediaProvider_CloudMediaSurfaceController? {
  @JniRuntime.cast(obj.as_jobject())
}
