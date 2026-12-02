/// MediaDrm can be used to obtain keys for decrypting protected media streams, in conjunction with `android.media.MediaCrypto`.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm>
/// java: android.media.MediaDrm
pub struct MediaDrm(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaDrm with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaDrm with from_jobject(obj) {
  MediaDrm(obj)
}

pub impl @JniRuntime.JavaObject for MediaDrm with static_class_name() {
  Some(b"android/media/MediaDrm")
}

pub impl Eq for MediaDrm with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaDrm with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaDrm with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaDrm with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaDrm with Eq::{equal, not_equal}

pub extend MediaDrm with Hash::{hash_combine, hash}

pub extend MediaDrm with Show::{output, to_string}

pub impl @debug.Debug for MediaDrm with to_repr(self) {
  @debug.Repr::opaque_("MediaDrm", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaDrm with @debug.Debug::{to_repr}

pub(open) trait IsMediaDrm {
  as_media_drm(Self) -> MediaDrm
}

pub impl IsMediaDrm for MediaDrm with as_media_drm(self) {
  self
}

pub extend MediaDrm with IsMediaDrm::{as_media_drm}

pub impl @JavaLang.IsAutoCloseable for MediaDrm with as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

pub extend MediaDrm with @JavaLang.IsAutoCloseable::{as_auto_closeable}

pub impl @JavaLang.IsObject for MediaDrm with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaDrm with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#EVENT_KEY_EXPIRED>
pub const MediaDrm_EVENT_KEY_EXPIRED : Int = 3

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#EVENT_KEY_REQUIRED>
pub const MediaDrm_EVENT_KEY_REQUIRED : Int = 2

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#EVENT_PROVISION_REQUIRED>
pub const MediaDrm_EVENT_PROVISION_REQUIRED : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#EVENT_SESSION_RECLAIMED>
pub const MediaDrm_EVENT_SESSION_RECLAIMED : Int = 5

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#EVENT_VENDOR_DEFINED>
pub const MediaDrm_EVENT_VENDOR_DEFINED : Int = 4

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#HDCP_LEVEL_UNKNOWN>
pub const MediaDrm_HDCP_LEVEL_UNKNOWN : Int = 0

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#HDCP_NONE>
pub const MediaDrm_HDCP_NONE : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#HDCP_NO_DIGITAL_OUTPUT>
pub const MediaDrm_HDCP_NO_DIGITAL_OUTPUT : Int = 2147483647

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#HDCP_V1>
pub const MediaDrm_HDCP_V1 : Int = 2

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#HDCP_V2>
pub const MediaDrm_HDCP_V2 : Int = 3

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#HDCP_V2_1>
pub const MediaDrm_HDCP_V2_1 : Int = 4

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#HDCP_V2_2>
pub const MediaDrm_HDCP_V2_2 : Int = 5

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#HDCP_V2_3>
pub const MediaDrm_HDCP_V2_3 : Int = 6

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#KEY_TYPE_OFFLINE>
pub const MediaDrm_KEY_TYPE_OFFLINE : Int = 2

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#KEY_TYPE_RELEASE>
pub const MediaDrm_KEY_TYPE_RELEASE : Int = 3

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#KEY_TYPE_STREAMING>
pub const MediaDrm_KEY_TYPE_STREAMING : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#OFFLINE_LICENSE_STATE_RELEASED>
pub const MediaDrm_OFFLINE_LICENSE_STATE_RELEASED : Int = 2

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#OFFLINE_LICENSE_STATE_UNKNOWN>
pub const MediaDrm_OFFLINE_LICENSE_STATE_UNKNOWN : Int = 0

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#OFFLINE_LICENSE_STATE_USABLE>
pub const MediaDrm_OFFLINE_LICENSE_STATE_USABLE : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#PROPERTY_ALGORITHMS>
pub const MediaDrm_PROPERTY_ALGORITHMS : String = "algorithms"

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#PROPERTY_DESCRIPTION>
pub const MediaDrm_PROPERTY_DESCRIPTION : String = "description"

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#PROPERTY_DEVICE_UNIQUE_ID>
pub const MediaDrm_PROPERTY_DEVICE_UNIQUE_ID : String = "deviceUniqueId"

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#PROPERTY_VENDOR>
pub const MediaDrm_PROPERTY_VENDOR : String = "vendor"

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#PROPERTY_VERSION>
pub const MediaDrm_PROPERTY_VERSION : String = "version"

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#SECURITY_LEVEL_HW_SECURE_ALL>
pub const MediaDrm_SECURITY_LEVEL_HW_SECURE_ALL : Int = 5

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#SECURITY_LEVEL_HW_SECURE_CRYPTO>
pub const MediaDrm_SECURITY_LEVEL_HW_SECURE_CRYPTO : Int = 3

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#SECURITY_LEVEL_HW_SECURE_DECODE>
pub const MediaDrm_SECURITY_LEVEL_HW_SECURE_DECODE : Int = 4

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#SECURITY_LEVEL_SW_SECURE_CRYPTO>
pub const MediaDrm_SECURITY_LEVEL_SW_SECURE_CRYPTO : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#SECURITY_LEVEL_SW_SECURE_DECODE>
pub const MediaDrm_SECURITY_LEVEL_SW_SECURE_DECODE : Int = 2

/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#SECURITY_LEVEL_UNKNOWN>
pub const MediaDrm_SECURITY_LEVEL_UNKNOWN : Int = 0

let m_media_drm__clear_on_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"clearOnEventListener", b"()V", false)
/// Clear the `OnEventListener`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#clearOnEventListener()>
pub fn MediaDrm::clear_on_event_listener(self : MediaDrm) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_drm__clear_on_event_listener.invoke_void_0(self.0)
}
pub fn MediaDrm::clear_on_event_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__clear_on_expiration_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"clearOnExpirationUpdateListener", b"()V", false)
/// Clear the `OnExpirationUpdateListener`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#clearOnExpirationUpdateListener()>
pub fn MediaDrm::clear_on_expiration_update_listener(self : MediaDrm) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_drm__clear_on_expiration_update_listener.invoke_void_0(self.0)
}
pub fn MediaDrm::clear_on_expiration_update_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__clear_on_key_status_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"clearOnKeyStatusChangeListener", b"()V", false)
/// Clear the `OnKeyStatusChangeListener`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#clearOnKeyStatusChangeListener()>
pub fn MediaDrm::clear_on_key_status_change_listener(self : MediaDrm) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_drm__clear_on_key_status_change_listener.invoke_void_0(self.0)
}
pub fn MediaDrm::clear_on_key_status_change_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__clear_on_session_lost_state_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"clearOnSessionLostStateListener", b"()V", false)
/// Clear the `OnSessionLostStateListener`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#clearOnSessionLostStateListener()>
pub fn MediaDrm::clear_on_session_lost_state_listener(self : MediaDrm) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_drm__clear_on_session_lost_state_listener.invoke_void_0(self.0)
}
pub fn MediaDrm::clear_on_session_lost_state_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"close", b"()V", false)
/// Releases resources associated with the current session of MediaDrm.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#close()>
pub fn MediaDrm::close(self : MediaDrm) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_drm__close.invoke_void_0(self.0)
}
pub fn MediaDrm::close_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__close_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"closeSession", b"([B)V", false)
/// Close a session on the MediaDrm object that was previously opened with `#openSession`.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#closeSession(byte[])>
pub fn MediaDrm::close_session(self : MediaDrm, session_id : @JniRuntime.JByteArray) -> Unit {
  m_media_drm__close_session.invoke_void_obj(self.0, session_id.as_jobject())
}

let m_media_drm__connected_hdcp_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getConnectedHdcpLevel", b"()I", false)
/// Return the HDCP level negotiated with downstream receivers the device is connected to.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getConnectedHdcpLevel()>
pub fn MediaDrm::connected_hdcp_level(self : MediaDrm) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_drm__connected_hdcp_level.invoke_i32_0(self.0)
  value
}
pub fn MediaDrm::connected_hdcp_level_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"finalize", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#finalize()>
pub fn MediaDrm::finalize(self : MediaDrm) -> Unit raise @JniRuntime.JniError {
  m_media_drm__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

let m_media_drm__get_crypto_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getCryptoSession", b"([BLjava/lang/String;Ljava/lang/String;)Landroid/media/MediaDrm$CryptoSession;", false)
/// Obtain a CryptoSession object which can be used to encrypt, decrypt, sign and verify messages or data using the session keys established for the session using methods `#getKeyRequest`
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getCryptoSession(byte[],%20java.lang.String,%20java.lang.String)>
pub fn MediaDrm::get_crypto_session(self : MediaDrm, session_id : @JniRuntime.JByteArray, cipher_algorithm : String, mac_algorithm : String) -> MediaDrm_CryptoSession? {
  let args = m_media_drm__get_crypto_session.borrow_args(3)
  let held0 = session_id.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, cipher_algorithm)
  args.set_string(2, mac_algorithm)
  let value = m_media_drm__get_crypto_session.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_drm__get_crypto_session.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(MediaDrm_CryptoSession::from_jobject(obj))
  }
}

let m_media_drm__get_key_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getKeyRequest", b"([B[BLjava/lang/String;ILjava/util/HashMap;)Landroid/media/MediaDrm$KeyRequest;", false)
/// A key request/response exchange occurs between the app and a license server to obtain or release keys used to decrypt encrypted content.
/// signature: ([B[BLjava/lang/String;ILjava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;)Landroid/media/MediaDrm$KeyRequest;
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getKeyRequest(byte[],%20byte[],%20java.lang.String,%20int,%20java.util.HashMap)>
pub fn[T : @JavaUtil.IsHashMap] MediaDrm::get_key_request(self : MediaDrm, scope : @JniRuntime.JByteArray, init : @JniRuntime.JByteArray?, mime_type : String?, key_type : Int, optional_parameters : T?) -> MediaDrm_KeyRequest raise @JniRuntime.JniError {
  let args = m_media_drm__get_key_request.borrow_args(5)
  let held0 = scope.as_jobject()
  args.set_obj(0, held0)
  let held1 = match init {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, mime_type)
  args.set_i32(3, key_type)
  let held4 = match optional_parameters {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_hash_map().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_media_drm__get_key_request.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_drm__get_key_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDrm_KeyRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDrm_KeyRequest::from_jobject(obj)
  }
}

let m_media_drm__get_offline_license_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getOfflineLicenseState", b"([B)I", false)
/// Request the state of an offline license.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getOfflineLicenseState(byte[])>
pub fn MediaDrm::get_offline_license_state(self : MediaDrm, key_set_id : @JniRuntime.JByteArray) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_drm__get_offline_license_state.invoke_i32_obj(self.0, key_set_id.as_jobject())
  value
}
pub fn MediaDrm::get_offline_license_state_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__get_playback_component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getPlaybackComponent", b"([B)Landroid/media/MediaDrm$PlaybackComponent;", false)
/// Obtain a `PlaybackComponent` associated with a DRM session.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getPlaybackComponent(byte[])>
pub fn MediaDrm::get_playback_component(self : MediaDrm, session_id : @JniRuntime.JByteArray) -> MediaDrm_PlaybackComponent? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_drm__get_playback_component.invoke_obj_obj(self.0, session_id.as_jobject())
  match value {
    None => None
    Some(obj) => Some(MediaDrm_PlaybackComponent::from_jobject(obj))
  }
}
pub fn MediaDrm::get_playback_component_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_media_drm__get_property_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getPropertyByteArray", b"(Ljava/lang/String;)[B", false)
/// Read a MediaDrm byte array property value, given the property name string.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getPropertyByteArray(java.lang.String)>
pub fn MediaDrm::get_property_byte_array(self : MediaDrm, property_name : String) -> @JniRuntime.JByteArray {
  let args = m_media_drm__get_property_byte_array.borrow_args(1)
  args.set_string(0, property_name)
  let value = m_media_drm__get_property_byte_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_drm__get_property_byte_array.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

let m_media_drm__get_property_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getPropertyString", b"(Ljava/lang/String;)Ljava/lang/String;", false)
/// Read a MediaDrm String property value, given the property name string.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getPropertyString(java.lang.String)>
pub fn MediaDrm::get_property_string(self : MediaDrm, property_name : String) -> String {
  let args = m_media_drm__get_property_string.borrow_args(1)
  args.set_string(0, property_name)
  let value = m_media_drm__get_property_string.invoke_string(self.0, args)
  args.drop_locals()
  m_media_drm__get_property_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

let m_media_drm__get_secure_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getSecureStop", b"([B)[B", false)
/// Access a specific secure stop given its secure stop ID.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getSecureStop(byte[])>
pub fn MediaDrm::get_secure_stop(self : MediaDrm, ssid : @JniRuntime.JByteArray) -> @JniRuntime.JByteArray {
  let value = m_media_drm__get_secure_stop.invoke_obj_obj(self.0, ssid.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

let m_media_drm__get_security_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getSecurityLevel", b"([B)I", false)
/// Return the current security level of a session.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getSecurityLevel(byte[])>
pub fn MediaDrm::get_security_level(self : MediaDrm, session_id : @JniRuntime.JByteArray) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_drm__get_security_level.invoke_i32_obj(self.0, session_id.as_jobject())
  value
}
pub fn MediaDrm::get_security_level_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__is_crypto_scheme_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"isCryptoSchemeSupported", b"(Ljava/util/UUID;)Z", true)
/// Query if the given scheme identified by its UUID is supported on this device.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#isCryptoSchemeSupported(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] MediaDrm::is_crypto_scheme_supported(uuid : T) -> Bool {
  let value = m_media_drm__is_crypto_scheme_supported.invoke_static_bool_obj(uuid.as_uuid().as_jobject())
  value
}

let m_media_drm__is_crypto_scheme_supported_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"isCryptoSchemeSupported", b"(Ljava/util/UUID;Ljava/lang/String;)Z", true)
/// Query if the given scheme identified by its UUID is supported on this device, and whether the DRM plugin is able to handle the media container format specified by mimeType.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#isCryptoSchemeSupported(java.util.UUID,%20java.lang.String)>
pub fn[T : @JavaUtil.IsUUID] MediaDrm::is_crypto_scheme_supported_string(uuid : T, mime_type : String) -> Bool {
  let args = m_media_drm__is_crypto_scheme_supported_string.borrow_args(2)
  let held0 = uuid.as_uuid().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type)
  let value = m_media_drm__is_crypto_scheme_supported_string.invoke_static_bool(args)
  args.drop_locals()
  m_media_drm__is_crypto_scheme_supported_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

let m_media_drm__is_crypto_scheme_supported_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"isCryptoSchemeSupported", b"(Ljava/util/UUID;Ljava/lang/String;I)Z", true)
/// Query if the given scheme identified by its UUID is supported on this device, and whether the DRM plugin is able to handle the media container format specified by mimeType at the requested security
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#isCryptoSchemeSupported(java.util.UUID,%20java.lang.String,%20int)>
pub fn[T : @JavaUtil.IsUUID] MediaDrm::is_crypto_scheme_supported_string_int(uuid : T, mime_type : String, security_level : Int) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_drm__is_crypto_scheme_supported_string_int.borrow_args(3)
  let held0 = uuid.as_uuid().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type)
  args.set_i32(2, security_level)
  let value = m_media_drm__is_crypto_scheme_supported_string_int.invoke_static_bool(args)
  args.drop_locals()
  m_media_drm__is_crypto_scheme_supported_string_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}
pub fn MediaDrm::is_crypto_scheme_supported_string_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__log_messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getLogMessages", b"()Ljava/util/List;", false)
/// Returns recent `LogMessage LogMessages` associated with this `MediaDrm` instance.
/// signature: ()Ljava/util/List<Landroid/media/MediaDrm$LogMessage;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getLogMessages()>
pub fn MediaDrm::log_messages(self : MediaDrm) -> @JavaUtil.List[MediaDrm_LogMessage] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_drm__log_messages.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}
pub fn MediaDrm::log_messages_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_media_drm__max_hdcp_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getMaxHdcpLevel", b"()I", false)
/// Return the maximum supported HDCP level.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getMaxHdcpLevel()>
pub fn MediaDrm::max_hdcp_level(self : MediaDrm) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_drm__max_hdcp_level.invoke_i32_0(self.0)
  value
}
pub fn MediaDrm::max_hdcp_level_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__max_security_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getMaxSecurityLevel", b"()I", true)
/// Returns a value that may be passed as a parameter to `#openSession(int)` requesting that the session be opened at the maximum security level of the device.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getMaxSecurityLevel()>
pub fn MediaDrm::max_security_level() -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_drm__max_security_level.invoke_static_i32_0()
  value
}
pub fn MediaDrm::max_security_level_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__max_session_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getMaxSessionCount", b"()I", false)
/// Return the maximum number of MediaDrm sessions that may be opened simultaneosly among all MediaDrm instances for the active DRM scheme.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getMaxSessionCount()>
pub fn MediaDrm::max_session_count(self : MediaDrm) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_drm__max_session_count.invoke_i32_0(self.0)
  value
}
pub fn MediaDrm::max_session_count_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getMetrics", b"()Landroid/os/PersistableBundle;", false)
/// Return Metrics data about the current MediaDrm instance.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getMetrics()>
pub fn MediaDrm::metrics(self : MediaDrm) -> @AndroidOs.PersistableBundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_drm__metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
  }
}
pub fn MediaDrm::metrics_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"<init>", b"(Ljava/util/UUID;)V", false)
/// Instantiate a MediaDrm object
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#MediaDrm(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] MediaDrm::new(uuid : T) -> MediaDrm raise @JniRuntime.JniError {
  let made = m_media_drm__new.invoke_new_obj(uuid.as_uuid().as_jobject())
  match made {
    Some(obj) => MediaDrm::from_jobject(obj)
    None => { @JniRuntime.check_jni()
      raise @JniRuntime.Missing }
  }
}

let m_media_drm__offline_license_key_set_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getOfflineLicenseKeySetIds", b"()Ljava/util/List;", false)
/// The keys in an offline license allow protected content to be played even if the device is not connected to a network.
/// signature: ()Ljava/util/List<[B>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getOfflineLicenseKeySetIds()>
pub fn MediaDrm::offline_license_key_set_ids(self : MediaDrm) -> @JavaUtil.List[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_drm__offline_license_key_set_ids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}
pub fn MediaDrm::offline_license_key_set_ids_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__open_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"openSession", b"()[B", false)
/// Open a new session with the MediaDrm object.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#openSession()>
pub fn MediaDrm::open_session(self : MediaDrm) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  let value = m_media_drm__open_session.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

let m_media_drm__open_session_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getOpenSessionCount", b"()I", false)
/// Return the number of MediaDrm sessions that are currently opened simultaneously among all MediaDrm instances for the active DRM scheme.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getOpenSessionCount()>
pub fn MediaDrm::open_session_count(self : MediaDrm) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_drm__open_session_count.invoke_i32_0(self.0)
  value
}
pub fn MediaDrm::open_session_count_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__open_session_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"openSession", b"(I)[B", false)
/// Open a new session at a requested security level.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#openSession(int)>
pub fn MediaDrm::open_session_int(self : MediaDrm, level : Int) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_drm__open_session_int.invoke_obj_i32(self.0, level)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}
pub fn MediaDrm::open_session_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__provide_key_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"provideKeyResponse", b"([B[B)[B", false)
/// A key response is received from the license server by the app, then it is provided to the MediaDrm instance using provideKeyResponse.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#provideKeyResponse(byte[],%20byte[])>
pub fn MediaDrm::provide_key_response(self : MediaDrm, scope : @JniRuntime.JByteArray, response : @JniRuntime.JByteArray) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let args = m_media_drm__provide_key_response.borrow_args(2)
  let held0 = scope.as_jobject()
  args.set_obj(0, held0)
  let held1 = response.as_jobject()
  args.set_obj(1, held1)
  let value = m_media_drm__provide_key_response.invoke_obj(self.0, args)
  m_media_drm__provide_key_response.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_media_drm__provide_provision_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"provideProvisionResponse", b"([B)V", false)
/// After a provision response is received by the app, it is provided to the MediaDrm instance using this method.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#provideProvisionResponse(byte[])>
pub fn MediaDrm::provide_provision_response(self : MediaDrm, response : @JniRuntime.JByteArray) -> Unit raise @JniRuntime.JniError {
  m_media_drm__provide_provision_response.invoke_void_obj(self.0, response.as_jobject())
  @JniRuntime.check_jni()
}

let m_media_drm__provision_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getProvisionRequest", b"()Landroid/media/MediaDrm$ProvisionRequest;", false)
/// A provision request/response exchange occurs between the app and a provisioning server to retrieve a device certificate.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getProvisionRequest()>
pub fn MediaDrm::provision_request(self : MediaDrm) -> MediaDrm_ProvisionRequest {
  let value = m_media_drm__provision_request.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDrm_ProvisionRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDrm_ProvisionRequest::from_jobject(obj)
  }
}

let m_media_drm__query_key_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"queryKeyStatus", b"([B)Ljava/util/HashMap;", false)
/// Request an informative description of the key status for the session.
/// signature: ([B)Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#queryKeyStatus(byte[])>
pub fn MediaDrm::query_key_status(self : MediaDrm, session_id : @JniRuntime.JByteArray) -> @JavaUtil.HashMap[@JavaLang.JString, @JavaLang.JString] {
  let value = m_media_drm__query_key_status.invoke_obj_obj(self.0, session_id.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.HashMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.HashMap::from_jobject(obj)
  }
}

let m_media_drm__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"release", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#release()>
pub fn MediaDrm::release(self : MediaDrm) -> Unit {
  m_media_drm__release.invoke_void_0(self.0)
}

let m_media_drm__release_all_secure_stops : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"releaseAllSecureStops", b"()V", false)
/// Remove all secure stops without requiring a secure stop release message from the license server.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#releaseAllSecureStops()>
pub fn MediaDrm::release_all_secure_stops(self : MediaDrm) -> Unit {
  m_media_drm__release_all_secure_stops.invoke_void_0(self.0)
}

let m_media_drm__release_secure_stops : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"releaseSecureStops", b"([B)V", false)
/// Process the secure stop server response message ssRelease.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#releaseSecureStops(byte[])>
pub fn MediaDrm::release_secure_stops(self : MediaDrm, ss_release : @JniRuntime.JByteArray) -> Unit {
  m_media_drm__release_secure_stops.invoke_void_obj(self.0, ss_release.as_jobject())
}

let m_media_drm__remove_all_secure_stops : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"removeAllSecureStops", b"()V", false)
/// Remove all secure stops without requiring a secure stop release message from the license server.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#removeAllSecureStops()>
pub fn MediaDrm::remove_all_secure_stops(self : MediaDrm) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_drm__remove_all_secure_stops.invoke_void_0(self.0)
}
pub fn MediaDrm::remove_all_secure_stops_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__remove_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"removeKeys", b"([B)V", false)
/// Remove the current keys from a session.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#removeKeys(byte[])>
pub fn MediaDrm::remove_keys(self : MediaDrm, session_id : @JniRuntime.JByteArray) -> Unit {
  m_media_drm__remove_keys.invoke_void_obj(self.0, session_id.as_jobject())
}

let m_media_drm__remove_offline_license : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"removeOfflineLicense", b"([B)V", false)
/// Normally offline licenses are released using a key request/response exchange using `#getKeyRequest` where the key type is KEY_TYPE_RELEASE, followed by `#provideKeyResponse`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#removeOfflineLicense(byte[])>
pub fn MediaDrm::remove_offline_license(self : MediaDrm, key_set_id : @JniRuntime.JByteArray) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_drm__remove_offline_license.invoke_void_obj(self.0, key_set_id.as_jobject())
}
pub fn MediaDrm::remove_offline_license_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__remove_secure_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"removeSecureStop", b"([B)V", false)
/// Remove a specific secure stop without requiring a secure stop release message from the license server.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#removeSecureStop(byte[])>
pub fn MediaDrm::remove_secure_stop(self : MediaDrm, ssid : @JniRuntime.JByteArray) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_drm__remove_secure_stop.invoke_void_obj(self.0, ssid.as_jobject())
}
pub fn MediaDrm::remove_secure_stop_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__requires_secure_decoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"requiresSecureDecoder", b"(Ljava/lang/String;)Z", false)
/// Query if the crypto scheme requires the use of a secure decoder to decode data of the given mime type at the default security level.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#requiresSecureDecoder(java.lang.String)>
pub fn MediaDrm::requires_secure_decoder(self : MediaDrm, mime : String) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_media_drm__requires_secure_decoder.borrow_args(1)
  args.set_string(0, mime)
  let value = m_media_drm__requires_secure_decoder.invoke_bool(self.0, args)
  args.drop_locals()
  m_media_drm__requires_secure_decoder.release_args()
  value
}
pub fn MediaDrm::requires_secure_decoder_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_media_drm__requires_secure_decoder_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"requiresSecureDecoder", b"(Ljava/lang/String;I)Z", false)
/// Query if the crypto scheme requires the use of a secure decoder to decode data of the given mime type at the given security level.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#requiresSecureDecoder(java.lang.String,%20int)>
pub fn MediaDrm::requires_secure_decoder_int(self : MediaDrm, mime : String, level : Int) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_media_drm__requires_secure_decoder_int.borrow_args(2)
  args.set_string(0, mime)
  args.set_i32(1, level)
  let value = m_media_drm__requires_secure_decoder_int.invoke_bool(self.0, args)
  args.drop_locals()
  m_media_drm__requires_secure_decoder_int.release_args()
  value
}
pub fn MediaDrm::requires_secure_decoder_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_media_drm__restore_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"restoreKeys", b"([B[B)V", false)
/// Restore persisted offline keys into a new session.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#restoreKeys(byte[],%20byte[])>
pub fn MediaDrm::restore_keys(self : MediaDrm, session_id : @JniRuntime.JByteArray, key_set_id : @JniRuntime.JByteArray) -> Unit {
  let args = m_media_drm__restore_keys.borrow_args(2)
  let held0 = session_id.as_jobject()
  args.set_obj(0, held0)
  let held1 = key_set_id.as_jobject()
  args.set_obj(1, held1)
  m_media_drm__restore_keys.invoke_void(self.0, args)
  m_media_drm__restore_keys.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_media_drm__secure_stop_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getSecureStopIds", b"()Ljava/util/List;", false)
/// Return a list of all secure stop IDs currently in persistent memory.
/// signature: ()Ljava/util/List<[B>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getSecureStopIds()>
pub fn MediaDrm::secure_stop_ids(self : MediaDrm) -> @JavaUtil.List[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_drm__secure_stop_ids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}
pub fn MediaDrm::secure_stop_ids_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_media_drm__secure_stops : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getSecureStops", b"()Ljava/util/List;", false)
/// Secure stops are a way to enforce limits on the number of concurrent streams per subscriber across devices.
/// signature: ()Ljava/util/List<[B>;
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getSecureStops()>
pub fn MediaDrm::secure_stops(self : MediaDrm) -> @JavaUtil.List[@JniRuntime.JObject] {
  let value = m_media_drm__secure_stops.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

let m_media_drm__set_on_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setOnEventListener", b"(Landroid/media/MediaDrm$OnEventListener;)V", false)
/// Register a callback to be invoked when an event occurs
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setOnEventListener(android.media.MediaDrm.OnEventListener)>
pub fn[T : IsMediaDrm_OnEventListener] MediaDrm::set_on_event_listener(self : MediaDrm, listener : T?) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_drm_on_event_listener().as_jobject()
  }
  m_media_drm__set_on_event_listener.invoke_void_obj(self.0, held0)
}

let m_media_drm__set_on_event_listener_executor_on_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setOnEventListener", b"(Ljava/util/concurrent/Executor;Landroid/media/MediaDrm$OnEventListener;)V", false)
/// Register a callback to be invoked when an event occurs
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setOnEventListener(java.util.concurrent.Executor,%20android.media.MediaDrm.OnEventListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsMediaDrm_OnEventListener] MediaDrm::set_on_event_listener_executor_on_event_listener(self : MediaDrm, executor : T0, listener : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_drm__set_on_event_listener_executor_on_event_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_media_drm_on_event_listener().as_jobject()
  args.set_obj(1, held1)
  m_media_drm__set_on_event_listener_executor_on_event_listener.invoke_void(self.0, args)
  m_media_drm__set_on_event_listener_executor_on_event_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaDrm::set_on_event_listener_executor_on_event_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__set_on_event_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setOnEventListener", b"(Landroid/media/MediaDrm$OnEventListener;Landroid/os/Handler;)V", false)
/// Register a callback to be invoked when an event occurs
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setOnEventListener(android.media.MediaDrm.OnEventListener,%20android.os.Handler)>
pub fn[T0 : IsMediaDrm_OnEventListener, T1 : @AndroidOs.IsHandler] MediaDrm::set_on_event_listener_handler(self : MediaDrm, listener : T0?, handler : T1?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_drm__set_on_event_listener_handler.borrow_args(2)
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_drm_on_event_listener().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_drm__set_on_event_listener_handler.invoke_void(self.0, args)
  m_media_drm__set_on_event_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaDrm::set_on_event_listener_handler_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__set_on_expiration_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setOnExpirationUpdateListener", b"(Landroid/media/MediaDrm$OnExpirationUpdateListener;Landroid/os/Handler;)V", false)
/// Register a callback to be invoked when a session expiration update occurs.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setOnExpirationUpdateListener(android.media.MediaDrm.OnExpirationUpdateListener,%20android.os.Handler)>
pub fn[T0 : IsMediaDrm_OnExpirationUpdateListener, T1 : @AndroidOs.IsHandler] MediaDrm::set_on_expiration_update_listener(self : MediaDrm, listener : T0?, handler : T1?) -> Unit {
  let args = m_media_drm__set_on_expiration_update_listener.borrow_args(2)
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_drm_on_expiration_update_listener().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_drm__set_on_expiration_update_listener.invoke_void(self.0, args)
  m_media_drm__set_on_expiration_update_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_media_drm__set_on_expiration_update_listener_executor_on_expiration_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setOnExpirationUpdateListener", b"(Ljava/util/concurrent/Executor;Landroid/media/MediaDrm$OnExpirationUpdateListener;)V", false)
/// Register a callback to be invoked when a session expiration update occurs.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setOnExpirationUpdateListener(java.util.concurrent.Executor,%20android.media.MediaDrm.OnExpirationUpdateListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsMediaDrm_OnExpirationUpdateListener] MediaDrm::set_on_expiration_update_listener_executor_on_expiration_update_listener(self : MediaDrm, executor : T0, listener : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_drm__set_on_expiration_update_listener_executor_on_expiration_update_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_media_drm_on_expiration_update_listener().as_jobject()
  args.set_obj(1, held1)
  m_media_drm__set_on_expiration_update_listener_executor_on_expiration_update_listener.invoke_void(self.0, args)
  m_media_drm__set_on_expiration_update_listener_executor_on_expiration_update_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaDrm::set_on_expiration_update_listener_executor_on_expiration_update_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__set_on_key_status_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setOnKeyStatusChangeListener", b"(Landroid/media/MediaDrm$OnKeyStatusChangeListener;Landroid/os/Handler;)V", false)
/// Register a callback to be invoked when the state of keys in a session change, e.g.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setOnKeyStatusChangeListener(android.media.MediaDrm.OnKeyStatusChangeListener,%20android.os.Handler)>
pub fn[T0 : IsMediaDrm_OnKeyStatusChangeListener, T1 : @AndroidOs.IsHandler] MediaDrm::set_on_key_status_change_listener(self : MediaDrm, listener : T0?, handler : T1?) -> Unit {
  let args = m_media_drm__set_on_key_status_change_listener.borrow_args(2)
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_drm_on_key_status_change_listener().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_drm__set_on_key_status_change_listener.invoke_void(self.0, args)
  m_media_drm__set_on_key_status_change_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_media_drm__set_on_key_status_change_listener_executor_on_key_status_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setOnKeyStatusChangeListener", b"(Ljava/util/concurrent/Executor;Landroid/media/MediaDrm$OnKeyStatusChangeListener;)V", false)
/// Register a callback to be invoked when the state of keys in a session change.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setOnKeyStatusChangeListener(java.util.concurrent.Executor,%20android.media.MediaDrm.OnKeyStatusChangeListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsMediaDrm_OnKeyStatusChangeListener] MediaDrm::set_on_key_status_change_listener_executor_on_key_status_change_listener(self : MediaDrm, executor : T0, listener : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_drm__set_on_key_status_change_listener_executor_on_key_status_change_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_media_drm_on_key_status_change_listener().as_jobject()
  args.set_obj(1, held1)
  m_media_drm__set_on_key_status_change_listener_executor_on_key_status_change_listener.invoke_void(self.0, args)
  m_media_drm__set_on_key_status_change_listener_executor_on_key_status_change_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaDrm::set_on_key_status_change_listener_executor_on_key_status_change_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__set_on_session_lost_state_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setOnSessionLostStateListener", b"(Landroid/media/MediaDrm$OnSessionLostStateListener;Landroid/os/Handler;)V", false)
/// Register a callback to be invoked when session state has been lost.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setOnSessionLostStateListener(android.media.MediaDrm.OnSessionLostStateListener,%20android.os.Handler)>
pub fn[T0 : IsMediaDrm_OnSessionLostStateListener, T1 : @AndroidOs.IsHandler] MediaDrm::set_on_session_lost_state_listener(self : MediaDrm, listener : T0?, handler : T1?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_drm__set_on_session_lost_state_listener.borrow_args(2)
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_drm_on_session_lost_state_listener().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_drm__set_on_session_lost_state_listener.invoke_void(self.0, args)
  m_media_drm__set_on_session_lost_state_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaDrm::set_on_session_lost_state_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__set_on_session_lost_state_listener_executor_on_session_lost_state_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setOnSessionLostStateListener", b"(Ljava/util/concurrent/Executor;Landroid/media/MediaDrm$OnSessionLostStateListener;)V", false)
/// Register a callback to be invoked when session state has been lost.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setOnSessionLostStateListener(java.util.concurrent.Executor,%20android.media.MediaDrm.OnSessionLostStateListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsMediaDrm_OnSessionLostStateListener] MediaDrm::set_on_session_lost_state_listener_executor_on_session_lost_state_listener(self : MediaDrm, executor : T0, listener : T1?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_drm__set_on_session_lost_state_listener_executor_on_session_lost_state_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_drm_on_session_lost_state_listener().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_drm__set_on_session_lost_state_listener_executor_on_session_lost_state_listener.invoke_void(self.0, args)
  m_media_drm__set_on_session_lost_state_listener_executor_on_session_lost_state_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaDrm::set_on_session_lost_state_listener_executor_on_session_lost_state_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_drm__set_property_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setPropertyByteArray", b"(Ljava/lang/String;[B)V", false)
/// Set a MediaDrm byte array property value, given the property name string and new value for the property.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setPropertyByteArray(java.lang.String,%20byte[])>
pub fn MediaDrm::set_property_byte_array(self : MediaDrm, property_name : String, value : @JniRuntime.JByteArray) -> Unit {
  let args = m_media_drm__set_property_byte_array.borrow_args(2)
  args.set_string(0, property_name)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  m_media_drm__set_property_byte_array.invoke_void(self.0, args)
  args.drop_locals()
  m_media_drm__set_property_byte_array.release_args()
  @JniRuntime.keepalive(held1)
}

let m_media_drm__set_property_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"setPropertyString", b"(Ljava/lang/String;Ljava/lang/String;)V", false)
/// Set a MediaDrm String property value, given the property name string and new value for the property.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#setPropertyString(java.lang.String,%20java.lang.String)>
pub fn MediaDrm::set_property_string(self : MediaDrm, property_name : String, value : String) -> Unit {
  let args = m_media_drm__set_property_string.borrow_args(2)
  args.set_string(0, property_name)
  args.set_string(1, value)
  m_media_drm__set_property_string.invoke_void(self.0, args)
  args.drop_locals()
  m_media_drm__set_property_string.release_args()
}

let m_media_drm__supported_crypto_schemes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaDrm", b"getSupportedCryptoSchemes", b"()Ljava/util/List;", true)
/// signature: ()Ljava/util/List<Ljava/util/UUID;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm#getSupportedCryptoSchemes()>
pub fn MediaDrm::supported_crypto_schemes() -> @JavaUtil.List[@JavaUtil.UUID] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_drm__supported_crypto_schemes.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}
pub fn MediaDrm::supported_crypto_schemes_available() -> Bool {
  @JniRuntime.api_available(30)
}

pub fn[T : @JniRuntime.JavaObject] MediaDrm::cast(obj : T) -> MediaDrm? {
  @JniRuntime.cast(obj.as_jobject())
}

