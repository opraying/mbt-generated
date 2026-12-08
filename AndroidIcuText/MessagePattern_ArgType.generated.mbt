///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/MessagePattern$ArgType;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ArgType>
/// java: android.icu.text.MessagePattern$ArgType
pub struct MessagePattern_ArgType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessagePattern_ArgType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessagePattern_ArgType with fn from_jobject(
  obj,
) {
  MessagePattern_ArgType(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessagePattern_ArgType with fn static_class_name() {
  Some(b"android/icu/text/MessagePattern$ArgType")
}

///|
pub impl Eq for MessagePattern_ArgType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessagePattern_ArgType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessagePattern_ArgType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessagePattern_ArgType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessagePattern_ArgType with Eq::{equal, not_equal}

///|
pub extend MessagePattern_ArgType with Hash::{hash_combine, hash}

///|
pub extend MessagePattern_ArgType with Show::{output, to_string}

///|
pub impl @debug.Debug for MessagePattern_ArgType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessagePattern_ArgType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessagePattern_ArgType with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessagePattern_ArgType {
  fn as_message_pattern_arg_type(Self) -> MessagePattern_ArgType
}

///|
pub impl IsMessagePattern_ArgType for MessagePattern_ArgType with fn as_message_pattern_arg_type(
  self,
) {
  self
}

///|
pub extend MessagePattern_ArgType with IsMessagePattern_ArgType::{
  as_message_pattern_arg_type,
}

///|
pub impl @JavaIo.IsSerializable for MessagePattern_ArgType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MessagePattern_ArgType with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for MessagePattern_ArgType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend MessagePattern_ArgType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for MessagePattern_ArgType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend MessagePattern_ArgType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for MessagePattern_ArgType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessagePattern_ArgType with @JavaLang.IsObject::{as_object}

///|
let f_message_pattern_arg_type__choice : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$ArgType", b"CHOICE", b"Landroid/icu/text/MessagePattern$ArgType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ArgType#CHOICE>
pub fn MessagePattern_ArgType::get_choice() -> MessagePattern_ArgType {
  match f_message_pattern_arg_type__choice.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_ArgType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_ArgType::from_jobject(obj)
  }
}

///|
let f_message_pattern_arg_type__none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$ArgType", b"NONE", b"Landroid/icu/text/MessagePattern$ArgType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ArgType#NONE>
pub fn MessagePattern_ArgType::get_none() -> MessagePattern_ArgType {
  match f_message_pattern_arg_type__none.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_ArgType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_ArgType::from_jobject(obj)
  }
}

///|
let f_message_pattern_arg_type__plural : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$ArgType", b"PLURAL", b"Landroid/icu/text/MessagePattern$ArgType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ArgType#PLURAL>
pub fn MessagePattern_ArgType::get_plural() -> MessagePattern_ArgType {
  match f_message_pattern_arg_type__plural.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_ArgType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_ArgType::from_jobject(obj)
  }
}

///|
let f_message_pattern_arg_type__select : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$ArgType", b"SELECT", b"Landroid/icu/text/MessagePattern$ArgType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ArgType#SELECT>
pub fn MessagePattern_ArgType::get_select() -> MessagePattern_ArgType {
  match f_message_pattern_arg_type__select.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_ArgType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_ArgType::from_jobject(obj)
  }
}

///|
let f_message_pattern_arg_type__selectordinal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$ArgType", b"SELECTORDINAL", b"Landroid/icu/text/MessagePattern$ArgType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ArgType#SELECTORDINAL>
pub fn MessagePattern_ArgType::get_selectordinal() -> MessagePattern_ArgType {
  match f_message_pattern_arg_type__selectordinal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_ArgType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_ArgType::from_jobject(obj)
  }
}

///|
let f_message_pattern_arg_type__simple : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$ArgType", b"SIMPLE", b"Landroid/icu/text/MessagePattern$ArgType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ArgType#SIMPLE>
pub fn MessagePattern_ArgType::get_simple() -> MessagePattern_ArgType {
  match f_message_pattern_arg_type__simple.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_ArgType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_ArgType::from_jobject(obj)
  }
}

///|
let m_message_pattern_arg_type__has_plural_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$ArgType", b"hasPluralStyle", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ArgType#hasPluralStyle()>
pub fn MessagePattern_ArgType::has_plural_style(
  self : MessagePattern_ArgType,
) -> Bool {
  let value = m_message_pattern_arg_type__has_plural_style.invoke_bool_0(self.0)
  value
}

///|
let m_message_pattern_arg_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$ArgType", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/MessagePattern$ArgType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ArgType#valueOf(java.lang.String)>
pub fn MessagePattern_ArgType::value_of(
  name : String,
) -> MessagePattern_ArgType? {
  let args = m_message_pattern_arg_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_message_pattern_arg_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_message_pattern_arg_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(MessagePattern_ArgType::from_jobject(obj))
  }
}

///|
let m_message_pattern_arg_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$ArgType", b"values", b"()[Landroid/icu/text/MessagePattern$ArgType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.ArgType#values()>
pub fn MessagePattern_ArgType::values() -> @JniRuntime.JObjectArray[
  MessagePattern_ArgType,
]? {
  let value = m_message_pattern_arg_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MessagePattern_ArgType::cast(
  obj : T,
) -> MessagePattern_ArgType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn MessagePattern_ArgType::name(self : MessagePattern_ArgType) -> String {
  let super_ : @JavaLang.Enum[MessagePattern_ArgType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn MessagePattern_ArgType::ordinal(self : MessagePattern_ArgType) -> Int32 {
  let super_ : @JavaLang.Enum[MessagePattern_ArgType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn MessagePattern_ArgType::to_string_(
  self : MessagePattern_ArgType,
) -> String {
  let super_ : @JavaLang.Enum[MessagePattern_ArgType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MessagePattern_ArgType::equals(
  self : MessagePattern_ArgType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[MessagePattern_ArgType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn MessagePattern_ArgType::hash_code(
  self : MessagePattern_ArgType,
) -> Int32 {
  let super_ : @JavaLang.Enum[MessagePattern_ArgType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn MessagePattern_ArgType::clone(
  self : MessagePattern_ArgType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[MessagePattern_ArgType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsMessagePattern_ArgType] MessagePattern_ArgType::compare_to(
  self : MessagePattern_ArgType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[MessagePattern_ArgType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_message_pattern_arg_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn MessagePattern_ArgType::declaring_class(
  self : MessagePattern_ArgType,
) -> @JavaLang.Class[MessagePattern_ArgType] {
  let super_ : @JavaLang.Enum[MessagePattern_ArgType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn MessagePattern_ArgType::finalize(self : MessagePattern_ArgType) -> Unit {
  let super_ : @JavaLang.Enum[MessagePattern_ArgType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
