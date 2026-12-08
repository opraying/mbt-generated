///|
/// Confirms an operation with the user via the trusted system VoiceInteractionService.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.ConfirmationRequest>
/// java: android.app.VoiceInteractor$ConfirmationRequest
pub struct VoiceInteractor_ConfirmationRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_ConfirmationRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_ConfirmationRequest with fn from_jobject(
  obj,
) {
  VoiceInteractor_ConfirmationRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_ConfirmationRequest with fn static_class_name() {
  Some(b"android/app/VoiceInteractor$ConfirmationRequest")
}

///|
pub impl Eq for VoiceInteractor_ConfirmationRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoiceInteractor_ConfirmationRequest with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoiceInteractor_ConfirmationRequest with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoiceInteractor_ConfirmationRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoiceInteractor_ConfirmationRequest with Eq::{equal, not_equal}

///|
pub extend VoiceInteractor_ConfirmationRequest with Hash::{hash_combine, hash}

///|
pub extend VoiceInteractor_ConfirmationRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for VoiceInteractor_ConfirmationRequest with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "VoiceInteractor_ConfirmationRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoiceInteractor_ConfirmationRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoiceInteractor_ConfirmationRequest {
  fn as_voice_interactor_confirmation_request(Self) -> VoiceInteractor_ConfirmationRequest
}

///|
pub impl IsVoiceInteractor_ConfirmationRequest for VoiceInteractor_ConfirmationRequest with fn as_voice_interactor_confirmation_request(
  self,
) {
  self
}

///|
pub extend VoiceInteractor_ConfirmationRequest with IsVoiceInteractor_ConfirmationRequest::{
  as_voice_interactor_confirmation_request,
}

///|
pub impl IsVoiceInteractor_Request for VoiceInteractor_ConfirmationRequest with fn as_voice_interactor_request(
  self,
) {
  VoiceInteractor_Request::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_ConfirmationRequest with IsVoiceInteractor_Request::{
  as_voice_interactor_request,
}

///|
pub impl @JavaLang.IsObject for VoiceInteractor_ConfirmationRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_ConfirmationRequest with @JavaLang.IsObject::{
  as_object,
}

///|
let m_voice_interactor_confirmation_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$ConfirmationRequest", b"<init>", b"(Landroid/app/VoiceInteractor$Prompt;Landroid/os/Bundle;)V",
  false,
)

///|
/// Create a new confirmation request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.ConfirmationRequest#ConfirmationRequest(android.app.VoiceInteractor.Prompt,%20android.os.Bundle)>
pub fn[T0 : IsVoiceInteractor_Prompt, T1 : @AndroidOs.IsBundle] VoiceInteractor_ConfirmationRequest::new(
  prompt : T0?,
  extras : T1?,
) -> VoiceInteractor_ConfirmationRequest {
  let args = m_voice_interactor_confirmation_request__new.borrow_args(2)
  let held0 = match prompt {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_voice_interactor_prompt().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_voice_interactor_confirmation_request__new.invoke_new(args)
  m_voice_interactor_confirmation_request__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => VoiceInteractor_ConfirmationRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VoiceInteractor_ConfirmationRequest::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_voice_interactor_confirmation_request__on_confirmation_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$ConfirmationRequest", b"onConfirmationResult", b"(ZLandroid/os/Bundle;)V",
  false,
)

///|
/// Handle the confirmation result.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.ConfirmationRequest#onConfirmationResult(boolean,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] VoiceInteractor_ConfirmationRequest::on_confirmation_result(
  self : VoiceInteractor_ConfirmationRequest,
  confirmed : Bool,
  result : T,
) -> Unit {
  let args = m_voice_interactor_confirmation_request__on_confirmation_result.borrow_args(
    2,
  )
  args.set_bool(0, confirmed)
  let held1 = result.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_voice_interactor_confirmation_request__on_confirmation_result.invoke_void(
    self.0,
    args,
  )
  m_voice_interactor_confirmation_request__on_confirmation_result.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] VoiceInteractor_ConfirmationRequest::cast(
  obj : T,
) -> VoiceInteractor_ConfirmationRequest? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return the name this request was submitted through `#submitRequest(android.app.VoiceInteractor.Request, String)`.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getName()>
pub fn VoiceInteractor_ConfirmationRequest::name(
  self : VoiceInteractor_ConfirmationRequest,
) -> String? {
  self.as_voice_interactor_request().name()
}

///|
/// Cancel this active request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#cancel()>
pub fn VoiceInteractor_ConfirmationRequest::cancel(
  self : VoiceInteractor_ConfirmationRequest,
) -> Unit {
  self.as_voice_interactor_request().cancel()
}

///|
/// Return the current `Context` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getContext()>
pub fn VoiceInteractor_ConfirmationRequest::context(
  self : VoiceInteractor_ConfirmationRequest,
) -> @AndroidContent.Context? {
  self.as_voice_interactor_request().context()
}

///|
/// Return the current `Activity` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getActivity()>
pub fn VoiceInteractor_ConfirmationRequest::activity(
  self : VoiceInteractor_ConfirmationRequest,
) -> Activity? {
  self.as_voice_interactor_request().activity()
}

///|
/// Report from voice interaction service: this operation has been canceled, typically as a completion of a previous call to `#cancel` or when the user explicitly cancelled.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onCancel()>
pub fn VoiceInteractor_ConfirmationRequest::on_cancel(
  self : VoiceInteractor_ConfirmationRequest,
) -> Unit {
  self.as_voice_interactor_request().on_cancel()
}

///|
/// The request is now attached to an activity, or being re-attached to a new activity after a configuration change.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onAttached(android.app.Activity)>
pub fn[T : IsActivity] VoiceInteractor_ConfirmationRequest::on_attached(
  self : VoiceInteractor_ConfirmationRequest,
  activity : T,
) -> Unit {
  self.as_voice_interactor_request().on_attached(activity)
}

///|
/// The request is being detached from an activity.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onDetached()>
pub fn VoiceInteractor_ConfirmationRequest::on_detached(
  self : VoiceInteractor_ConfirmationRequest,
) -> Unit {
  self.as_voice_interactor_request().on_detached()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#toString()>
pub fn VoiceInteractor_ConfirmationRequest::to_string_(
  self : VoiceInteractor_ConfirmationRequest,
) -> String? {
  self.as_voice_interactor_request().to_string_()
}
