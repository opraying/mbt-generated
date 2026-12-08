///|
/// Reports that the current interaction can not be complete with voice, so the application will need to switch to a traditional input UI.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.AbortVoiceRequest>
/// java: android.app.VoiceInteractor$AbortVoiceRequest
pub struct VoiceInteractor_AbortVoiceRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_AbortVoiceRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_AbortVoiceRequest with fn from_jobject(
  obj,
) {
  VoiceInteractor_AbortVoiceRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_AbortVoiceRequest with fn static_class_name() {
  Some(b"android/app/VoiceInteractor$AbortVoiceRequest")
}

///|
pub impl Eq for VoiceInteractor_AbortVoiceRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoiceInteractor_AbortVoiceRequest with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoiceInteractor_AbortVoiceRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoiceInteractor_AbortVoiceRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoiceInteractor_AbortVoiceRequest with Eq::{equal, not_equal}

///|
pub extend VoiceInteractor_AbortVoiceRequest with Hash::{hash_combine, hash}

///|
pub extend VoiceInteractor_AbortVoiceRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for VoiceInteractor_AbortVoiceRequest with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "VoiceInteractor_AbortVoiceRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoiceInteractor_AbortVoiceRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoiceInteractor_AbortVoiceRequest {
  fn as_voice_interactor_abort_voice_request(Self) -> VoiceInteractor_AbortVoiceRequest
}

///|
pub impl IsVoiceInteractor_AbortVoiceRequest for VoiceInteractor_AbortVoiceRequest with fn as_voice_interactor_abort_voice_request(
  self,
) {
  self
}

///|
pub extend VoiceInteractor_AbortVoiceRequest with IsVoiceInteractor_AbortVoiceRequest::{
  as_voice_interactor_abort_voice_request,
}

///|
pub impl IsVoiceInteractor_Request for VoiceInteractor_AbortVoiceRequest with fn as_voice_interactor_request(
  self,
) {
  VoiceInteractor_Request::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_AbortVoiceRequest with IsVoiceInteractor_Request::{
  as_voice_interactor_request,
}

///|
pub impl @JavaLang.IsObject for VoiceInteractor_AbortVoiceRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_AbortVoiceRequest with @JavaLang.IsObject::{
  as_object,
}

///|
let m_voice_interactor_abort_voice_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$AbortVoiceRequest", b"<init>", b"(Landroid/app/VoiceInteractor$Prompt;Landroid/os/Bundle;)V",
  false,
)

///|
/// Create a new voice abort request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.AbortVoiceRequest#AbortVoiceRequest(android.app.VoiceInteractor.Prompt,%20android.os.Bundle)>
pub fn[T0 : IsVoiceInteractor_Prompt, T1 : @AndroidOs.IsBundle] VoiceInteractor_AbortVoiceRequest::new(
  prompt : T0?,
  extras : T1?,
) -> VoiceInteractor_AbortVoiceRequest {
  let args = m_voice_interactor_abort_voice_request__new.borrow_args(2)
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
  let made = m_voice_interactor_abort_voice_request__new.invoke_new(args)
  m_voice_interactor_abort_voice_request__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => VoiceInteractor_AbortVoiceRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VoiceInteractor_AbortVoiceRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_voice_interactor_abort_voice_request__on_abort_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$AbortVoiceRequest", b"onAbortResult", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.AbortVoiceRequest#onAbortResult(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] VoiceInteractor_AbortVoiceRequest::on_abort_result(
  self : VoiceInteractor_AbortVoiceRequest,
  result : T,
) -> Unit {
  m_voice_interactor_abort_voice_request__on_abort_result.invoke_void_obj(
    self.0,
    result.as_bundle().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] VoiceInteractor_AbortVoiceRequest::cast(
  obj : T,
) -> VoiceInteractor_AbortVoiceRequest? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return the name this request was submitted through `#submitRequest(android.app.VoiceInteractor.Request, String)`.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getName()>
pub fn VoiceInteractor_AbortVoiceRequest::name(
  self : VoiceInteractor_AbortVoiceRequest,
) -> String? {
  self.as_voice_interactor_request().name()
}

///|
/// Cancel this active request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#cancel()>
pub fn VoiceInteractor_AbortVoiceRequest::cancel(
  self : VoiceInteractor_AbortVoiceRequest,
) -> Unit {
  self.as_voice_interactor_request().cancel()
}

///|
/// Return the current `Context` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getContext()>
pub fn VoiceInteractor_AbortVoiceRequest::context(
  self : VoiceInteractor_AbortVoiceRequest,
) -> @AndroidContent.Context? {
  self.as_voice_interactor_request().context()
}

///|
/// Return the current `Activity` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getActivity()>
pub fn VoiceInteractor_AbortVoiceRequest::activity(
  self : VoiceInteractor_AbortVoiceRequest,
) -> Activity? {
  self.as_voice_interactor_request().activity()
}

///|
/// Report from voice interaction service: this operation has been canceled, typically as a completion of a previous call to `#cancel` or when the user explicitly cancelled.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onCancel()>
pub fn VoiceInteractor_AbortVoiceRequest::on_cancel(
  self : VoiceInteractor_AbortVoiceRequest,
) -> Unit {
  self.as_voice_interactor_request().on_cancel()
}

///|
/// The request is now attached to an activity, or being re-attached to a new activity after a configuration change.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onAttached(android.app.Activity)>
pub fn[T : IsActivity] VoiceInteractor_AbortVoiceRequest::on_attached(
  self : VoiceInteractor_AbortVoiceRequest,
  activity : T,
) -> Unit {
  self.as_voice_interactor_request().on_attached(activity)
}

///|
/// The request is being detached from an activity.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onDetached()>
pub fn VoiceInteractor_AbortVoiceRequest::on_detached(
  self : VoiceInteractor_AbortVoiceRequest,
) -> Unit {
  self.as_voice_interactor_request().on_detached()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#toString()>
pub fn VoiceInteractor_AbortVoiceRequest::to_string_(
  self : VoiceInteractor_AbortVoiceRequest,
) -> String? {
  self.as_voice_interactor_request().to_string_()
}
