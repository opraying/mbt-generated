///|
/// Interface definition for a callback to be invoked when one of the metadata values has been updated.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.OnMetadataUpdateListener>
/// java: android.media.RemoteControlClient$OnMetadataUpdateListener
pub struct RemoteControlClient_OnMetadataUpdateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_OnMetadataUpdateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_OnMetadataUpdateListener with fn from_jobject(
  obj,
) {
  RemoteControlClient_OnMetadataUpdateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_OnMetadataUpdateListener with fn static_class_name() {
  Some(b"android/media/RemoteControlClient$OnMetadataUpdateListener")
}

///|
pub impl Eq for RemoteControlClient_OnMetadataUpdateListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteControlClient_OnMetadataUpdateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteControlClient_OnMetadataUpdateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteControlClient_OnMetadataUpdateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteControlClient_OnMetadataUpdateListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend RemoteControlClient_OnMetadataUpdateListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RemoteControlClient_OnMetadataUpdateListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RemoteControlClient_OnMetadataUpdateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteControlClient_OnMetadataUpdateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteControlClient_OnMetadataUpdateListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRemoteControlClient_OnMetadataUpdateListener {
  fn as_remote_control_client_on_metadata_update_listener(Self) -> RemoteControlClient_OnMetadataUpdateListener
}

///|
pub impl IsRemoteControlClient_OnMetadataUpdateListener for RemoteControlClient_OnMetadataUpdateListener with fn as_remote_control_client_on_metadata_update_listener(
  self,
) {
  self
}

///|
pub extend RemoteControlClient_OnMetadataUpdateListener with IsRemoteControlClient_OnMetadataUpdateListener::{
  as_remote_control_client_on_metadata_update_listener,
}

///|
pub impl @JavaLang.IsObject for RemoteControlClient_OnMetadataUpdateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteControlClient_OnMetadataUpdateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_remote_control_client_on_metadata_update_listener__on_metadata_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient$OnMetadataUpdateListener", b"onMetadataUpdate",
  b"(ILjava/lang/Object;)V", false,
)

///|
/// Called on the implementer to notify that the metadata field for the given key has been updated to the new value.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.OnMetadataUpdateListener#onMetadataUpdate(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RemoteControlClient_OnMetadataUpdateListener::on_metadata_update(
  self : RemoteControlClient_OnMetadataUpdateListener,
  key : Int32,
  new_value : T,
) -> Unit {
  m_remote_control_client_on_metadata_update_listener__on_metadata_update.invoke_void_i32_obj(
    self.0,
    key,
    new_value.as_object().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteControlClient_OnMetadataUpdateListener::cast(
  obj : T,
) -> RemoteControlClient_OnMetadataUpdateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.RemoteControlClient$OnMetadataUpdateListener.onMetadataUpdate`.
pub fn RemoteControlClient_OnMetadataUpdateListener::implement(
  on_metadata_update : (Int32, @JavaLang.Object?) -> Unit raise?,
) -> RemoteControlClient_OnMetadataUpdateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/RemoteControlClient$OnMetadataUpdateListener"],
    (__sig, __args) => {
      if __sig == "onMetadataUpdate(ILjava/lang/Object;)V" &&
        __args.length() >= 2 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 : @JavaLang.Object? = match __args[1] {
          None => None
          Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
        }
        on_metadata_update(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  RemoteControlClient_OnMetadataUpdateListener::from_jobject(__proxy)
}
