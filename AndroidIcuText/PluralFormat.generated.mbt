///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat>
/// java: android.icu.text.PluralFormat
pub struct PluralFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PluralFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PluralFormat with fn from_jobject(obj) {
  PluralFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PluralFormat with fn static_class_name() {
  Some(b"android/icu/text/PluralFormat")
}

///|
pub impl Eq for PluralFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PluralFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PluralFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PluralFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PluralFormat with Eq::{equal, not_equal}

///|
pub extend PluralFormat with Hash::{hash_combine, hash}

///|
pub extend PluralFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for PluralFormat with fn to_repr(self) {
  @debug.Repr::opaque_("PluralFormat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PluralFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPluralFormat {
  fn as_plural_format(Self) -> PluralFormat
}

///|
pub impl IsPluralFormat for PluralFormat with fn as_plural_format(self) {
  self
}

///|
pub extend PluralFormat with IsPluralFormat::{as_plural_format}

///|
pub impl IsUFormat for PluralFormat with fn as_u_format(self) {
  UFormat::from_jobject(self.0)
}

///|
pub extend PluralFormat with IsUFormat::{as_u_format}

///|
pub impl @JavaIo.IsSerializable for PluralFormat with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PluralFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for PluralFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend PluralFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for PluralFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PluralFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for PluralFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend PluralFormat with @JavaText.IsFormat::{as_format}

///|
let m_plural_format__apply_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"applyPattern", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#applyPattern(java.lang.String)>
pub fn PluralFormat::apply_pattern(
  self : PluralFormat,
  pattern : String,
) -> Unit {
  let args = m_plural_format__apply_pattern.borrow_args(1)
  args.set_string(0, pattern)
  m_plural_format__apply_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_plural_format__apply_pattern.release_args()
}

///|
let m_plural_format__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"equals", b"(Landroid/icu/text/PluralFormat;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#equals(android.icu.text.PluralFormat)>
pub fn[T : IsPluralFormat] PluralFormat::equals(
  self : PluralFormat,
  rhs : T,
) -> Bool {
  let value = m_plural_format__equals.invoke_bool_obj(
    self.0,
    rhs.as_plural_format().as_jobject(),
  )
  value
}

///|
let m_plural_format__equals_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PluralFormat::equals_object(
  self : PluralFormat,
  rhs : T,
) -> Bool {
  let value = m_plural_format__equals_object.invoke_bool_obj(
    self.0,
    rhs.as_object().as_jobject(),
  )
  value
}

///|
let m_plural_format__format_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"format", b"(D)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#format(double)>
pub fn PluralFormat::format_double(
  self : PluralFormat,
  number : Double,
) -> String? {
  let args = m_plural_format__format_double.borrow_args(1)
  args.set_f64(0, number)
  let value = m_plural_format__format_double.invoke_string(self.0, args)
  m_plural_format__format_double.release_args()
  value
}

///|
let m_plural_format__format_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"format", b"(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] PluralFormat::format_string_buffer_field_position(
  self : PluralFormat,
  number : T0,
  to_append_to : T1,
  pos : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_plural_format__format_string_buffer_field_position.borrow_args(3)
  let held0 = number.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = pos.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_plural_format__format_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_plural_format__format_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_plural_format__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#hashCode()>
pub fn PluralFormat::hash_code(self : PluralFormat) -> Int32 {
  let value = m_plural_format__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_plural_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat()>
pub fn PluralFormat::new() -> PluralFormat {
  let made = m_plural_format__new.invoke_new_0()
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] PluralFormat::new_locale(
  locale : T,
) -> PluralFormat {
  let made = m_plural_format__new_locale.invoke_new_obj(
    locale.as_locale().as_jobject(),
  )
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_locale_plural_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Ljava/util/Locale;Landroid/icu/text/PluralRules;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(java.util.Locale,%20android.icu.text.PluralRules)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : IsPluralRules] PluralFormat::new_locale_plural_rules(
  locale : T0,
  rules : T1,
) -> PluralFormat {
  let args = m_plural_format__new_locale_plural_rules.borrow_args(2)
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = rules.as_plural_rules().as_jobject()
  args.set_obj(1, held1)
  let made = m_plural_format__new_locale_plural_rules.invoke_new(args)
  m_plural_format__new_locale_plural_rules.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_locale_plural_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Ljava/util/Locale;Landroid/icu/text/PluralRules$PluralType;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(java.util.Locale,%20android.icu.text.PluralRules.PluralType)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : IsPluralRules_PluralType] PluralFormat::new_locale_plural_type(
  locale : T0,
  type_ : T1,
) -> PluralFormat {
  let args = m_plural_format__new_locale_plural_type.borrow_args(2)
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_plural_rules_plural_type().as_jobject()
  args.set_obj(1, held1)
  let made = m_plural_format__new_locale_plural_type.invoke_new(args)
  m_plural_format__new_locale_plural_type.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_plural_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Landroid/icu/text/PluralRules;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(android.icu.text.PluralRules)>
pub fn[T : IsPluralRules] PluralFormat::new_plural_rules(
  rules : T,
) -> PluralFormat {
  let made = m_plural_format__new_plural_rules.invoke_new_obj(
    rules.as_plural_rules().as_jobject(),
  )
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_plural_rules_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Landroid/icu/text/PluralRules;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(android.icu.text.PluralRules,%20java.lang.String)>
pub fn[T : IsPluralRules] PluralFormat::new_plural_rules_string(
  rules : T,
  pattern : String,
) -> PluralFormat {
  let args = m_plural_format__new_plural_rules_string.borrow_args(2)
  let held0 = rules.as_plural_rules().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, pattern)
  let made = m_plural_format__new_plural_rules_string.invoke_new(args)
  args.drop_locals()
  m_plural_format__new_plural_rules_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(java.lang.String)>
pub fn PluralFormat::new_string(pattern : String) -> PluralFormat {
  let args = m_plural_format__new_string.borrow_args(1)
  args.set_string(0, pattern)
  let made = m_plural_format__new_string.invoke_new(args)
  args.drop_locals()
  m_plural_format__new_string.release_args()
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] PluralFormat::new_u_locale(
  ulocale : T,
) -> PluralFormat {
  let made = m_plural_format__new_u_locale.invoke_new_obj(
    ulocale.as_u_locale().as_jobject(),
  )
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_u_locale_plural_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Landroid/icu/util/ULocale;Landroid/icu/text/PluralRules;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(android.icu.util.ULocale,%20android.icu.text.PluralRules)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : IsPluralRules] PluralFormat::new_u_locale_plural_rules(
  ulocale : T0,
  rules : T1,
) -> PluralFormat {
  let args = m_plural_format__new_u_locale_plural_rules.borrow_args(2)
  let held0 = ulocale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = rules.as_plural_rules().as_jobject()
  args.set_obj(1, held1)
  let made = m_plural_format__new_u_locale_plural_rules.invoke_new(args)
  m_plural_format__new_u_locale_plural_rules.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_u_locale_plural_rules_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Landroid/icu/util/ULocale;Landroid/icu/text/PluralRules;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(android.icu.util.ULocale,%20android.icu.text.PluralRules,%20java.lang.String)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : IsPluralRules] PluralFormat::new_u_locale_plural_rules_string(
  ulocale : T0,
  rules : T1,
  pattern : String,
) -> PluralFormat {
  let args = m_plural_format__new_u_locale_plural_rules_string.borrow_args(3)
  let held0 = ulocale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = rules.as_plural_rules().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, pattern)
  let made = m_plural_format__new_u_locale_plural_rules_string.invoke_new(args)
  args.drop_locals()
  m_plural_format__new_u_locale_plural_rules_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_u_locale_plural_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Landroid/icu/util/ULocale;Landroid/icu/text/PluralRules$PluralType;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(android.icu.util.ULocale,%20android.icu.text.PluralRules.PluralType)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : IsPluralRules_PluralType] PluralFormat::new_u_locale_plural_type(
  ulocale : T0,
  type_ : T1,
) -> PluralFormat {
  let args = m_plural_format__new_u_locale_plural_type.borrow_args(2)
  let held0 = ulocale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_plural_rules_plural_type().as_jobject()
  args.set_obj(1, held1)
  let made = m_plural_format__new_u_locale_plural_type.invoke_new(args)
  m_plural_format__new_u_locale_plural_type.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_u_locale_plural_type_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Landroid/icu/util/ULocale;Landroid/icu/text/PluralRules$PluralType;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(android.icu.util.ULocale,%20android.icu.text.PluralRules.PluralType,%20java.lang.String)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : IsPluralRules_PluralType] PluralFormat::new_u_locale_plural_type_string(
  ulocale : T0,
  type_ : T1,
  pattern : String,
) -> PluralFormat {
  let args = m_plural_format__new_u_locale_plural_type_string.borrow_args(3)
  let held0 = ulocale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_plural_rules_plural_type().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, pattern)
  let made = m_plural_format__new_u_locale_plural_type_string.invoke_new(args)
  args.drop_locals()
  m_plural_format__new_u_locale_plural_type_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__new_u_locale_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"<init>", b"(Landroid/icu/util/ULocale;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#PluralFormat(android.icu.util.ULocale,%20java.lang.String)>
pub fn[T : @AndroidIcuUtil.IsULocale] PluralFormat::new_u_locale_string(
  ulocale : T,
  pattern : String,
) -> PluralFormat {
  let args = m_plural_format__new_u_locale_string.borrow_args(2)
  let held0 = ulocale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, pattern)
  let made = m_plural_format__new_u_locale_string.invoke_new(args)
  args.drop_locals()
  m_plural_format__new_u_locale_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PluralFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PluralFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_plural_format__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"parse", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#parse(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] PluralFormat::parse(
  self : PluralFormat,
  text : String,
  parse_position : T,
) -> @JavaLang.Number? {
  let args = m_plural_format__parse.borrow_args(2)
  args.set_string(0, text)
  let held1 = parse_position.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_plural_format__parse.invoke_obj(self.0, args)
  args.drop_locals()
  m_plural_format__parse.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Number::from_jobject(obj))
  }
}

///|
let m_plural_format__parse_object_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"parseObject", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#parseObject(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] PluralFormat::parse_object_parse_position(
  self : PluralFormat,
  source : String,
  pos : T,
) -> @JavaLang.Object? {
  let args = m_plural_format__parse_object_parse_position.borrow_args(2)
  args.set_string(0, source)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_plural_format__parse_object_parse_position.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_plural_format__parse_object_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_plural_format__set_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"setNumberFormat", b"(Landroid/icu/text/NumberFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#setNumberFormat(android.icu.text.NumberFormat)>
pub fn[T : IsNumberFormat] PluralFormat::set_number_format(
  self : PluralFormat,
  format : T,
) -> Unit {
  m_plural_format__set_number_format.invoke_void_obj(
    self.0,
    format.as_number_format().as_jobject(),
  )
}

///|
let m_plural_format__to_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"toPattern", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#toPattern()>
pub fn PluralFormat::to_pattern(self : PluralFormat) -> String? {
  let value = m_plural_format__to_pattern.invoke_string_0(self.0)
  value
}

///|
let m_plural_format__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralFormat", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralFormat#toString()>
pub fn PluralFormat::to_string_(self : PluralFormat) -> String? {
  let value = m_plural_format__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PluralFormat::cast(obj : T) -> PluralFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
