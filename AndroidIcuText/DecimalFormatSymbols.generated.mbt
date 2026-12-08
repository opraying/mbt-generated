///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols>
/// java: android.icu.text.DecimalFormatSymbols
pub struct DecimalFormatSymbols(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DecimalFormatSymbols with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DecimalFormatSymbols with fn from_jobject(
  obj,
) {
  DecimalFormatSymbols(obj)
}

///|
pub impl @JniRuntime.JavaObject for DecimalFormatSymbols with fn static_class_name() {
  Some(b"android/icu/text/DecimalFormatSymbols")
}

///|
pub impl Eq for DecimalFormatSymbols with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DecimalFormatSymbols with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DecimalFormatSymbols with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DecimalFormatSymbols with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DecimalFormatSymbols with Eq::{equal, not_equal}

///|
pub extend DecimalFormatSymbols with Hash::{hash_combine, hash}

///|
pub extend DecimalFormatSymbols with Show::{output, to_string}

///|
pub impl @debug.Debug for DecimalFormatSymbols with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DecimalFormatSymbols",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DecimalFormatSymbols with @debug.Debug::{to_repr}

///|
pub(open) trait IsDecimalFormatSymbols {
  fn as_decimal_format_symbols(Self) -> DecimalFormatSymbols
}

///|
pub impl IsDecimalFormatSymbols for DecimalFormatSymbols with fn as_decimal_format_symbols(
  self,
) {
  self
}

///|
pub extend DecimalFormatSymbols with IsDecimalFormatSymbols::{
  as_decimal_format_symbols,
}

///|
pub impl @JavaIo.IsSerializable for DecimalFormatSymbols with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DecimalFormatSymbols with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for DecimalFormatSymbols with fn as_cloneable(
  self,
) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend DecimalFormatSymbols with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for DecimalFormatSymbols with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DecimalFormatSymbols with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#CURRENCY_SPC_CURRENCY_MATCH>
pub const DecimalFormatSymbols_CURRENCY_SPC_CURRENCY_MATCH : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#CURRENCY_SPC_INSERT>
pub const DecimalFormatSymbols_CURRENCY_SPC_INSERT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#CURRENCY_SPC_SURROUNDING_MATCH>
pub const DecimalFormatSymbols_CURRENCY_SPC_SURROUNDING_MATCH : Int32 = 1

///|
let m_decimal_format_symbols__available_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getAvailableLocales", b"()[Ljava/util/Locale;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getAvailableLocales()>
pub fn DecimalFormatSymbols::available_locales() -> @JniRuntime.JObjectArray[
  @JavaUtil.Locale,
]? {
  let value = m_decimal_format_symbols__available_locales.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_decimal_format_symbols__available_u_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getAvailableULocales", b"()[Landroid/icu/util/ULocale;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getAvailableULocales()>
pub fn DecimalFormatSymbols::available_u_locales() -> @JniRuntime.JObjectArray[
  @AndroidIcuUtil.ULocale,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_decimal_format_symbols__available_u_locales.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DecimalFormatSymbols::available_u_locales_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_decimal_format_symbols__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#clone()>
pub fn DecimalFormatSymbols::clone(
  self : DecimalFormatSymbols,
) -> @JavaLang.Object? {
  let value = m_decimal_format_symbols__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_decimal_format_symbols__currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getCurrency", b"()Landroid/icu/util/Currency;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getCurrency()>
pub fn DecimalFormatSymbols::currency(
  self : DecimalFormatSymbols,
) -> @AndroidIcuUtil.Currency? {
  let value = m_decimal_format_symbols__currency.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.Currency::from_jobject(obj))
  }
}

///|
let m_decimal_format_symbols__currency_symbol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getCurrencySymbol", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getCurrencySymbol()>
pub fn DecimalFormatSymbols::currency_symbol(
  self : DecimalFormatSymbols,
) -> String? {
  let value = m_decimal_format_symbols__currency_symbol.invoke_string_0(self.0)
  value
}

///|
let m_decimal_format_symbols__decimal_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getDecimalSeparator", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getDecimalSeparator()>
pub fn DecimalFormatSymbols::decimal_separator(
  self : DecimalFormatSymbols,
) -> UInt16 {
  let value = m_decimal_format_symbols__decimal_separator.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format_symbols__decimal_separator_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getDecimalSeparatorString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getDecimalSeparatorString()>
pub fn DecimalFormatSymbols::decimal_separator_string(
  self : DecimalFormatSymbols,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_decimal_format_symbols__decimal_separator_string.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn DecimalFormatSymbols::decimal_separator_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getDigit", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getDigit()>
pub fn DecimalFormatSymbols::digit(self : DecimalFormatSymbols) -> UInt16 {
  let value = m_decimal_format_symbols__digit.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format_symbols__digit_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getDigitStrings", b"()[Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getDigitStrings()>
pub fn DecimalFormatSymbols::digit_strings(
  self : DecimalFormatSymbols,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_decimal_format_symbols__digit_strings.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DecimalFormatSymbols::digit_strings_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getDigits", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getDigits()>
pub fn DecimalFormatSymbols::digits(
  self : DecimalFormatSymbols,
) -> @JniRuntime.JCharArray? {
  let value = m_decimal_format_symbols__digits.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_decimal_format_symbols__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DecimalFormatSymbols::equals(
  self : DecimalFormatSymbols,
  obj : T,
) -> Bool {
  let value = m_decimal_format_symbols__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_decimal_format_symbols__exponent_multiplication_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getExponentMultiplicationSign", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getExponentMultiplicationSign()>
pub fn DecimalFormatSymbols::exponent_multiplication_sign(
  self : DecimalFormatSymbols,
) -> String? {
  let value = m_decimal_format_symbols__exponent_multiplication_sign.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_decimal_format_symbols__exponent_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getExponentSeparator", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getExponentSeparator()>
pub fn DecimalFormatSymbols::exponent_separator(
  self : DecimalFormatSymbols,
) -> String? {
  let value = m_decimal_format_symbols__exponent_separator.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_decimal_format_symbols__for_numbering_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"forNumberingSystem", b"(Landroid/icu/util/ULocale;Landroid/icu/text/NumberingSystem;)Landroid/icu/text/DecimalFormatSymbols;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#forNumberingSystem(android.icu.util.ULocale,%20android.icu.text.NumberingSystem)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : IsNumberingSystem] DecimalFormatSymbols::for_numbering_system(
  locale : T0,
  ns : T1,
) -> DecimalFormatSymbols? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_decimal_format_symbols__for_numbering_system.borrow_args(2)
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = ns.as_numbering_system().as_jobject()
  args.set_obj(1, held1)
  let value = m_decimal_format_symbols__for_numbering_system.invoke_static_obj(
    args,
  )
  m_decimal_format_symbols__for_numbering_system.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DecimalFormatSymbols::from_jobject(obj))
  }
}

///|
pub fn DecimalFormatSymbols::for_numbering_system_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_decimal_format_symbols__for_numbering_system_locale_numbering_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"forNumberingSystem", b"(Ljava/util/Locale;Landroid/icu/text/NumberingSystem;)Landroid/icu/text/DecimalFormatSymbols;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#forNumberingSystem(java.util.Locale,%20android.icu.text.NumberingSystem)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : IsNumberingSystem] DecimalFormatSymbols::for_numbering_system_locale_numbering_system(
  locale : T0,
  ns : T1,
) -> DecimalFormatSymbols? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_decimal_format_symbols__for_numbering_system_locale_numbering_system.borrow_args(
    2,
  )
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = ns.as_numbering_system().as_jobject()
  args.set_obj(1, held1)
  let value = m_decimal_format_symbols__for_numbering_system_locale_numbering_system.invoke_static_obj(
    args,
  )
  m_decimal_format_symbols__for_numbering_system_locale_numbering_system.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DecimalFormatSymbols::from_jobject(obj))
  }
}

///|
pub fn DecimalFormatSymbols::for_numbering_system_locale_numbering_system_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_decimal_format_symbols__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/DecimalFormatSymbols;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DecimalFormatSymbols::get_instance(
  locale : T,
) -> DecimalFormatSymbols? {
  let value = m_decimal_format_symbols__get_instance.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DecimalFormatSymbols::from_jobject(obj))
  }
}

///|
let m_decimal_format_symbols__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/DecimalFormatSymbols;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DecimalFormatSymbols::get_instance_locale(
  locale : T,
) -> DecimalFormatSymbols? {
  let value = m_decimal_format_symbols__get_instance_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DecimalFormatSymbols::from_jobject(obj))
  }
}

///|
let m_decimal_format_symbols__get_pattern_for_currency_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getPatternForCurrencySpacing", b"(IZ)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getPatternForCurrencySpacing(int,%20boolean)>
pub fn DecimalFormatSymbols::get_pattern_for_currency_spacing(
  self : DecimalFormatSymbols,
  item_type : Int32,
  before_currency : Bool,
) -> String? {
  let args = m_decimal_format_symbols__get_pattern_for_currency_spacing.borrow_args(
    2,
  )
  args.set_i32(0, item_type)
  args.set_bool(1, before_currency)
  let value = m_decimal_format_symbols__get_pattern_for_currency_spacing.invoke_string(
    self.0,
    args,
  )
  m_decimal_format_symbols__get_pattern_for_currency_spacing.release_args()
  value
}

///|
let m_decimal_format_symbols__grouping_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getGroupingSeparator", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getGroupingSeparator()>
pub fn DecimalFormatSymbols::grouping_separator(
  self : DecimalFormatSymbols,
) -> UInt16 {
  let value = m_decimal_format_symbols__grouping_separator.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format_symbols__grouping_separator_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getGroupingSeparatorString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getGroupingSeparatorString()>
pub fn DecimalFormatSymbols::grouping_separator_string(
  self : DecimalFormatSymbols,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_decimal_format_symbols__grouping_separator_string.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn DecimalFormatSymbols::grouping_separator_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#hashCode()>
pub fn DecimalFormatSymbols::hash_code(self : DecimalFormatSymbols) -> Int32 {
  let value = m_decimal_format_symbols__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format_symbols__infinity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getInfinity", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getInfinity()>
pub fn DecimalFormatSymbols::infinity(self : DecimalFormatSymbols) -> String? {
  let value = m_decimal_format_symbols__infinity.invoke_string_0(self.0)
  value
}

///|
let m_decimal_format_symbols__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getInstance", b"()Landroid/icu/text/DecimalFormatSymbols;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getInstance()>
pub fn DecimalFormatSymbols::instance() -> DecimalFormatSymbols? {
  let value = m_decimal_format_symbols__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(DecimalFormatSymbols::from_jobject(obj))
  }
}

///|
let m_decimal_format_symbols__international_currency_symbol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getInternationalCurrencySymbol", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getInternationalCurrencySymbol()>
pub fn DecimalFormatSymbols::international_currency_symbol(
  self : DecimalFormatSymbols,
) -> String? {
  let value = m_decimal_format_symbols__international_currency_symbol.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_decimal_format_symbols__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getLocale", b"()Ljava/util/Locale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getLocale()>
pub fn DecimalFormatSymbols::locale(
  self : DecimalFormatSymbols,
) -> @JavaUtil.Locale? {
  let value = m_decimal_format_symbols__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_decimal_format_symbols__minus_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getMinusSign", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getMinusSign()>
pub fn DecimalFormatSymbols::minus_sign(self : DecimalFormatSymbols) -> UInt16 {
  let value = m_decimal_format_symbols__minus_sign.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format_symbols__minus_sign_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getMinusSignString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getMinusSignString()>
pub fn DecimalFormatSymbols::minus_sign_string(
  self : DecimalFormatSymbols,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_decimal_format_symbols__minus_sign_string.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn DecimalFormatSymbols::minus_sign_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__monetary_decimal_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getMonetaryDecimalSeparator", b"()C",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getMonetaryDecimalSeparator()>
pub fn DecimalFormatSymbols::monetary_decimal_separator(
  self : DecimalFormatSymbols,
) -> UInt16 {
  let value = m_decimal_format_symbols__monetary_decimal_separator.invoke_char_0(
    self.0,
  )
  value
}

///|
let m_decimal_format_symbols__monetary_decimal_separator_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getMonetaryDecimalSeparatorString",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getMonetaryDecimalSeparatorString()>
pub fn DecimalFormatSymbols::monetary_decimal_separator_string(
  self : DecimalFormatSymbols,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_decimal_format_symbols__monetary_decimal_separator_string.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn DecimalFormatSymbols::monetary_decimal_separator_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__monetary_grouping_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getMonetaryGroupingSeparator", b"()C",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getMonetaryGroupingSeparator()>
pub fn DecimalFormatSymbols::monetary_grouping_separator(
  self : DecimalFormatSymbols,
) -> UInt16 {
  let value = m_decimal_format_symbols__monetary_grouping_separator.invoke_char_0(
    self.0,
  )
  value
}

///|
let m_decimal_format_symbols__monetary_grouping_separator_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getMonetaryGroupingSeparatorString",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getMonetaryGroupingSeparatorString()>
pub fn DecimalFormatSymbols::monetary_grouping_separator_string(
  self : DecimalFormatSymbols,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_decimal_format_symbols__monetary_grouping_separator_string.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn DecimalFormatSymbols::monetary_grouping_separator_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__na_n : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getNaN", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getNaN()>
pub fn DecimalFormatSymbols::na_n(self : DecimalFormatSymbols) -> String? {
  let value = m_decimal_format_symbols__na_n.invoke_string_0(self.0)
  value
}

///|
let m_decimal_format_symbols__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#DecimalFormatSymbols()>
pub fn DecimalFormatSymbols::new() -> DecimalFormatSymbols {
  let made = m_decimal_format_symbols__new.invoke_new_0()
  match made {
    Some(obj) => DecimalFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DecimalFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_decimal_format_symbols__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"<init>", b"(Ljava/util/Locale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#DecimalFormatSymbols(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DecimalFormatSymbols::new_locale(
  locale : T,
) -> DecimalFormatSymbols {
  let made = m_decimal_format_symbols__new_locale.invoke_new_obj(
    locale.as_locale().as_jobject(),
  )
  match made {
    Some(obj) => DecimalFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DecimalFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_decimal_format_symbols__new_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"<init>", b"(Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#DecimalFormatSymbols(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DecimalFormatSymbols::new_u_locale(
  locale : T,
) -> DecimalFormatSymbols {
  let made = m_decimal_format_symbols__new_u_locale.invoke_new_obj(
    locale.as_u_locale().as_jobject(),
  )
  match made {
    Some(obj) => DecimalFormatSymbols::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DecimalFormatSymbols::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_decimal_format_symbols__pad_escape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getPadEscape", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getPadEscape()>
pub fn DecimalFormatSymbols::pad_escape(self : DecimalFormatSymbols) -> UInt16 {
  let value = m_decimal_format_symbols__pad_escape.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format_symbols__pattern_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getPatternSeparator", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getPatternSeparator()>
pub fn DecimalFormatSymbols::pattern_separator(
  self : DecimalFormatSymbols,
) -> UInt16 {
  let value = m_decimal_format_symbols__pattern_separator.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format_symbols__per_mill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getPerMill", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getPerMill()>
pub fn DecimalFormatSymbols::per_mill(self : DecimalFormatSymbols) -> UInt16 {
  let value = m_decimal_format_symbols__per_mill.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format_symbols__per_mill_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getPerMillString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getPerMillString()>
pub fn DecimalFormatSymbols::per_mill_string(
  self : DecimalFormatSymbols,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_decimal_format_symbols__per_mill_string.invoke_string_0(self.0)
  value
}

///|
pub fn DecimalFormatSymbols::per_mill_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__percent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getPercent", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getPercent()>
pub fn DecimalFormatSymbols::percent(self : DecimalFormatSymbols) -> UInt16 {
  let value = m_decimal_format_symbols__percent.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format_symbols__percent_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getPercentString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getPercentString()>
pub fn DecimalFormatSymbols::percent_string(
  self : DecimalFormatSymbols,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_decimal_format_symbols__percent_string.invoke_string_0(self.0)
  value
}

///|
pub fn DecimalFormatSymbols::percent_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__plus_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getPlusSign", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getPlusSign()>
pub fn DecimalFormatSymbols::plus_sign(self : DecimalFormatSymbols) -> UInt16 {
  let value = m_decimal_format_symbols__plus_sign.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format_symbols__plus_sign_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getPlusSignString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getPlusSignString()>
pub fn DecimalFormatSymbols::plus_sign_string(
  self : DecimalFormatSymbols,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_decimal_format_symbols__plus_sign_string.invoke_string_0(self.0)
  value
}

///|
pub fn DecimalFormatSymbols::plus_sign_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__set_currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setCurrency", b"(Landroid/icu/util/Currency;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setCurrency(android.icu.util.Currency)>
pub fn[T : @AndroidIcuUtil.IsCurrency] DecimalFormatSymbols::set_currency(
  self : DecimalFormatSymbols,
  currency : T,
) -> Unit {
  m_decimal_format_symbols__set_currency.invoke_void_obj(
    self.0,
    currency.as_currency().as_jobject(),
  )
}

///|
let m_decimal_format_symbols__set_currency_symbol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setCurrencySymbol", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setCurrencySymbol(java.lang.String)>
pub fn DecimalFormatSymbols::set_currency_symbol(
  self : DecimalFormatSymbols,
  currency : String,
) -> Unit {
  let args = m_decimal_format_symbols__set_currency_symbol.borrow_args(1)
  args.set_string(0, currency)
  m_decimal_format_symbols__set_currency_symbol.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format_symbols__set_currency_symbol.release_args()
}

///|
let m_decimal_format_symbols__set_decimal_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setDecimalSeparator", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setDecimalSeparator(char)>
pub fn DecimalFormatSymbols::set_decimal_separator(
  self : DecimalFormatSymbols,
  decimal_separator : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_decimal_separator.borrow_args(1)
  args.set_u16(0, decimal_separator)
  m_decimal_format_symbols__set_decimal_separator.invoke_void(self.0, args)
  m_decimal_format_symbols__set_decimal_separator.release_args()
}

///|
let m_decimal_format_symbols__set_decimal_separator_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setDecimalSeparatorString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setDecimalSeparatorString(java.lang.String)>
pub fn DecimalFormatSymbols::set_decimal_separator_string(
  self : DecimalFormatSymbols,
  decimal_separator_string : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_decimal_format_symbols__set_decimal_separator_string.borrow_args(
    1,
  )
  args.set_string(0, decimal_separator_string)
  m_decimal_format_symbols__set_decimal_separator_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_decimal_format_symbols__set_decimal_separator_string.release_args()
}

///|
pub fn DecimalFormatSymbols::set_decimal_separator_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__set_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setDigit", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setDigit(char)>
pub fn DecimalFormatSymbols::set_digit(
  self : DecimalFormatSymbols,
  digit : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_digit.borrow_args(1)
  args.set_u16(0, digit)
  m_decimal_format_symbols__set_digit.invoke_void(self.0, args)
  m_decimal_format_symbols__set_digit.release_args()
}

///|
let m_decimal_format_symbols__set_digit_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setDigitStrings", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setDigitStrings(java.lang.String[])>
pub fn DecimalFormatSymbols::set_digit_strings(
  self : DecimalFormatSymbols,
  digit_strings : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_decimal_format_symbols__set_digit_strings.invoke_void_obj(
    self.0,
    digit_strings.as_jobject(),
  )
}

///|
pub fn DecimalFormatSymbols::set_digit_strings_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__set_exponent_multiplication_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setExponentMultiplicationSign", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setExponentMultiplicationSign(java.lang.String)>
pub fn DecimalFormatSymbols::set_exponent_multiplication_sign(
  self : DecimalFormatSymbols,
  exponent_multiplication_sign : String,
) -> Unit {
  let args = m_decimal_format_symbols__set_exponent_multiplication_sign.borrow_args(
    1,
  )
  args.set_string(0, exponent_multiplication_sign)
  m_decimal_format_symbols__set_exponent_multiplication_sign.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_decimal_format_symbols__set_exponent_multiplication_sign.release_args()
}

///|
let m_decimal_format_symbols__set_exponent_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setExponentSeparator", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setExponentSeparator(java.lang.String)>
pub fn DecimalFormatSymbols::set_exponent_separator(
  self : DecimalFormatSymbols,
  exp : String,
) -> Unit {
  let args = m_decimal_format_symbols__set_exponent_separator.borrow_args(1)
  args.set_string(0, exp)
  m_decimal_format_symbols__set_exponent_separator.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format_symbols__set_exponent_separator.release_args()
}

///|
let m_decimal_format_symbols__set_grouping_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setGroupingSeparator", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setGroupingSeparator(char)>
pub fn DecimalFormatSymbols::set_grouping_separator(
  self : DecimalFormatSymbols,
  grouping_separator : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_grouping_separator.borrow_args(1)
  args.set_u16(0, grouping_separator)
  m_decimal_format_symbols__set_grouping_separator.invoke_void(self.0, args)
  m_decimal_format_symbols__set_grouping_separator.release_args()
}

///|
let m_decimal_format_symbols__set_grouping_separator_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setGroupingSeparatorString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setGroupingSeparatorString(java.lang.String)>
pub fn DecimalFormatSymbols::set_grouping_separator_string(
  self : DecimalFormatSymbols,
  grouping_separator_string : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_decimal_format_symbols__set_grouping_separator_string.borrow_args(
    1,
  )
  args.set_string(0, grouping_separator_string)
  m_decimal_format_symbols__set_grouping_separator_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_decimal_format_symbols__set_grouping_separator_string.release_args()
}

///|
pub fn DecimalFormatSymbols::set_grouping_separator_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__set_infinity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setInfinity", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setInfinity(java.lang.String)>
pub fn DecimalFormatSymbols::set_infinity(
  self : DecimalFormatSymbols,
  infinity : String,
) -> Unit {
  let args = m_decimal_format_symbols__set_infinity.borrow_args(1)
  args.set_string(0, infinity)
  m_decimal_format_symbols__set_infinity.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format_symbols__set_infinity.release_args()
}

///|
let m_decimal_format_symbols__set_international_currency_symbol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setInternationalCurrencySymbol", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setInternationalCurrencySymbol(java.lang.String)>
pub fn DecimalFormatSymbols::set_international_currency_symbol(
  self : DecimalFormatSymbols,
  currency : String,
) -> Unit {
  let args = m_decimal_format_symbols__set_international_currency_symbol.borrow_args(
    1,
  )
  args.set_string(0, currency)
  m_decimal_format_symbols__set_international_currency_symbol.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_decimal_format_symbols__set_international_currency_symbol.release_args()
}

///|
let m_decimal_format_symbols__set_minus_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setMinusSign", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setMinusSign(char)>
pub fn DecimalFormatSymbols::set_minus_sign(
  self : DecimalFormatSymbols,
  minus_sign : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_minus_sign.borrow_args(1)
  args.set_u16(0, minus_sign)
  m_decimal_format_symbols__set_minus_sign.invoke_void(self.0, args)
  m_decimal_format_symbols__set_minus_sign.release_args()
}

///|
let m_decimal_format_symbols__set_minus_sign_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setMinusSignString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setMinusSignString(java.lang.String)>
pub fn DecimalFormatSymbols::set_minus_sign_string(
  self : DecimalFormatSymbols,
  minus_sign_string : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_decimal_format_symbols__set_minus_sign_string.borrow_args(1)
  args.set_string(0, minus_sign_string)
  m_decimal_format_symbols__set_minus_sign_string.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format_symbols__set_minus_sign_string.release_args()
}

///|
pub fn DecimalFormatSymbols::set_minus_sign_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__set_monetary_decimal_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setMonetaryDecimalSeparator", b"(C)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setMonetaryDecimalSeparator(char)>
pub fn DecimalFormatSymbols::set_monetary_decimal_separator(
  self : DecimalFormatSymbols,
  sep : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_monetary_decimal_separator.borrow_args(
    1,
  )
  args.set_u16(0, sep)
  m_decimal_format_symbols__set_monetary_decimal_separator.invoke_void(
    self.0,
    args,
  )
  m_decimal_format_symbols__set_monetary_decimal_separator.release_args()
}

///|
let m_decimal_format_symbols__set_monetary_decimal_separator_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setMonetaryDecimalSeparatorString",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setMonetaryDecimalSeparatorString(java.lang.String)>
pub fn DecimalFormatSymbols::set_monetary_decimal_separator_string(
  self : DecimalFormatSymbols,
  sep : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_decimal_format_symbols__set_monetary_decimal_separator_string.borrow_args(
    1,
  )
  args.set_string(0, sep)
  m_decimal_format_symbols__set_monetary_decimal_separator_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_decimal_format_symbols__set_monetary_decimal_separator_string.release_args()
}

///|
pub fn DecimalFormatSymbols::set_monetary_decimal_separator_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__set_monetary_grouping_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setMonetaryGroupingSeparator", b"(C)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setMonetaryGroupingSeparator(char)>
pub fn DecimalFormatSymbols::set_monetary_grouping_separator(
  self : DecimalFormatSymbols,
  sep : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_monetary_grouping_separator.borrow_args(
    1,
  )
  args.set_u16(0, sep)
  m_decimal_format_symbols__set_monetary_grouping_separator.invoke_void(
    self.0,
    args,
  )
  m_decimal_format_symbols__set_monetary_grouping_separator.release_args()
}

///|
let m_decimal_format_symbols__set_monetary_grouping_separator_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setMonetaryGroupingSeparatorString",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setMonetaryGroupingSeparatorString(java.lang.String)>
pub fn DecimalFormatSymbols::set_monetary_grouping_separator_string(
  self : DecimalFormatSymbols,
  sep : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_decimal_format_symbols__set_monetary_grouping_separator_string.borrow_args(
    1,
  )
  args.set_string(0, sep)
  m_decimal_format_symbols__set_monetary_grouping_separator_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_decimal_format_symbols__set_monetary_grouping_separator_string.release_args()
}

///|
pub fn DecimalFormatSymbols::set_monetary_grouping_separator_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__set_na_n : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setNaN", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setNaN(java.lang.String)>
pub fn DecimalFormatSymbols::set_na_n(
  self : DecimalFormatSymbols,
  na_n : String,
) -> Unit {
  let args = m_decimal_format_symbols__set_na_n.borrow_args(1)
  args.set_string(0, na_n)
  m_decimal_format_symbols__set_na_n.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format_symbols__set_na_n.release_args()
}

///|
let m_decimal_format_symbols__set_pad_escape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setPadEscape", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setPadEscape(char)>
pub fn DecimalFormatSymbols::set_pad_escape(
  self : DecimalFormatSymbols,
  c : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_pad_escape.borrow_args(1)
  args.set_u16(0, c)
  m_decimal_format_symbols__set_pad_escape.invoke_void(self.0, args)
  m_decimal_format_symbols__set_pad_escape.release_args()
}

///|
let m_decimal_format_symbols__set_pattern_for_currency_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setPatternForCurrencySpacing", b"(IZLjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setPatternForCurrencySpacing(int,%20boolean,%20java.lang.String)>
pub fn DecimalFormatSymbols::set_pattern_for_currency_spacing(
  self : DecimalFormatSymbols,
  item_type : Int32,
  before_currency : Bool,
  pattern : String,
) -> Unit {
  let args = m_decimal_format_symbols__set_pattern_for_currency_spacing.borrow_args(
    3,
  )
  args.set_i32(0, item_type)
  args.set_bool(1, before_currency)
  args.set_string(2, pattern)
  m_decimal_format_symbols__set_pattern_for_currency_spacing.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_decimal_format_symbols__set_pattern_for_currency_spacing.release_args()
}

///|
let m_decimal_format_symbols__set_pattern_separator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setPatternSeparator", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setPatternSeparator(char)>
pub fn DecimalFormatSymbols::set_pattern_separator(
  self : DecimalFormatSymbols,
  pattern_separator : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_pattern_separator.borrow_args(1)
  args.set_u16(0, pattern_separator)
  m_decimal_format_symbols__set_pattern_separator.invoke_void(self.0, args)
  m_decimal_format_symbols__set_pattern_separator.release_args()
}

///|
let m_decimal_format_symbols__set_per_mill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setPerMill", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setPerMill(char)>
pub fn DecimalFormatSymbols::set_per_mill(
  self : DecimalFormatSymbols,
  per_mill : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_per_mill.borrow_args(1)
  args.set_u16(0, per_mill)
  m_decimal_format_symbols__set_per_mill.invoke_void(self.0, args)
  m_decimal_format_symbols__set_per_mill.release_args()
}

///|
let m_decimal_format_symbols__set_per_mill_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setPerMillString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setPerMillString(java.lang.String)>
pub fn DecimalFormatSymbols::set_per_mill_string(
  self : DecimalFormatSymbols,
  per_mill_string : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_decimal_format_symbols__set_per_mill_string.borrow_args(1)
  args.set_string(0, per_mill_string)
  m_decimal_format_symbols__set_per_mill_string.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format_symbols__set_per_mill_string.release_args()
}

///|
pub fn DecimalFormatSymbols::set_per_mill_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__set_percent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setPercent", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setPercent(char)>
pub fn DecimalFormatSymbols::set_percent(
  self : DecimalFormatSymbols,
  percent : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_percent.borrow_args(1)
  args.set_u16(0, percent)
  m_decimal_format_symbols__set_percent.invoke_void(self.0, args)
  m_decimal_format_symbols__set_percent.release_args()
}

///|
let m_decimal_format_symbols__set_percent_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setPercentString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setPercentString(java.lang.String)>
pub fn DecimalFormatSymbols::set_percent_string(
  self : DecimalFormatSymbols,
  percent_string : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_decimal_format_symbols__set_percent_string.borrow_args(1)
  args.set_string(0, percent_string)
  m_decimal_format_symbols__set_percent_string.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format_symbols__set_percent_string.release_args()
}

///|
pub fn DecimalFormatSymbols::set_percent_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__set_plus_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setPlusSign", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setPlusSign(char)>
pub fn DecimalFormatSymbols::set_plus_sign(
  self : DecimalFormatSymbols,
  plus : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_plus_sign.borrow_args(1)
  args.set_u16(0, plus)
  m_decimal_format_symbols__set_plus_sign.invoke_void(self.0, args)
  m_decimal_format_symbols__set_plus_sign.release_args()
}

///|
let m_decimal_format_symbols__set_plus_sign_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setPlusSignString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setPlusSignString(java.lang.String)>
pub fn DecimalFormatSymbols::set_plus_sign_string(
  self : DecimalFormatSymbols,
  plus_sign_string : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_decimal_format_symbols__set_plus_sign_string.borrow_args(1)
  args.set_string(0, plus_sign_string)
  m_decimal_format_symbols__set_plus_sign_string.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format_symbols__set_plus_sign_string.release_args()
}

///|
pub fn DecimalFormatSymbols::set_plus_sign_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_decimal_format_symbols__set_significant_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setSignificantDigit", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setSignificantDigit(char)>
pub fn DecimalFormatSymbols::set_significant_digit(
  self : DecimalFormatSymbols,
  sig_digit : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_significant_digit.borrow_args(1)
  args.set_u16(0, sig_digit)
  m_decimal_format_symbols__set_significant_digit.invoke_void(self.0, args)
  m_decimal_format_symbols__set_significant_digit.release_args()
}

///|
let m_decimal_format_symbols__set_zero_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"setZeroDigit", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#setZeroDigit(char)>
pub fn DecimalFormatSymbols::set_zero_digit(
  self : DecimalFormatSymbols,
  zero_digit : UInt16,
) -> Unit {
  let args = m_decimal_format_symbols__set_zero_digit.borrow_args(1)
  args.set_u16(0, zero_digit)
  m_decimal_format_symbols__set_zero_digit.invoke_void(self.0, args)
  m_decimal_format_symbols__set_zero_digit.release_args()
}

///|
let m_decimal_format_symbols__significant_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getSignificantDigit", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getSignificantDigit()>
pub fn DecimalFormatSymbols::significant_digit(
  self : DecimalFormatSymbols,
) -> UInt16 {
  let value = m_decimal_format_symbols__significant_digit.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format_symbols__u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getULocale", b"()Landroid/icu/util/ULocale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getULocale()>
pub fn DecimalFormatSymbols::u_locale(
  self : DecimalFormatSymbols,
) -> @AndroidIcuUtil.ULocale? {
  let value = m_decimal_format_symbols__u_locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.ULocale::from_jobject(obj))
  }
}

///|
let m_decimal_format_symbols__zero_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormatSymbols", b"getZeroDigit", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormatSymbols#getZeroDigit()>
pub fn DecimalFormatSymbols::zero_digit(self : DecimalFormatSymbols) -> UInt16 {
  let value = m_decimal_format_symbols__zero_digit.invoke_char_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DecimalFormatSymbols::cast(
  obj : T,
) -> DecimalFormatSymbols? {
  @JniRuntime.cast(obj.as_jobject())
}
