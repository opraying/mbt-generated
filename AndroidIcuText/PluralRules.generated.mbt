///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules>
/// java: android.icu.text.PluralRules
pub struct PluralRules(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PluralRules with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PluralRules with fn from_jobject(obj) {
  PluralRules(obj)
}

///|
pub impl @JniRuntime.JavaObject for PluralRules with fn static_class_name() {
  Some(b"android/icu/text/PluralRules")
}

///|
pub impl Eq for PluralRules with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PluralRules with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PluralRules with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PluralRules with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PluralRules with Eq::{equal, not_equal}

///|
pub extend PluralRules with Hash::{hash_combine, hash}

///|
pub extend PluralRules with Show::{output, to_string}

///|
pub impl @debug.Debug for PluralRules with fn to_repr(self) {
  @debug.Repr::opaque_("PluralRules", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PluralRules with @debug.Debug::{to_repr}

///|
pub(open) trait IsPluralRules {
  fn as_plural_rules(Self) -> PluralRules
}

///|
pub impl IsPluralRules for PluralRules with fn as_plural_rules(self) {
  self
}

///|
pub extend PluralRules with IsPluralRules::{as_plural_rules}

///|
pub impl @JavaIo.IsSerializable for PluralRules with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PluralRules with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for PluralRules with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PluralRules with @JavaLang.IsObject::{as_object}

///|
let f_plural_rules__default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/PluralRules", b"DEFAULT", b"Landroid/icu/text/PluralRules;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#DEFAULT>
pub fn PluralRules::get_default() -> PluralRules? {
  match f_plural_rules__default.get_static_obj() {
    None => None
    Some(obj) => Some(PluralRules::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#KEYWORD_FEW>
pub const PluralRules_KEYWORD_FEW : String = "few"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#KEYWORD_MANY>
pub const PluralRules_KEYWORD_MANY : String = "many"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#KEYWORD_ONE>
pub const PluralRules_KEYWORD_ONE : String = "one"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#KEYWORD_OTHER>
pub const PluralRules_KEYWORD_OTHER : String = "other"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#KEYWORD_TWO>
pub const PluralRules_KEYWORD_TWO : String = "two"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#KEYWORD_ZERO>
pub const PluralRules_KEYWORD_ZERO : String = "zero"

///|
let f_plural_rules__no_unique_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/PluralRules", b"NO_UNIQUE_VALUE", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#NO_UNIQUE_VALUE>
pub fn PluralRules::get_no_unique_value() -> Double {
  f_plural_rules__no_unique_value.get_static_f64()
}

///|
let m_plural_rules__create_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"createRules", b"(Ljava/lang/String;)Landroid/icu/text/PluralRules;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#createRules(java.lang.String)>
pub fn PluralRules::create_rules(description : String) -> PluralRules? {
  let args = m_plural_rules__create_rules.borrow_args(1)
  args.set_string(0, description)
  let value = m_plural_rules__create_rules.invoke_static_obj(args)
  args.drop_locals()
  m_plural_rules__create_rules.release_args()
  match value {
    None => None
    Some(obj) => Some(PluralRules::from_jobject(obj))
  }
}

///|
let m_plural_rules__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"equals", b"(Landroid/icu/text/PluralRules;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#equals(android.icu.text.PluralRules)>
pub fn[T : IsPluralRules] PluralRules::equals(
  self : PluralRules,
  rhs : T,
) -> Bool {
  let value = m_plural_rules__equals.invoke_bool_obj(
    self.0,
    rhs.as_plural_rules().as_jobject(),
  )
  value
}

///|
let m_plural_rules__equals_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PluralRules::equals_object(
  self : PluralRules,
  rhs : T,
) -> Bool {
  let value = m_plural_rules__equals_object.invoke_bool_obj(
    self.0,
    rhs.as_object().as_jobject(),
  )
  value
}

///|
let m_plural_rules__for_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"forLocale", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/PluralRules;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#forLocale(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] PluralRules::for_locale(
  locale : T,
) -> PluralRules? {
  let value = m_plural_rules__for_locale.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PluralRules::from_jobject(obj))
  }
}

///|
let m_plural_rules__for_locale_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"forLocale", b"(Ljava/util/Locale;)Landroid/icu/text/PluralRules;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#forLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] PluralRules::for_locale_locale(
  locale : T,
) -> PluralRules? {
  let value = m_plural_rules__for_locale_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PluralRules::from_jobject(obj))
  }
}

///|
let m_plural_rules__for_locale_locale_plural_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"forLocale", b"(Ljava/util/Locale;Landroid/icu/text/PluralRules$PluralType;)Landroid/icu/text/PluralRules;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#forLocale(java.util.Locale,%20android.icu.text.PluralRules.PluralType)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : IsPluralRules_PluralType] PluralRules::for_locale_locale_plural_type(
  locale : T0,
  type_ : T1,
) -> PluralRules? {
  let args = m_plural_rules__for_locale_locale_plural_type.borrow_args(2)
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_plural_rules_plural_type().as_jobject()
  args.set_obj(1, held1)
  let value = m_plural_rules__for_locale_locale_plural_type.invoke_static_obj(
    args,
  )
  m_plural_rules__for_locale_locale_plural_type.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PluralRules::from_jobject(obj))
  }
}

///|
let m_plural_rules__for_locale_plural_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"forLocale", b"(Landroid/icu/util/ULocale;Landroid/icu/text/PluralRules$PluralType;)Landroid/icu/text/PluralRules;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#forLocale(android.icu.util.ULocale,%20android.icu.text.PluralRules.PluralType)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : IsPluralRules_PluralType] PluralRules::for_locale_plural_type(
  locale : T0,
  type_ : T1,
) -> PluralRules? {
  let args = m_plural_rules__for_locale_plural_type.borrow_args(2)
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_plural_rules_plural_type().as_jobject()
  args.set_obj(1, held1)
  let value = m_plural_rules__for_locale_plural_type.invoke_static_obj(args)
  m_plural_rules__for_locale_plural_type.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PluralRules::from_jobject(obj))
  }
}

///|
let m_plural_rules__get_all_keyword_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"getAllKeywordValues", b"(Ljava/lang/String;)Ljava/util/Collection;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/Collection<Ljava/lang/Double;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#getAllKeywordValues(java.lang.String)>
pub fn PluralRules::get_all_keyword_values(
  self : PluralRules,
  keyword : String,
) -> @JavaUtil.Collection[@JavaLang.JDouble]? {
  let args = m_plural_rules__get_all_keyword_values.borrow_args(1)
  args.set_string(0, keyword)
  let value = m_plural_rules__get_all_keyword_values.invoke_obj(self.0, args)
  args.drop_locals()
  m_plural_rules__get_all_keyword_values.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Collection::from_jobject(obj))
  }
}

///|
let m_plural_rules__get_samples : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"getSamples", b"(Ljava/lang/String;)Ljava/util/Collection;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/Collection<Ljava/lang/Double;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#getSamples(java.lang.String)>
pub fn PluralRules::get_samples(
  self : PluralRules,
  keyword : String,
) -> @JavaUtil.Collection[@JavaLang.JDouble]? {
  let args = m_plural_rules__get_samples.borrow_args(1)
  args.set_string(0, keyword)
  let value = m_plural_rules__get_samples.invoke_obj(self.0, args)
  args.drop_locals()
  m_plural_rules__get_samples.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Collection::from_jobject(obj))
  }
}

///|
let m_plural_rules__get_unique_keyword_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"getUniqueKeywordValue", b"(Ljava/lang/String;)D",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#getUniqueKeywordValue(java.lang.String)>
pub fn PluralRules::get_unique_keyword_value(
  self : PluralRules,
  keyword : String,
) -> Double {
  let args = m_plural_rules__get_unique_keyword_value.borrow_args(1)
  args.set_string(0, keyword)
  let value = m_plural_rules__get_unique_keyword_value.invoke_f64(self.0, args)
  args.drop_locals()
  m_plural_rules__get_unique_keyword_value.release_args()
  value
}

///|
let m_plural_rules__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#hashCode()>
pub fn PluralRules::hash_code(self : PluralRules) -> Int32 {
  let value = m_plural_rules__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_plural_rules__keywords : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"getKeywords", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#getKeywords()>
pub fn PluralRules::keywords(
  self : PluralRules,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_plural_rules__keywords.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_plural_rules__parse_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"parseDescription", b"(Ljava/lang/String;)Landroid/icu/text/PluralRules;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#parseDescription(java.lang.String)>
pub fn PluralRules::parse_description(
  description : String,
) -> PluralRules? raise @JniRuntime.JniError {
  let args = m_plural_rules__parse_description.borrow_args(1)
  args.set_string(0, description)
  let value = m_plural_rules__parse_description.invoke_static_obj(args)
  args.drop_locals()
  m_plural_rules__parse_description.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(PluralRules::from_jobject(obj))
  }
}

///|
let m_plural_rules__select : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"select", b"(D)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#select(double)>
pub fn PluralRules::select(self : PluralRules, number : Double) -> String? {
  let args = m_plural_rules__select.borrow_args(1)
  args.set_f64(0, number)
  let value = m_plural_rules__select.invoke_string(self.0, args)
  m_plural_rules__select.release_args()
  value
}

///|
let m_plural_rules__select_formatted_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"select", b"(Landroid/icu/number/FormattedNumber;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#select(android.icu.number.FormattedNumber)>
pub fn PluralRules::select_formatted_number(
  self : PluralRules,
  number : @JniRuntime.JObject,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_plural_rules__select_formatted_number.invoke_string_obj(
    self.0,
    number.as_jobject(),
  )
  value
}

///|
pub fn PluralRules::select_formatted_number_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_plural_rules__select_formatted_number_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"select", b"(Landroid/icu/number/FormattedNumberRange;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#select(android.icu.number.FormattedNumberRange)>
pub fn PluralRules::select_formatted_number_range(
  self : PluralRules,
  range : @JniRuntime.JObject,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_plural_rules__select_formatted_number_range.invoke_string_obj(
    self.0,
    range.as_jobject(),
  )
  value
}

///|
pub fn PluralRules::select_formatted_number_range_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_plural_rules__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules#toString()>
pub fn PluralRules::to_string_(self : PluralRules) -> String? {
  let value = m_plural_rules__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PluralRules::cast(obj : T) -> PluralRules? {
  @JniRuntime.cast(obj.as_jobject())
}
