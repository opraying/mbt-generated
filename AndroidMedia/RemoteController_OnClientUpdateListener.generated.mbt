///|
/// Interface definition for the callbacks to be invoked whenever media events, metadata and playback status are available.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController.OnClientUpdateListener>
/// java: android.media.RemoteController$OnClientUpdateListener
pub struct RemoteController_OnClientUpdateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteController_OnClientUpdateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteController_OnClientUpdateListener with fn from_jobject(
  obj,
) {
  RemoteController_OnClientUpdateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteController_OnClientUpdateListener with fn static_class_name() {
  Some(b"android/media/RemoteController$OnClientUpdateListener")
}

///|
pub impl Eq for RemoteController_OnClientUpdateListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteController_OnClientUpdateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteController_OnClientUpdateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteController_OnClientUpdateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteController_OnClientUpdateListener with Eq::{equal, not_equal}

///|
pub extend RemoteController_OnClientUpdateListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RemoteController_OnClientUpdateListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RemoteController_OnClientUpdateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteController_OnClientUpdateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteController_OnClientUpdateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteController_OnClientUpdateListener {
  fn as_remote_controller_on_client_update_listener(Self) -> RemoteController_OnClientUpdateListener
}

///|
pub impl IsRemoteController_OnClientUpdateListener for RemoteController_OnClientUpdateListener with fn as_remote_controller_on_client_update_listener(
  self,
) {
  self
}

///|
pub extend RemoteController_OnClientUpdateListener with IsRemoteController_OnClientUpdateListener::{
  as_remote_controller_on_client_update_listener,
}

///|
pub impl @JavaLang.IsObject for RemoteController_OnClientUpdateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteController_OnClientUpdateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_remote_controller_on_client_update_listener__on_client_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController$OnClientUpdateListener", b"onClientChange", b"(Z)V",
  false,
)

///|
/// Called whenever all information, previously received through the other methods of the listener, is no longer valid and is about to be refreshed.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController.OnClientUpdateListener#onClientChange(boolean)>
pub fn RemoteController_OnClientUpdateListener::on_client_change(
  self : RemoteController_OnClientUpdateListener,
  clearing : Bool,
) -> Unit {
  m_remote_controller_on_client_update_listener__on_client_change.invoke_void_bool(
    self.0,
    clearing,
  )
}

///|
let m_remote_controller_on_client_update_listener__on_client_metadata_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController$OnClientUpdateListener", b"onClientMetadataUpdate",
  b"(Landroid/media/RemoteController$MetadataEditor;)V", false,
)

///|
/// Called whenever new metadata is available.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController.OnClientUpdateListener#onClientMetadataUpdate(android.media.RemoteController.MetadataEditor)>
pub fn[T : IsRemoteController_MetadataEditor] RemoteController_OnClientUpdateListener::on_client_metadata_update(
  self : RemoteController_OnClientUpdateListener,
  metadata_editor : T,
) -> Unit {
  m_remote_controller_on_client_update_listener__on_client_metadata_update.invoke_void_obj(
    self.0,
    metadata_editor.as_remote_controller_metadata_editor().as_jobject(),
  )
}

///|
let m_remote_controller_on_client_update_listener__on_client_playback_state_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController$OnClientUpdateListener", b"onClientPlaybackStateUpdate",
  b"(I)V", false,
)

///|
/// Called whenever the playback state has changed.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController.OnClientUpdateListener#onClientPlaybackStateUpdate(int)>
pub fn RemoteController_OnClientUpdateListener::on_client_playback_state_update(
  self : RemoteController_OnClientUpdateListener,
  state : Int32,
) -> Unit {
  m_remote_controller_on_client_update_listener__on_client_playback_state_update.invoke_void_i32(
    self.0,
    state,
  )
}

///|
let m_remote_controller_on_client_update_listener__on_client_playback_state_update_long_long_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController$OnClientUpdateListener", b"onClientPlaybackStateUpdate",
  b"(IJJF)V", false,
)

///|
/// Called whenever the playback state has changed, and playback position and speed are known.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController.OnClientUpdateListener#onClientPlaybackStateUpdate(int,%20long,%20long,%20float)>
pub fn RemoteController_OnClientUpdateListener::on_client_playback_state_update_long_long_float(
  self : RemoteController_OnClientUpdateListener,
  state : Int32,
  state_change_time_ms : Int64,
  current_pos_ms : Int64,
  speed : Float,
) -> Unit {
  let args = m_remote_controller_on_client_update_listener__on_client_playback_state_update_long_long_float.borrow_args(
    4,
  )
  args.set_i32(0, state)
  args.set_i64(1, state_change_time_ms)
  args.set_i64(2, current_pos_ms)
  args.set_f32(3, speed)
  m_remote_controller_on_client_update_listener__on_client_playback_state_update_long_long_float.invoke_void(
    self.0,
    args,
  )
  m_remote_controller_on_client_update_listener__on_client_playback_state_update_long_long_float.release_args()
}

///|
let m_remote_controller_on_client_update_listener__on_client_transport_control_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteController$OnClientUpdateListener", b"onClientTransportControlUpdate",
  b"(I)V", false,
)

///|
/// Called whenever the transport control flags have changed.
/// Docs: <https://developer.android.com/reference/android/media/RemoteController.OnClientUpdateListener#onClientTransportControlUpdate(int)>
pub fn RemoteController_OnClientUpdateListener::on_client_transport_control_update(
  self : RemoteController_OnClientUpdateListener,
  transport_control_flags : Int32,
) -> Unit {
  m_remote_controller_on_client_update_listener__on_client_transport_control_update.invoke_void_i32(
    self.0,
    transport_control_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteController_OnClientUpdateListener::cast(
  obj : T,
) -> RemoteController_OnClientUpdateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.RemoteController$OnClientUpdateListener`.
pub fn RemoteController_OnClientUpdateListener::implement(
  on_client_change? : (Bool) -> Unit raise?,
  on_client_playback_state_update? : (Int32) -> Unit raise?,
  on_client_playback_state_update_long_long_float? : (
    Int32,
    Int64,
    Int64,
    Float,
  ) -> Unit raise?,
  on_client_transport_control_update? : (Int32) -> Unit raise?,
  on_client_metadata_update? : (RemoteController_MetadataEditor?) -> Unit raise?,
) -> RemoteController_OnClientUpdateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/RemoteController$OnClientUpdateListener"],
    (__sig, __args) => {
      if __sig == "onClientChange(Z)V" && __args.length() >= 1 {
        match on_client_change {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onClientPlaybackStateUpdate(I)V" &&
        __args.length() >= 1 {
        match on_client_playback_state_update {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onClientPlaybackStateUpdate(IJJF)V" &&
        __args.length() >= 4 {
        match on_client_playback_state_update_long_long_float {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_long(__args[1])
            let __a2 = @JniRuntime.unbox_long(__args[2])
            let __a3 = @JniRuntime.unbox_float(__args[3])
            __cb(__a0, __a1, __a2, __a3)
            None
          }
        }
      } else if __sig == "onClientTransportControlUpdate(I)V" &&
        __args.length() >= 1 {
        match on_client_transport_control_update {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onClientMetadataUpdate(Landroid/media/RemoteController$MetadataEditor;)V" &&
        __args.length() >= 1 {
        match on_client_metadata_update {
          None => None
          Some(__cb) => {
            let __a0 : RemoteController_MetadataEditor? = match __args[0] {
              None => None
              Some(obj) =>
                Some(RemoteController_MetadataEditor::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  RemoteController_OnClientUpdateListener::from_jobject(__proxy)
}
