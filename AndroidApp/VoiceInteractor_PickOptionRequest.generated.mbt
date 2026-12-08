///|
/// Select a single option from multiple potential options with the user via the trusted system VoiceInteractionService.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest>
/// java: android.app.VoiceInteractor$PickOptionRequest
pub struct VoiceInteractor_PickOptionRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_PickOptionRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_PickOptionRequest with fn from_jobject(
  obj,
) {
  VoiceInteractor_PickOptionRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for VoiceInteractor_PickOptionRequest with fn static_class_name() {
  Some(b"android/app/VoiceInteractor$PickOptionRequest")
}

///|
pub impl Eq for VoiceInteractor_PickOptionRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VoiceInteractor_PickOptionRequest with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VoiceInteractor_PickOptionRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VoiceInteractor_PickOptionRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VoiceInteractor_PickOptionRequest with Eq::{equal, not_equal}

///|
pub extend VoiceInteractor_PickOptionRequest with Hash::{hash_combine, hash}

///|
pub extend VoiceInteractor_PickOptionRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for VoiceInteractor_PickOptionRequest with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "VoiceInteractor_PickOptionRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VoiceInteractor_PickOptionRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoiceInteractor_PickOptionRequest {
  fn as_voice_interactor_pick_option_request(Self) -> VoiceInteractor_PickOptionRequest
}

///|
pub impl IsVoiceInteractor_PickOptionRequest for VoiceInteractor_PickOptionRequest with fn as_voice_interactor_pick_option_request(
  self,
) {
  self
}

///|
pub extend VoiceInteractor_PickOptionRequest with IsVoiceInteractor_PickOptionRequest::{
  as_voice_interactor_pick_option_request,
}

///|
pub impl IsVoiceInteractor_Request for VoiceInteractor_PickOptionRequest with fn as_voice_interactor_request(
  self,
) {
  VoiceInteractor_Request::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_PickOptionRequest with IsVoiceInteractor_Request::{
  as_voice_interactor_request,
}

///|
pub impl @JavaLang.IsObject for VoiceInteractor_PickOptionRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VoiceInteractor_PickOptionRequest with @JavaLang.IsObject::{
  as_object,
}

///|
let m_voice_interactor_pick_option_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest", b"<init>", b"(Landroid/app/VoiceInteractor$Prompt;[Landroid/app/VoiceInteractor$PickOptionRequest$Option;Landroid/os/Bundle;)V",
  false,
)

///|
/// Create a new pick option request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest#PickOptionRequest(android.app.VoiceInteractor.Prompt,%20android.app.VoiceInteractor.PickOptionRequest.Option[],%20android.os.Bundle)>
pub fn[T0 : IsVoiceInteractor_Prompt, T2 : @AndroidOs.IsBundle] VoiceInteractor_PickOptionRequest::new(
  prompt : T0?,
  options : @JniRuntime.JObjectArray[VoiceInteractor_PickOptionRequest_Option],
  extras : T2?,
) -> VoiceInteractor_PickOptionRequest {
  let args = m_voice_interactor_pick_option_request__new.borrow_args(3)
  let held0 = match prompt {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_voice_interactor_prompt().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = options.as_jobject()
  args.set_obj(1, held1)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_voice_interactor_pick_option_request__new.invoke_new(args)
  m_voice_interactor_pick_option_request__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => VoiceInteractor_PickOptionRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VoiceInteractor_PickOptionRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_voice_interactor_pick_option_request__on_pick_option_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/VoiceInteractor$PickOptionRequest", b"onPickOptionResult", b"(Z[Landroid/app/VoiceInteractor$PickOptionRequest$Option;Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when a single option is confirmed or narrowed to one of several options.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.PickOptionRequest#onPickOptionResult(boolean,%20android.app.VoiceInteractor.PickOptionRequest.Option[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] VoiceInteractor_PickOptionRequest::on_pick_option_result(
  self : VoiceInteractor_PickOptionRequest,
  finished : Bool,
  selections : @JniRuntime.JObjectArray[
    VoiceInteractor_PickOptionRequest_Option,
  ],
  result : T,
) -> Unit {
  let args = m_voice_interactor_pick_option_request__on_pick_option_result.borrow_args(
    3,
  )
  args.set_bool(0, finished)
  let held1 = selections.as_jobject()
  args.set_obj(1, held1)
  let held2 = result.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_voice_interactor_pick_option_request__on_pick_option_result.invoke_void(
    self.0,
    args,
  )
  m_voice_interactor_pick_option_request__on_pick_option_result.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] VoiceInteractor_PickOptionRequest::cast(
  obj : T,
) -> VoiceInteractor_PickOptionRequest? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return the name this request was submitted through `#submitRequest(android.app.VoiceInteractor.Request, String)`.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getName()>
pub fn VoiceInteractor_PickOptionRequest::name(
  self : VoiceInteractor_PickOptionRequest,
) -> String? {
  self.as_voice_interactor_request().name()
}

///|
/// Cancel this active request.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#cancel()>
pub fn VoiceInteractor_PickOptionRequest::cancel(
  self : VoiceInteractor_PickOptionRequest,
) -> Unit {
  self.as_voice_interactor_request().cancel()
}

///|
/// Return the current `Context` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getContext()>
pub fn VoiceInteractor_PickOptionRequest::context(
  self : VoiceInteractor_PickOptionRequest,
) -> @AndroidContent.Context? {
  self.as_voice_interactor_request().context()
}

///|
/// Return the current `Activity` this request is associated with.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#getActivity()>
pub fn VoiceInteractor_PickOptionRequest::activity(
  self : VoiceInteractor_PickOptionRequest,
) -> Activity? {
  self.as_voice_interactor_request().activity()
}

///|
/// Report from voice interaction service: this operation has been canceled, typically as a completion of a previous call to `#cancel` or when the user explicitly cancelled.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onCancel()>
pub fn VoiceInteractor_PickOptionRequest::on_cancel(
  self : VoiceInteractor_PickOptionRequest,
) -> Unit {
  self.as_voice_interactor_request().on_cancel()
}

///|
/// The request is now attached to an activity, or being re-attached to a new activity after a configuration change.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onAttached(android.app.Activity)>
pub fn[T : IsActivity] VoiceInteractor_PickOptionRequest::on_attached(
  self : VoiceInteractor_PickOptionRequest,
  activity : T,
) -> Unit {
  self.as_voice_interactor_request().on_attached(activity)
}

///|
/// The request is being detached from an activity.
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#onDetached()>
pub fn VoiceInteractor_PickOptionRequest::on_detached(
  self : VoiceInteractor_PickOptionRequest,
) -> Unit {
  self.as_voice_interactor_request().on_detached()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/VoiceInteractor.Request#toString()>
pub fn VoiceInteractor_PickOptionRequest::to_string_(
  self : VoiceInteractor_PickOptionRequest,
) -> String? {
  self.as_voice_interactor_request().to_string_()
}
