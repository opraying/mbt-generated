///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat>
/// java: android.icu.text.MessageFormat
pub struct MessageFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessageFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessageFormat with fn from_jobject(obj) {
  MessageFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessageFormat with fn static_class_name() {
  Some(b"android/icu/text/MessageFormat")
}

///|
pub impl Eq for MessageFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessageFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessageFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessageFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessageFormat with Eq::{equal, not_equal}

///|
pub extend MessageFormat with Hash::{hash_combine, hash}

///|
pub extend MessageFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for MessageFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessageFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessageFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessageFormat {
  fn as_message_format(Self) -> MessageFormat
}

///|
pub impl IsMessageFormat for MessageFormat with fn as_message_format(self) {
  self
}

///|
pub extend MessageFormat with IsMessageFormat::{as_message_format}

///|
pub impl IsUFormat for MessageFormat with fn as_u_format(self) {
  UFormat::from_jobject(self.0)
}

///|
pub extend MessageFormat with IsUFormat::{as_u_format}

///|
pub impl @JavaIo.IsSerializable for MessageFormat with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MessageFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for MessageFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend MessageFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for MessageFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessageFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for MessageFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend MessageFormat with @JavaText.IsFormat::{as_format}

///|
let m_message_format__apostrophe_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"getApostropheMode", b"()Landroid/icu/text/MessagePattern$ApostropheMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#getApostropheMode()>
pub fn MessageFormat::apostrophe_mode(
  self : MessageFormat,
) -> MessagePattern_ApostropheMode? {
  let value = m_message_format__apostrophe_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MessagePattern_ApostropheMode::from_jobject(obj))
  }
}

///|
let m_message_format__apply_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"applyPattern", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#applyPattern(java.lang.String)>
pub fn MessageFormat::apply_pattern(
  self : MessageFormat,
  pttrn : String,
) -> Unit {
  let args = m_message_format__apply_pattern.borrow_args(1)
  args.set_string(0, pttrn)
  m_message_format__apply_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_message_format__apply_pattern.release_args()
}

///|
let m_message_format__apply_pattern_apostrophe_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"applyPattern", b"(Ljava/lang/String;Landroid/icu/text/MessagePattern$ApostropheMode;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#applyPattern(java.lang.String,%20android.icu.text.MessagePattern.ApostropheMode)>
pub fn[T : IsMessagePattern_ApostropheMode] MessageFormat::apply_pattern_apostrophe_mode(
  self : MessageFormat,
  pattern : String,
  apos_mode : T,
) -> Unit {
  let args = m_message_format__apply_pattern_apostrophe_mode.borrow_args(2)
  args.set_string(0, pattern)
  let held1 = apos_mode.as_message_pattern_apostrophe_mode().as_jobject()
  args.set_obj(1, held1)
  m_message_format__apply_pattern_apostrophe_mode.invoke_void(self.0, args)
  args.drop_locals()
  m_message_format__apply_pattern_apostrophe_mode.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_message_format__argument_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"getArgumentNames", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#getArgumentNames()>
pub fn MessageFormat::argument_names(
  self : MessageFormat,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_message_format__argument_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_message_format__auto_quote_apostrophe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"autoQuoteApostrophe", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#autoQuoteApostrophe(java.lang.String)>
pub fn MessageFormat::auto_quote_apostrophe(pattern : String) -> String? {
  let args = m_message_format__auto_quote_apostrophe.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_message_format__auto_quote_apostrophe.invoke_static_string(args)
  args.drop_locals()
  m_message_format__auto_quote_apostrophe.release_args()
  value
}

///|
let m_message_format__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#clone()>
pub fn MessageFormat::clone(self : MessageFormat) -> @JavaLang.Object? {
  let value = m_message_format__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_message_format__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MessageFormat::equals(
  self : MessageFormat,
  obj : T,
) -> Bool {
  let value = m_message_format__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_message_format__format_array_object_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"format", b"([Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#format(java.lang.Object[],%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[T1 : @JavaLang.IsStringBuffer, T2 : @JavaText.IsFieldPosition] MessageFormat::format_array_object_string_buffer_field_position(
  self : MessageFormat,
  arguments : @JniRuntime.JObjectArray[@JavaLang.Object],
  result : T1,
  pos : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_message_format__format_array_object_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = arguments.as_jobject()
  args.set_obj(0, held0)
  let held1 = result.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = pos.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_message_format__format_array_object_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_message_format__format_array_object_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_message_format__format_map_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"format", b"(Ljava/util/Map;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#format(java.util.Map,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] MessageFormat::format_map_string_buffer_field_position(
  self : MessageFormat,
  arguments : T0,
  result : T1,
  pos : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_message_format__format_map_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = arguments.as_map().as_jobject()
  args.set_obj(0, held0)
  let held1 = result.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = pos.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_message_format__format_map_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_message_format__format_map_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_message_format__format_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"format", b"(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#format(java.lang.String,%20java.lang.Object[])>
pub fn MessageFormat::format_string_array_object(
  pattern : String,
  arguments : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String? {
  let args = m_message_format__format_string_array_object.borrow_args(2)
  args.set_string(0, pattern)
  let held1 = arguments.as_jobject()
  args.set_obj(1, held1)
  let value = m_message_format__format_string_array_object.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_message_format__format_string_array_object.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_message_format__format_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"format", b"(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] MessageFormat::format_string_buffer_field_position(
  self : MessageFormat,
  arguments : T0,
  result : T1,
  pos : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_message_format__format_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = arguments.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = result.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = pos.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_message_format__format_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_message_format__format_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_message_format__format_string_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"format", b"(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;",
  true,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#format(java.lang.String,%20java.util.Map)>
pub fn[T : @JavaUtil.IsMap] MessageFormat::format_string_map(
  pattern : String,
  arguments : T,
) -> String? {
  let args = m_message_format__format_string_map.borrow_args(2)
  args.set_string(0, pattern)
  let held1 = arguments.as_map().as_jobject()
  args.set_obj(1, held1)
  let value = m_message_format__format_string_map.invoke_static_string(args)
  args.drop_locals()
  m_message_format__format_string_map.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_message_format__format_to_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"formatToCharacterIterator", b"(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#formatToCharacterIterator(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MessageFormat::format_to_character_iterator(
  self : MessageFormat,
  arguments : T,
) -> @JavaText.AttributedCharacterIterator? {
  let value = m_message_format__format_to_character_iterator.invoke_obj_obj(
    self.0,
    arguments.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaText.AttributedCharacterIterator::from_jobject(obj))
  }
}

///|
let m_message_format__formats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"getFormats", b"()[Ljava/text/Format;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#getFormats()>
pub fn MessageFormat::formats(
  self : MessageFormat,
) -> @JniRuntime.JObjectArray[@JavaText.Format]? {
  let value = m_message_format__formats.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_message_format__formats_by_argument_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"getFormatsByArgumentIndex", b"()[Ljava/text/Format;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#getFormatsByArgumentIndex()>
pub fn MessageFormat::formats_by_argument_index(
  self : MessageFormat,
) -> @JniRuntime.JObjectArray[@JavaText.Format]? {
  let value = m_message_format__formats_by_argument_index.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_message_format__get_format_by_argument_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"getFormatByArgumentName", b"(Ljava/lang/String;)Ljava/text/Format;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#getFormatByArgumentName(java.lang.String)>
pub fn MessageFormat::get_format_by_argument_name(
  self : MessageFormat,
  argument_name : String,
) -> @JavaText.Format? {
  let args = m_message_format__get_format_by_argument_name.borrow_args(1)
  args.set_string(0, argument_name)
  let value = m_message_format__get_format_by_argument_name.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_message_format__get_format_by_argument_name.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaText.Format::from_jobject(obj))
  }
}

///|
let m_message_format__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#hashCode()>
pub fn MessageFormat::hash_code(self : MessageFormat) -> Int32 {
  let value = m_message_format__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_message_format__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"getLocale", b"()Ljava/util/Locale;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#getLocale()>
pub fn MessageFormat::locale(self : MessageFormat) -> @JavaUtil.Locale? {
  let value = m_message_format__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_message_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#MessageFormat(java.lang.String)>
pub fn MessageFormat::new(pattern : String) -> MessageFormat {
  let args = m_message_format__new.borrow_args(1)
  args.set_string(0, pattern)
  let made = m_message_format__new.invoke_new(args)
  args.drop_locals()
  m_message_format__new.release_args()
  match made {
    Some(obj) => MessageFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MessageFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_message_format__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"<init>", b"(Ljava/lang/String;Ljava/util/Locale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#MessageFormat(java.lang.String,%20java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] MessageFormat::new_locale(
  pattern : String,
  locale : T,
) -> MessageFormat {
  let args = m_message_format__new_locale.borrow_args(2)
  args.set_string(0, pattern)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_message_format__new_locale.invoke_new(args)
  args.drop_locals()
  m_message_format__new_locale.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MessageFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MessageFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_message_format__new_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"<init>", b"(Ljava/lang/String;Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#MessageFormat(java.lang.String,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] MessageFormat::new_u_locale(
  pattern : String,
  locale : T,
) -> MessageFormat {
  let args = m_message_format__new_u_locale.borrow_args(2)
  args.set_string(0, pattern)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_message_format__new_u_locale.invoke_new(args)
  args.drop_locals()
  m_message_format__new_u_locale.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MessageFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MessageFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_message_format__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"parse", b"(Ljava/lang/String;)[Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#parse(java.lang.String)>
pub fn MessageFormat::parse(
  self : MessageFormat,
  source : String,
) -> @JniRuntime.JObjectArray[@JavaLang.Object]? raise @JniRuntime.JniError {
  let args = m_message_format__parse.borrow_args(1)
  args.set_string(0, source)
  let value = m_message_format__parse.invoke_obj(self.0, args)
  args.drop_locals()
  m_message_format__parse.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_message_format__parse_object_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"parseObject", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#parseObject(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] MessageFormat::parse_object_parse_position(
  self : MessageFormat,
  source : String,
  pos : T,
) -> @JavaLang.Object? {
  let args = m_message_format__parse_object_parse_position.borrow_args(2)
  args.set_string(0, source)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_message_format__parse_object_parse_position.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_message_format__parse_object_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_message_format__parse_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"parse", b"(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#parse(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] MessageFormat::parse_parse_position(
  self : MessageFormat,
  source : String,
  pos : T,
) -> @JniRuntime.JObjectArray[@JavaLang.Object]? {
  let args = m_message_format__parse_parse_position.borrow_args(2)
  args.set_string(0, source)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_message_format__parse_parse_position.invoke_obj(self.0, args)
  args.drop_locals()
  m_message_format__parse_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_message_format__parse_to_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"parseToMap", b"(Ljava/lang/String;)Ljava/util/Map;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#parseToMap(java.lang.String)>
pub fn MessageFormat::parse_to_map(
  self : MessageFormat,
  source : String,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.Object]? raise @JniRuntime.JniError {
  let args = m_message_format__parse_to_map.borrow_args(1)
  args.set_string(0, source)
  let value = m_message_format__parse_to_map.invoke_obj(self.0, args)
  args.drop_locals()
  m_message_format__parse_to_map.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_message_format__parse_to_map_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"parseToMap", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Map;",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#parseToMap(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] MessageFormat::parse_to_map_parse_position(
  self : MessageFormat,
  source : String,
  pos : T,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.Object]? {
  let args = m_message_format__parse_to_map_parse_position.borrow_args(2)
  args.set_string(0, source)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_message_format__parse_to_map_parse_position.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_message_format__parse_to_map_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_message_format__set_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"setFormat", b"(ILjava/text/Format;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#setFormat(int,%20java.text.Format)>
pub fn[T : @JavaText.IsFormat] MessageFormat::set_format(
  self : MessageFormat,
  format_element_index : Int32,
  new_format : T,
) -> Unit {
  m_message_format__set_format.invoke_void_i32_obj(
    self.0,
    format_element_index,
    new_format.as_format().as_jobject(),
  )
}

///|
let m_message_format__set_format_by_argument_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"setFormatByArgumentIndex", b"(ILjava/text/Format;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#setFormatByArgumentIndex(int,%20java.text.Format)>
pub fn[T : @JavaText.IsFormat] MessageFormat::set_format_by_argument_index(
  self : MessageFormat,
  argument_index : Int32,
  new_format : T,
) -> Unit {
  m_message_format__set_format_by_argument_index.invoke_void_i32_obj(
    self.0,
    argument_index,
    new_format.as_format().as_jobject(),
  )
}

///|
let m_message_format__set_format_by_argument_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"setFormatByArgumentName", b"(Ljava/lang/String;Ljava/text/Format;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#setFormatByArgumentName(java.lang.String,%20java.text.Format)>
pub fn[T : @JavaText.IsFormat] MessageFormat::set_format_by_argument_name(
  self : MessageFormat,
  argument_name : String,
  new_format : T,
) -> Unit {
  let args = m_message_format__set_format_by_argument_name.borrow_args(2)
  args.set_string(0, argument_name)
  let held1 = new_format.as_format().as_jobject()
  args.set_obj(1, held1)
  m_message_format__set_format_by_argument_name.invoke_void(self.0, args)
  args.drop_locals()
  m_message_format__set_format_by_argument_name.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_message_format__set_formats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"setFormats", b"([Ljava/text/Format;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#setFormats(java.text.Format[])>
pub fn MessageFormat::set_formats(
  self : MessageFormat,
  new_formats : @JniRuntime.JObjectArray[@JavaText.Format],
) -> Unit {
  m_message_format__set_formats.invoke_void_obj(
    self.0,
    new_formats.as_jobject(),
  )
}

///|
let m_message_format__set_formats_by_argument_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"setFormatsByArgumentIndex", b"([Ljava/text/Format;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#setFormatsByArgumentIndex(java.text.Format[])>
pub fn MessageFormat::set_formats_by_argument_index(
  self : MessageFormat,
  new_formats : @JniRuntime.JObjectArray[@JavaText.Format],
) -> Unit {
  m_message_format__set_formats_by_argument_index.invoke_void_obj(
    self.0,
    new_formats.as_jobject(),
  )
}

///|
let m_message_format__set_formats_by_argument_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"setFormatsByArgumentName", b"(Ljava/util/Map;)V",
  false,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/text/Format;>;)V
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#setFormatsByArgumentName(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] MessageFormat::set_formats_by_argument_name(
  self : MessageFormat,
  new_formats : T,
) -> Unit {
  m_message_format__set_formats_by_argument_name.invoke_void_obj(
    self.0,
    new_formats.as_map().as_jobject(),
  )
}

///|
let m_message_format__set_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"setLocale", b"(Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#setLocale(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] MessageFormat::set_locale(
  self : MessageFormat,
  locale : T,
) -> Unit {
  m_message_format__set_locale.invoke_void_obj(
    self.0,
    locale.as_u_locale().as_jobject(),
  )
}

///|
let m_message_format__set_locale_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"setLocale", b"(Ljava/util/Locale;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#setLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] MessageFormat::set_locale_locale(
  self : MessageFormat,
  locale : T,
) -> Unit {
  m_message_format__set_locale_locale.invoke_void_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
}

///|
let m_message_format__to_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"toPattern", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#toPattern()>
pub fn MessageFormat::to_pattern(self : MessageFormat) -> String? {
  let value = m_message_format__to_pattern.invoke_string_0(self.0)
  value
}

///|
let m_message_format__u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"getULocale", b"()Landroid/icu/util/ULocale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#getULocale()>
pub fn MessageFormat::u_locale(
  self : MessageFormat,
) -> @AndroidIcuUtil.ULocale? {
  let value = m_message_format__u_locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.ULocale::from_jobject(obj))
  }
}

///|
let m_message_format__uses_named_arguments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessageFormat", b"usesNamedArguments", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessageFormat#usesNamedArguments()>
pub fn MessageFormat::uses_named_arguments(self : MessageFormat) -> Bool {
  let value = m_message_format__uses_named_arguments.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MessageFormat::cast(
  obj : T,
) -> MessageFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
