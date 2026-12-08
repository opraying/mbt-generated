///|
/// Represents a currency.
/// Docs: <https://developer.android.com/reference/java/util/Currency>
/// java: java.util.Currency
pub struct Currency(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Currency with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Currency with fn from_jobject(obj) {
  Currency(obj)
}

///|
pub impl @JniRuntime.JavaObject for Currency with fn static_class_name() {
  Some(b"java/util/Currency")
}

///|
pub impl Eq for Currency with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Currency with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Currency with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Currency with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Currency with Eq::{equal, not_equal}

///|
pub extend Currency with Hash::{hash_combine, hash}

///|
pub extend Currency with Show::{output, to_string}

///|
pub impl @debug.Debug for Currency with fn to_repr(self) {
  @debug.Repr::opaque_("Currency", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Currency with @debug.Debug::{to_repr}

///|
pub(open) trait IsCurrency {
  fn as_currency(Self) -> Currency
}

///|
pub impl IsCurrency for Currency with fn as_currency(self) {
  self
}

///|
pub extend Currency with IsCurrency::{as_currency}

///|
pub impl @JavaIo.IsSerializable for Currency with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Currency with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for Currency with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Currency with @JavaLang.IsObject::{as_object}

///|
let m_currency__available_currencies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getAvailableCurrencies", b"()Ljava/util/Set;", true,
)

///|
/// Gets the set of available currencies.
/// signature: ()Ljava/util/Set<Ljava/util/Currency;>;
/// Docs: <https://developer.android.com/reference/java/util/Currency#getAvailableCurrencies()>
pub fn Currency::available_currencies() -> Set[Currency]? {
  let value = m_currency__available_currencies.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_currency__currency_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getCurrencyCode", b"()Ljava/lang/String;", false,
)

///|
/// Gets the ISO 4217 currency code of this currency.
/// Docs: <https://developer.android.com/reference/java/util/Currency#getCurrencyCode()>
pub fn Currency::currency_code(self : Currency) -> String? {
  let value = m_currency__currency_code.invoke_string_0(self.0)
  value
}

///|
let m_currency__default_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getDefaultFractionDigits", b"()I", false,
)

///|
/// Gets the default number of fraction digits used with this currency.
/// Docs: <https://developer.android.com/reference/java/util/Currency#getDefaultFractionDigits()>
pub fn Currency::default_fraction_digits(self : Currency) -> Int32 {
  let value = m_currency__default_fraction_digits.invoke_i32_0(self.0)
  value
}

///|
let m_currency__display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getDisplayName", b"()Ljava/lang/String;", false,
)

///|
/// Gets the name that is suitable for displaying this currency for the default `Locale.Category#DISPLAY DISPLAY` locale.
/// Docs: <https://developer.android.com/reference/java/util/Currency#getDisplayName()>
pub fn Currency::display_name(self : Currency) -> String? {
  let value = m_currency__display_name.invoke_string_0(self.0)
  value
}

///|
let m_currency__get_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getDisplayName", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Gets the name that is suitable for displaying this currency for the specified locale.
/// Docs: <https://developer.android.com/reference/java/util/Currency#getDisplayName(java.util.Locale)>
pub fn[T : IsLocale] Currency::get_display_name(
  self : Currency,
  locale : T,
) -> String? {
  let value = m_currency__get_display_name.invoke_string_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  value
}

///|
let m_currency__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getInstance", b"(Ljava/lang/String;)Ljava/util/Currency;",
  true,
)

///|
/// Returns the `Currency` instance for the given currency code.
/// Docs: <https://developer.android.com/reference/java/util/Currency#getInstance(java.lang.String)>
pub fn Currency::get_instance(currency_code : String) -> Currency? {
  let args = m_currency__get_instance.borrow_args(1)
  args.set_string(0, currency_code)
  let value = m_currency__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_currency__get_instance.release_args()
  match value {
    None => None
    Some(obj) => Some(Currency::from_jobject(obj))
  }
}

///|
let m_currency__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getInstance", b"(Ljava/util/Locale;)Ljava/util/Currency;",
  true,
)

///|
/// Returns the `Currency` instance for the country of the given locale.
/// Docs: <https://developer.android.com/reference/java/util/Currency#getInstance(java.util.Locale)>
pub fn[T : IsLocale] Currency::get_instance_locale(locale : T) -> Currency? {
  let value = m_currency__get_instance_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Currency::from_jobject(obj))
  }
}

///|
let m_currency__get_symbol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getSymbol", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Gets the symbol of this currency for the specified locale.
/// Docs: <https://developer.android.com/reference/java/util/Currency#getSymbol(java.util.Locale)>
pub fn[T : IsLocale] Currency::get_symbol(
  self : Currency,
  locale : T,
) -> String? {
  let value = m_currency__get_symbol.invoke_string_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  value
}

///|
let m_currency__numeric_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getNumericCode", b"()I", false,
)

///|
/// Returns the ISO 4217 numeric code of this currency.
/// Docs: <https://developer.android.com/reference/java/util/Currency#getNumericCode()>
pub fn Currency::numeric_code(self : Currency) -> Int32 {
  let value = m_currency__numeric_code.invoke_i32_0(self.0)
  value
}

///|
let m_currency__numeric_code_as_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getNumericCodeAsString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the 3 digit ISO 4217 numeric code of this currency as a `String`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Currency#getNumericCodeAsString()>
pub fn Currency::numeric_code_as_string(
  self : Currency,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_currency__numeric_code_as_string.invoke_string_0(self.0)
  value
}

///|
pub fn Currency::numeric_code_as_string_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_currency__symbol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"getSymbol", b"()Ljava/lang/String;", false,
)

///|
/// Gets the symbol of this currency for the default `Locale.Category#DISPLAY DISPLAY` locale.
/// Docs: <https://developer.android.com/reference/java/util/Currency#getSymbol()>
pub fn Currency::symbol(self : Currency) -> String? {
  let value = m_currency__symbol.invoke_string_0(self.0)
  value
}

///|
let m_currency__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Currency", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the ISO 4217 currency code of this currency.
/// Docs: <https://developer.android.com/reference/java/util/Currency#toString()>
pub fn Currency::to_string_(self : Currency) -> String? {
  let value = m_currency__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Currency::cast(obj : T) -> Currency? {
  @JniRuntime.cast(obj.as_jobject())
}
