///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsResponse>
/// java: android.view.inputmethod.InlineSuggestionsResponse
pub struct InlineSuggestionsResponse(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionsResponse with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionsResponse with fn from_jobject(
  obj,
) {
  InlineSuggestionsResponse(obj)
}

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionsResponse with fn static_class_name() {
  Some(b"android/view/inputmethod/InlineSuggestionsResponse")
}

///|
pub impl Eq for InlineSuggestionsResponse with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InlineSuggestionsResponse with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InlineSuggestionsResponse with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InlineSuggestionsResponse with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InlineSuggestionsResponse with Eq::{equal, not_equal}

///|
pub extend InlineSuggestionsResponse with Hash::{hash_combine, hash}

///|
pub extend InlineSuggestionsResponse with Show::{output, to_string}

///|
pub impl @debug.Debug for InlineSuggestionsResponse with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InlineSuggestionsResponse",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InlineSuggestionsResponse with @debug.Debug::{to_repr}

///|
pub(open) trait IsInlineSuggestionsResponse {
  fn as_inline_suggestions_response(Self) -> InlineSuggestionsResponse
}

///|
pub impl IsInlineSuggestionsResponse for InlineSuggestionsResponse with fn as_inline_suggestions_response(
  self,
) {
  self
}

///|
pub extend InlineSuggestionsResponse with IsInlineSuggestionsResponse::{
  as_inline_suggestions_response,
}

///|
pub impl @AndroidOs.IsParcelable for InlineSuggestionsResponse with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InlineSuggestionsResponse with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for InlineSuggestionsResponse with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InlineSuggestionsResponse with @JavaLang.IsObject::{as_object}

///|
let f_inline_suggestions_response__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/InlineSuggestionsResponse", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/InlineSuggestionsResponse;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsResponse#CREATOR>
pub fn InlineSuggestionsResponse::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_inline_suggestions_response__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsResponse::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_response__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsResponse", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsResponse#describeContents()>
pub fn InlineSuggestionsResponse::describe_contents(
  self : InlineSuggestionsResponse,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_response__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn InlineSuggestionsResponse::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_response__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsResponse", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsResponse#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InlineSuggestionsResponse::equals(
  self : InlineSuggestionsResponse,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_inline_suggestions_response__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn InlineSuggestionsResponse::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_response__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsResponse", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsResponse#hashCode()>
pub fn InlineSuggestionsResponse::hash_code(
  self : InlineSuggestionsResponse,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_response__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn InlineSuggestionsResponse::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_response__inline_suggestions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsResponse", b"getInlineSuggestions",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/view/inputmethod/InlineSuggestion;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsResponse#getInlineSuggestions()>
pub fn InlineSuggestionsResponse::inline_suggestions(
  self : InlineSuggestionsResponse,
) -> @JavaUtil.List[InlineSuggestion] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_response__inline_suggestions.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsResponse::inline_suggestions_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_response__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsResponse", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsResponse#toString()>
pub fn InlineSuggestionsResponse::to_string_(
  self : InlineSuggestionsResponse,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_response__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn InlineSuggestionsResponse::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_response__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsResponse", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsResponse#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InlineSuggestionsResponse::write_to_parcel(
  self : InlineSuggestionsResponse,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_inline_suggestions_response__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn InlineSuggestionsResponse::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] InlineSuggestionsResponse::cast(
  obj : T,
) -> InlineSuggestionsResponse? {
  @JniRuntime.cast(obj.as_jobject())
}
