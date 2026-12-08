///|
/// The RemoteController class is used to control media playback, display and update media metadata and playback status, published by applications using the `RemoteControlClient` class.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController>
/// java: android.media.RemoteController
pub struct RemoteController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteController with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteController with fn from_jobject(obj) {
  RemoteController(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteController with fn static_class_name() {
  Some(b"android/media/RemoteController")
}

///|
pub impl Eq for RemoteController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteController with Eq::{equal, not_equal}

///|
pub extend RemoteController with Hash::{hash_combine, hash}

///|
pub extend RemoteController with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteController with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteController {
  fn as_remote_controller(Self) -> RemoteController
}

///|
pub impl IsRemoteController for RemoteController with fn as_remote_controller(
  self,
) {
  self
}

///|
pub extend RemoteController with IsRemoteController::{as_remote_controller}

///|
pub impl @JavaLang.IsObject for RemoteController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteController with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#POSITION_SYNCHRONIZATION_CHECK>
pub const RemoteController_POSITION_SYNCHRONIZATION_CHECK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#POSITION_SYNCHRONIZATION_NONE>
pub const RemoteController_POSITION_SYNCHRONIZATION_NONE : Int32 = 0

///|
let m_remote_controller__clear_artwork_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController", b"clearArtworkConfiguration", b"()Z", false,
)

///|
/// Prevents this RemoteController from receiving artwork images.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#clearArtworkConfiguration()>
pub fn RemoteController::clear_artwork_configuration(
  self : RemoteController,
) -> Bool {
  let value = m_remote_controller__clear_artwork_configuration.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_remote_controller__edit_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController", b"editMetadata", b"()Landroid/media/RemoteController$MetadataEditor;",
  false,
)

///|
/// Creates a `MetadataEditor` for updating metadata values of the editable keys of the current `RemoteControlClient`.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#editMetadata()>
pub fn RemoteController::edit_metadata(
  self : RemoteController,
) -> RemoteController_MetadataEditor? {
  let value = m_remote_controller__edit_metadata.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RemoteController_MetadataEditor::from_jobject(obj))
  }
}

///|
let m_remote_controller__estimated_media_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController", b"getEstimatedMediaPosition", b"()J", false,
)

///|
/// Return the estimated playback position of the current media track or a negative value if not available.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#getEstimatedMediaPosition()>
pub fn RemoteController::estimated_media_position(
  self : RemoteController,
) -> Int64 {
  let value = m_remote_controller__estimated_media_position.invoke_i64_0(self.0)
  value
}

///|
let m_remote_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController", b"<init>", b"(Landroid/content/Context;Landroid/media/RemoteController$OnClientUpdateListener;)V",
  false,
)

///|
/// Class constructor.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#RemoteController(android.content.Context,%20android.media.RemoteController.OnClientUpdateListener)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsRemoteController_OnClientUpdateListener,
] RemoteController::new(
  context : T0,
  update_listener : T1,
) -> RemoteController {
  let args = m_remote_controller__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = update_listener
    .as_remote_controller_on_client_update_listener()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_remote_controller__new.invoke_new(args)
  m_remote_controller__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RemoteController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_controller__new_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController", b"<init>", b"(Landroid/content/Context;Landroid/media/RemoteController$OnClientUpdateListener;Landroid/os/Looper;)V",
  false,
)

///|
/// Class constructor.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#RemoteController(android.content.Context,%20android.media.RemoteController.OnClientUpdateListener,%20android.os.Looper)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsRemoteController_OnClientUpdateListener,
  T2 : @AndroidOs.IsLooper,
] RemoteController::new_looper(
  context : T0,
  update_listener : T1,
  looper : T2,
) -> RemoteController {
  let args = m_remote_controller__new_looper.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = update_listener
    .as_remote_controller_on_client_update_listener()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = looper.as_looper().as_jobject()
  args.set_obj(2, held2)
  let made = m_remote_controller__new_looper.invoke_new(args)
  m_remote_controller__new_looper.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => RemoteController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_controller__seek_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController", b"seekTo", b"(J)Z", false,
)

///|
/// Sets the new playback position.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#seekTo(long)>
pub fn RemoteController::seek_to(
  self : RemoteController,
  time_ms : Int64,
) -> Bool {
  let args = m_remote_controller__seek_to.borrow_args(1)
  args.set_i64(0, time_ms)
  let value = m_remote_controller__seek_to.invoke_bool(self.0, args)
  m_remote_controller__seek_to.release_args()
  value
}

///|
let m_remote_controller__send_media_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController", b"sendMediaKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Send a simulated key event for a media button to be received by the current client.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#sendMediaKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] RemoteController::send_media_key_event(
  self : RemoteController,
  key_event : T,
) -> Bool {
  let value = m_remote_controller__send_media_key_event.invoke_bool_obj(
    self.0,
    key_event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_remote_controller__set_artwork_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController", b"setArtworkConfiguration", b"(II)Z", false,
)

///|
/// Set the maximum artwork image dimensions to be received in the metadata.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#setArtworkConfiguration(int,%20int)>
pub fn RemoteController::set_artwork_configuration(
  self : RemoteController,
  width : Int32,
  height : Int32,
) -> Bool {
  let args = m_remote_controller__set_artwork_configuration.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let value = m_remote_controller__set_artwork_configuration.invoke_bool(
    self.0,
    args,
  )
  m_remote_controller__set_artwork_configuration.release_args()
  value
}

///|
let m_remote_controller__set_synchronization_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController", b"setSynchronizationMode", b"(I)Z", false,
)

///|
/// Set the playback position synchronization mode.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController#setSynchronizationMode(int)>
pub fn RemoteController::set_synchronization_mode(
  self : RemoteController,
  sync : Int32,
) -> Bool {
  let value = m_remote_controller__set_synchronization_mode.invoke_bool_i32(
    self.0,
    sync,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteController::cast(
  obj : T,
) -> RemoteController? {
  @JniRuntime.cast(obj.as_jobject())
}
