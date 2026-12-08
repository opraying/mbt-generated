///|
/// signature: <T:Landroid/icu/number/NumberRangeFormatterSettings<*>;>Ljava/lang/Object;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings>
/// java: android.icu.number.NumberRangeFormatterSettings
pub struct NumberRangeFormatterSettings[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for NumberRangeFormatterSettings[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for NumberRangeFormatterSettings[T] with fn from_jobject(
  obj,
) {
  NumberRangeFormatterSettings(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for NumberRangeFormatterSettings[T] with fn static_class_name() {
  Some(b"android/icu/number/NumberRangeFormatterSettings")
}

///|
pub impl[T] Eq for NumberRangeFormatterSettings[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for NumberRangeFormatterSettings[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for NumberRangeFormatterSettings[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberRangeFormatterSettings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberRangeFormatterSettings with Eq::{equal, not_equal}

///|
pub extend NumberRangeFormatterSettings with Hash::{hash_combine, hash}

///|
pub extend NumberRangeFormatterSettings with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for NumberRangeFormatterSettings[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NumberRangeFormatterSettings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberRangeFormatterSettings with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberRangeFormatterSettings {
  fn as_number_range_formatter_settings(Self) -> NumberRangeFormatterSettings[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsNumberRangeFormatterSettings for NumberRangeFormatterSettings[T] with fn as_number_range_formatter_settings(
  self,
) {
  NumberRangeFormatterSettings::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatterSettings with IsNumberRangeFormatterSettings::{
  as_number_range_formatter_settings,
}

///|
pub impl[T] @JavaLang.IsObject for NumberRangeFormatterSettings[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatterSettings with @JavaLang.IsObject::{as_object}

///|
let m_number_range_formatter_settings__collapse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatterSettings", b"collapse", b"(Landroid/icu/number/NumberRangeFormatter$RangeCollapse;)Landroid/icu/number/NumberRangeFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/NumberRangeFormatter$RangeCollapse;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#collapse(android.icu.number.NumberRangeFormatter.RangeCollapse)>
pub fn[T : @JniRuntime.JavaObject, W : IsNumberRangeFormatter_RangeCollapse] NumberRangeFormatterSettings::collapse(
  self : NumberRangeFormatterSettings[T],
  collapse : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter_settings__collapse.invoke_obj_obj(
    self.0,
    collapse.as_number_range_formatter_range_collapse().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatterSettings::collapse_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_settings__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatterSettings", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#equals(java.lang.Object)>
pub fn[T, W : @JavaLang.IsObject] NumberRangeFormatterSettings::equals(
  self : NumberRangeFormatterSettings[T],
  other : W,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter_settings__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
pub fn NumberRangeFormatterSettings::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_settings__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatterSettings", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#hashCode()>
pub fn[T] NumberRangeFormatterSettings::hash_code(
  self : NumberRangeFormatterSettings[T],
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter_settings__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn NumberRangeFormatterSettings::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_settings__identity_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatterSettings", b"identityFallback", b"(Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;)Landroid/icu/number/NumberRangeFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#identityFallback(android.icu.number.NumberRangeFormatter.RangeIdentityFallback)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : IsNumberRangeFormatter_RangeIdentityFallback,
] NumberRangeFormatterSettings::identity_fallback(
  self : NumberRangeFormatterSettings[T],
  identity_fallback : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter_settings__identity_fallback.invoke_obj_obj(
    self.0,
    identity_fallback
    .as_number_range_formatter_range_identity_fallback()
    .as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatterSettings::identity_fallback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_settings__number_formatter_both : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatterSettings", b"numberFormatterBoth", b"(Landroid/icu/number/UnlocalizedNumberFormatter;)Landroid/icu/number/NumberRangeFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/UnlocalizedNumberFormatter;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#numberFormatterBoth(android.icu.number.UnlocalizedNumberFormatter)>
pub fn[T : @JniRuntime.JavaObject, W : IsUnlocalizedNumberFormatter] NumberRangeFormatterSettings::number_formatter_both(
  self : NumberRangeFormatterSettings[T],
  formatter : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter_settings__number_formatter_both.invoke_obj_obj(
    self.0,
    formatter.as_unlocalized_number_formatter().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatterSettings::number_formatter_both_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_settings__number_formatter_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatterSettings", b"numberFormatterFirst", b"(Landroid/icu/number/UnlocalizedNumberFormatter;)Landroid/icu/number/NumberRangeFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/UnlocalizedNumberFormatter;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#numberFormatterFirst(android.icu.number.UnlocalizedNumberFormatter)>
pub fn[T : @JniRuntime.JavaObject, W : IsUnlocalizedNumberFormatter] NumberRangeFormatterSettings::number_formatter_first(
  self : NumberRangeFormatterSettings[T],
  formatter_first : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter_settings__number_formatter_first.invoke_obj_obj(
    self.0,
    formatter_first.as_unlocalized_number_formatter().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatterSettings::number_formatter_first_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_settings__number_formatter_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatterSettings", b"numberFormatterSecond", b"(Landroid/icu/number/UnlocalizedNumberFormatter;)Landroid/icu/number/NumberRangeFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/UnlocalizedNumberFormatter;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#numberFormatterSecond(android.icu.number.UnlocalizedNumberFormatter)>
pub fn[T : @JniRuntime.JavaObject, W : IsUnlocalizedNumberFormatter] NumberRangeFormatterSettings::number_formatter_second(
  self : NumberRangeFormatterSettings[T],
  formatter_second : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter_settings__number_formatter_second.invoke_obj_obj(
    self.0,
    formatter_second.as_unlocalized_number_formatter().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatterSettings::number_formatter_second_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[W : @JniRuntime.JavaObject, T] NumberRangeFormatterSettings::cast(
  obj : W,
) -> NumberRangeFormatterSettings[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
