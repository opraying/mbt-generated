///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ScientificNumberFormatter>
/// java: android.icu.text.ScientificNumberFormatter
pub struct ScientificNumberFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScientificNumberFormatter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScientificNumberFormatter with fn from_jobject(
  obj,
) {
  ScientificNumberFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScientificNumberFormatter with fn static_class_name() {
  Some(b"android/icu/text/ScientificNumberFormatter")
}

///|
pub impl Eq for ScientificNumberFormatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScientificNumberFormatter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScientificNumberFormatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScientificNumberFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScientificNumberFormatter with Eq::{equal, not_equal}

///|
pub extend ScientificNumberFormatter with Hash::{hash_combine, hash}

///|
pub extend ScientificNumberFormatter with Show::{output, to_string}

///|
pub impl @debug.Debug for ScientificNumberFormatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScientificNumberFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScientificNumberFormatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsScientificNumberFormatter {
  fn as_scientific_number_formatter(Self) -> ScientificNumberFormatter
}

///|
pub impl IsScientificNumberFormatter for ScientificNumberFormatter with fn as_scientific_number_formatter(
  self,
) {
  self
}

///|
pub extend ScientificNumberFormatter with IsScientificNumberFormatter::{
  as_scientific_number_formatter,
}

///|
pub impl @JavaLang.IsObject for ScientificNumberFormatter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScientificNumberFormatter with @JavaLang.IsObject::{as_object}

///|
let m_scientific_number_formatter__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ScientificNumberFormatter", b"format", b"(Ljava/lang/Object;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ScientificNumberFormatter#format(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ScientificNumberFormatter::format(
  self : ScientificNumberFormatter,
  number : T,
) -> String? {
  let value = m_scientific_number_formatter__format.invoke_string_obj(
    self.0,
    number.as_object().as_jobject(),
  )
  value
}

///|
let m_scientific_number_formatter__get_markup_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ScientificNumberFormatter", b"getMarkupInstance", b"(Landroid/icu/text/DecimalFormat;Ljava/lang/String;Ljava/lang/String;)Landroid/icu/text/ScientificNumberFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ScientificNumberFormatter#getMarkupInstance(android.icu.text.DecimalFormat,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsDecimalFormat] ScientificNumberFormatter::get_markup_instance(
  df : T,
  begin_markup : String,
  end_markup : String,
) -> ScientificNumberFormatter? {
  let args = m_scientific_number_formatter__get_markup_instance.borrow_args(3)
  let held0 = df.as_decimal_format().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, begin_markup)
  args.set_string(2, end_markup)
  let value = m_scientific_number_formatter__get_markup_instance.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_scientific_number_formatter__get_markup_instance.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ScientificNumberFormatter::from_jobject(obj))
  }
}

///|
let m_scientific_number_formatter__get_markup_instance_u_locale_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ScientificNumberFormatter", b"getMarkupInstance", b"(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)Landroid/icu/text/ScientificNumberFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ScientificNumberFormatter#getMarkupInstance(android.icu.util.ULocale,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidIcuUtil.IsULocale] ScientificNumberFormatter::get_markup_instance_u_locale_string_string(
  locale : T,
  begin_markup : String,
  end_markup : String,
) -> ScientificNumberFormatter? {
  let args = m_scientific_number_formatter__get_markup_instance_u_locale_string_string.borrow_args(
    3,
  )
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, begin_markup)
  args.set_string(2, end_markup)
  let value = m_scientific_number_formatter__get_markup_instance_u_locale_string_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_scientific_number_formatter__get_markup_instance_u_locale_string_string.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ScientificNumberFormatter::from_jobject(obj))
  }
}

///|
let m_scientific_number_formatter__get_superscript_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ScientificNumberFormatter", b"getSuperscriptInstance", b"(Landroid/icu/text/DecimalFormat;)Landroid/icu/text/ScientificNumberFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ScientificNumberFormatter#getSuperscriptInstance(android.icu.text.DecimalFormat)>
pub fn[T : IsDecimalFormat] ScientificNumberFormatter::get_superscript_instance(
  df : T,
) -> ScientificNumberFormatter? {
  let value = m_scientific_number_formatter__get_superscript_instance.invoke_static_obj_obj(
    df.as_decimal_format().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ScientificNumberFormatter::from_jobject(obj))
  }
}

///|
let m_scientific_number_formatter__get_superscript_instance_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ScientificNumberFormatter", b"getSuperscriptInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/ScientificNumberFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/ScientificNumberFormatter#getSuperscriptInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] ScientificNumberFormatter::get_superscript_instance_u_locale(
  locale : T,
) -> ScientificNumberFormatter? {
  let value = m_scientific_number_formatter__get_superscript_instance_u_locale.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ScientificNumberFormatter::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ScientificNumberFormatter::cast(
  obj : T,
) -> ScientificNumberFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}
