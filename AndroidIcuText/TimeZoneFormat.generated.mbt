///|
/// signature: Landroid/icu/text/UFormat;Landroid/icu/util/Freezable<Landroid/icu/text/TimeZoneFormat;>;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat>
/// java: android.icu.text.TimeZoneFormat
pub struct TimeZoneFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat with fn from_jobject(obj) {
  TimeZoneFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat with fn static_class_name() {
  Some(b"android/icu/text/TimeZoneFormat")
}

///|
pub impl Eq for TimeZoneFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeZoneFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeZoneFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeZoneFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeZoneFormat with Eq::{equal, not_equal}

///|
pub extend TimeZoneFormat with Hash::{hash_combine, hash}

///|
pub extend TimeZoneFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeZoneFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeZoneFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeZoneFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeZoneFormat {
  fn as_time_zone_format(Self) -> TimeZoneFormat
}

///|
pub impl IsTimeZoneFormat for TimeZoneFormat with fn as_time_zone_format(self) {
  self
}

///|
pub extend TimeZoneFormat with IsTimeZoneFormat::{as_time_zone_format}

///|
pub impl IsUFormat for TimeZoneFormat with fn as_u_format(self) {
  UFormat::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat with IsUFormat::{as_u_format}

///|
pub impl @AndroidIcuUtil.IsFreezable for TimeZoneFormat with fn as_freezable(
  self,
) {
  @AndroidIcuUtil.Freezable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat with @AndroidIcuUtil.IsFreezable::{as_freezable}

///|
pub impl @JavaIo.IsSerializable for TimeZoneFormat with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for TimeZoneFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for TimeZoneFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for TimeZoneFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat with @JavaText.IsFormat::{as_format}

///|
let m_time_zone_format__clone_as_thawed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"cloneAsThawed", b"()Landroid/icu/text/TimeZoneFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#cloneAsThawed()>
pub fn TimeZoneFormat::clone_as_thawed(
  self : TimeZoneFormat,
) -> TimeZoneFormat? {
  let value = m_time_zone_format__clone_as_thawed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_time_zone_format__default_parse_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"getDefaultParseOptions", b"()Ljava/util/EnumSet;",
  false,
)

///|
/// signature: ()Ljava/util/EnumSet<Landroid/icu/text/TimeZoneFormat$ParseOption;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#getDefaultParseOptions()>
pub fn TimeZoneFormat::default_parse_options(
  self : TimeZoneFormat,
) -> @JavaUtil.EnumSet[TimeZoneFormat_ParseOption]? {
  let value = m_time_zone_format__default_parse_options.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.EnumSet::from_jobject(obj))
  }
}

///|
let m_time_zone_format__format_offset_iso8601basic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"formatOffsetISO8601Basic", b"(IZZZ)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#formatOffsetISO8601Basic(int,%20boolean,%20boolean,%20boolean)>
pub fn TimeZoneFormat::format_offset_iso8601basic(
  self : TimeZoneFormat,
  offset : Int32,
  use_utc_indicator : Bool,
  is_short : Bool,
  ignore_seconds : Bool,
) -> String? {
  let args = m_time_zone_format__format_offset_iso8601basic.borrow_args(4)
  args.set_i32(0, offset)
  args.set_bool(1, use_utc_indicator)
  args.set_bool(2, is_short)
  args.set_bool(3, ignore_seconds)
  let value = m_time_zone_format__format_offset_iso8601basic.invoke_string(
    self.0,
    args,
  )
  m_time_zone_format__format_offset_iso8601basic.release_args()
  value
}

///|
let m_time_zone_format__format_offset_iso8601extended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"formatOffsetISO8601Extended", b"(IZZZ)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#formatOffsetISO8601Extended(int,%20boolean,%20boolean,%20boolean)>
pub fn TimeZoneFormat::format_offset_iso8601extended(
  self : TimeZoneFormat,
  offset : Int32,
  use_utc_indicator : Bool,
  is_short : Bool,
  ignore_seconds : Bool,
) -> String? {
  let args = m_time_zone_format__format_offset_iso8601extended.borrow_args(4)
  args.set_i32(0, offset)
  args.set_bool(1, use_utc_indicator)
  args.set_bool(2, is_short)
  args.set_bool(3, ignore_seconds)
  let value = m_time_zone_format__format_offset_iso8601extended.invoke_string(
    self.0,
    args,
  )
  m_time_zone_format__format_offset_iso8601extended.release_args()
  value
}

///|
let m_time_zone_format__format_offset_localized_gmt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"formatOffsetLocalizedGMT", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#formatOffsetLocalizedGMT(int)>
pub fn TimeZoneFormat::format_offset_localized_gmt(
  self : TimeZoneFormat,
  offset : Int32,
) -> String? {
  let value = m_time_zone_format__format_offset_localized_gmt.invoke_string_i32(
    self.0,
    offset,
  )
  value
}

///|
let m_time_zone_format__format_offset_short_localized_gmt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"formatOffsetShortLocalizedGMT", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#formatOffsetShortLocalizedGMT(int)>
pub fn TimeZoneFormat::format_offset_short_localized_gmt(
  self : TimeZoneFormat,
  offset : Int32,
) -> String? {
  let value = m_time_zone_format__format_offset_short_localized_gmt.invoke_string_i32(
    self.0,
    offset,
  )
  value
}

///|
let m_time_zone_format__format_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"format", b"(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] TimeZoneFormat::format_string_buffer_field_position(
  self : TimeZoneFormat,
  obj : T0,
  to_append_to : T1,
  pos : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_time_zone_format__format_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = pos.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_time_zone_format__format_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_time_zone_format__format_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_time_zone_format__format_style_time_zone_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"format", b"(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;J)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#format(android.icu.text.TimeZoneFormat.Style,%20android.icu.util.TimeZone,%20long)>
pub fn[T0 : IsTimeZoneFormat_Style, T1 : @AndroidIcuUtil.IsTimeZone] TimeZoneFormat::format_style_time_zone_long(
  self : TimeZoneFormat,
  style : T0,
  tz : T1,
  date : Int64,
) -> String? {
  let args = m_time_zone_format__format_style_time_zone_long.borrow_args(3)
  let held0 = style.as_time_zone_format_style().as_jobject()
  args.set_obj(0, held0)
  let held1 = tz.as_time_zone().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, date)
  let value = m_time_zone_format__format_style_time_zone_long.invoke_string(
    self.0,
    args,
  )
  m_time_zone_format__format_style_time_zone_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_time_zone_format__format_style_time_zone_long_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"format", b"(Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;JLandroid/icu/util/Output;)Ljava/lang/String;",
  false,
)

///|
/// signature: (Landroid/icu/text/TimeZoneFormat$Style;Landroid/icu/util/TimeZone;JLandroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#format(android.icu.text.TimeZoneFormat.Style,%20android.icu.util.TimeZone,%20long,%20android.icu.util.Output)>
pub fn[
  T0 : IsTimeZoneFormat_Style,
  T1 : @AndroidIcuUtil.IsTimeZone,
  T3 : @AndroidIcuUtil.IsOutput,
] TimeZoneFormat::format_style_time_zone_long_output(
  self : TimeZoneFormat,
  style : T0,
  tz : T1,
  date : Int64,
  time_type : T3,
) -> String? {
  let args = m_time_zone_format__format_style_time_zone_long_output.borrow_args(
    4,
  )
  let held0 = style.as_time_zone_format_style().as_jobject()
  args.set_obj(0, held0)
  let held1 = tz.as_time_zone().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, date)
  let held3 = time_type.as_output().as_jobject()
  args.set_obj(3, held3)
  let value = m_time_zone_format__format_style_time_zone_long_output.invoke_string(
    self.0,
    args,
  )
  m_time_zone_format__format_style_time_zone_long_output.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_time_zone_format__format_to_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"formatToCharacterIterator", b"(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#formatToCharacterIterator(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeZoneFormat::format_to_character_iterator(
  self : TimeZoneFormat,
  obj : T,
) -> @JavaText.AttributedCharacterIterator? {
  let value = m_time_zone_format__format_to_character_iterator.invoke_obj_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaText.AttributedCharacterIterator::from_jobject(obj))
  }
}

///|
let m_time_zone_format__freeze : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"freeze", b"()Landroid/icu/text/TimeZoneFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#freeze()>
pub fn TimeZoneFormat::freeze(self : TimeZoneFormat) -> TimeZoneFormat? {
  let value = m_time_zone_format__freeze.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_time_zone_format__get_gmt_offset_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"getGMTOffsetPattern", b"(Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#getGMTOffsetPattern(android.icu.text.TimeZoneFormat.GMTOffsetPatternType)>
pub fn[T : IsTimeZoneFormat_GMTOffsetPatternType] TimeZoneFormat::get_gmt_offset_pattern(
  self : TimeZoneFormat,
  type_ : T,
) -> String? {
  let value = m_time_zone_format__get_gmt_offset_pattern.invoke_string_obj(
    self.0,
    type_.as_time_zone_format_gmt_offset_pattern_type().as_jobject(),
  )
  value
}

///|
let m_time_zone_format__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/TimeZoneFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] TimeZoneFormat::get_instance(
  locale : T,
) -> TimeZoneFormat? {
  let value = m_time_zone_format__get_instance.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_time_zone_format__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/TimeZoneFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] TimeZoneFormat::get_instance_locale(
  locale : T,
) -> TimeZoneFormat? {
  let value = m_time_zone_format__get_instance_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_time_zone_format__gmt_offset_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"getGMTOffsetDigits", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#getGMTOffsetDigits()>
pub fn TimeZoneFormat::gmt_offset_digits(self : TimeZoneFormat) -> String? {
  let value = m_time_zone_format__gmt_offset_digits.invoke_string_0(self.0)
  value
}

///|
let m_time_zone_format__gmt_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"getGMTPattern", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#getGMTPattern()>
pub fn TimeZoneFormat::gmt_pattern(self : TimeZoneFormat) -> String? {
  let value = m_time_zone_format__gmt_pattern.invoke_string_0(self.0)
  value
}

///|
let m_time_zone_format__gmt_zero_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"getGMTZeroFormat", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#getGMTZeroFormat()>
pub fn TimeZoneFormat::gmt_zero_format(self : TimeZoneFormat) -> String? {
  let value = m_time_zone_format__gmt_zero_format.invoke_string_0(self.0)
  value
}

///|
let m_time_zone_format__is_frozen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"isFrozen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#isFrozen()>
pub fn TimeZoneFormat::is_frozen(self : TimeZoneFormat) -> Bool {
  let value = m_time_zone_format__is_frozen.invoke_bool_0(self.0)
  value
}

///|
let m_time_zone_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"<init>", b"(Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#TimeZoneFormat(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] TimeZoneFormat::new(
  locale : T,
) -> TimeZoneFormat {
  let made = m_time_zone_format__new.invoke_new_obj(
    locale.as_u_locale().as_jobject(),
  )
  match made {
    Some(obj) => TimeZoneFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_time_zone_format__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"parse", b"(Ljava/lang/String;)Landroid/icu/util/TimeZone;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#parse(java.lang.String)>
pub fn TimeZoneFormat::parse(
  self : TimeZoneFormat,
  text : String,
) -> @AndroidIcuUtil.TimeZone? raise @JniRuntime.JniError {
  let args = m_time_zone_format__parse.borrow_args(1)
  args.set_string(0, text)
  let value = m_time_zone_format__parse.invoke_obj(self.0, args)
  args.drop_locals()
  m_time_zone_format__parse.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.TimeZone::from_jobject(obj))
  }
}

///|
let m_time_zone_format__parse_object_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"parseObject", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#parseObject(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] TimeZoneFormat::parse_object_parse_position(
  self : TimeZoneFormat,
  source : String,
  pos : T,
) -> @JavaLang.Object? {
  let args = m_time_zone_format__parse_object_parse_position.borrow_args(2)
  args.set_string(0, source)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_time_zone_format__parse_object_parse_position.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_format__parse_object_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_time_zone_format__parse_offset_iso8601 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"parseOffsetISO8601", b"(Ljava/lang/String;Ljava/text/ParsePosition;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#parseOffsetISO8601(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] TimeZoneFormat::parse_offset_iso8601(
  self : TimeZoneFormat,
  text : String,
  pos : T,
) -> Int32 {
  let args = m_time_zone_format__parse_offset_iso8601.borrow_args(2)
  args.set_string(0, text)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_time_zone_format__parse_offset_iso8601.invoke_i32(self.0, args)
  args.drop_locals()
  m_time_zone_format__parse_offset_iso8601.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_time_zone_format__parse_offset_localized_gmt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"parseOffsetLocalizedGMT", b"(Ljava/lang/String;Ljava/text/ParsePosition;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#parseOffsetLocalizedGMT(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] TimeZoneFormat::parse_offset_localized_gmt(
  self : TimeZoneFormat,
  text : String,
  pos : T,
) -> Int32 {
  let args = m_time_zone_format__parse_offset_localized_gmt.borrow_args(2)
  args.set_string(0, text)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_time_zone_format__parse_offset_localized_gmt.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_format__parse_offset_localized_gmt.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_time_zone_format__parse_offset_short_localized_gmt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"parseOffsetShortLocalizedGMT", b"(Ljava/lang/String;Ljava/text/ParsePosition;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#parseOffsetShortLocalizedGMT(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] TimeZoneFormat::parse_offset_short_localized_gmt(
  self : TimeZoneFormat,
  text : String,
  pos : T,
) -> Int32 {
  let args = m_time_zone_format__parse_offset_short_localized_gmt.borrow_args(2)
  args.set_string(0, text)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_time_zone_format__parse_offset_short_localized_gmt.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_format__parse_offset_short_localized_gmt.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_time_zone_format__parse_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"parse", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Landroid/icu/util/TimeZone;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#parse(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] TimeZoneFormat::parse_parse_position(
  self : TimeZoneFormat,
  text : String,
  pos : T,
) -> @AndroidIcuUtil.TimeZone? {
  let args = m_time_zone_format__parse_parse_position.borrow_args(2)
  args.set_string(0, text)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_time_zone_format__parse_parse_position.invoke_obj(self.0, args)
  args.drop_locals()
  m_time_zone_format__parse_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.TimeZone::from_jobject(obj))
  }
}

///|
let m_time_zone_format__parse_style_string_parse_position_enum_set_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"parse", b"(Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Ljava/util/EnumSet;Landroid/icu/util/Output;)Landroid/icu/util/TimeZone;",
  false,
)

///|
/// signature: (Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Ljava/util/EnumSet<Landroid/icu/text/TimeZoneFormat$ParseOption;>;Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;)Landroid/icu/util/TimeZone;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#parse(android.icu.text.TimeZoneFormat.Style,%20java.lang.String,%20java.text.ParsePosition,%20java.util.EnumSet,%20android.icu.util.Output)>
pub fn[
  T0 : IsTimeZoneFormat_Style,
  T2 : @JavaText.IsParsePosition,
  T3 : @JavaUtil.IsEnumSet,
  T4 : @AndroidIcuUtil.IsOutput,
] TimeZoneFormat::parse_style_string_parse_position_enum_set_output(
  self : TimeZoneFormat,
  style : T0,
  text : String,
  pos : T2,
  options : T3,
  time_type : T4,
) -> @AndroidIcuUtil.TimeZone? {
  let args = m_time_zone_format__parse_style_string_parse_position_enum_set_output.borrow_args(
    5,
  )
  let held0 = style.as_time_zone_format_style().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, text)
  let held2 = pos.as_parse_position().as_jobject()
  args.set_obj(2, held2)
  let held3 = options.as_enum_set().as_jobject()
  args.set_obj(3, held3)
  let held4 = time_type.as_output().as_jobject()
  args.set_obj(4, held4)
  let value = m_time_zone_format__parse_style_string_parse_position_enum_set_output.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_format__parse_style_string_parse_position_enum_set_output.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.TimeZone::from_jobject(obj))
  }
}

///|
let m_time_zone_format__parse_style_string_parse_position_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"parse", b"(Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/util/Output;)Landroid/icu/util/TimeZone;",
  false,
)

///|
/// signature: (Landroid/icu/text/TimeZoneFormat$Style;Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/util/Output<Landroid/icu/text/TimeZoneFormat$TimeType;>;)Landroid/icu/util/TimeZone;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#parse(android.icu.text.TimeZoneFormat.Style,%20java.lang.String,%20java.text.ParsePosition,%20android.icu.util.Output)>
pub fn[
  T0 : IsTimeZoneFormat_Style,
  T2 : @JavaText.IsParsePosition,
  T3 : @AndroidIcuUtil.IsOutput,
] TimeZoneFormat::parse_style_string_parse_position_output(
  self : TimeZoneFormat,
  style : T0,
  text : String,
  pos : T2,
  time_type : T3,
) -> @AndroidIcuUtil.TimeZone? {
  let args = m_time_zone_format__parse_style_string_parse_position_output.borrow_args(
    4,
  )
  let held0 = style.as_time_zone_format_style().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, text)
  let held2 = pos.as_parse_position().as_jobject()
  args.set_obj(2, held2)
  let held3 = time_type.as_output().as_jobject()
  args.set_obj(3, held3)
  let value = m_time_zone_format__parse_style_string_parse_position_output.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_format__parse_style_string_parse_position_output.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.TimeZone::from_jobject(obj))
  }
}

///|
let m_time_zone_format__set_default_parse_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"setDefaultParseOptions", b"(Ljava/util/EnumSet;)Landroid/icu/text/TimeZoneFormat;",
  false,
)

///|
/// signature: (Ljava/util/EnumSet<Landroid/icu/text/TimeZoneFormat$ParseOption;>;)Landroid/icu/text/TimeZoneFormat;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#setDefaultParseOptions(java.util.EnumSet)>
pub fn[T : @JavaUtil.IsEnumSet] TimeZoneFormat::set_default_parse_options(
  self : TimeZoneFormat,
  options : T,
) -> TimeZoneFormat? {
  let value = m_time_zone_format__set_default_parse_options.invoke_obj_obj(
    self.0,
    options.as_enum_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_time_zone_format__set_gmt_offset_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"setGMTOffsetDigits", b"(Ljava/lang/String;)Landroid/icu/text/TimeZoneFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#setGMTOffsetDigits(java.lang.String)>
pub fn TimeZoneFormat::set_gmt_offset_digits(
  self : TimeZoneFormat,
  digits : String,
) -> TimeZoneFormat? {
  let args = m_time_zone_format__set_gmt_offset_digits.borrow_args(1)
  args.set_string(0, digits)
  let value = m_time_zone_format__set_gmt_offset_digits.invoke_obj(self.0, args)
  args.drop_locals()
  m_time_zone_format__set_gmt_offset_digits.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_time_zone_format__set_gmt_offset_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"setGMTOffsetPattern", b"(Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;Ljava/lang/String;)Landroid/icu/text/TimeZoneFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#setGMTOffsetPattern(android.icu.text.TimeZoneFormat.GMTOffsetPatternType,%20java.lang.String)>
pub fn[T : IsTimeZoneFormat_GMTOffsetPatternType] TimeZoneFormat::set_gmt_offset_pattern(
  self : TimeZoneFormat,
  type_ : T,
  pattern : String,
) -> TimeZoneFormat? {
  let args = m_time_zone_format__set_gmt_offset_pattern.borrow_args(2)
  let held0 = type_.as_time_zone_format_gmt_offset_pattern_type().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, pattern)
  let value = m_time_zone_format__set_gmt_offset_pattern.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_format__set_gmt_offset_pattern.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_time_zone_format__set_gmt_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"setGMTPattern", b"(Ljava/lang/String;)Landroid/icu/text/TimeZoneFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#setGMTPattern(java.lang.String)>
pub fn TimeZoneFormat::set_gmt_pattern(
  self : TimeZoneFormat,
  pattern : String,
) -> TimeZoneFormat? {
  let args = m_time_zone_format__set_gmt_pattern.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_time_zone_format__set_gmt_pattern.invoke_obj(self.0, args)
  args.drop_locals()
  m_time_zone_format__set_gmt_pattern.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_time_zone_format__set_gmt_zero_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"setGMTZeroFormat", b"(Ljava/lang/String;)Landroid/icu/text/TimeZoneFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#setGMTZeroFormat(java.lang.String)>
pub fn TimeZoneFormat::set_gmt_zero_format(
  self : TimeZoneFormat,
  gmt_zero_format : String,
) -> TimeZoneFormat? {
  let args = m_time_zone_format__set_gmt_zero_format.borrow_args(1)
  args.set_string(0, gmt_zero_format)
  let value = m_time_zone_format__set_gmt_zero_format.invoke_obj(self.0, args)
  args.drop_locals()
  m_time_zone_format__set_gmt_zero_format.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_time_zone_format__set_time_zone_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"setTimeZoneNames", b"(Landroid/icu/text/TimeZoneNames;)Landroid/icu/text/TimeZoneFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#setTimeZoneNames(android.icu.text.TimeZoneNames)>
pub fn[T : IsTimeZoneNames] TimeZoneFormat::set_time_zone_names(
  self : TimeZoneFormat,
  tznames : T,
) -> TimeZoneFormat? {
  let value = m_time_zone_format__set_time_zone_names.invoke_obj_obj(
    self.0,
    tznames.as_time_zone_names().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat::from_jobject(obj))
  }
}

///|
let m_time_zone_format__time_zone_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat", b"getTimeZoneNames", b"()Landroid/icu/text/TimeZoneNames;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat#getTimeZoneNames()>
pub fn TimeZoneFormat::time_zone_names(self : TimeZoneFormat) -> TimeZoneNames? {
  let value = m_time_zone_format__time_zone_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimeZoneNames::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeZoneFormat::cast(
  obj : T,
) -> TimeZoneFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
