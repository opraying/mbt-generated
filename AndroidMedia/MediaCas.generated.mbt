///|
/// MediaCas can be used to obtain keys for descrambling protected media streams, in conjunction with `android.media.MediaDescrambler`.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas>
/// java: android.media.MediaCas
pub struct MediaCas(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCas with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCas with fn from_jobject(obj) {
  MediaCas(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCas with fn static_class_name() {
  Some(b"android/media/MediaCas")
}

///|
pub impl Eq for MediaCas with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCas with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCas with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCas with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCas with Eq::{equal, not_equal}

///|
pub extend MediaCas with Hash::{hash_combine, hash}

///|
pub extend MediaCas with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCas with fn to_repr(self) {
  @debug.Repr::opaque_("MediaCas", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaCas with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCas {
  fn as_media_cas(Self) -> MediaCas
}

///|
pub impl IsMediaCas for MediaCas with fn as_media_cas(self) {
  self
}

///|
pub extend MediaCas with IsMediaCas::{as_media_cas}

///|
pub impl @JavaLang.IsAutoCloseable for MediaCas with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MediaCas with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for MediaCas with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCas with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#PLUGIN_STATUS_PHYSICAL_MODULE_CHANGED>
pub const MediaCas_PLUGIN_STATUS_PHYSICAL_MODULE_CHANGED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#PLUGIN_STATUS_SESSION_NUMBER_CHANGED>
pub const MediaCas_PLUGIN_STATUS_SESSION_NUMBER_CHANGED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_AES128>
pub const MediaCas_SCRAMBLING_MODE_AES128 : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_AES_CBC>
pub const MediaCas_SCRAMBLING_MODE_AES_CBC : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_AES_ECB>
pub const MediaCas_SCRAMBLING_MODE_AES_ECB : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_AES_SCTE52>
pub const MediaCas_SCRAMBLING_MODE_AES_SCTE52 : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_DVB_CISSA_V1>
pub const MediaCas_SCRAMBLING_MODE_DVB_CISSA_V1 : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_DVB_CSA1>
pub const MediaCas_SCRAMBLING_MODE_DVB_CSA1 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_DVB_CSA2>
pub const MediaCas_SCRAMBLING_MODE_DVB_CSA2 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_DVB_CSA3_ENHANCE>
pub const MediaCas_SCRAMBLING_MODE_DVB_CSA3_ENHANCE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_DVB_CSA3_MINIMAL>
pub const MediaCas_SCRAMBLING_MODE_DVB_CSA3_MINIMAL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_DVB_CSA3_STANDARD>
pub const MediaCas_SCRAMBLING_MODE_DVB_CSA3_STANDARD : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_DVB_IDSA>
pub const MediaCas_SCRAMBLING_MODE_DVB_IDSA : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_MULTI2>
pub const MediaCas_SCRAMBLING_MODE_MULTI2 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_RESERVED>
pub const MediaCas_SCRAMBLING_MODE_RESERVED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_TDES_ECB>
pub const MediaCas_SCRAMBLING_MODE_TDES_ECB : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SCRAMBLING_MODE_TDES_SCTE52>
pub const MediaCas_SCRAMBLING_MODE_TDES_SCTE52 : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SESSION_USAGE_LIVE>
pub const MediaCas_SESSION_USAGE_LIVE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SESSION_USAGE_PLAYBACK>
pub const MediaCas_SESSION_USAGE_PLAYBACK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SESSION_USAGE_RECORD>
pub const MediaCas_SESSION_USAGE_RECORD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#SESSION_USAGE_TIMESHIFT>
pub const MediaCas_SESSION_USAGE_TIMESHIFT : Int32 = 3

///|
let m_media_cas__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#close()>
pub fn MediaCas::close(self : MediaCas) -> Unit {
  m_media_cas__close.invoke_void_0(self.0)
}

///|
let m_media_cas__enumerate_plugins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"enumeratePlugins", b"()[Landroid/media/MediaCas$PluginDescriptor;",
  true,
)

///|
/// List all available CA plugins on the device.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#enumeratePlugins()>
pub fn MediaCas::enumerate_plugins() -> @JniRuntime.JObjectArray[
  MediaCas_PluginDescriptor,
]? {
  let value = m_media_cas__enumerate_plugins.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_media_cas__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#finalize()>
pub fn MediaCas::finalize(self : MediaCas) -> Unit {
  m_media_cas__finalize.invoke_void_0(self.0)
}

///|
let m_media_cas__is_system_id_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"isSystemIdSupported", b"(I)Z", true,
)

///|
/// Query if a certain CA system is supported on this device.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#isSystemIdSupported(int)>
pub fn MediaCas::is_system_id_supported(ca_system_id : Int32) -> Bool {
  let args = m_media_cas__is_system_id_supported.borrow_args(1)
  args.set_i32(0, ca_system_id)
  let value = m_media_cas__is_system_id_supported.invoke_static_bool(args)
  m_media_cas__is_system_id_supported.release_args()
  value
}

///|
let m_media_cas__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"<init>", b"(I)V", false,
)

///|
/// Instantiate a CA system of the specified system id.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#MediaCas(int)>
pub fn MediaCas::new(
  cas_system_id : Int32,
) -> MediaCas raise @JniRuntime.JniError {
  let made = m_media_cas__new.invoke_new_i32(cas_system_id)
  match made {
    Some(obj) => MediaCas::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_media_cas__new_context_int_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"<init>", b"(Landroid/content/Context;ILjava/lang/String;I)V",
  false,
)

///|
/// Instantiate a CA system of the specified system id.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#MediaCas(android.content.Context,%20int,%20java.lang.String,%20int)>
pub fn[T : @AndroidContent.IsContext] MediaCas::new_context_int_string_int(
  context : T,
  cas_system_id : Int32,
  tv_input_service_session_id : String?,
  priority_hint : Int32,
) -> MediaCas raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_cas__new_context_int_string_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, cas_system_id)
  args.set_string_opt(2, tv_input_service_session_id)
  args.set_i32(3, priority_hint)
  let made = m_media_cas__new_context_int_string_int.invoke_new(args)
  args.drop_locals()
  m_media_cas__new_context_int_string_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => MediaCas::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn MediaCas::new_context_int_string_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_cas__new_context_int_string_int_handler_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"<init>", b"(Landroid/content/Context;ILjava/lang/String;ILandroid/os/Handler;Landroid/media/MediaCas$EventListener;)V",
  false,
)

///|
/// Instantiate a CA system of the specified system id with EvenListener.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#MediaCas(android.content.Context,%20int,%20java.lang.String,%20int,%20android.os.Handler,%20android.media.MediaCas.EventListener)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T4 : @AndroidOs.IsHandler,
  T5 : IsMediaCas_EventListener,
] MediaCas::new_context_int_string_int_handler_event_listener(
  context : T0,
  cas_system_id : Int32,
  tv_input_service_session_id : String?,
  priority_hint : Int32,
  handler : T4?,
  listener : T5?,
) -> MediaCas raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_media_cas__new_context_int_string_int_handler_event_listener.borrow_args(
    6,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, cas_system_id)
  args.set_string_opt(2, tv_input_service_session_id)
  args.set_i32(3, priority_hint)
  let held4 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_cas_event_listener().as_jobject()
  }
  args.set_obj(5, held5)
  let made = m_media_cas__new_context_int_string_int_handler_event_listener.invoke_new(
    args,
  )
  args.drop_locals()
  m_media_cas__new_context_int_string_int_handler_event_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => MediaCas::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn MediaCas::new_context_int_string_int_handler_event_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_cas__open_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"openSession", b"()Landroid/media/MediaCas$Session;",
  false,
)

///|
/// Open a session to descramble one or more streams scrambled by the conditional access system.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#openSession()>
pub fn MediaCas::open_session(
  self : MediaCas,
) -> MediaCas_Session? raise @JniRuntime.JniError {
  let value = m_media_cas__open_session.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(MediaCas_Session::from_jobject(obj))
  }
}

///|
let m_media_cas__open_session_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"openSession", b"(II)Landroid/media/MediaCas$Session;",
  false,
)

///|
/// Open a session with usage and scrambling information, so that descrambler can be configured to descramble one or more streams scrambled by the conditional access system.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#openSession(int,%20int)>
pub fn MediaCas::open_session_int_int(
  self : MediaCas,
  session_usage : Int32,
  scrambling_mode : Int32,
) -> MediaCas_Session? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_cas__open_session_int_int.invoke_obj_i32_i32(
    self.0,
    session_usage,
    scrambling_mode,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(MediaCas_Session::from_jobject(obj))
  }
}

///|
pub fn MediaCas::open_session_int_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_cas__process_emm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"processEmm", b"([B)V", false,
)

///|
/// Send a received EMM packet to the CA system.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#processEmm(byte[])>
pub fn MediaCas::process_emm(
  self : MediaCas,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_media_cas__process_emm.invoke_void_obj(self.0, data.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_media_cas__process_emm_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"processEmm", b"([BII)V", false,
)

///|
/// Send a received EMM packet to the CA system.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#processEmm(byte[],%20int,%20int)>
pub fn MediaCas::process_emm_int_int(
  self : MediaCas,
  data : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_media_cas__process_emm_int_int.invoke_void_obj_i32_i32(
    self.0,
    data.as_jobject(),
    offset,
    length,
  )
  @JniRuntime.check_jni()
}

///|
let m_media_cas__provision : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"provision", b"(Ljava/lang/String;)V", false,
)

///|
/// Initiate a provisioning operation for a CA system.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#provision(java.lang.String)>
pub fn MediaCas::provision(
  self : MediaCas,
  provision_string : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_cas__provision.borrow_args(1)
  args.set_string(0, provision_string)
  m_media_cas__provision.invoke_void(self.0, args)
  args.drop_locals()
  m_media_cas__provision.release_args()
  @JniRuntime.check_jni()
}

///|
let m_media_cas__refresh_entitlements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"refreshEntitlements", b"(I[B)V", false,
)

///|
/// Notify the CA system to refresh entitlement keys.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#refreshEntitlements(int,%20byte[])>
pub fn MediaCas::refresh_entitlements(
  self : MediaCas,
  refresh_type : Int32,
  refresh_data : @JniRuntime.JByteArray?,
) -> Unit raise @JniRuntime.JniError {
  let held1 = match refresh_data {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_media_cas__refresh_entitlements.invoke_void_i32_obj(
    self.0,
    refresh_type,
    held1,
  )
  @JniRuntime.check_jni()
}

///|
let m_media_cas__send_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"sendEvent", b"(II[B)V", false,
)

///|
/// Send an event to a CA system.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#sendEvent(int,%20int,%20byte[])>
pub fn MediaCas::send_event(
  self : MediaCas,
  event : Int32,
  arg : Int32,
  data : @JniRuntime.JByteArray?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_cas__send_event.borrow_args(3)
  args.set_i32(0, event)
  args.set_i32(1, arg)
  let held2 = match data {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  m_media_cas__send_event.invoke_void(self.0, args)
  m_media_cas__send_event.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_media_cas__set_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"setEventListener", b"(Landroid/media/MediaCas$EventListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Set an event listener to receive notifications from the MediaCas instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#setEventListener(android.media.MediaCas.EventListener,%20android.os.Handler)>
pub fn[T0 : IsMediaCas_EventListener, T1 : @AndroidOs.IsHandler] MediaCas::set_event_listener(
  self : MediaCas,
  listener : T0?,
  handler : T1?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_cas_event_listener().as_jobject()
  }
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_media_cas__set_event_listener.invoke_void_obj_obj(self.0, held0, held1)
}

///|
let m_media_cas__set_private_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas", b"setPrivateData", b"([B)V", false,
)

///|
/// Send the private data for the CA system.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas#setPrivateData(byte[])>
pub fn MediaCas::set_private_data(
  self : MediaCas,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_media_cas__set_private_data.invoke_void_obj(self.0, data.as_jobject())
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCas::cast(obj : T) -> MediaCas? {
  @JniRuntime.cast(obj.as_jobject())
}
