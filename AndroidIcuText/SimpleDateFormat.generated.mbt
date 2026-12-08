///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat>
/// java: android.icu.text.SimpleDateFormat
pub struct SimpleDateFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleDateFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleDateFormat with fn from_jobject(obj) {
  SimpleDateFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleDateFormat with fn static_class_name() {
  Some(b"android/icu/text/SimpleDateFormat")
}

///|
pub impl Eq for SimpleDateFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleDateFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleDateFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleDateFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleDateFormat with Eq::{equal, not_equal}

///|
pub extend SimpleDateFormat with Hash::{hash_combine, hash}

///|
pub extend SimpleDateFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleDateFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleDateFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleDateFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleDateFormat {
  fn as_simple_date_format(Self) -> SimpleDateFormat
}

///|
pub impl IsSimpleDateFormat for SimpleDateFormat with fn as_simple_date_format(
  self,
) {
  self
}

///|
pub extend SimpleDateFormat with IsSimpleDateFormat::{as_simple_date_format}

///|
pub impl IsDateFormat for SimpleDateFormat with fn as_date_format(self) {
  DateFormat::from_jobject(self.0)
}

///|
pub extend SimpleDateFormat with IsDateFormat::{as_date_format}

///|
pub impl IsUFormat for SimpleDateFormat with fn as_u_format(self) {
  UFormat::from_jobject(self.0)
}

///|
pub extend SimpleDateFormat with IsUFormat::{as_u_format}

///|
pub impl @JavaIo.IsSerializable for SimpleDateFormat with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SimpleDateFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for SimpleDateFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend SimpleDateFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for SimpleDateFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleDateFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for SimpleDateFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend SimpleDateFormat with @JavaText.IsFormat::{as_format}

///|
let m_simple_date_format__apply_localized_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"applyLocalizedPattern", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#applyLocalizedPattern(java.lang.String)>
pub fn SimpleDateFormat::apply_localized_pattern(
  self : SimpleDateFormat,
  pat : String,
) -> Unit {
  let args = m_simple_date_format__apply_localized_pattern.borrow_args(1)
  args.set_string(0, pat)
  m_simple_date_format__apply_localized_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_simple_date_format__apply_localized_pattern.release_args()
}

///|
let m_simple_date_format__apply_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"applyPattern", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#applyPattern(java.lang.String)>
pub fn SimpleDateFormat::apply_pattern(
  self : SimpleDateFormat,
  pat : String,
) -> Unit {
  let args = m_simple_date_format__apply_pattern.borrow_args(1)
  args.set_string(0, pat)
  m_simple_date_format__apply_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_simple_date_format__apply_pattern.release_args()
}

///|
let m_simple_date_format__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#clone()>
pub fn SimpleDateFormat::clone(self : SimpleDateFormat) -> @JavaLang.Object? {
  let value = m_simple_date_format__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_simple_date_format__date_format_symbols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"getDateFormatSymbols", b"()Landroid/icu/text/DateFormatSymbols;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#getDateFormatSymbols()>
pub fn SimpleDateFormat::date_format_symbols(
  self : SimpleDateFormat,
) -> DateFormatSymbols? {
  let value = m_simple_date_format__date_format_symbols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DateFormatSymbols::from_jobject(obj))
  }
}

///|
let m_simple_date_format__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SimpleDateFormat::equals(
  self : SimpleDateFormat,
  obj : T,
) -> Bool {
  let value = m_simple_date_format__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_simple_date_format__format_calendar_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"format", b"(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#format(android.icu.util.Calendar,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuUtil.IsCalendar,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] SimpleDateFormat::format_calendar_string_buffer_field_position(
  self : SimpleDateFormat,
  cal : T0,
  to_append_to : T1,
  pos : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_simple_date_format__format_calendar_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = pos.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_simple_date_format__format_calendar_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_simple_date_format__format_calendar_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_simple_date_format__format_to_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"formatToCharacterIterator", b"(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#formatToCharacterIterator(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SimpleDateFormat::format_to_character_iterator(
  self : SimpleDateFormat,
  obj : T,
) -> @JavaText.AttributedCharacterIterator? {
  let value = m_simple_date_format__format_to_character_iterator.invoke_obj_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaText.AttributedCharacterIterator::from_jobject(obj))
  }
}

///|
let m_simple_date_format__get2digit_year_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"get2DigitYearStart", b"()Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#get2DigitYearStart()>
pub fn SimpleDateFormat::get2digit_year_start(
  self : SimpleDateFormat,
) -> @JavaUtil.Date? {
  let value = m_simple_date_format__get2digit_year_start.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_simple_date_format__get_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"getNumberFormat", b"(C)Landroid/icu/text/NumberFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#getNumberFormat(char)>
pub fn SimpleDateFormat::get_number_format(
  self : SimpleDateFormat,
  field : UInt16,
) -> NumberFormat? {
  let args = m_simple_date_format__get_number_format.borrow_args(1)
  args.set_u16(0, field)
  let value = m_simple_date_format__get_number_format.invoke_obj(self.0, args)
  m_simple_date_format__get_number_format.release_args()
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_simple_date_format__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#hashCode()>
pub fn SimpleDateFormat::hash_code(self : SimpleDateFormat) -> Int32 {
  let value = m_simple_date_format__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_simple_date_format__match_quarter_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"matchQuarterString", b"(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#matchQuarterString(java.lang.String,%20int,%20int,%20java.lang.String[],%20android.icu.util.Calendar)>
pub fn[T : @AndroidIcuUtil.IsCalendar] SimpleDateFormat::match_quarter_string(
  self : SimpleDateFormat,
  text : String,
  start : Int32,
  field : Int32,
  data : @JniRuntime.JObjectArray[@JavaLang.JString],
  cal : T,
) -> Int32 {
  let args = m_simple_date_format__match_quarter_string.borrow_args(5)
  args.set_string(0, text)
  args.set_i32(1, start)
  args.set_i32(2, field)
  let held3 = data.as_jobject()
  args.set_obj(3, held3)
  let held4 = cal.as_calendar().as_jobject()
  args.set_obj(4, held4)
  let value = m_simple_date_format__match_quarter_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_simple_date_format__match_quarter_string.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_simple_date_format__match_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"matchString", b"(Ljava/lang/String;II[Ljava/lang/String;Landroid/icu/util/Calendar;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#matchString(java.lang.String,%20int,%20int,%20java.lang.String[],%20android.icu.util.Calendar)>
pub fn[T : @AndroidIcuUtil.IsCalendar] SimpleDateFormat::match_string(
  self : SimpleDateFormat,
  text : String,
  start : Int32,
  field : Int32,
  data : @JniRuntime.JObjectArray[@JavaLang.JString],
  cal : T,
) -> Int32 {
  let args = m_simple_date_format__match_string.borrow_args(5)
  args.set_string(0, text)
  args.set_i32(1, start)
  args.set_i32(2, field)
  let held3 = data.as_jobject()
  args.set_obj(3, held3)
  let held4 = cal.as_calendar().as_jobject()
  args.set_obj(4, held4)
  let value = m_simple_date_format__match_string.invoke_i32(self.0, args)
  args.drop_locals()
  m_simple_date_format__match_string.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_simple_date_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#SimpleDateFormat()>
pub fn SimpleDateFormat::new() -> SimpleDateFormat {
  let made = m_simple_date_format__new.invoke_new_0()
  match made {
    Some(obj) => SimpleDateFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleDateFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_date_format__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#SimpleDateFormat(java.lang.String)>
pub fn SimpleDateFormat::new_string(pattern : String) -> SimpleDateFormat {
  let args = m_simple_date_format__new_string.borrow_args(1)
  args.set_string(0, pattern)
  let made = m_simple_date_format__new_string.invoke_new(args)
  args.drop_locals()
  m_simple_date_format__new_string.release_args()
  match made {
    Some(obj) => SimpleDateFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleDateFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_date_format__new_string_date_format_symbols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"<init>", b"(Ljava/lang/String;Landroid/icu/text/DateFormatSymbols;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#SimpleDateFormat(java.lang.String,%20android.icu.text.DateFormatSymbols)>
pub fn[T : IsDateFormatSymbols] SimpleDateFormat::new_string_date_format_symbols(
  pattern : String,
  format_data : T,
) -> SimpleDateFormat {
  let args = m_simple_date_format__new_string_date_format_symbols.borrow_args(2)
  args.set_string(0, pattern)
  let held1 = format_data.as_date_format_symbols().as_jobject()
  args.set_obj(1, held1)
  let made = m_simple_date_format__new_string_date_format_symbols.invoke_new(
    args,
  )
  args.drop_locals()
  m_simple_date_format__new_string_date_format_symbols.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SimpleDateFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleDateFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_date_format__new_string_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"<init>", b"(Ljava/lang/String;Ljava/util/Locale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#SimpleDateFormat(java.lang.String,%20java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] SimpleDateFormat::new_string_locale(
  pattern : String,
  loc : T,
) -> SimpleDateFormat {
  let args = m_simple_date_format__new_string_locale.borrow_args(2)
  args.set_string(0, pattern)
  let held1 = loc.as_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_simple_date_format__new_string_locale.invoke_new(args)
  args.drop_locals()
  m_simple_date_format__new_string_locale.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SimpleDateFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleDateFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_date_format__new_string_string_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#SimpleDateFormat(java.lang.String,%20java.lang.String,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] SimpleDateFormat::new_string_string_u_locale(
  pattern : String,
  override_ : String,
  loc : T,
) -> SimpleDateFormat {
  let args = m_simple_date_format__new_string_string_u_locale.borrow_args(3)
  args.set_string(0, pattern)
  args.set_string(1, override_)
  let held2 = loc.as_u_locale().as_jobject()
  args.set_obj(2, held2)
  let made = m_simple_date_format__new_string_string_u_locale.invoke_new(args)
  args.drop_locals()
  m_simple_date_format__new_string_string_u_locale.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SimpleDateFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleDateFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_date_format__new_string_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"<init>", b"(Ljava/lang/String;Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#SimpleDateFormat(java.lang.String,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] SimpleDateFormat::new_string_u_locale(
  pattern : String,
  loc : T,
) -> SimpleDateFormat {
  let args = m_simple_date_format__new_string_u_locale.borrow_args(2)
  args.set_string(0, pattern)
  let held1 = loc.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_simple_date_format__new_string_u_locale.invoke_new(args)
  args.drop_locals()
  m_simple_date_format__new_string_u_locale.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SimpleDateFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleDateFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_date_format__parse_calendar_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"parse", b"(Ljava/lang/String;Landroid/icu/util/Calendar;Ljava/text/ParsePosition;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#parse(java.lang.String,%20android.icu.util.Calendar,%20java.text.ParsePosition)>
pub fn[T1 : @AndroidIcuUtil.IsCalendar, T2 : @JavaText.IsParsePosition] SimpleDateFormat::parse_calendar_parse_position(
  self : SimpleDateFormat,
  text : String,
  cal : T1,
  parse_pos : T2,
) -> Unit {
  let args = m_simple_date_format__parse_calendar_parse_position.borrow_args(3)
  args.set_string(0, text)
  let held1 = cal.as_calendar().as_jobject()
  args.set_obj(1, held1)
  let held2 = parse_pos.as_parse_position().as_jobject()
  args.set_obj(2, held2)
  m_simple_date_format__parse_calendar_parse_position.invoke_void(self.0, args)
  args.drop_locals()
  m_simple_date_format__parse_calendar_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_simple_date_format__pattern_char_to_date_format_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"patternCharToDateFormatField", b"(C)Landroid/icu/text/DateFormat$Field;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#patternCharToDateFormatField(char)>
pub fn SimpleDateFormat::pattern_char_to_date_format_field(
  self : SimpleDateFormat,
  ch : UInt16,
) -> DateFormat_Field? {
  let args = m_simple_date_format__pattern_char_to_date_format_field.borrow_args(
    1,
  )
  args.set_u16(0, ch)
  let value = m_simple_date_format__pattern_char_to_date_format_field.invoke_obj(
    self.0,
    args,
  )
  m_simple_date_format__pattern_char_to_date_format_field.release_args()
  match value {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let m_simple_date_format__set2digit_year_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"set2DigitYearStart", b"(Ljava/util/Date;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#set2DigitYearStart(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] SimpleDateFormat::set2digit_year_start(
  self : SimpleDateFormat,
  start_date : T,
) -> Unit {
  m_simple_date_format__set2digit_year_start.invoke_void_obj(
    self.0,
    start_date.as_date().as_jobject(),
  )
}

///|
let m_simple_date_format__set_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"setContext", b"(Landroid/icu/text/DisplayContext;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#setContext(android.icu.text.DisplayContext)>
pub fn[T : IsDisplayContext] SimpleDateFormat::set_context(
  self : SimpleDateFormat,
  context : T,
) -> Unit {
  m_simple_date_format__set_context.invoke_void_obj(
    self.0,
    context.as_display_context().as_jobject(),
  )
}

///|
let m_simple_date_format__set_date_format_symbols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"setDateFormatSymbols", b"(Landroid/icu/text/DateFormatSymbols;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#setDateFormatSymbols(android.icu.text.DateFormatSymbols)>
pub fn[T : IsDateFormatSymbols] SimpleDateFormat::set_date_format_symbols(
  self : SimpleDateFormat,
  new_format_symbols : T,
) -> Unit {
  m_simple_date_format__set_date_format_symbols.invoke_void_obj(
    self.0,
    new_format_symbols.as_date_format_symbols().as_jobject(),
  )
}

///|
let m_simple_date_format__set_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"setNumberFormat", b"(Landroid/icu/text/NumberFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#setNumberFormat(android.icu.text.NumberFormat)>
pub fn[T : IsNumberFormat] SimpleDateFormat::set_number_format(
  self : SimpleDateFormat,
  new_number_format : T,
) -> Unit {
  m_simple_date_format__set_number_format.invoke_void_obj(
    self.0,
    new_number_format.as_number_format().as_jobject(),
  )
}

///|
let m_simple_date_format__set_number_format_string_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"setNumberFormat", b"(Ljava/lang/String;Landroid/icu/text/NumberFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#setNumberFormat(java.lang.String,%20android.icu.text.NumberFormat)>
pub fn[T : IsNumberFormat] SimpleDateFormat::set_number_format_string_number_format(
  self : SimpleDateFormat,
  fields : String,
  override_nf : T,
) -> Unit {
  let args = m_simple_date_format__set_number_format_string_number_format.borrow_args(
    2,
  )
  args.set_string(0, fields)
  let held1 = override_nf.as_number_format().as_jobject()
  args.set_obj(1, held1)
  m_simple_date_format__set_number_format_string_number_format.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_simple_date_format__set_number_format_string_number_format.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_simple_date_format__set_time_zone_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"setTimeZoneFormat", b"(Landroid/icu/text/TimeZoneFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#setTimeZoneFormat(android.icu.text.TimeZoneFormat)>
pub fn[T : IsTimeZoneFormat] SimpleDateFormat::set_time_zone_format(
  self : SimpleDateFormat,
  tzfmt : T,
) -> Unit {
  m_simple_date_format__set_time_zone_format.invoke_void_obj(
    self.0,
    tzfmt.as_time_zone_format().as_jobject(),
  )
}

///|
let m_simple_date_format__sub_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"subFormat", b"(CIILjava/text/FieldPosition;Landroid/icu/text/DateFormatSymbols;Landroid/icu/util/Calendar;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#subFormat(char,%20int,%20int,%20java.text.FieldPosition,%20android.icu.text.DateFormatSymbols,%20android.icu.util.Calendar)>
pub fn[
  T3 : @JavaText.IsFieldPosition,
  T4 : IsDateFormatSymbols,
  T5 : @AndroidIcuUtil.IsCalendar,
] SimpleDateFormat::sub_format(
  self : SimpleDateFormat,
  ch : UInt16,
  count : Int32,
  begin_offset : Int32,
  pos : T3,
  fmt_data : T4,
  cal : T5,
) -> String? {
  let args = m_simple_date_format__sub_format.borrow_args(6)
  args.set_u16(0, ch)
  args.set_i32(1, count)
  args.set_i32(2, begin_offset)
  let held3 = pos.as_field_position().as_jobject()
  args.set_obj(3, held3)
  let held4 = fmt_data.as_date_format_symbols().as_jobject()
  args.set_obj(4, held4)
  let held5 = cal.as_calendar().as_jobject()
  args.set_obj(5, held5)
  let value = m_simple_date_format__sub_format.invoke_string(self.0, args)
  m_simple_date_format__sub_format.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  value
}

///|
let m_simple_date_format__sub_parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"subParse", b"(Ljava/lang/String;ICIZZ[ZLandroid/icu/util/Calendar;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#subParse(java.lang.String,%20int,%20char,%20int,%20boolean,%20boolean,%20boolean[],%20android.icu.util.Calendar)>
pub fn[T : @AndroidIcuUtil.IsCalendar] SimpleDateFormat::sub_parse(
  self : SimpleDateFormat,
  text : String,
  start : Int32,
  ch : UInt16,
  count : Int32,
  obey_count : Bool,
  allow_negative : Bool,
  ambiguous_year : @JniRuntime.JBooleanArray,
  cal : T,
) -> Int32 {
  let args = m_simple_date_format__sub_parse.borrow_args(8)
  args.set_string(0, text)
  args.set_i32(1, start)
  args.set_u16(2, ch)
  args.set_i32(3, count)
  args.set_bool(4, obey_count)
  args.set_bool(5, allow_negative)
  let held6 = ambiguous_year.as_jobject()
  args.set_obj(6, held6)
  let held7 = cal.as_calendar().as_jobject()
  args.set_obj(7, held7)
  let value = m_simple_date_format__sub_parse.invoke_i32(self.0, args)
  args.drop_locals()
  m_simple_date_format__sub_parse.release_args()
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  value
}

///|
let m_simple_date_format__symbols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"getSymbols", b"()Landroid/icu/text/DateFormatSymbols;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#getSymbols()>
pub fn SimpleDateFormat::symbols(self : SimpleDateFormat) -> DateFormatSymbols? {
  let value = m_simple_date_format__symbols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DateFormatSymbols::from_jobject(obj))
  }
}

///|
let m_simple_date_format__time_zone_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"getTimeZoneFormat", b"()Landroid/icu/text/TimeZoneFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#getTimeZoneFormat()>
pub fn SimpleDateFormat::time_zone_format(
  self : SimpleDateFormat,
) -> TimeZoneFormat? {
  let value = m_simple_date_format__time_zone_format.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_simple_date_format__to_localized_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"toLocalizedPattern", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#toLocalizedPattern()>
pub fn SimpleDateFormat::to_localized_pattern(
  self : SimpleDateFormat,
) -> String? {
  let value = m_simple_date_format__to_localized_pattern.invoke_string_0(self.0)
  value
}

///|
let m_simple_date_format__to_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"toPattern", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#toPattern()>
pub fn SimpleDateFormat::to_pattern(self : SimpleDateFormat) -> String? {
  let value = m_simple_date_format__to_pattern.invoke_string_0(self.0)
  value
}

///|
let m_simple_date_format__zero_padding_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SimpleDateFormat", b"zeroPaddingNumber", b"(JII)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SimpleDateFormat#zeroPaddingNumber(long,%20int,%20int)>
pub fn SimpleDateFormat::zero_padding_number(
  self : SimpleDateFormat,
  value : Int64,
  min_digits : Int32,
  max_digits : Int32,
) -> String? {
  let args = m_simple_date_format__zero_padding_number.borrow_args(3)
  args.set_i64(0, value)
  args.set_i32(1, min_digits)
  args.set_i32(2, max_digits)
  let value = m_simple_date_format__zero_padding_number.invoke_string(
    self.0,
    args,
  )
  m_simple_date_format__zero_padding_number.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleDateFormat::cast(
  obj : T,
) -> SimpleDateFormat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] SimpleDateFormat::format_string_buffer_field_position(
  self : SimpleDateFormat,
  obj : T0,
  to_append_to : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  self
  .as_date_format()
  .format_string_buffer_field_position(obj, to_append_to, field_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#format(java.util.Date,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaUtil.IsDate,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] SimpleDateFormat::format_date_string_buffer_field_position(
  self : SimpleDateFormat,
  date : T0,
  to_append_to : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  self
  .as_date_format()
  .format_date_string_buffer_field_position(date, to_append_to, field_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#format(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] SimpleDateFormat::format_date(
  self : SimpleDateFormat,
  date : T,
) -> String? {
  self.as_date_format().format_date(date)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#parse(java.lang.String)>
pub fn SimpleDateFormat::parse(
  self : SimpleDateFormat,
  text : String,
) -> @JavaUtil.Date? raise @JniRuntime.JniError {
  self.as_date_format().parse(text)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#parse(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] SimpleDateFormat::parse_parse_position(
  self : SimpleDateFormat,
  text : String,
  pos : T,
) -> @JavaUtil.Date? {
  self.as_date_format().parse_parse_position(text, pos)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#parseObject(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] SimpleDateFormat::parse_object_parse_position(
  self : SimpleDateFormat,
  source : String,
  pos : T,
) -> @JavaLang.Object? {
  self.as_date_format().parse_object_parse_position(source, pos)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setCalendar(android.icu.util.Calendar)>
pub fn[T : @AndroidIcuUtil.IsCalendar] SimpleDateFormat::set_calendar(
  self : SimpleDateFormat,
  new_calendar : T,
) -> Unit {
  self.as_date_format().set_calendar(new_calendar)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getCalendar()>
pub fn SimpleDateFormat::calendar(
  self : SimpleDateFormat,
) -> @AndroidIcuUtil.Calendar? {
  self.as_date_format().calendar()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getNumberFormat()>
pub fn SimpleDateFormat::number_format(
  self : SimpleDateFormat,
) -> NumberFormat? {
  self.as_date_format().number_format()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setTimeZone(android.icu.util.TimeZone)>
pub fn[T : @AndroidIcuUtil.IsTimeZone] SimpleDateFormat::set_time_zone(
  self : SimpleDateFormat,
  zone : T,
) -> Unit {
  self.as_date_format().set_time_zone(zone)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getTimeZone()>
pub fn SimpleDateFormat::time_zone(
  self : SimpleDateFormat,
) -> @AndroidIcuUtil.TimeZone? {
  self.as_date_format().time_zone()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setLenient(boolean)>
pub fn SimpleDateFormat::set_lenient(
  self : SimpleDateFormat,
  lenient : Bool,
) -> Unit {
  self.as_date_format().set_lenient(lenient)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#isLenient()>
pub fn SimpleDateFormat::is_lenient(self : SimpleDateFormat) -> Bool {
  self.as_date_format().is_lenient()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setCalendarLenient(boolean)>
pub fn SimpleDateFormat::set_calendar_lenient(
  self : SimpleDateFormat,
  lenient : Bool,
) -> Unit {
  self.as_date_format().set_calendar_lenient(lenient)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#isCalendarLenient()>
pub fn SimpleDateFormat::is_calendar_lenient(self : SimpleDateFormat) -> Bool {
  self.as_date_format().is_calendar_lenient()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setBooleanAttribute(android.icu.text.DateFormat.BooleanAttribute,%20boolean)>
pub fn[T : IsDateFormat_BooleanAttribute] SimpleDateFormat::set_boolean_attribute(
  self : SimpleDateFormat,
  key : T,
  value : Bool,
) -> DateFormat? {
  self.as_date_format().set_boolean_attribute(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getBooleanAttribute(android.icu.text.DateFormat.BooleanAttribute)>
pub fn[T : IsDateFormat_BooleanAttribute] SimpleDateFormat::get_boolean_attribute(
  self : SimpleDateFormat,
  key : T,
) -> Bool {
  self.as_date_format().get_boolean_attribute(key)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getContext(android.icu.text.DisplayContext.Type)>
pub fn[T : IsDisplayContext_Type] SimpleDateFormat::get_context(
  self : SimpleDateFormat,
  type_ : T,
) -> DisplayContext? {
  self.as_date_format().get_context(type_)
}
