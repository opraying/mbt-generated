///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat>
/// java: android.icu.text.NumberFormat
pub struct NumberFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberFormat with fn from_jobject(obj) {
  NumberFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberFormat with fn static_class_name() {
  Some(b"android/icu/text/NumberFormat")
}

///|
pub impl Eq for NumberFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormat with Eq::{equal, not_equal}

///|
pub extend NumberFormat with Hash::{hash_combine, hash}

///|
pub extend NumberFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberFormat with fn to_repr(self) {
  @debug.Repr::opaque_("NumberFormat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NumberFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormat {
  fn as_number_format(Self) -> NumberFormat
}

///|
pub impl IsNumberFormat for NumberFormat with fn as_number_format(self) {
  self
}

///|
pub extend NumberFormat with IsNumberFormat::{as_number_format}

///|
pub impl IsUFormat for NumberFormat with fn as_u_format(self) {
  UFormat::from_jobject(self.0)
}

///|
pub extend NumberFormat with IsUFormat::{as_u_format}

///|
pub impl @JavaIo.IsSerializable for NumberFormat with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for NumberFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend NumberFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for NumberFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for NumberFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend NumberFormat with @JavaText.IsFormat::{as_format}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#ACCOUNTINGCURRENCYSTYLE>
pub const NumberFormat_ACCOUNTINGCURRENCYSTYLE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#CASHCURRENCYSTYLE>
pub const NumberFormat_CASHCURRENCYSTYLE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#CURRENCYSTYLE>
pub const NumberFormat_CURRENCYSTYLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#FRACTION_FIELD>
pub const NumberFormat_FRACTION_FIELD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#INTEGERSTYLE>
pub const NumberFormat_INTEGERSTYLE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#INTEGER_FIELD>
pub const NumberFormat_INTEGER_FIELD : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#ISOCURRENCYSTYLE>
pub const NumberFormat_ISOCURRENCYSTYLE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#NUMBERSTYLE>
pub const NumberFormat_NUMBERSTYLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#PERCENTSTYLE>
pub const NumberFormat_PERCENTSTYLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#PLURALCURRENCYSTYLE>
pub const NumberFormat_PLURALCURRENCYSTYLE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#SCIENTIFICSTYLE>
pub const NumberFormat_SCIENTIFICSTYLE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#STANDARDCURRENCYSTYLE>
pub const NumberFormat_STANDARDCURRENCYSTYLE : Int32 = 9

///|
let m_number_format__available_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getAvailableLocales", b"()[Ljava/util/Locale;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getAvailableLocales()>
pub fn NumberFormat::available_locales() -> @JniRuntime.JObjectArray[
  @JavaUtil.Locale,
]? {
  let value = m_number_format__available_locales.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_number_format__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#clone()>
pub fn NumberFormat::clone(self : NumberFormat) -> @JavaLang.Object? {
  let value = m_number_format__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_number_format__currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getCurrency", b"()Landroid/icu/util/Currency;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getCurrency()>
pub fn NumberFormat::currency(self : NumberFormat) -> @AndroidIcuUtil.Currency? {
  let value = m_number_format__currency.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.Currency::from_jobject(obj))
  }
}

///|
let m_number_format__currency_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getCurrencyInstance", b"()Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getCurrencyInstance()>
pub fn NumberFormat::currency_instance() -> NumberFormat? {
  let value = m_number_format__currency_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NumberFormat::equals(
  self : NumberFormat,
  obj : T,
) -> Bool {
  let value = m_number_format__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_number_format__format_big_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(Landroid/icu/math/BigDecimal;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(android.icu.math.BigDecimal)>
pub fn[T : @AndroidIcuMath.IsBigDecimal] NumberFormat::format_big_decimal(
  self : NumberFormat,
  number : T,
) -> String? {
  let value = m_number_format__format_big_decimal.invoke_string_obj(
    self.0,
    number.as_big_decimal().as_jobject(),
  )
  value
}

///|
let m_number_format__format_big_decimal_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(Ljava/math/BigDecimal;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.math.BigDecimal)>
pub fn[T : @JavaMath.IsBigDecimal] NumberFormat::format_big_decimal_string(
  self : NumberFormat,
  number : T,
) -> String? {
  let value = m_number_format__format_big_decimal_string.invoke_string_obj(
    self.0,
    number.as_big_decimal().as_jobject(),
  )
  value
}

///|
let m_number_format__format_big_decimal_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(Landroid/icu/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(android.icu.math.BigDecimal,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuMath.IsBigDecimal,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] NumberFormat::format_big_decimal_string_buffer_field_position(
  self : NumberFormat,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_number_format__format_big_decimal_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = arg0.as_big_decimal().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_number_format__format_big_decimal_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_number_format__format_big_decimal_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_number_format__format_big_decimal_string_buffer_field_position_string_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(Ljava/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.math.BigDecimal,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaMath.IsBigDecimal,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] NumberFormat::format_big_decimal_string_buffer_field_position_string_buffer(
  self : NumberFormat,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_number_format__format_big_decimal_string_buffer_field_position_string_buffer.borrow_args(
    3,
  )
  let held0 = arg0.as_big_decimal().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_number_format__format_big_decimal_string_buffer_field_position_string_buffer.invoke_obj(
    self.0,
    args,
  )
  m_number_format__format_big_decimal_string_buffer_field_position_string_buffer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_number_format__format_big_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(Ljava/math/BigInteger;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.math.BigInteger)>
pub fn[T : @JavaMath.IsBigInteger] NumberFormat::format_big_integer(
  self : NumberFormat,
  number : T,
) -> String? {
  let value = m_number_format__format_big_integer.invoke_string_obj(
    self.0,
    number.as_big_integer().as_jobject(),
  )
  value
}

///|
let m_number_format__format_big_integer_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(Ljava/math/BigInteger;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.math.BigInteger,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaMath.IsBigInteger,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] NumberFormat::format_big_integer_string_buffer_field_position(
  self : NumberFormat,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_number_format__format_big_integer_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = arg0.as_big_integer().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_number_format__format_big_integer_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_number_format__format_big_integer_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_number_format__format_currency_amount : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(Landroid/icu/util/CurrencyAmount;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(android.icu.util.CurrencyAmount)>
pub fn[T : @AndroidIcuUtil.IsCurrencyAmount] NumberFormat::format_currency_amount(
  self : NumberFormat,
  curr_amt : T,
) -> String? {
  let value = m_number_format__format_currency_amount.invoke_string_obj(
    self.0,
    curr_amt.as_currency_amount().as_jobject(),
  )
  value
}

///|
let m_number_format__format_currency_amount_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(Landroid/icu/util/CurrencyAmount;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(android.icu.util.CurrencyAmount,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuUtil.IsCurrencyAmount,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] NumberFormat::format_currency_amount_string_buffer_field_position(
  self : NumberFormat,
  curr_amt : T0,
  to_append_to : T1,
  pos : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_number_format__format_currency_amount_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = curr_amt.as_currency_amount().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = pos.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_number_format__format_currency_amount_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_number_format__format_currency_amount_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_number_format__format_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(D)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(double)>
pub fn NumberFormat::format_double(
  self : NumberFormat,
  number : Double,
) -> String? {
  let args = m_number_format__format_double.borrow_args(1)
  args.set_f64(0, number)
  let value = m_number_format__format_double.invoke_string(self.0, args)
  m_number_format__format_double.release_args()
  value
}

///|
let m_number_format__format_double_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(double,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[T1 : @JavaLang.IsStringBuffer, T2 : @JavaText.IsFieldPosition] NumberFormat::format_double_string_buffer_field_position(
  self : NumberFormat,
  arg0 : Double,
  arg1 : T1,
  arg2 : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_number_format__format_double_string_buffer_field_position.borrow_args(
    3,
  )
  args.set_f64(0, arg0)
  let held1 = arg1.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_number_format__format_double_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_number_format__format_double_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_number_format__format_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(J)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(long)>
pub fn NumberFormat::format_long(
  self : NumberFormat,
  number : Int64,
) -> String? {
  let args = m_number_format__format_long.borrow_args(1)
  args.set_i64(0, number)
  let value = m_number_format__format_long.invoke_string(self.0, args)
  m_number_format__format_long.release_args()
  value
}

///|
let m_number_format__format_long_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(long,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[T1 : @JavaLang.IsStringBuffer, T2 : @JavaText.IsFieldPosition] NumberFormat::format_long_string_buffer_field_position(
  self : NumberFormat,
  arg0 : Int64,
  arg1 : T1,
  arg2 : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_number_format__format_long_string_buffer_field_position.borrow_args(
    3,
  )
  args.set_i64(0, arg0)
  let held1 = arg1.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_number_format__format_long_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_number_format__format_long_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_number_format__format_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"format", b"(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] NumberFormat::format_string_buffer_field_position(
  self : NumberFormat,
  number : T0,
  to_append_to : T1,
  pos : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_number_format__format_string_buffer_field_position.borrow_args(3)
  let held0 = number.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = pos.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_number_format__format_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_number_format__format_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_number_format__get_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getContext", b"(Landroid/icu/text/DisplayContext$Type;)Landroid/icu/text/DisplayContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getContext(android.icu.text.DisplayContext.Type)>
pub fn[T : IsDisplayContext_Type] NumberFormat::get_context(
  self : NumberFormat,
  type_ : T,
) -> DisplayContext? {
  let value = m_number_format__get_context.invoke_obj_obj(
    self.0,
    type_.as_display_context_type().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DisplayContext::from_jobject(obj))
  }
}

///|
let m_number_format__get_currency_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getCurrencyInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getCurrencyInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberFormat::get_currency_instance(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_currency_instance.invoke_static_obj_obj(
    in_locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_currency_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getCurrencyInstance", b"(Ljava/util/Locale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getCurrencyInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] NumberFormat::get_currency_instance_locale(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_currency_instance_locale.invoke_static_obj_obj(
    in_locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberFormat::get_instance(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_instance.invoke_static_obj_obj(
    in_locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_instance_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getInstance", b"(I)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getInstance(int)>
pub fn NumberFormat::get_instance_int(style : Int32) -> NumberFormat? {
  let value = m_number_format__get_instance_int.invoke_static_obj_i32(style)
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_instance_int_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getInstance", b"(Landroid/icu/util/ULocale;I)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getInstance(android.icu.util.ULocale,%20int)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberFormat::get_instance_int_number_format(
  desired_locale : T,
  choice : Int32,
) -> NumberFormat? {
  let args = m_number_format__get_instance_int_number_format.borrow_args(2)
  let held0 = desired_locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, choice)
  let value = m_number_format__get_instance_int_number_format.invoke_static_obj(
    args,
  )
  m_number_format__get_instance_int_number_format.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] NumberFormat::get_instance_locale(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_instance_locale.invoke_static_obj_obj(
    in_locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_instance_locale_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getInstance", b"(Ljava/util/Locale;I)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getInstance(java.util.Locale,%20int)>
pub fn[T : @JavaUtil.IsLocale] NumberFormat::get_instance_locale_int(
  in_locale : T,
  style : Int32,
) -> NumberFormat? {
  let args = m_number_format__get_instance_locale_int.borrow_args(2)
  let held0 = in_locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, style)
  let value = m_number_format__get_instance_locale_int.invoke_static_obj(args)
  m_number_format__get_instance_locale_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_integer_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getIntegerInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getIntegerInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberFormat::get_integer_instance(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_integer_instance.invoke_static_obj_obj(
    in_locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_integer_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getIntegerInstance", b"(Ljava/util/Locale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getIntegerInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] NumberFormat::get_integer_instance_locale(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_integer_instance_locale.invoke_static_obj_obj(
    in_locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_number_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getNumberInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getNumberInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberFormat::get_number_instance(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_number_instance.invoke_static_obj_obj(
    in_locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_number_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getNumberInstance", b"(Ljava/util/Locale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getNumberInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] NumberFormat::get_number_instance_locale(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_number_instance_locale.invoke_static_obj_obj(
    in_locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getPattern", b"(Landroid/icu/util/ULocale;I)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getPattern(android.icu.util.ULocale,%20int)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberFormat::get_pattern(
  for_locale : T,
  choice : Int32,
) -> String? {
  let args = m_number_format__get_pattern.borrow_args(2)
  let held0 = for_locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, choice)
  let value = m_number_format__get_pattern.invoke_static_string(args)
  m_number_format__get_pattern.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_number_format__get_percent_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getPercentInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getPercentInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberFormat::get_percent_instance(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_percent_instance.invoke_static_obj_obj(
    in_locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_percent_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getPercentInstance", b"(Ljava/util/Locale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getPercentInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] NumberFormat::get_percent_instance_locale(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_percent_instance_locale.invoke_static_obj_obj(
    in_locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_scientific_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getScientificInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getScientificInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberFormat::get_scientific_instance(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_scientific_instance.invoke_static_obj_obj(
    in_locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__get_scientific_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getScientificInstance", b"(Ljava/util/Locale;)Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getScientificInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] NumberFormat::get_scientific_instance_locale(
  in_locale : T,
) -> NumberFormat? {
  let value = m_number_format__get_scientific_instance_locale.invoke_static_obj_obj(
    in_locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#hashCode()>
pub fn NumberFormat::hash_code(self : NumberFormat) -> Int32 {
  let value = m_number_format__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_number_format__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getInstance", b"()Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getInstance()>
pub fn NumberFormat::instance() -> NumberFormat? {
  let value = m_number_format__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__integer_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getIntegerInstance", b"()Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getIntegerInstance()>
pub fn NumberFormat::integer_instance() -> NumberFormat? {
  let value = m_number_format__integer_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__is_grouping_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"isGroupingUsed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#isGroupingUsed()>
pub fn NumberFormat::is_grouping_used(self : NumberFormat) -> Bool {
  let value = m_number_format__is_grouping_used.invoke_bool_0(self.0)
  value
}

///|
let m_number_format__is_parse_integer_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"isParseIntegerOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#isParseIntegerOnly()>
pub fn NumberFormat::is_parse_integer_only(self : NumberFormat) -> Bool {
  let value = m_number_format__is_parse_integer_only.invoke_bool_0(self.0)
  value
}

///|
let m_number_format__is_parse_strict : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"isParseStrict", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#isParseStrict()>
pub fn NumberFormat::is_parse_strict(self : NumberFormat) -> Bool {
  let value = m_number_format__is_parse_strict.invoke_bool_0(self.0)
  value
}

///|
let m_number_format__maximum_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getMaximumFractionDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getMaximumFractionDigits()>
pub fn NumberFormat::maximum_fraction_digits(self : NumberFormat) -> Int32 {
  let value = m_number_format__maximum_fraction_digits.invoke_i32_0(self.0)
  value
}

///|
let m_number_format__maximum_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getMaximumIntegerDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getMaximumIntegerDigits()>
pub fn NumberFormat::maximum_integer_digits(self : NumberFormat) -> Int32 {
  let value = m_number_format__maximum_integer_digits.invoke_i32_0(self.0)
  value
}

///|
let m_number_format__minimum_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getMinimumFractionDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getMinimumFractionDigits()>
pub fn NumberFormat::minimum_fraction_digits(self : NumberFormat) -> Int32 {
  let value = m_number_format__minimum_fraction_digits.invoke_i32_0(self.0)
  value
}

///|
let m_number_format__minimum_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getMinimumIntegerDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getMinimumIntegerDigits()>
pub fn NumberFormat::minimum_integer_digits(self : NumberFormat) -> Int32 {
  let value = m_number_format__minimum_integer_digits.invoke_i32_0(self.0)
  value
}

///|
let m_number_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#NumberFormat()>
pub fn NumberFormat::new() -> NumberFormat {
  let made = m_number_format__new.invoke_new_0()
  match made {
    Some(obj) => NumberFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NumberFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_number_format__number_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getNumberInstance", b"()Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getNumberInstance()>
pub fn NumberFormat::number_instance() -> NumberFormat? {
  let value = m_number_format__number_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"parse", b"(Ljava/lang/String;)Ljava/lang/Number;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#parse(java.lang.String)>
pub fn NumberFormat::parse(
  self : NumberFormat,
  text : String,
) -> @JavaLang.Number? raise @JniRuntime.JniError {
  let args = m_number_format__parse.borrow_args(1)
  args.set_string(0, text)
  let value = m_number_format__parse.invoke_obj(self.0, args)
  args.drop_locals()
  m_number_format__parse.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Number::from_jobject(obj))
  }
}

///|
let m_number_format__parse_currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"parseCurrency", b"(Ljava/lang/CharSequence;Ljava/text/ParsePosition;)Landroid/icu/util/CurrencyAmount;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#parseCurrency(java.lang.CharSequence,%20java.text.ParsePosition)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaText.IsParsePosition] NumberFormat::parse_currency(
  self : NumberFormat,
  text : T0,
  pos : T1,
) -> @AndroidIcuUtil.CurrencyAmount? {
  let value = m_number_format__parse_currency.invoke_obj_obj_obj(
    self.0,
    text.to_char_sequence(),
    pos.as_parse_position().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.CurrencyAmount::from_jobject(obj))
  }
}

///|
let m_number_format__parse_object_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"parseObject", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#parseObject(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] NumberFormat::parse_object_parse_position(
  self : NumberFormat,
  source : String,
  parse_position : T,
) -> @JavaLang.Object? {
  let args = m_number_format__parse_object_parse_position.borrow_args(2)
  args.set_string(0, source)
  let held1 = parse_position.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_number_format__parse_object_parse_position.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_number_format__parse_object_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_number_format__parse_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"parse", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#parse(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] NumberFormat::parse_parse_position(
  self : NumberFormat,
  arg0 : String,
  arg1 : T,
) -> @JavaLang.Number? {
  let args = m_number_format__parse_parse_position.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_number_format__parse_parse_position.invoke_obj(self.0, args)
  args.drop_locals()
  m_number_format__parse_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Number::from_jobject(obj))
  }
}

///|
let m_number_format__percent_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getPercentInstance", b"()Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getPercentInstance()>
pub fn NumberFormat::percent_instance() -> NumberFormat? {
  let value = m_number_format__percent_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__rounding_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getRoundingMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getRoundingMode()>
pub fn NumberFormat::rounding_mode(self : NumberFormat) -> Int32 {
  let value = m_number_format__rounding_mode.invoke_i32_0(self.0)
  value
}

///|
let m_number_format__scientific_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"getScientificInstance", b"()Landroid/icu/text/NumberFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getScientificInstance()>
pub fn NumberFormat::scientific_instance() -> NumberFormat? {
  let value = m_number_format__scientific_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_number_format__set_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"setContext", b"(Landroid/icu/text/DisplayContext;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setContext(android.icu.text.DisplayContext)>
pub fn[T : IsDisplayContext] NumberFormat::set_context(
  self : NumberFormat,
  context : T,
) -> Unit {
  m_number_format__set_context.invoke_void_obj(
    self.0,
    context.as_display_context().as_jobject(),
  )
}

///|
let m_number_format__set_currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"setCurrency", b"(Landroid/icu/util/Currency;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setCurrency(android.icu.util.Currency)>
pub fn[T : @AndroidIcuUtil.IsCurrency] NumberFormat::set_currency(
  self : NumberFormat,
  the_currency : T,
) -> Unit {
  m_number_format__set_currency.invoke_void_obj(
    self.0,
    the_currency.as_currency().as_jobject(),
  )
}

///|
let m_number_format__set_grouping_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"setGroupingUsed", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setGroupingUsed(boolean)>
pub fn NumberFormat::set_grouping_used(
  self : NumberFormat,
  new_value : Bool,
) -> Unit {
  m_number_format__set_grouping_used.invoke_void_bool(self.0, new_value)
}

///|
let m_number_format__set_maximum_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"setMaximumFractionDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setMaximumFractionDigits(int)>
pub fn NumberFormat::set_maximum_fraction_digits(
  self : NumberFormat,
  new_value : Int32,
) -> Unit {
  m_number_format__set_maximum_fraction_digits.invoke_void_i32(
    self.0,
    new_value,
  )
}

///|
let m_number_format__set_maximum_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"setMaximumIntegerDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setMaximumIntegerDigits(int)>
pub fn NumberFormat::set_maximum_integer_digits(
  self : NumberFormat,
  new_value : Int32,
) -> Unit {
  m_number_format__set_maximum_integer_digits.invoke_void_i32(self.0, new_value)
}

///|
let m_number_format__set_minimum_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"setMinimumFractionDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setMinimumFractionDigits(int)>
pub fn NumberFormat::set_minimum_fraction_digits(
  self : NumberFormat,
  new_value : Int32,
) -> Unit {
  m_number_format__set_minimum_fraction_digits.invoke_void_i32(
    self.0,
    new_value,
  )
}

///|
let m_number_format__set_minimum_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"setMinimumIntegerDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setMinimumIntegerDigits(int)>
pub fn NumberFormat::set_minimum_integer_digits(
  self : NumberFormat,
  new_value : Int32,
) -> Unit {
  m_number_format__set_minimum_integer_digits.invoke_void_i32(self.0, new_value)
}

///|
let m_number_format__set_parse_integer_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"setParseIntegerOnly", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setParseIntegerOnly(boolean)>
pub fn NumberFormat::set_parse_integer_only(
  self : NumberFormat,
  value : Bool,
) -> Unit {
  m_number_format__set_parse_integer_only.invoke_void_bool(self.0, value)
}

///|
let m_number_format__set_parse_strict : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"setParseStrict", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setParseStrict(boolean)>
pub fn NumberFormat::set_parse_strict(
  self : NumberFormat,
  value : Bool,
) -> Unit {
  m_number_format__set_parse_strict.invoke_void_bool(self.0, value)
}

///|
let m_number_format__set_rounding_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat", b"setRoundingMode", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setRoundingMode(int)>
pub fn NumberFormat::set_rounding_mode(
  self : NumberFormat,
  rounding_mode : Int32,
) -> Unit {
  m_number_format__set_rounding_mode.invoke_void_i32(self.0, rounding_mode)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberFormat::cast(obj : T) -> NumberFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
