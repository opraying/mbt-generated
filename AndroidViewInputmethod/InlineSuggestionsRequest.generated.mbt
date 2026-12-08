///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest>
/// java: android.view.inputmethod.InlineSuggestionsRequest
pub struct InlineSuggestionsRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionsRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionsRequest with fn from_jobject(
  obj,
) {
  InlineSuggestionsRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionsRequest with fn static_class_name() {
  Some(b"android/view/inputmethod/InlineSuggestionsRequest")
}

///|
pub impl Eq for InlineSuggestionsRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InlineSuggestionsRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InlineSuggestionsRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InlineSuggestionsRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InlineSuggestionsRequest with Eq::{equal, not_equal}

///|
pub extend InlineSuggestionsRequest with Hash::{hash_combine, hash}

///|
pub extend InlineSuggestionsRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for InlineSuggestionsRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InlineSuggestionsRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InlineSuggestionsRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsInlineSuggestionsRequest {
  fn as_inline_suggestions_request(Self) -> InlineSuggestionsRequest
}

///|
pub impl IsInlineSuggestionsRequest for InlineSuggestionsRequest with fn as_inline_suggestions_request(
  self,
) {
  self
}

///|
pub extend InlineSuggestionsRequest with IsInlineSuggestionsRequest::{
  as_inline_suggestions_request,
}

///|
pub impl @AndroidOs.IsParcelable for InlineSuggestionsRequest with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InlineSuggestionsRequest with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for InlineSuggestionsRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InlineSuggestionsRequest with @JavaLang.IsObject::{as_object}

///|
let f_inline_suggestions_request__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/InlineSuggestionsRequest;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#CREATOR>
pub fn InlineSuggestionsRequest::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_inline_suggestions_request__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsRequest::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#SUGGESTION_COUNT_UNLIMITED>
pub const InlineSuggestionsRequest_SUGGESTION_COUNT_UNLIMITED : Int32 = 2147483647

///|
let m_inline_suggestions_request__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#describeContents()>
pub fn InlineSuggestionsRequest::describe_contents(
  self : InlineSuggestionsRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn InlineSuggestionsRequest::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InlineSuggestionsRequest::equals(
  self : InlineSuggestionsRequest,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_inline_suggestions_request__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn InlineSuggestionsRequest::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#getExtras()>
pub fn InlineSuggestionsRequest::extras(
  self : InlineSuggestionsRequest,
) -> @AndroidOs.Bundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request__extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsRequest::extras_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#hashCode()>
pub fn InlineSuggestionsRequest::hash_code(
  self : InlineSuggestionsRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn InlineSuggestionsRequest::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request__host_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"getHostPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#getHostPackageName()>
pub fn InlineSuggestionsRequest::host_package_name(
  self : InlineSuggestionsRequest,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request__host_package_name.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn InlineSuggestionsRequest::host_package_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request__inline_presentation_specs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"getInlinePresentationSpecs",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/widget/inline/InlinePresentationSpec;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#getInlinePresentationSpecs()>
pub fn InlineSuggestionsRequest::inline_presentation_specs(
  self : InlineSuggestionsRequest,
) -> @JavaUtil.List[@AndroidWidgetInline.InlinePresentationSpec] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request__inline_presentation_specs.invoke_obj_0(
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
pub fn InlineSuggestionsRequest::inline_presentation_specs_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request__inline_tooltip_presentation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"getInlineTooltipPresentationSpec",
  b"()Landroid/widget/inline/InlinePresentationSpec;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#getInlineTooltipPresentationSpec()>
pub fn InlineSuggestionsRequest::inline_tooltip_presentation_spec(
  self : InlineSuggestionsRequest,
) -> @AndroidWidgetInline.InlinePresentationSpec? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_inline_suggestions_request__inline_tooltip_presentation_spec.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidWidgetInline.InlinePresentationSpec::from_jobject(obj))
  }
}

///|
pub fn InlineSuggestionsRequest::inline_tooltip_presentation_spec_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_inline_suggestions_request__max_suggestion_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"getMaxSuggestionCount",
  b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#getMaxSuggestionCount()>
pub fn InlineSuggestionsRequest::max_suggestion_count(
  self : InlineSuggestionsRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request__max_suggestion_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn InlineSuggestionsRequest::max_suggestion_count_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request__supported_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"getSupportedLocales", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#getSupportedLocales()>
pub fn InlineSuggestionsRequest::supported_locales(
  self : InlineSuggestionsRequest,
) -> @AndroidOs.LocaleList raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request__supported_locales.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsRequest::supported_locales_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#toString()>
pub fn InlineSuggestionsRequest::to_string_(
  self : InlineSuggestionsRequest,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn InlineSuggestionsRequest::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InlineSuggestionsRequest::write_to_parcel(
  self : InlineSuggestionsRequest,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_inline_suggestions_request__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn InlineSuggestionsRequest::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] InlineSuggestionsRequest::cast(
  obj : T,
) -> InlineSuggestionsRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
