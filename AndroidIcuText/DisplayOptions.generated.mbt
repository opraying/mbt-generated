///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions>
/// java: android.icu.text.DisplayOptions
pub struct DisplayOptions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayOptions with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions with fn from_jobject(obj) {
  DisplayOptions(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions with fn static_class_name() {
  Some(b"android/icu/text/DisplayOptions")
}

///|
pub impl Eq for DisplayOptions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayOptions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayOptions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayOptions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayOptions with Eq::{equal, not_equal}

///|
pub extend DisplayOptions with Hash::{hash_combine, hash}

///|
pub extend DisplayOptions with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayOptions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayOptions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayOptions with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayOptions {
  fn as_display_options(Self) -> DisplayOptions
}

///|
pub impl IsDisplayOptions for DisplayOptions with fn as_display_options(self) {
  self
}

///|
pub extend DisplayOptions with IsDisplayOptions::{as_display_options}

///|
pub impl @JavaLang.IsObject for DisplayOptions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayOptions with @JavaLang.IsObject::{as_object}

///|
let m_display_options__builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions", b"builder", b"()Landroid/icu/text/DisplayOptions$Builder;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions#builder()>
pub fn DisplayOptions::builder() -> DisplayOptions_Builder? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options__builder.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_Builder::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions::builder_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options__capitalization : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions", b"getCapitalization", b"()Landroid/icu/text/DisplayOptions$Capitalization;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions#getCapitalization()>
pub fn DisplayOptions::capitalization(
  self : DisplayOptions,
) -> DisplayOptions_Capitalization? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options__capitalization.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_Capitalization::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions::capitalization_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options__copy_to_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions", b"copyToBuilder", b"()Landroid/icu/text/DisplayOptions$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions#copyToBuilder()>
pub fn DisplayOptions::copy_to_builder(
  self : DisplayOptions,
) -> DisplayOptions_Builder? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options__copy_to_builder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_Builder::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions::copy_to_builder_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options__display_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions", b"getDisplayLength", b"()Landroid/icu/text/DisplayOptions$DisplayLength;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions#getDisplayLength()>
pub fn DisplayOptions::display_length(
  self : DisplayOptions,
) -> DisplayOptions_DisplayLength? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options__display_length.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_DisplayLength::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions::display_length_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options__grammatical_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions", b"getGrammaticalCase", b"()Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions#getGrammaticalCase()>
pub fn DisplayOptions::grammatical_case(
  self : DisplayOptions,
) -> DisplayOptions_GrammaticalCase? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options__grammatical_case.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_GrammaticalCase::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions::grammatical_case_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options__name_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions", b"getNameStyle", b"()Landroid/icu/text/DisplayOptions$NameStyle;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions#getNameStyle()>
pub fn DisplayOptions::name_style(
  self : DisplayOptions,
) -> DisplayOptions_NameStyle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options__name_style.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_NameStyle::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions::name_style_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options__noun_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions", b"getNounClass", b"()Landroid/icu/text/DisplayOptions$NounClass;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions#getNounClass()>
pub fn DisplayOptions::noun_class(
  self : DisplayOptions,
) -> DisplayOptions_NounClass? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options__noun_class.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_NounClass::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions::noun_class_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options__plural_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions", b"getPluralCategory", b"()Landroid/icu/text/DisplayOptions$PluralCategory;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions#getPluralCategory()>
pub fn DisplayOptions::plural_category(
  self : DisplayOptions,
) -> DisplayOptions_PluralCategory? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options__plural_category.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_PluralCategory::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions::plural_category_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options__substitute_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions", b"getSubstituteHandling", b"()Landroid/icu/text/DisplayOptions$SubstituteHandling;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions#getSubstituteHandling()>
pub fn DisplayOptions::substitute_handling(
  self : DisplayOptions,
) -> DisplayOptions_SubstituteHandling? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options__substitute_handling.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_SubstituteHandling::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions::substitute_handling_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayOptions::cast(
  obj : T,
) -> DisplayOptions? {
  @JniRuntime.cast(obj.as_jobject())
}
