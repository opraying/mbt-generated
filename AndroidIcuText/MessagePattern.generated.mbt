///|
/// signature: Ljava/lang/Object;Ljava/lang/Cloneable;Landroid/icu/util/Freezable<Landroid/icu/text/MessagePattern;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern>
/// java: android.icu.text.MessagePattern
pub struct MessagePattern(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessagePattern with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessagePattern with fn from_jobject(obj) {
  MessagePattern(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessagePattern with fn static_class_name() {
  Some(b"android/icu/text/MessagePattern")
}

///|
pub impl Eq for MessagePattern with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessagePattern with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessagePattern with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessagePattern with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessagePattern with Eq::{equal, not_equal}

///|
pub extend MessagePattern with Hash::{hash_combine, hash}

///|
pub extend MessagePattern with Show::{output, to_string}

///|
pub impl @debug.Debug for MessagePattern with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessagePattern",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessagePattern with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessagePattern {
  fn as_message_pattern(Self) -> MessagePattern
}

///|
pub impl IsMessagePattern for MessagePattern with fn as_message_pattern(self) {
  self
}

///|
pub extend MessagePattern with IsMessagePattern::{as_message_pattern}

///|
pub impl @AndroidIcuUtil.IsFreezable for MessagePattern with fn as_freezable(
  self,
) {
  @AndroidIcuUtil.Freezable::from_jobject(self.0)
}

///|
pub extend MessagePattern with @AndroidIcuUtil.IsFreezable::{as_freezable}

///|
pub impl @JavaLang.IsCloneable for MessagePattern with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend MessagePattern with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for MessagePattern with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessagePattern with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#ARG_NAME_NOT_NUMBER>
pub const MessagePattern_ARG_NAME_NOT_NUMBER : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#ARG_NAME_NOT_VALID>
pub const MessagePattern_ARG_NAME_NOT_VALID : Int32 = -2

///|
let f_message_pattern__no_numeric_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern", b"NO_NUMERIC_VALUE", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#NO_NUMERIC_VALUE>
pub fn MessagePattern::get_no_numeric_value() -> Double {
  f_message_pattern__no_numeric_value.get_static_f64()
}

///|
let m_message_pattern__apostrophe_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"getApostropheMode", b"()Landroid/icu/text/MessagePattern$ApostropheMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#getApostropheMode()>
pub fn MessagePattern::apostrophe_mode(
  self : MessagePattern,
) -> MessagePattern_ApostropheMode? {
  let value = m_message_pattern__apostrophe_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MessagePattern_ApostropheMode::from_jobject(obj))
  }
}

///|
let m_message_pattern__auto_quote_apostrophe_deep : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"autoQuoteApostropheDeep", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#autoQuoteApostropheDeep()>
pub fn MessagePattern::auto_quote_apostrophe_deep(
  self : MessagePattern,
) -> String? {
  let value = m_message_pattern__auto_quote_apostrophe_deep.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_message_pattern__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"clear", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#clear()>
pub fn MessagePattern::clear(self : MessagePattern) -> Unit {
  m_message_pattern__clear.invoke_void_0(self.0)
}

///|
let m_message_pattern__clear_pattern_and_set_apostrophe_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"clearPatternAndSetApostropheMode", b"(Landroid/icu/text/MessagePattern$ApostropheMode;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#clearPatternAndSetApostropheMode(android.icu.text.MessagePattern.ApostropheMode)>
pub fn[T : IsMessagePattern_ApostropheMode] MessagePattern::clear_pattern_and_set_apostrophe_mode(
  self : MessagePattern,
  mode : T,
) -> Unit {
  m_message_pattern__clear_pattern_and_set_apostrophe_mode.invoke_void_obj(
    self.0,
    mode.as_message_pattern_apostrophe_mode().as_jobject(),
  )
}

///|
let m_message_pattern__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#clone()>
pub fn MessagePattern::clone(self : MessagePattern) -> @JavaLang.Object? {
  let value = m_message_pattern__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_message_pattern__clone_as_thawed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"cloneAsThawed", b"()Landroid/icu/text/MessagePattern;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#cloneAsThawed()>
pub fn MessagePattern::clone_as_thawed(
  self : MessagePattern,
) -> MessagePattern? {
  let value = m_message_pattern__clone_as_thawed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MessagePattern::from_jobject(obj))
  }
}

///|
let m_message_pattern__count_parts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"countParts", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#countParts()>
pub fn MessagePattern::count_parts(self : MessagePattern) -> Int32 {
  let value = m_message_pattern__count_parts.invoke_i32_0(self.0)
  value
}

///|
let m_message_pattern__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MessagePattern::equals(
  self : MessagePattern,
  other : T,
) -> Bool {
  let value = m_message_pattern__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
let m_message_pattern__freeze : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"freeze", b"()Landroid/icu/text/MessagePattern;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#freeze()>
pub fn MessagePattern::freeze(self : MessagePattern) -> MessagePattern? {
  let value = m_message_pattern__freeze.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MessagePattern::from_jobject(obj))
  }
}

///|
let m_message_pattern__get_limit_part_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"getLimitPartIndex", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#getLimitPartIndex(int)>
pub fn MessagePattern::get_limit_part_index(
  self : MessagePattern,
  start : Int32,
) -> Int32 {
  let value = m_message_pattern__get_limit_part_index.invoke_i32_i32(
    self.0,
    start,
  )
  value
}

///|
let m_message_pattern__get_numeric_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"getNumericValue", b"(Landroid/icu/text/MessagePattern$Part;)D",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#getNumericValue(android.icu.text.MessagePattern.Part)>
pub fn[T : IsMessagePattern_Part] MessagePattern::get_numeric_value(
  self : MessagePattern,
  part : T,
) -> Double {
  let args = m_message_pattern__get_numeric_value.borrow_args(1)
  let held0 = part.as_message_pattern_part().as_jobject()
  args.set_obj(0, held0)
  let value = m_message_pattern__get_numeric_value.invoke_f64(self.0, args)
  m_message_pattern__get_numeric_value.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_message_pattern__get_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"getPart", b"(I)Landroid/icu/text/MessagePattern$Part;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#getPart(int)>
pub fn MessagePattern::get_part(
  self : MessagePattern,
  i : Int32,
) -> MessagePattern_Part? {
  let value = m_message_pattern__get_part.invoke_obj_i32(self.0, i)
  match value {
    None => None
    Some(obj) => Some(MessagePattern_Part::from_jobject(obj))
  }
}

///|
let m_message_pattern__get_part_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"getPartType", b"(I)Landroid/icu/text/MessagePattern$Part$Type;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#getPartType(int)>
pub fn MessagePattern::get_part_type(
  self : MessagePattern,
  i : Int32,
) -> MessagePattern_Part_Type? {
  let value = m_message_pattern__get_part_type.invoke_obj_i32(self.0, i)
  match value {
    None => None
    Some(obj) => Some(MessagePattern_Part_Type::from_jobject(obj))
  }
}

///|
let m_message_pattern__get_pattern_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"getPatternIndex", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#getPatternIndex(int)>
pub fn MessagePattern::get_pattern_index(
  self : MessagePattern,
  part_index : Int32,
) -> Int32 {
  let value = m_message_pattern__get_pattern_index.invoke_i32_i32(
    self.0,
    part_index,
  )
  value
}

///|
let m_message_pattern__get_plural_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"getPluralOffset", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#getPluralOffset(int)>
pub fn MessagePattern::get_plural_offset(
  self : MessagePattern,
  plural_start : Int32,
) -> Double {
  let value = m_message_pattern__get_plural_offset.invoke_f64_i32(
    self.0,
    plural_start,
  )
  value
}

///|
let m_message_pattern__get_substring : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"getSubstring", b"(Landroid/icu/text/MessagePattern$Part;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#getSubstring(android.icu.text.MessagePattern.Part)>
pub fn[T : IsMessagePattern_Part] MessagePattern::get_substring(
  self : MessagePattern,
  part : T,
) -> String? {
  let value = m_message_pattern__get_substring.invoke_string_obj(
    self.0,
    part.as_message_pattern_part().as_jobject(),
  )
  value
}

///|
let m_message_pattern__has_named_arguments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"hasNamedArguments", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#hasNamedArguments()>
pub fn MessagePattern::has_named_arguments(self : MessagePattern) -> Bool {
  let value = m_message_pattern__has_named_arguments.invoke_bool_0(self.0)
  value
}

///|
let m_message_pattern__has_numbered_arguments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"hasNumberedArguments", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#hasNumberedArguments()>
pub fn MessagePattern::has_numbered_arguments(self : MessagePattern) -> Bool {
  let value = m_message_pattern__has_numbered_arguments.invoke_bool_0(self.0)
  value
}

///|
let m_message_pattern__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#hashCode()>
pub fn MessagePattern::hash_code(self : MessagePattern) -> Int32 {
  let value = m_message_pattern__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_message_pattern__is_frozen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"isFrozen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#isFrozen()>
pub fn MessagePattern::is_frozen(self : MessagePattern) -> Bool {
  let value = m_message_pattern__is_frozen.invoke_bool_0(self.0)
  value
}

///|
let m_message_pattern__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#MessagePattern()>
pub fn MessagePattern::new() -> MessagePattern {
  let made = m_message_pattern__new.invoke_new_0()
  match made {
    Some(obj) => MessagePattern::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MessagePattern::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_message_pattern__new_apostrophe_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"<init>", b"(Landroid/icu/text/MessagePattern$ApostropheMode;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#MessagePattern(android.icu.text.MessagePattern.ApostropheMode)>
pub fn[T : IsMessagePattern_ApostropheMode] MessagePattern::new_apostrophe_mode(
  mode : T,
) -> MessagePattern {
  let made = m_message_pattern__new_apostrophe_mode.invoke_new_obj(
    mode.as_message_pattern_apostrophe_mode().as_jobject(),
  )
  match made {
    Some(obj) => MessagePattern::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MessagePattern::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_message_pattern__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#MessagePattern(java.lang.String)>
pub fn MessagePattern::new_string(pattern : String) -> MessagePattern {
  let args = m_message_pattern__new_string.borrow_args(1)
  args.set_string(0, pattern)
  let made = m_message_pattern__new_string.invoke_new(args)
  args.drop_locals()
  m_message_pattern__new_string.release_args()
  match made {
    Some(obj) => MessagePattern::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MessagePattern::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_message_pattern__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"parse", b"(Ljava/lang/String;)Landroid/icu/text/MessagePattern;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#parse(java.lang.String)>
pub fn MessagePattern::parse(
  self : MessagePattern,
  pattern : String,
) -> MessagePattern? {
  let args = m_message_pattern__parse.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_message_pattern__parse.invoke_obj(self.0, args)
  args.drop_locals()
  m_message_pattern__parse.release_args()
  match value {
    None => None
    Some(obj) => Some(MessagePattern::from_jobject(obj))
  }
}

///|
let m_message_pattern__parse_choice_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"parseChoiceStyle", b"(Ljava/lang/String;)Landroid/icu/text/MessagePattern;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#parseChoiceStyle(java.lang.String)>
pub fn MessagePattern::parse_choice_style(
  self : MessagePattern,
  pattern : String,
) -> MessagePattern? {
  let args = m_message_pattern__parse_choice_style.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_message_pattern__parse_choice_style.invoke_obj(self.0, args)
  args.drop_locals()
  m_message_pattern__parse_choice_style.release_args()
  match value {
    None => None
    Some(obj) => Some(MessagePattern::from_jobject(obj))
  }
}

///|
let m_message_pattern__parse_plural_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"parsePluralStyle", b"(Ljava/lang/String;)Landroid/icu/text/MessagePattern;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#parsePluralStyle(java.lang.String)>
pub fn MessagePattern::parse_plural_style(
  self : MessagePattern,
  pattern : String,
) -> MessagePattern? {
  let args = m_message_pattern__parse_plural_style.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_message_pattern__parse_plural_style.invoke_obj(self.0, args)
  args.drop_locals()
  m_message_pattern__parse_plural_style.release_args()
  match value {
    None => None
    Some(obj) => Some(MessagePattern::from_jobject(obj))
  }
}

///|
let m_message_pattern__parse_select_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"parseSelectStyle", b"(Ljava/lang/String;)Landroid/icu/text/MessagePattern;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#parseSelectStyle(java.lang.String)>
pub fn MessagePattern::parse_select_style(
  self : MessagePattern,
  pattern : String,
) -> MessagePattern? {
  let args = m_message_pattern__parse_select_style.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_message_pattern__parse_select_style.invoke_obj(self.0, args)
  args.drop_locals()
  m_message_pattern__parse_select_style.release_args()
  match value {
    None => None
    Some(obj) => Some(MessagePattern::from_jobject(obj))
  }
}

///|
let m_message_pattern__part_substring_matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"partSubstringMatches", b"(Landroid/icu/text/MessagePattern$Part;Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#partSubstringMatches(android.icu.text.MessagePattern.Part,%20java.lang.String)>
pub fn[T : IsMessagePattern_Part] MessagePattern::part_substring_matches(
  self : MessagePattern,
  part : T,
  s : String,
) -> Bool {
  let args = m_message_pattern__part_substring_matches.borrow_args(2)
  let held0 = part.as_message_pattern_part().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, s)
  let value = m_message_pattern__part_substring_matches.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_message_pattern__part_substring_matches.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_message_pattern__pattern_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"getPatternString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#getPatternString()>
pub fn MessagePattern::pattern_string(self : MessagePattern) -> String? {
  let value = m_message_pattern__pattern_string.invoke_string_0(self.0)
  value
}

///|
let m_message_pattern__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#toString()>
pub fn MessagePattern::to_string_(self : MessagePattern) -> String? {
  let value = m_message_pattern__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_message_pattern__validate_argument_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern", b"validateArgumentName", b"(Ljava/lang/String;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern#validateArgumentName(java.lang.String)>
pub fn MessagePattern::validate_argument_name(name : String) -> Int32 {
  let args = m_message_pattern__validate_argument_name.borrow_args(1)
  args.set_string(0, name)
  let value = m_message_pattern__validate_argument_name.invoke_static_i32(args)
  args.drop_locals()
  m_message_pattern__validate_argument_name.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MessagePattern::cast(
  obj : T,
) -> MessagePattern? {
  @JniRuntime.cast(obj.as_jobject())
}
