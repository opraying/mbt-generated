///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field>
/// java: android.icu.text.NumberFormat$Field
pub struct NumberFormat_Field(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberFormat_Field with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberFormat_Field with fn from_jobject(obj) {
  NumberFormat_Field(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberFormat_Field with fn static_class_name() {
  Some(b"android/icu/text/NumberFormat$Field")
}

///|
pub impl Eq for NumberFormat_Field with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberFormat_Field with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberFormat_Field with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormat_Field with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormat_Field with Eq::{equal, not_equal}

///|
pub extend NumberFormat_Field with Hash::{hash_combine, hash}

///|
pub extend NumberFormat_Field with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberFormat_Field with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberFormat_Field",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberFormat_Field with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormat_Field {
  fn as_number_format_field(Self) -> NumberFormat_Field
}

///|
pub impl IsNumberFormat_Field for NumberFormat_Field with fn as_number_format_field(
  self,
) {
  self
}

///|
pub extend NumberFormat_Field with IsNumberFormat_Field::{
  as_number_format_field,
}

///|
pub impl @JavaIo.IsSerializable for NumberFormat_Field with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberFormat_Field with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for NumberFormat_Field with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberFormat_Field with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsAttributedCharacterIterator_Attribute for NumberFormat_Field with fn as_attributed_character_iterator_attribute(
  self,
) {
  @JavaText.AttributedCharacterIterator_Attribute::from_jobject(self.0)
}

///|
pub extend NumberFormat_Field with @JavaText.IsAttributedCharacterIterator_Attribute::{
  as_attributed_character_iterator_attribute,
}

///|
pub impl @JavaText.IsFormat_Field for NumberFormat_Field with fn as_format_field(
  self,
) {
  @JavaText.Format_Field::from_jobject(self.0)
}

///|
pub extend NumberFormat_Field with @JavaText.IsFormat_Field::{as_format_field}

///|
let f_number_format_field__approximately_sign : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"APPROXIMATELY_SIGN", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#APPROXIMATELY_SIGN>
pub fn NumberFormat_Field::get_approximately_sign() -> NumberFormat_Field? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_number_format_field__approximately_sign.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
pub fn NumberFormat_Field::approximately_sign_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_number_format_field__compact : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"COMPACT", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#COMPACT>
pub fn NumberFormat_Field::get_compact() -> NumberFormat_Field? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_number_format_field__compact.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
pub fn NumberFormat_Field::compact_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_number_format_field__currency : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"CURRENCY", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#CURRENCY>
pub fn NumberFormat_Field::get_currency() -> NumberFormat_Field? {
  match f_number_format_field__currency.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let f_number_format_field__decimal_separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"DECIMAL_SEPARATOR", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#DECIMAL_SEPARATOR>
pub fn NumberFormat_Field::get_decimal_separator() -> NumberFormat_Field? {
  match f_number_format_field__decimal_separator.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let f_number_format_field__exponent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"EXPONENT", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#EXPONENT>
pub fn NumberFormat_Field::get_exponent() -> NumberFormat_Field? {
  match f_number_format_field__exponent.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let f_number_format_field__exponent_sign : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"EXPONENT_SIGN", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#EXPONENT_SIGN>
pub fn NumberFormat_Field::get_exponent_sign() -> NumberFormat_Field? {
  match f_number_format_field__exponent_sign.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let f_number_format_field__exponent_symbol : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"EXPONENT_SYMBOL", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#EXPONENT_SYMBOL>
pub fn NumberFormat_Field::get_exponent_symbol() -> NumberFormat_Field? {
  match f_number_format_field__exponent_symbol.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let f_number_format_field__fraction : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"FRACTION", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#FRACTION>
pub fn NumberFormat_Field::get_fraction() -> NumberFormat_Field? {
  match f_number_format_field__fraction.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let f_number_format_field__grouping_separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"GROUPING_SEPARATOR", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#GROUPING_SEPARATOR>
pub fn NumberFormat_Field::get_grouping_separator() -> NumberFormat_Field? {
  match f_number_format_field__grouping_separator.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let f_number_format_field__integer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"INTEGER", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#INTEGER>
pub fn NumberFormat_Field::get_integer() -> NumberFormat_Field? {
  match f_number_format_field__integer.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let f_number_format_field__measure_unit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"MEASURE_UNIT", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#MEASURE_UNIT>
pub fn NumberFormat_Field::get_measure_unit() -> NumberFormat_Field? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_number_format_field__measure_unit.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
pub fn NumberFormat_Field::measure_unit_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_number_format_field__percent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"PERCENT", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#PERCENT>
pub fn NumberFormat_Field::get_percent() -> NumberFormat_Field? {
  match f_number_format_field__percent.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let f_number_format_field__permille : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"PERMILLE", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#PERMILLE>
pub fn NumberFormat_Field::get_permille() -> NumberFormat_Field? {
  match f_number_format_field__permille.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let f_number_format_field__sign : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/NumberFormat$Field", b"SIGN", b"Landroid/icu/text/NumberFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#SIGN>
pub fn NumberFormat_Field::get_sign() -> NumberFormat_Field? {
  match f_number_format_field__sign.get_static_obj() {
    None => None
    Some(obj) => Some(NumberFormat_Field::from_jobject(obj))
  }
}

///|
let m_number_format_field__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat$Field", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#Field(java.lang.String)>
pub fn NumberFormat_Field::new(field_name : String) -> NumberFormat_Field {
  let args = m_number_format_field__new.borrow_args(1)
  args.set_string(0, field_name)
  let made = m_number_format_field__new.invoke_new(args)
  args.drop_locals()
  m_number_format_field__new.release_args()
  match made {
    Some(obj) => NumberFormat_Field::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NumberFormat_Field::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_number_format_field__read_resolve : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/NumberFormat$Field", b"readResolve", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat.Field#readResolve()>
pub fn NumberFormat_Field::read_resolve(
  self : NumberFormat_Field,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_number_format_field__read_resolve.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberFormat_Field::cast(
  obj : T,
) -> NumberFormat_Field? {
  @JniRuntime.cast(obj.as_jobject())
}
