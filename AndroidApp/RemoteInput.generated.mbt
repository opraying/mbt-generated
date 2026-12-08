///|
/// A `RemoteInput` object specifies input to be collected from a user to be passed along with an intent inside a `android.app.PendingIntent` that is sent.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput>
/// java: android.app.RemoteInput
pub struct RemoteInput(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteInput with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteInput with fn from_jobject(obj) {
  RemoteInput(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteInput with fn static_class_name() {
  Some(b"android/app/RemoteInput")
}

///|
pub impl Eq for RemoteInput with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteInput with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteInput with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteInput with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteInput with Eq::{equal, not_equal}

///|
pub extend RemoteInput with Hash::{hash_combine, hash}

///|
pub extend RemoteInput with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteInput with fn to_repr(self) {
  @debug.Repr::opaque_("RemoteInput", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RemoteInput with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteInput {
  fn as_remote_input(Self) -> RemoteInput
}

///|
pub impl IsRemoteInput for RemoteInput with fn as_remote_input(self) {
  self
}

///|
pub extend RemoteInput with IsRemoteInput::{as_remote_input}

///|
pub impl @AndroidOs.IsParcelable for RemoteInput with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RemoteInput with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for RemoteInput with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteInput with @JavaLang.IsObject::{as_object}

///|
let f_remote_input__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/RemoteInput", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/RemoteInput;>;
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#CREATOR>
pub fn RemoteInput::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_remote_input__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#EDIT_CHOICES_BEFORE_SENDING_AUTO>
pub const RemoteInput_EDIT_CHOICES_BEFORE_SENDING_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#EDIT_CHOICES_BEFORE_SENDING_DISABLED>
pub const RemoteInput_EDIT_CHOICES_BEFORE_SENDING_DISABLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#EDIT_CHOICES_BEFORE_SENDING_ENABLED>
pub const RemoteInput_EDIT_CHOICES_BEFORE_SENDING_ENABLED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#EXTRA_RESULTS_DATA>
pub const RemoteInput_EXTRA_RESULTS_DATA : String = "android.remoteinput.resultsData"

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#RESULTS_CLIP_LABEL>
pub const RemoteInput_RESULTS_CLIP_LABEL : String = "android.remoteinput.results"

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#SOURCE_CHOICE>
pub const RemoteInput_SOURCE_CHOICE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#SOURCE_FREE_FORM_INPUT>
pub const RemoteInput_SOURCE_FREE_FORM_INPUT : Int32 = 0

///|
let m_remote_input__add_data_result_to_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"addDataResultToIntent", b"(Landroid/app/RemoteInput;Landroid/content/Intent;Ljava/util/Map;)V",
  true,
)

///|
/// Same as `#addResultsToIntent` but for setting data results.
/// signature: (Landroid/app/RemoteInput;Landroid/content/Intent;Ljava/util/Map<Ljava/lang/String;Landroid/net/Uri;>;)V
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#addDataResultToIntent(android.app.RemoteInput,%20android.content.Intent,%20java.util.Map)>
pub fn[T0 : IsRemoteInput, T1 : @AndroidContent.IsIntent, T2 : @JavaUtil.IsMap] RemoteInput::add_data_result_to_intent(
  remote_input : T0,
  intent : T1,
  results : T2,
) -> Unit {
  let args = m_remote_input__add_data_result_to_intent.borrow_args(3)
  let held0 = remote_input.as_remote_input().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = results.as_map().as_jobject()
  args.set_obj(2, held2)
  m_remote_input__add_data_result_to_intent.invoke_static_void(args)
  m_remote_input__add_data_result_to_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_remote_input__add_results_to_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"addResultsToIntent", b"([Landroid/app/RemoteInput;Landroid/content/Intent;Landroid/os/Bundle;)V",
  true,
)

///|
/// Populate an intent object with the text results gathered from remote input.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#addResultsToIntent(android.app.RemoteInput[],%20android.content.Intent,%20android.os.Bundle)>
pub fn[T1 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] RemoteInput::add_results_to_intent(
  remote_inputs : @JniRuntime.JObjectArray[RemoteInput],
  intent : T1,
  results : T2,
) -> Unit {
  let args = m_remote_input__add_results_to_intent.borrow_args(3)
  let held0 = remote_inputs.as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = results.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_remote_input__add_results_to_intent.invoke_static_void(args)
  m_remote_input__add_results_to_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_remote_input__allow_free_form_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"getAllowFreeFormInput", b"()Z", false,
)

///|
/// Get whether or not users can provide an arbitrary value for input.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#getAllowFreeFormInput()>
pub fn RemoteInput::allow_free_form_input(self : RemoteInput) -> Bool {
  let value = m_remote_input__allow_free_form_input.invoke_bool_0(self.0)
  value
}

///|
let m_remote_input__allowed_data_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"getAllowedDataTypes", b"()Ljava/util/Set;", false,
)

///|
/// Get possible non-textual inputs that are accepted.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#getAllowedDataTypes()>
pub fn RemoteInput::allowed_data_types(
  self : RemoteInput,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_remote_input__allowed_data_types.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_remote_input__choices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"getChoices", b"()[Ljava/lang/CharSequence;", false,
)

///|
/// Get possible input choices.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#getChoices()>
pub fn RemoteInput::choices(
  self : RemoteInput,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  let value = m_remote_input__choices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_remote_input__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#describeContents()>
pub fn RemoteInput::describe_contents(self : RemoteInput) -> Int32 {
  let value = m_remote_input__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_remote_input__edit_choices_before_sending : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"getEditChoicesBeforeSending", b"()I", false,
)

///|
/// Gets whether tapping on a choice should let the user edit the input before it is sent to the app.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#getEditChoicesBeforeSending()>
pub fn RemoteInput::edit_choices_before_sending(
  self : RemoteInput,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_remote_input__edit_choices_before_sending.invoke_i32_0(self.0)
  value
}

///|
pub fn RemoteInput::edit_choices_before_sending_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_remote_input__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Get additional metadata carried around with this remote input.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#getExtras()>
pub fn RemoteInput::extras(self : RemoteInput) -> @AndroidOs.Bundle? {
  let value = m_remote_input__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_remote_input__get_data_results_from_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"getDataResultsFromIntent", b"(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/Map;",
  true,
)

///|
/// Similar as `#getResultsFromIntent` but retrieves data results for a specific RemoteInput result.
/// signature: (Landroid/content/Intent;Ljava/lang/String;)Ljava/util/Map<Ljava/lang/String;Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#getDataResultsFromIntent(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] RemoteInput::get_data_results_from_intent(
  intent : T,
  remote_input_result_key : String,
) -> @JavaUtil.Map[@JavaLang.JString, @AndroidNet.Uri]? {
  let args = m_remote_input__get_data_results_from_intent.borrow_args(2)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, remote_input_result_key)
  let value = m_remote_input__get_data_results_from_intent.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_remote_input__get_data_results_from_intent.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_remote_input__get_results_from_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"getResultsFromIntent", b"(Landroid/content/Intent;)Landroid/os/Bundle;",
  true,
)

///|
/// Get the remote input text results bundle from an intent.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#getResultsFromIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] RemoteInput::get_results_from_intent(
  intent : T,
) -> @AndroidOs.Bundle? {
  let value = m_remote_input__get_results_from_intent.invoke_static_obj_obj(
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_remote_input__get_results_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"getResultsSource", b"(Landroid/content/Intent;)I",
  true,
)

///|
/// Get the source of the RemoteInput results.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#getResultsSource(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] RemoteInput::get_results_source(
  intent : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_remote_input__get_results_source.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
pub fn RemoteInput::get_results_source_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_remote_input__is_data_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"isDataOnly", b"()Z", false,
)

///|
/// Returns true if the input only accepts data, meaning `#getAllowFreeFormInput` is false, `#getChoices` is null or empty, and `#getAllowedDataTypes` is non-null and not empty.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#isDataOnly()>
pub fn RemoteInput::is_data_only(self : RemoteInput) -> Bool {
  let value = m_remote_input__is_data_only.invoke_bool_0(self.0)
  value
}

///|
let m_remote_input__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"getLabel", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Get the label to display to users when collecting this input.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#getLabel()>
pub fn RemoteInput::label(self : RemoteInput) -> @JavaLang.CharSequence? {
  let value = m_remote_input__label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_remote_input__result_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"getResultKey", b"()Ljava/lang/String;", false,
)

///|
/// Get the key that the result of this input will be set in from the Bundle returned by `#getResultsFromIntent` when the `android.app.PendingIntent` is sent.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#getResultKey()>
pub fn RemoteInput::result_key(self : RemoteInput) -> String? {
  let value = m_remote_input__result_key.invoke_string_0(self.0)
  value
}

///|
let m_remote_input__set_results_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"setResultsSource", b"(Landroid/content/Intent;I)V",
  true,
)

///|
/// Set the source of the RemoteInput results.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#setResultsSource(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] RemoteInput::set_results_source(
  intent : T,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_remote_input__set_results_source.borrow_args(2)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, source)
  m_remote_input__set_results_source.invoke_static_void(args)
  m_remote_input__set_results_source.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn RemoteInput::set_results_source_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_remote_input__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RemoteInput::write_to_parcel(
  self : RemoteInput,
  out : T,
  flags : Int32,
) -> Unit {
  m_remote_input__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteInput::cast(obj : T) -> RemoteInput? {
  @JniRuntime.cast(obj.as_jobject())
}
