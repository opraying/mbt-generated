///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DisplayOptions$GrammaticalCase;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase>
/// java: android.icu.text.DisplayOptions$GrammaticalCase
pub struct DisplayOptions_GrammaticalCase(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_GrammaticalCase with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_GrammaticalCase with fn from_jobject(
  obj,
) {
  DisplayOptions_GrammaticalCase(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_GrammaticalCase with fn static_class_name() {
  Some(b"android/icu/text/DisplayOptions$GrammaticalCase")
}

///|
pub impl Eq for DisplayOptions_GrammaticalCase with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayOptions_GrammaticalCase with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayOptions_GrammaticalCase with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayOptions_GrammaticalCase with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayOptions_GrammaticalCase with Eq::{equal, not_equal}

///|
pub extend DisplayOptions_GrammaticalCase with Hash::{hash_combine, hash}

///|
pub extend DisplayOptions_GrammaticalCase with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayOptions_GrammaticalCase with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayOptions_GrammaticalCase",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayOptions_GrammaticalCase with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayOptions_GrammaticalCase {
  fn as_display_options_grammatical_case(Self) -> DisplayOptions_GrammaticalCase
}

///|
pub impl IsDisplayOptions_GrammaticalCase for DisplayOptions_GrammaticalCase with fn as_display_options_grammatical_case(
  self,
) {
  self
}

///|
pub extend DisplayOptions_GrammaticalCase with IsDisplayOptions_GrammaticalCase::{
  as_display_options_grammatical_case,
}

///|
pub impl @JavaIo.IsSerializable for DisplayOptions_GrammaticalCase with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_GrammaticalCase with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for DisplayOptions_GrammaticalCase with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_GrammaticalCase with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for DisplayOptions_GrammaticalCase with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DisplayOptions_GrammaticalCase with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DisplayOptions_GrammaticalCase with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayOptions_GrammaticalCase with @JavaLang.IsObject::{as_object}

///|
let f_display_options_grammatical_case__ablative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"ABLATIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#ABLATIVE>
pub fn DisplayOptions_GrammaticalCase::get_ablative() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__ablative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::ablative_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__accusative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"ACCUSATIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#ACCUSATIVE>
pub fn DisplayOptions_GrammaticalCase::get_accusative() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__accusative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::accusative_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__comitative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"COMITATIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#COMITATIVE>
pub fn DisplayOptions_GrammaticalCase::get_comitative() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__comitative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::comitative_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__dative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"DATIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#DATIVE>
pub fn DisplayOptions_GrammaticalCase::get_dative() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__dative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::dative_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__ergative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"ERGATIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#ERGATIVE>
pub fn DisplayOptions_GrammaticalCase::get_ergative() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__ergative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::ergative_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__genitive : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"GENITIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#GENITIVE>
pub fn DisplayOptions_GrammaticalCase::get_genitive() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__genitive.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::genitive_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__instrumental : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"INSTRUMENTAL", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#INSTRUMENTAL>
pub fn DisplayOptions_GrammaticalCase::get_instrumental() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__instrumental.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::instrumental_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__locative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"LOCATIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#LOCATIVE>
pub fn DisplayOptions_GrammaticalCase::get_locative() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__locative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::locative_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__locative_copulative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"LOCATIVE_COPULATIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#LOCATIVE_COPULATIVE>
pub fn DisplayOptions_GrammaticalCase::get_locative_copulative() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match
    f_display_options_grammatical_case__locative_copulative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::locative_copulative_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__nominative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"NOMINATIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#NOMINATIVE>
pub fn DisplayOptions_GrammaticalCase::get_nominative() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__nominative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::nominative_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__oblique : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"OBLIQUE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#OBLIQUE>
pub fn DisplayOptions_GrammaticalCase::get_oblique() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__oblique.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::oblique_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__prepositional : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"PREPOSITIONAL", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#PREPOSITIONAL>
pub fn DisplayOptions_GrammaticalCase::get_prepositional() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__prepositional.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::prepositional_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__sociative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"SOCIATIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#SOCIATIVE>
pub fn DisplayOptions_GrammaticalCase::get_sociative() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__sociative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::sociative_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__undefined : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"UNDEFINED", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#UNDEFINED>
pub fn DisplayOptions_GrammaticalCase::get_undefined() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__undefined.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::undefined_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__values : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"VALUES", b"Ljava/util/List;",
  true,
)

///|
/// signature: Ljava/util/List<Landroid/icu/text/DisplayOptions$GrammaticalCase;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#VALUES>
pub fn DisplayOptions_GrammaticalCase::get_values() -> @JavaUtil.List[
  @JniRuntime.JObject,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__values.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::values_field_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_grammatical_case__vocative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"VOCATIVE", b"Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#VOCATIVE>
pub fn DisplayOptions_GrammaticalCase::get_vocative() -> DisplayOptions_GrammaticalCase raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_grammatical_case__vocative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_GrammaticalCase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_GrammaticalCase::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::vocative_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_grammatical_case__from_identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"fromIdentifier", b"(Ljava/lang/String;)Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#fromIdentifier(java.lang.String)>
pub fn DisplayOptions_GrammaticalCase::from_identifier(
  identifier : String,
) -> DisplayOptions_GrammaticalCase? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_display_options_grammatical_case__from_identifier.borrow_args(1)
  args.set_string(0, identifier)
  let value = m_display_options_grammatical_case__from_identifier.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_display_options_grammatical_case__from_identifier.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_GrammaticalCase::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::from_identifier_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_grammatical_case__identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"getIdentifier", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#getIdentifier()>
pub fn DisplayOptions_GrammaticalCase::identifier(
  self : DisplayOptions_GrammaticalCase,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_grammatical_case__identifier.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn DisplayOptions_GrammaticalCase::identifier_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_grammatical_case__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#valueOf(java.lang.String)>
pub fn DisplayOptions_GrammaticalCase::value_of(
  name : String,
) -> DisplayOptions_GrammaticalCase? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_display_options_grammatical_case__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_display_options_grammatical_case__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_display_options_grammatical_case__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_GrammaticalCase::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::value_of_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_grammatical_case__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$GrammaticalCase", b"values", b"()[Landroid/icu/text/DisplayOptions$GrammaticalCase;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.GrammaticalCase#values()>
pub fn DisplayOptions_GrammaticalCase::values() -> @JniRuntime.JObjectArray[
  DisplayOptions_GrammaticalCase,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_grammatical_case__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_GrammaticalCase::values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayOptions_GrammaticalCase::cast(
  obj : T,
) -> DisplayOptions_GrammaticalCase? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DisplayOptions_GrammaticalCase::name(
  self : DisplayOptions_GrammaticalCase,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_GrammaticalCase] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DisplayOptions_GrammaticalCase::ordinal(
  self : DisplayOptions_GrammaticalCase,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_GrammaticalCase] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DisplayOptions_GrammaticalCase::to_string_(
  self : DisplayOptions_GrammaticalCase,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_GrammaticalCase] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayOptions_GrammaticalCase::equals(
  self : DisplayOptions_GrammaticalCase,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DisplayOptions_GrammaticalCase] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DisplayOptions_GrammaticalCase::hash_code(
  self : DisplayOptions_GrammaticalCase,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_GrammaticalCase] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DisplayOptions_GrammaticalCase::clone(
  self : DisplayOptions_GrammaticalCase,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DisplayOptions_GrammaticalCase] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDisplayOptions_GrammaticalCase] DisplayOptions_GrammaticalCase::compare_to(
  self : DisplayOptions_GrammaticalCase,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_GrammaticalCase] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_display_options_grammatical_case())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DisplayOptions_GrammaticalCase::declaring_class(
  self : DisplayOptions_GrammaticalCase,
) -> @JavaLang.Class[DisplayOptions_GrammaticalCase] {
  let super_ : @JavaLang.Enum[DisplayOptions_GrammaticalCase] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DisplayOptions_GrammaticalCase::finalize(
  self : DisplayOptions_GrammaticalCase,
) -> Unit {
  let super_ : @JavaLang.Enum[DisplayOptions_GrammaticalCase] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
