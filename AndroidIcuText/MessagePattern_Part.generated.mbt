///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part>
/// java: android.icu.text.MessagePattern$Part
pub struct MessagePattern_Part(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessagePattern_Part with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessagePattern_Part with fn from_jobject(
  obj,
) {
  MessagePattern_Part(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessagePattern_Part with fn static_class_name() {
  Some(b"android/icu/text/MessagePattern$Part")
}

///|
pub impl Eq for MessagePattern_Part with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessagePattern_Part with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessagePattern_Part with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessagePattern_Part with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessagePattern_Part with Eq::{equal, not_equal}

///|
pub extend MessagePattern_Part with Hash::{hash_combine, hash}

///|
pub extend MessagePattern_Part with Show::{output, to_string}

///|
pub impl @debug.Debug for MessagePattern_Part with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessagePattern_Part",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessagePattern_Part with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessagePattern_Part {
  fn as_message_pattern_part(Self) -> MessagePattern_Part
}

///|
pub impl IsMessagePattern_Part for MessagePattern_Part with fn as_message_pattern_part(
  self,
) {
  self
}

///|
pub extend MessagePattern_Part with IsMessagePattern_Part::{
  as_message_pattern_part,
}

///|
pub impl @JavaLang.IsObject for MessagePattern_Part with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessagePattern_Part with @JavaLang.IsObject::{as_object}

///|
let m_message_pattern_part__arg_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part", b"getArgType", b"()Landroid/icu/text/MessagePattern$ArgType;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part#getArgType()>
pub fn MessagePattern_Part::arg_type(
  self : MessagePattern_Part,
) -> MessagePattern_ArgType? {
  let value = m_message_pattern_part__arg_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MessagePattern_ArgType::from_jobject(obj))
  }
}

///|
let m_message_pattern_part__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MessagePattern_Part::equals(
  self : MessagePattern_Part,
  other : T,
) -> Bool {
  let value = m_message_pattern_part__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
let m_message_pattern_part__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part", b"getType", b"()Landroid/icu/text/MessagePattern$Part$Type;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part#getType()>
pub fn MessagePattern_Part::get_type(
  self : MessagePattern_Part,
) -> MessagePattern_Part_Type? {
  let value = m_message_pattern_part__get_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MessagePattern_Part_Type::from_jobject(obj))
  }
}

///|
let m_message_pattern_part__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part#hashCode()>
pub fn MessagePattern_Part::hash_code(self : MessagePattern_Part) -> Int32 {
  let value = m_message_pattern_part__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_message_pattern_part__index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part", b"getIndex", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part#getIndex()>
pub fn MessagePattern_Part::index(self : MessagePattern_Part) -> Int32 {
  let value = m_message_pattern_part__index.invoke_i32_0(self.0)
  value
}

///|
let m_message_pattern_part__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part", b"getLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part#getLength()>
pub fn MessagePattern_Part::length(self : MessagePattern_Part) -> Int32 {
  let value = m_message_pattern_part__length.invoke_i32_0(self.0)
  value
}

///|
let m_message_pattern_part__limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part", b"getLimit", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part#getLimit()>
pub fn MessagePattern_Part::limit(self : MessagePattern_Part) -> Int32 {
  let value = m_message_pattern_part__limit.invoke_i32_0(self.0)
  value
}

///|
let m_message_pattern_part__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part#toString()>
pub fn MessagePattern_Part::to_string_(self : MessagePattern_Part) -> String? {
  let value = m_message_pattern_part__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_message_pattern_part__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part", b"getValue", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part#getValue()>
pub fn MessagePattern_Part::value(self : MessagePattern_Part) -> Int32 {
  let value = m_message_pattern_part__value.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MessagePattern_Part::cast(
  obj : T,
) -> MessagePattern_Part? {
  @JniRuntime.cast(obj.as_jobject())
}
