///|
/// Execute a vendor-specific command using the trusted system VoiceInteractionService.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.CommandRequest>
/// java: android.app.VoiceInteractor$CommandRequest
pub struct VoiceInteractor_CommandRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_CommandRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_CommandRequest with fn from_jobject(
  obj,
) {
  VoiceInteractor_CommandRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_CommandRequest with fn static_class_name() {
  Some(b"android/app/VoiceInteractor$CommandRequest")
}

///|
pub impl Eq for VoiceInteractor_CommandRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoiceInteractor_CommandRequest with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoiceInteractor_CommandRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoiceInteractor_CommandRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoiceInteractor_CommandRequest with Eq::{equal, not_equal}

///|
pub extend VoiceInteractor_CommandRequest with Hash::{hash_combine, hash}

///|
pub extend VoiceInteractor_CommandRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for VoiceInteractor_CommandRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VoiceInteractor_CommandRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoiceInteractor_CommandRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoiceInteractor_CommandRequest {
  fn as_voice_interactor_command_request(Self) -> VoiceInteractor_CommandRequest
}

///|
pub impl IsVoiceInteractor_CommandRequest for VoiceInteractor_CommandRequest with fn as_voice_interactor_command_request(
  self,
) {
  self
}

///|
pub extend VoiceInteractor_CommandRequest with IsVoiceInteractor_CommandRequest::{
  as_voice_interactor_command_request,
}

///|
pub impl IsVoiceInteractor_Request for VoiceInteractor_CommandRequest with fn as_voice_interactor_request(
  self,
) {
  VoiceInteractor_Request::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_CommandRequest with IsVoiceInteractor_Request::{
  as_voice_interactor_request,
}

///|
pub impl @JavaLang.IsObject for VoiceInteractor_CommandRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_CommandRequest with @JavaLang.IsObject::{as_object}

///|
let m_voice_interactor_command_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$CommandRequest", b"<init>", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Create a new generic command request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.CommandRequest#CommandRequest(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] VoiceInteractor_CommandRequest::new(
  command : String,
  args_ : T,
) -> VoiceInteractor_CommandRequest {
  let args = m_voice_interactor_command_request__new.borrow_args(2)
  args.set_string(0, command)
  let held1 = args_.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let made = m_voice_interactor_command_request__new.invoke_new(args)
  args.drop_locals()
  m_voice_interactor_command_request__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => VoiceInteractor_CommandRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VoiceInteractor_CommandRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_voice_interactor_command_request__on_command_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$CommandRequest", b"onCommandResult", b"(ZLandroid/os/Bundle;)V",
  false,
)

///|
/// Results for CommandRequest can be returned in partial chunks.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.CommandRequest#onCommandResult(boolean,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] VoiceInteractor_CommandRequest::on_command_result(
  self : VoiceInteractor_CommandRequest,
  is_completed : Bool,
  result : T,
) -> Unit {
  let args = m_voice_interactor_command_request__on_command_result.borrow_args(
    2,
  )
  args.set_bool(0, is_completed)
  let held1 = result.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_voice_interactor_command_request__on_command_result.invoke_void(
    self.0,
    args,
  )
  m_voice_interactor_command_request__on_command_result.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] VoiceInteractor_CommandRequest::cast(
  obj : T,
) -> VoiceInteractor_CommandRequest? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return the name this request was submitted through `#submitRequest(android.app.VoiceInteractor.Request, String)`.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getName()>
pub fn VoiceInteractor_CommandRequest::name(
  self : VoiceInteractor_CommandRequest,
) -> String? {
  self.as_voice_interactor_request().name()
}

///|
/// Cancel this active request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#cancel()>
pub fn VoiceInteractor_CommandRequest::cancel(
  self : VoiceInteractor_CommandRequest,
) -> Unit {
  self.as_voice_interactor_request().cancel()
}

///|
/// Return the current `Context` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getContext()>
pub fn VoiceInteractor_CommandRequest::context(
  self : VoiceInteractor_CommandRequest,
) -> @AndroidContent.Context? {
  self.as_voice_interactor_request().context()
}

///|
/// Return the current `Activity` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getActivity()>
pub fn VoiceInteractor_CommandRequest::activity(
  self : VoiceInteractor_CommandRequest,
) -> Activity? {
  self.as_voice_interactor_request().activity()
}

///|
/// Report from voice interaction service: this operation has been canceled, typically as a completion of a previous call to `#cancel` or when the user explicitly cancelled.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onCancel()>
pub fn VoiceInteractor_CommandRequest::on_cancel(
  self : VoiceInteractor_CommandRequest,
) -> Unit {
  self.as_voice_interactor_request().on_cancel()
}

///|
/// The request is now attached to an activity, or being re-attached to a new activity after a configuration change.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onAttached(android.app.Activity)>
pub fn[T : IsActivity] VoiceInteractor_CommandRequest::on_attached(
  self : VoiceInteractor_CommandRequest,
  activity : T,
) -> Unit {
  self.as_voice_interactor_request().on_attached(activity)
}

///|
/// The request is being detached from an activity.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onDetached()>
pub fn VoiceInteractor_CommandRequest::on_detached(
  self : VoiceInteractor_CommandRequest,
) -> Unit {
  self.as_voice_interactor_request().on_detached()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#toString()>
pub fn VoiceInteractor_CommandRequest::to_string_(
  self : VoiceInteractor_CommandRequest,
) -> String? {
  self.as_voice_interactor_request().to_string_()
}
