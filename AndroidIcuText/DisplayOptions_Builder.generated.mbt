///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Builder>
/// java: android.icu.text.DisplayOptions$Builder
pub struct DisplayOptions_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_Builder with fn from_jobject(
  obj,
) {
  DisplayOptions_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_Builder with fn static_class_name() {
  Some(b"android/icu/text/DisplayOptions$Builder")
}

///|
pub impl Eq for DisplayOptions_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayOptions_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayOptions_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayOptions_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayOptions_Builder with Eq::{equal, not_equal}

///|
pub extend DisplayOptions_Builder with Hash::{hash_combine, hash}

///|
pub extend DisplayOptions_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayOptions_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayOptions_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayOptions_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayOptions_Builder {
  fn as_display_options_builder(Self) -> DisplayOptions_Builder
}

///|
pub impl IsDisplayOptions_Builder for DisplayOptions_Builder with fn as_display_options_builder(
  self,
) {
  self
}

///|
pub extend DisplayOptions_Builder with IsDisplayOptions_Builder::{
  as_display_options_builder,
}

///|
pub impl @JavaLang.IsObject for DisplayOptions_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayOptions_Builder with @JavaLang.IsObject::{as_object}

///|
let m_display_options_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$Builder", b"build", b"()Landroid/icu/text/DisplayOptions;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Builder#build()>
pub fn DisplayOptions_Builder::build(
  self : DisplayOptions_Builder,
) -> DisplayOptions? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayOptions::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_builder__set_capitalization : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$Builder", b"setCapitalization", b"(Landroid/icu/text/DisplayOptions$Capitalization;)Landroid/icu/text/DisplayOptions$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Builder#setCapitalization(android.icu.text.DisplayOptions.Capitalization)>
pub fn[T : IsDisplayOptions_Capitalization] DisplayOptions_Builder::set_capitalization(
  self : DisplayOptions_Builder,
  capitalization : T,
) -> DisplayOptions_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_builder__set_capitalization.invoke_obj_obj(
    self.0,
    capitalization.as_display_options_capitalization().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Builder::set_capitalization_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_builder__set_display_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$Builder", b"setDisplayLength", b"(Landroid/icu/text/DisplayOptions$DisplayLength;)Landroid/icu/text/DisplayOptions$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Builder#setDisplayLength(android.icu.text.DisplayOptions.DisplayLength)>
pub fn[T : IsDisplayOptions_DisplayLength] DisplayOptions_Builder::set_display_length(
  self : DisplayOptions_Builder,
  display_length : T,
) -> DisplayOptions_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_builder__set_display_length.invoke_obj_obj(
    self.0,
    display_length.as_display_options_display_length().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Builder::set_display_length_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_builder__set_grammatical_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$Builder", b"setGrammaticalCase", b"(Landroid/icu/text/DisplayOptions$GrammaticalCase;)Landroid/icu/text/DisplayOptions$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Builder#setGrammaticalCase(android.icu.text.DisplayOptions.GrammaticalCase)>
pub fn[T : IsDisplayOptions_GrammaticalCase] DisplayOptions_Builder::set_grammatical_case(
  self : DisplayOptions_Builder,
  grammatical_case : T,
) -> DisplayOptions_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_builder__set_grammatical_case.invoke_obj_obj(
    self.0,
    grammatical_case.as_display_options_grammatical_case().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Builder::set_grammatical_case_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_builder__set_name_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$Builder", b"setNameStyle", b"(Landroid/icu/text/DisplayOptions$NameStyle;)Landroid/icu/text/DisplayOptions$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Builder#setNameStyle(android.icu.text.DisplayOptions.NameStyle)>
pub fn[T : IsDisplayOptions_NameStyle] DisplayOptions_Builder::set_name_style(
  self : DisplayOptions_Builder,
  name_style : T,
) -> DisplayOptions_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_builder__set_name_style.invoke_obj_obj(
    self.0,
    name_style.as_display_options_name_style().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Builder::set_name_style_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_builder__set_noun_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$Builder", b"setNounClass", b"(Landroid/icu/text/DisplayOptions$NounClass;)Landroid/icu/text/DisplayOptions$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Builder#setNounClass(android.icu.text.DisplayOptions.NounClass)>
pub fn[T : IsDisplayOptions_NounClass] DisplayOptions_Builder::set_noun_class(
  self : DisplayOptions_Builder,
  noun_class : T,
) -> DisplayOptions_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_builder__set_noun_class.invoke_obj_obj(
    self.0,
    noun_class.as_display_options_noun_class().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Builder::set_noun_class_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_builder__set_plural_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$Builder", b"setPluralCategory", b"(Landroid/icu/text/DisplayOptions$PluralCategory;)Landroid/icu/text/DisplayOptions$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Builder#setPluralCategory(android.icu.text.DisplayOptions.PluralCategory)>
pub fn[T : IsDisplayOptions_PluralCategory] DisplayOptions_Builder::set_plural_category(
  self : DisplayOptions_Builder,
  plural_category : T,
) -> DisplayOptions_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_builder__set_plural_category.invoke_obj_obj(
    self.0,
    plural_category.as_display_options_plural_category().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Builder::set_plural_category_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_builder__set_substitute_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$Builder", b"setSubstituteHandling", b"(Landroid/icu/text/DisplayOptions$SubstituteHandling;)Landroid/icu/text/DisplayOptions$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Builder#setSubstituteHandling(android.icu.text.DisplayOptions.SubstituteHandling)>
pub fn[T : IsDisplayOptions_SubstituteHandling] DisplayOptions_Builder::set_substitute_handling(
  self : DisplayOptions_Builder,
  substitute_handling : T,
) -> DisplayOptions_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_builder__set_substitute_handling.invoke_obj_obj(
    self.0,
    substitute_handling.as_display_options_substitute_handling().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Builder::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Builder::set_substitute_handling_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayOptions_Builder::cast(
  obj : T,
) -> DisplayOptions_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
