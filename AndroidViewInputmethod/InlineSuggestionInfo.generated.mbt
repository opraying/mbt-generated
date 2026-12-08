///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo>
/// java: android.view.inputmethod.InlineSuggestionInfo
pub struct InlineSuggestionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionInfo with fn from_jobject(
  obj,
) {
  InlineSuggestionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionInfo with fn static_class_name() {
  Some(b"android/view/inputmethod/InlineSuggestionInfo")
}

///|
pub impl Eq for InlineSuggestionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InlineSuggestionInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InlineSuggestionInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InlineSuggestionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InlineSuggestionInfo with Eq::{equal, not_equal}

///|
pub extend InlineSuggestionInfo with Hash::{hash_combine, hash}

///|
pub extend InlineSuggestionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for InlineSuggestionInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InlineSuggestionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InlineSuggestionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsInlineSuggestionInfo {
  fn as_inline_suggestion_info(Self) -> InlineSuggestionInfo
}

///|
pub impl IsInlineSuggestionInfo for InlineSuggestionInfo with fn as_inline_suggestion_info(
  self,
) {
  self
}

///|
pub extend InlineSuggestionInfo with IsInlineSuggestionInfo::{
  as_inline_suggestion_info,
}

///|
pub impl @AndroidOs.IsParcelable for InlineSuggestionInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InlineSuggestionInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InlineSuggestionInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InlineSuggestionInfo with @JavaLang.IsObject::{as_object}

///|
let f_inline_suggestion_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/InlineSuggestionInfo;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#CREATOR>
pub fn InlineSuggestionInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_inline_suggestion_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionInfo::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#SOURCE_AUTOFILL>
pub const InlineSuggestionInfo_SOURCE_AUTOFILL : String = "android:autofill"

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#SOURCE_PLATFORM>
pub const InlineSuggestionInfo_SOURCE_PLATFORM : String = "android:platform"

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#TYPE_ACTION>
pub const InlineSuggestionInfo_TYPE_ACTION : String = "android:autofill:action"

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#TYPE_SUGGESTION>
pub const InlineSuggestionInfo_TYPE_SUGGESTION : String = "android:autofill:suggestion"

///|
let m_inline_suggestion_info__autofill_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"getAutofillHints", b"()[Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#getAutofillHints()>
pub fn InlineSuggestionInfo::autofill_hints(
  self : InlineSuggestionInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion_info__autofill_hints.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn InlineSuggestionInfo::autofill_hints_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#describeContents()>
pub fn InlineSuggestionInfo::describe_contents(
  self : InlineSuggestionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn InlineSuggestionInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InlineSuggestionInfo::equals(
  self : InlineSuggestionInfo,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_inline_suggestion_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn InlineSuggestionInfo::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion_info__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"getType", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#getType()>
pub fn InlineSuggestionInfo::get_type(
  self : InlineSuggestionInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion_info__get_type.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn InlineSuggestionInfo::get_type_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#hashCode()>
pub fn InlineSuggestionInfo::hash_code(
  self : InlineSuggestionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn InlineSuggestionInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion_info__inline_presentation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"getInlinePresentationSpec",
  b"()Landroid/widget/inline/InlinePresentationSpec;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#getInlinePresentationSpec()>
pub fn InlineSuggestionInfo::inline_presentation_spec(
  self : InlineSuggestionInfo,
) -> @AndroidWidgetInline.InlinePresentationSpec raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion_info__inline_presentation_spec.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidgetInline.InlinePresentationSpec::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidWidgetInline.InlinePresentationSpec::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionInfo::inline_presentation_spec_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion_info__is_pinned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"isPinned", b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#isPinned()>
pub fn InlineSuggestionInfo::is_pinned(
  self : InlineSuggestionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion_info__is_pinned.invoke_bool_0(self.0)
  value
}

///|
pub fn InlineSuggestionInfo::is_pinned_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion_info__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"getSource", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#getSource()>
pub fn InlineSuggestionInfo::source(
  self : InlineSuggestionInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion_info__source.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn InlineSuggestionInfo::source_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#toString()>
pub fn InlineSuggestionInfo::to_string_(
  self : InlineSuggestionInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestion_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn InlineSuggestionInfo::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestion_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InlineSuggestionInfo::write_to_parcel(
  self : InlineSuggestionInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_inline_suggestion_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn InlineSuggestionInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] InlineSuggestionInfo::cast(
  obj : T,
) -> InlineSuggestionInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
