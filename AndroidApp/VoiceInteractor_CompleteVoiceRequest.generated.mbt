///|
/// Reports that the current interaction was successfully completed with voice, so the application can report the final status to the user.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.CompleteVoiceRequest>
/// java: android.app.VoiceInteractor$CompleteVoiceRequest
pub struct VoiceInteractor_CompleteVoiceRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_CompleteVoiceRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_CompleteVoiceRequest with fn from_jobject(
  obj,
) {
  VoiceInteractor_CompleteVoiceRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_CompleteVoiceRequest with fn static_class_name() {
  Some(b"android/app/VoiceInteractor$CompleteVoiceRequest")
}

///|
pub impl Eq for VoiceInteractor_CompleteVoiceRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoiceInteractor_CompleteVoiceRequest with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoiceInteractor_CompleteVoiceRequest with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoiceInteractor_CompleteVoiceRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoiceInteractor_CompleteVoiceRequest with Eq::{equal, not_equal}

///|
pub extend VoiceInteractor_CompleteVoiceRequest with Hash::{hash_combine, hash}

///|
pub extend VoiceInteractor_CompleteVoiceRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for VoiceInteractor_CompleteVoiceRequest with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "VoiceInteractor_CompleteVoiceRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoiceInteractor_CompleteVoiceRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoiceInteractor_CompleteVoiceRequest {
  fn as_voice_interactor_complete_voice_request(Self) -> VoiceInteractor_CompleteVoiceRequest
}

///|
pub impl IsVoiceInteractor_CompleteVoiceRequest for VoiceInteractor_CompleteVoiceRequest with fn as_voice_interactor_complete_voice_request(
  self,
) {
  self
}

///|
pub extend VoiceInteractor_CompleteVoiceRequest with IsVoiceInteractor_CompleteVoiceRequest::{
  as_voice_interactor_complete_voice_request,
}

///|
pub impl IsVoiceInteractor_Request for VoiceInteractor_CompleteVoiceRequest with fn as_voice_interactor_request(
  self,
) {
  VoiceInteractor_Request::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_CompleteVoiceRequest with IsVoiceInteractor_Request::{
  as_voice_interactor_request,
}

///|
pub impl @JavaLang.IsObject for VoiceInteractor_CompleteVoiceRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_CompleteVoiceRequest with @JavaLang.IsObject::{
  as_object,
}

///|
let m_voice_interactor_complete_voice_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$CompleteVoiceRequest", b"<init>", b"(Landroid/app/VoiceInteractor$Prompt;Landroid/os/Bundle;)V",
  false,
)

///|
/// Create a new completed voice interaction request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.CompleteVoiceRequest#CompleteVoiceRequest(android.app.VoiceInteractor.Prompt,%20android.os.Bundle)>
pub fn[T0 : IsVoiceInteractor_Prompt, T1 : @AndroidOs.IsBundle] VoiceInteractor_CompleteVoiceRequest::new(
  prompt : T0?,
  extras : T1?,
) -> VoiceInteractor_CompleteVoiceRequest {
  let args = m_voice_interactor_complete_voice_request__new.borrow_args(2)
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
  let made = m_voice_interactor_complete_voice_request__new.invoke_new(args)
  m_voice_interactor_complete_voice_request__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => VoiceInteractor_CompleteVoiceRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VoiceInteractor_CompleteVoiceRequest::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_voice_interactor_complete_voice_request__on_complete_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$CompleteVoiceRequest", b"onCompleteResult", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.CompleteVoiceRequest#onCompleteResult(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] VoiceInteractor_CompleteVoiceRequest::on_complete_result(
  self : VoiceInteractor_CompleteVoiceRequest,
  result : T,
) -> Unit {
  m_voice_interactor_complete_voice_request__on_complete_result.invoke_void_obj(
    self.0,
    result.as_bundle().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] VoiceInteractor_CompleteVoiceRequest::cast(
  obj : T,
) -> VoiceInteractor_CompleteVoiceRequest? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return the name this request was submitted through `#submitRequest(android.app.VoiceInteractor.Request, String)`.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getName()>
pub fn VoiceInteractor_CompleteVoiceRequest::name(
  self : VoiceInteractor_CompleteVoiceRequest,
) -> String? {
  self.as_voice_interactor_request().name()
}

///|
/// Cancel this active request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#cancel()>
pub fn VoiceInteractor_CompleteVoiceRequest::cancel(
  self : VoiceInteractor_CompleteVoiceRequest,
) -> Unit {
  self.as_voice_interactor_request().cancel()
}

///|
/// Return the current `Context` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getContext()>
pub fn VoiceInteractor_CompleteVoiceRequest::context(
  self : VoiceInteractor_CompleteVoiceRequest,
) -> @AndroidContent.Context? {
  self.as_voice_interactor_request().context()
}

///|
/// Return the current `Activity` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getActivity()>
pub fn VoiceInteractor_CompleteVoiceRequest::activity(
  self : VoiceInteractor_CompleteVoiceRequest,
) -> Activity? {
  self.as_voice_interactor_request().activity()
}

///|
/// Report from voice interaction service: this operation has been canceled, typically as a completion of a previous call to `#cancel` or when the user explicitly cancelled.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onCancel()>
pub fn VoiceInteractor_CompleteVoiceRequest::on_cancel(
  self : VoiceInteractor_CompleteVoiceRequest,
) -> Unit {
  self.as_voice_interactor_request().on_cancel()
}

///|
/// The request is now attached to an activity, or being re-attached to a new activity after a configuration change.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onAttached(android.app.Activity)>
pub fn[T : IsActivity] VoiceInteractor_CompleteVoiceRequest::on_attached(
  self : VoiceInteractor_CompleteVoiceRequest,
  activity : T,
) -> Unit {
  self.as_voice_interactor_request().on_attached(activity)
}

///|
/// The request is being detached from an activity.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onDetached()>
pub fn VoiceInteractor_CompleteVoiceRequest::on_detached(
  self : VoiceInteractor_CompleteVoiceRequest,
) -> Unit {
  self.as_voice_interactor_request().on_detached()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#toString()>
pub fn VoiceInteractor_CompleteVoiceRequest::to_string_(
  self : VoiceInteractor_CompleteVoiceRequest,
) -> String? {
  self.as_voice_interactor_request().to_string_()
}
