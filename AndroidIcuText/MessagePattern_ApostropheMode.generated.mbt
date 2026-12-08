///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/MessagePattern$ApostropheMode;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ApostropheMode>
/// java: android.icu.text.MessagePattern$ApostropheMode
pub struct MessagePattern_ApostropheMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessagePattern_ApostropheMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessagePattern_ApostropheMode with fn from_jobject(
  obj,
) {
  MessagePattern_ApostropheMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessagePattern_ApostropheMode with fn static_class_name() {
  Some(b"android/icu/text/MessagePattern$ApostropheMode")
}

///|
pub impl Eq for MessagePattern_ApostropheMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessagePattern_ApostropheMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessagePattern_ApostropheMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessagePattern_ApostropheMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessagePattern_ApostropheMode with Eq::{equal, not_equal}

///|
pub extend MessagePattern_ApostropheMode with Hash::{hash_combine, hash}

///|
pub extend MessagePattern_ApostropheMode with Show::{output, to_string}

///|
pub impl @debug.Debug for MessagePattern_ApostropheMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessagePattern_ApostropheMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessagePattern_ApostropheMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessagePattern_ApostropheMode {
  fn as_message_pattern_apostrophe_mode(Self) -> MessagePattern_ApostropheMode
}

///|
pub impl IsMessagePattern_ApostropheMode for MessagePattern_ApostropheMode with fn as_message_pattern_apostrophe_mode(
  self,
) {
  self
}

///|
pub extend MessagePattern_ApostropheMode with IsMessagePattern_ApostropheMode::{
  as_message_pattern_apostrophe_mode,
}

///|
pub impl @JavaIo.IsSerializable for MessagePattern_ApostropheMode with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MessagePattern_ApostropheMode with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for MessagePattern_ApostropheMode with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend MessagePattern_ApostropheMode with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for MessagePattern_ApostropheMode with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend MessagePattern_ApostropheMode with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for MessagePattern_ApostropheMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessagePattern_ApostropheMode with @JavaLang.IsObject::{as_object}

///|
let f_message_pattern_apostrophe_mode__double_optional : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$ApostropheMode", b"DOUBLE_OPTIONAL", b"Landroid/icu/text/MessagePattern$ApostropheMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ApostropheMode#DOUBLE_OPTIONAL>
pub fn MessagePattern_ApostropheMode::get_double_optional() -> MessagePattern_ApostropheMode {
  match f_message_pattern_apostrophe_mode__double_optional.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_ApostropheMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_ApostropheMode::from_jobject(obj)
  }
}

///|
let f_message_pattern_apostrophe_mode__double_required : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$ApostropheMode", b"DOUBLE_REQUIRED", b"Landroid/icu/text/MessagePattern$ApostropheMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ApostropheMode#DOUBLE_REQUIRED>
pub fn MessagePattern_ApostropheMode::get_double_required() -> MessagePattern_ApostropheMode {
  match f_message_pattern_apostrophe_mode__double_required.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_ApostropheMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_ApostropheMode::from_jobject(obj)
  }
}

///|
let m_message_pattern_apostrophe_mode__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$ApostropheMode", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/MessagePattern$ApostropheMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ApostropheMode#valueOf(java.lang.String)>
pub fn MessagePattern_ApostropheMode::value_of(
  name : String,
) -> MessagePattern_ApostropheMode? {
  let args = m_message_pattern_apostrophe_mode__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_message_pattern_apostrophe_mode__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_message_pattern_apostrophe_mode__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(MessagePattern_ApostropheMode::from_jobject(obj))
  }
}

///|
let m_message_pattern_apostrophe_mode__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$ApostropheMode", b"values", b"()[Landroid/icu/text/MessagePattern$ApostropheMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ApostropheMode#values()>
pub fn MessagePattern_ApostropheMode::values() -> @JniRuntime.JObjectArray[
  MessagePattern_ApostropheMode,
]? {
  let value = m_message_pattern_apostrophe_mode__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MessagePattern_ApostropheMode::cast(
  obj : T,
) -> MessagePattern_ApostropheMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn MessagePattern_ApostropheMode::name(
  self : MessagePattern_ApostropheMode,
) -> String {
  let super_ : @JavaLang.Enum[MessagePattern_ApostropheMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn MessagePattern_ApostropheMode::ordinal(
  self : MessagePattern_ApostropheMode,
) -> Int32 {
  let super_ : @JavaLang.Enum[MessagePattern_ApostropheMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn MessagePattern_ApostropheMode::to_string_(
  self : MessagePattern_ApostropheMode,
) -> String {
  let super_ : @JavaLang.Enum[MessagePattern_ApostropheMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MessagePattern_ApostropheMode::equals(
  self : MessagePattern_ApostropheMode,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[MessagePattern_ApostropheMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn MessagePattern_ApostropheMode::hash_code(
  self : MessagePattern_ApostropheMode,
) -> Int32 {
  let super_ : @JavaLang.Enum[MessagePattern_ApostropheMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn MessagePattern_ApostropheMode::clone(
  self : MessagePattern_ApostropheMode,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[MessagePattern_ApostropheMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsMessagePattern_ApostropheMode] MessagePattern_ApostropheMode::compare_to(
  self : MessagePattern_ApostropheMode,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[MessagePattern_ApostropheMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_message_pattern_apostrophe_mode())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn MessagePattern_ApostropheMode::declaring_class(
  self : MessagePattern_ApostropheMode,
) -> @JavaLang.Class[MessagePattern_ApostropheMode] {
  let super_ : @JavaLang.Enum[MessagePattern_ApostropheMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn MessagePattern_ApostropheMode::finalize(
  self : MessagePattern_ApostropheMode,
) -> Unit {
  let super_ : @JavaLang.Enum[MessagePattern_ApostropheMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
