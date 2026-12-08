///|
/// Interface for an `Activity` to interact with the user through voice.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor>
/// java: android.app.VoiceInteractor
pub struct VoiceInteractor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor with fn from_jobject(obj) {
  VoiceInteractor(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor with fn static_class_name() {
  Some(b"android/app/VoiceInteractor")
}

///|
pub impl Eq for VoiceInteractor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoiceInteractor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoiceInteractor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoiceInteractor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoiceInteractor with Eq::{equal, not_equal}

///|
pub extend VoiceInteractor with Hash::{hash_combine, hash}

///|
pub extend VoiceInteractor with Show::{output, to_string}

///|
pub impl @debug.Debug for VoiceInteractor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VoiceInteractor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoiceInteractor with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoiceInteractor {
  fn as_voice_interactor(Self) -> VoiceInteractor
}

///|
pub impl IsVoiceInteractor for VoiceInteractor with fn as_voice_interactor(self) {
  self
}

///|
pub extend VoiceInteractor with IsVoiceInteractor::{as_voice_interactor}

///|
pub impl @JavaLang.IsObject for VoiceInteractor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoiceInteractor with @JavaLang.IsObject::{as_object}

///|
let m_voice_interactor__active_requests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor", b"getActiveRequests", b"()[Landroid/app/VoiceInteractor$Request;",
  false,
)

///|
/// Return all currently active requests.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor#getActiveRequests()>
pub fn VoiceInteractor::active_requests(
  self : VoiceInteractor,
) -> @JniRuntime.JObjectArray[VoiceInteractor_Request]? {
  let value = m_voice_interactor__active_requests.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_voice_interactor__get_active_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor", b"getActiveRequest", b"(Ljava/lang/String;)Landroid/app/VoiceInteractor$Request;",
  false,
)

///|
/// Return any currently active request that was submitted with the given name.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor#getActiveRequest(java.lang.String)>
pub fn VoiceInteractor::get_active_request(
  self : VoiceInteractor,
  name : String,
) -> VoiceInteractor_Request? {
  let args = m_voice_interactor__get_active_request.borrow_args(1)
  args.set_string(0, name)
  let value = m_voice_interactor__get_active_request.invoke_obj(self.0, args)
  args.drop_locals()
  m_voice_interactor__get_active_request.release_args()
  match value {
    None => None
    Some(obj) => Some(VoiceInteractor_Request::from_jobject(obj))
  }
}

///|
let m_voice_interactor__is_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor", b"isDestroyed", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor#isDestroyed()>
pub fn VoiceInteractor::is_destroyed(
  self : VoiceInteractor,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_voice_interactor__is_destroyed.invoke_bool_0(self.0)
  value
}

///|
pub fn VoiceInteractor::is_destroyed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_voice_interactor__notify_direct_actions_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor", b"notifyDirectActionsChanged", b"()V", false,
)

///|
/// Notifies the assist framework that the direct actions supported by the app changed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor#notifyDirectActionsChanged()>
pub fn VoiceInteractor::notify_direct_actions_changed(
  self : VoiceInteractor,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_voice_interactor__notify_direct_actions_changed.invoke_void_0(self.0)
}

///|
pub fn VoiceInteractor::notify_direct_actions_changed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_voice_interactor__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor", b"getPackageName", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor#getPackageName()>
pub fn VoiceInteractor::package_name(
  self : VoiceInteractor,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_voice_interactor__package_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn VoiceInteractor::package_name_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_voice_interactor__register_on_destroyed_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor", b"registerOnDestroyedCallback", b"(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Z",
  false,
)

///|
/// Registers a callback to be called when the VoiceInteractor is destroyed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor#registerOnDestroyedCallback(java.util.concurrent.Executor,%20java.lang.Runnable)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaLang.IsRunnable] VoiceInteractor::register_on_destroyed_callback(
  self : VoiceInteractor,
  executor : T0,
  callback : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_voice_interactor__register_on_destroyed_callback.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_runnable().as_jobject()
  args.set_obj(1, held1)
  let value = m_voice_interactor__register_on_destroyed_callback.invoke_bool(
    self.0,
    args,
  )
  m_voice_interactor__register_on_destroyed_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn VoiceInteractor::register_on_destroyed_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_voice_interactor__submit_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor", b"submitRequest", b"(Landroid/app/VoiceInteractor$Request;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor#submitRequest(android.app.VoiceInteractor.Request)>
pub fn[T : IsVoiceInteractor_Request] VoiceInteractor::submit_request(
  self : VoiceInteractor,
  request : T,
) -> Bool {
  let value = m_voice_interactor__submit_request.invoke_bool_obj(
    self.0,
    request.as_voice_interactor_request().as_jobject(),
  )
  value
}

///|
let m_voice_interactor__submit_request_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor", b"submitRequest", b"(Landroid/app/VoiceInteractor$Request;Ljava/lang/String;)Z",
  false,
)

///|
/// Submit a new `Request` to the voice interaction service.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor#submitRequest(android.app.VoiceInteractor.Request,%20java.lang.String)>
pub fn[T : IsVoiceInteractor_Request] VoiceInteractor::submit_request_string(
  self : VoiceInteractor,
  request : T,
  name : String,
) -> Bool {
  let args = m_voice_interactor__submit_request_string.borrow_args(2)
  let held0 = request.as_voice_interactor_request().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_voice_interactor__submit_request_string.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_voice_interactor__submit_request_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_voice_interactor__supports_commands : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor", b"supportsCommands", b"([Ljava/lang/String;)[Z",
  false,
)

///|
/// Queries the supported commands available from the VoiceInteractionService.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor#supportsCommands(java.lang.String[])>
pub fn VoiceInteractor::supports_commands(
  self : VoiceInteractor,
  commands : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @JniRuntime.JBooleanArray? {
  let value = m_voice_interactor__supports_commands.invoke_obj_obj(
    self.0,
    commands.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JBooleanArray::from_jobject(obj))
  }
}

///|
let m_voice_interactor__unregister_on_destroyed_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor", b"unregisterOnDestroyedCallback", b"(Ljava/lang/Runnable;)Z",
  false,
)

///|
/// Unregisters a previously registered onDestroy callback
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor#unregisterOnDestroyedCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] VoiceInteractor::unregister_on_destroyed_callback(
  self : VoiceInteractor,
  callback : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_voice_interactor__unregister_on_destroyed_callback.invoke_bool_obj(
    self.0,
    callback.as_runnable().as_jobject(),
  )
  value
}

///|
pub fn VoiceInteractor::unregister_on_destroyed_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] VoiceInteractor::cast(
  obj : T,
) -> VoiceInteractor? {
  @JniRuntime.cast(obj.as_jobject())
}
