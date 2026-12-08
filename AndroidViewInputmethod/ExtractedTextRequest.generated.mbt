///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedTextRequest>
/// java: android.view.inputmethod.ExtractedTextRequest
pub struct ExtractedTextRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExtractedTextRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExtractedTextRequest with fn from_jobject(
  obj,
) {
  ExtractedTextRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExtractedTextRequest with fn static_class_name() {
  Some(b"android/view/inputmethod/ExtractedTextRequest")
}

///|
pub impl Eq for ExtractedTextRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExtractedTextRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExtractedTextRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExtractedTextRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExtractedTextRequest with Eq::{equal, not_equal}

///|
pub extend ExtractedTextRequest with Hash::{hash_combine, hash}

///|
pub extend ExtractedTextRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for ExtractedTextRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExtractedTextRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExtractedTextRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsExtractedTextRequest {
  fn as_extracted_text_request(Self) -> ExtractedTextRequest
}

///|
pub impl IsExtractedTextRequest for ExtractedTextRequest with fn as_extracted_text_request(
  self,
) {
  self
}

///|
pub extend ExtractedTextRequest with IsExtractedTextRequest::{
  as_extracted_text_request,
}

///|
pub impl @AndroidOs.IsParcelable for ExtractedTextRequest with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ExtractedTextRequest with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ExtractedTextRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExtractedTextRequest with @JavaLang.IsObject::{as_object}

///|
let f_extracted_text_request__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedTextRequest", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/ExtractedTextRequest;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedTextRequest#CREATOR>
pub fn ExtractedTextRequest::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_extracted_text_request__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_extracted_text_request__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedTextRequest", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedTextRequest#flags>
pub fn ExtractedTextRequest::get_flags(self : ExtractedTextRequest) -> Int32 {
  f_extracted_text_request__flags.get_i32(self.0)
}

///|
pub fn ExtractedTextRequest::set_flags(
  self : ExtractedTextRequest,
  value : Int32,
) -> Unit {
  f_extracted_text_request__flags.set_i32(self.0, value)
}

///|
let f_extracted_text_request__hint_max_chars : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedTextRequest", b"hintMaxChars", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedTextRequest#hintMaxChars>
pub fn ExtractedTextRequest::get_hint_max_chars(
  self : ExtractedTextRequest,
) -> Int32 {
  f_extracted_text_request__hint_max_chars.get_i32(self.0)
}

///|
pub fn ExtractedTextRequest::set_hint_max_chars(
  self : ExtractedTextRequest,
  value : Int32,
) -> Unit {
  f_extracted_text_request__hint_max_chars.set_i32(self.0, value)
}

///|
let f_extracted_text_request__hint_max_lines : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedTextRequest", b"hintMaxLines", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedTextRequest#hintMaxLines>
pub fn ExtractedTextRequest::get_hint_max_lines(
  self : ExtractedTextRequest,
) -> Int32 {
  f_extracted_text_request__hint_max_lines.get_i32(self.0)
}

///|
pub fn ExtractedTextRequest::set_hint_max_lines(
  self : ExtractedTextRequest,
  value : Int32,
) -> Unit {
  f_extracted_text_request__hint_max_lines.set_i32(self.0, value)
}

///|
let f_extracted_text_request__token : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/ExtractedTextRequest", b"token", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedTextRequest#token>
pub fn ExtractedTextRequest::get_token(self : ExtractedTextRequest) -> Int32 {
  f_extracted_text_request__token.get_i32(self.0)
}

///|
pub fn ExtractedTextRequest::set_token(
  self : ExtractedTextRequest,
  value : Int32,
) -> Unit {
  f_extracted_text_request__token.set_i32(self.0, value)
}

///|
let m_extracted_text_request__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/ExtractedTextRequest", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedTextRequest#describeContents()>
pub fn ExtractedTextRequest::describe_contents(
  self : ExtractedTextRequest,
) -> Int32 {
  let value = m_extracted_text_request__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_extracted_text_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/ExtractedTextRequest", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedTextRequest#ExtractedTextRequest()>
pub fn ExtractedTextRequest::new() -> ExtractedTextRequest {
  let made = m_extracted_text_request__new.invoke_new_0()
  match made {
    Some(obj) => ExtractedTextRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExtractedTextRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_extracted_text_request__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/ExtractedTextRequest", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ExtractedTextRequest#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ExtractedTextRequest::write_to_parcel(
  self : ExtractedTextRequest,
  dest : T,
  flags : Int32,
) -> Unit {
  m_extracted_text_request__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ExtractedTextRequest::cast(
  obj : T,
) -> ExtractedTextRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
