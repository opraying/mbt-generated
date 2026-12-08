///|
/// Base class for voice interaction requests that can be submitted to the interactor.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request>
/// java: android.app.VoiceInteractor$Request
pub struct VoiceInteractor_Request(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_Request with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_Request with fn from_jobject(
  obj,
) {
  VoiceInteractor_Request(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_Request with fn static_class_name() {
  Some(b"android/app/VoiceInteractor$Request")
}

///|
pub impl Eq for VoiceInteractor_Request with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoiceInteractor_Request with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoiceInteractor_Request with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoiceInteractor_Request with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoiceInteractor_Request with Eq::{equal, not_equal}

///|
pub extend VoiceInteractor_Request with Hash::{hash_combine, hash}

///|
pub extend VoiceInteractor_Request with Show::{output, to_string}

///|
pub impl @debug.Debug for VoiceInteractor_Request with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VoiceInteractor_Request",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoiceInteractor_Request with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoiceInteractor_Request {
  fn as_voice_interactor_request(Self) -> VoiceInteractor_Request
}

///|
pub impl IsVoiceInteractor_Request for VoiceInteractor_Request with fn as_voice_interactor_request(
  self,
) {
  self
}

///|
pub extend VoiceInteractor_Request with IsVoiceInteractor_Request::{
  as_voice_interactor_request,
}

///|
pub impl @JavaLang.IsObject for VoiceInteractor_Request with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_Request with @JavaLang.IsObject::{as_object}

///|
let m_voice_interactor_request__activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Request", b"getActivity", b"()Landroid/app/Activity;",
  false,
)

///|
/// Return the current `Activity` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getActivity()>
pub fn VoiceInteractor_Request::activity(
  self : VoiceInteractor_Request,
) -> Activity? {
  let value = m_voice_interactor_request__activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_voice_interactor_request__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Request", b"cancel", b"()V", false,
)

///|
/// Cancel this active request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#cancel()>
pub fn VoiceInteractor_Request::cancel(self : VoiceInteractor_Request) -> Unit {
  m_voice_interactor_request__cancel.invoke_void_0(self.0)
}

///|
let m_voice_interactor_request__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Request", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Return the current `Context` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getContext()>
pub fn VoiceInteractor_Request::context(
  self : VoiceInteractor_Request,
) -> @AndroidContent.Context? {
  let value = m_voice_interactor_request__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_voice_interactor_request__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Request", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Return the name this request was submitted through `#submitRequest(android.app.VoiceInteractor.Request, String)`.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getName()>
pub fn VoiceInteractor_Request::name(self : VoiceInteractor_Request) -> String? {
  let value = m_voice_interactor_request__name.invoke_string_0(self.0)
  value
}

///|
let m_voice_interactor_request__on_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Request", b"onAttached", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// The request is now attached to an activity, or being re-attached to a new activity after a configuration change.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onAttached(android.app.Activity)>
pub fn[T : IsActivity] VoiceInteractor_Request::on_attached(
  self : VoiceInteractor_Request,
  activity : T,
) -> Unit {
  m_voice_interactor_request__on_attached.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_voice_interactor_request__on_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Request", b"onCancel", b"()V", false,
)

///|
/// Report from voice interaction service: this operation has been canceled, typically as a completion of a previous call to `#cancel` or when the user explicitly cancelled.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onCancel()>
pub fn VoiceInteractor_Request::on_cancel(
  self : VoiceInteractor_Request,
) -> Unit {
  m_voice_interactor_request__on_cancel.invoke_void_0(self.0)
}

///|
let m_voice_interactor_request__on_detached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Request", b"onDetached", b"()V", false,
)

///|
/// The request is being detached from an activity.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onDetached()>
pub fn VoiceInteractor_Request::on_detached(
  self : VoiceInteractor_Request,
) -> Unit {
  m_voice_interactor_request__on_detached.invoke_void_0(self.0)
}

///|
let m_voice_interactor_request__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$Request", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#toString()>
pub fn VoiceInteractor_Request::to_string_(
  self : VoiceInteractor_Request,
) -> String? {
  let value = m_voice_interactor_request__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] VoiceInteractor_Request::cast(
  obj : T,
) -> VoiceInteractor_Request? {
  @JniRuntime.cast(obj.as_jobject())
}
