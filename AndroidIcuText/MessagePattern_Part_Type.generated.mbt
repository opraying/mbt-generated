///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/MessagePattern$Part$Type;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type>
/// java: android.icu.text.MessagePattern$Part$Type
pub struct MessagePattern_Part_Type(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessagePattern_Part_Type with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessagePattern_Part_Type with fn from_jobject(
  obj,
) {
  MessagePattern_Part_Type(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessagePattern_Part_Type with fn static_class_name() {
  Some(b"android/icu/text/MessagePattern$Part$Type")
}

///|
pub impl Eq for MessagePattern_Part_Type with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessagePattern_Part_Type with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessagePattern_Part_Type with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessagePattern_Part_Type with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessagePattern_Part_Type with Eq::{equal, not_equal}

///|
pub extend MessagePattern_Part_Type with Hash::{hash_combine, hash}

///|
pub extend MessagePattern_Part_Type with Show::{output, to_string}

///|
pub impl @debug.Debug for MessagePattern_Part_Type with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessagePattern_Part_Type",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessagePattern_Part_Type with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessagePattern_Part_Type {
  fn as_message_pattern_part_type(Self) -> MessagePattern_Part_Type
}

///|
pub impl IsMessagePattern_Part_Type for MessagePattern_Part_Type with fn as_message_pattern_part_type(
  self,
) {
  self
}

///|
pub extend MessagePattern_Part_Type with IsMessagePattern_Part_Type::{
  as_message_pattern_part_type,
}

///|
pub impl @JavaIo.IsSerializable for MessagePattern_Part_Type with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MessagePattern_Part_Type with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for MessagePattern_Part_Type with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend MessagePattern_Part_Type with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for MessagePattern_Part_Type with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend MessagePattern_Part_Type with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for MessagePattern_Part_Type with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessagePattern_Part_Type with @JavaLang.IsObject::{as_object}

///|
let f_message_pattern_part_type__arg_double : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"ARG_DOUBLE", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#ARG_DOUBLE>
pub fn MessagePattern_Part_Type::get_arg_double() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__arg_double.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__arg_int : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"ARG_INT", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#ARG_INT>
pub fn MessagePattern_Part_Type::get_arg_int() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__arg_int.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__arg_limit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"ARG_LIMIT", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#ARG_LIMIT>
pub fn MessagePattern_Part_Type::get_arg_limit() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__arg_limit.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__arg_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"ARG_NAME", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#ARG_NAME>
pub fn MessagePattern_Part_Type::get_arg_name() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__arg_name.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__arg_number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"ARG_NUMBER", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#ARG_NUMBER>
pub fn MessagePattern_Part_Type::get_arg_number() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__arg_number.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__arg_selector : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"ARG_SELECTOR", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#ARG_SELECTOR>
pub fn MessagePattern_Part_Type::get_arg_selector() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__arg_selector.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__arg_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"ARG_START", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#ARG_START>
pub fn MessagePattern_Part_Type::get_arg_start() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__arg_start.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__arg_style : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"ARG_STYLE", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#ARG_STYLE>
pub fn MessagePattern_Part_Type::get_arg_style() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__arg_style.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__arg_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"ARG_TYPE", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#ARG_TYPE>
pub fn MessagePattern_Part_Type::get_arg_type() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__arg_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__insert_char : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"INSERT_CHAR", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#INSERT_CHAR>
pub fn MessagePattern_Part_Type::get_insert_char() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__insert_char.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__msg_limit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"MSG_LIMIT", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#MSG_LIMIT>
pub fn MessagePattern_Part_Type::get_msg_limit() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__msg_limit.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__msg_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"MSG_START", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#MSG_START>
pub fn MessagePattern_Part_Type::get_msg_start() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__msg_start.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__replace_number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"REPLACE_NUMBER", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#REPLACE_NUMBER>
pub fn MessagePattern_Part_Type::get_replace_number() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__replace_number.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let f_message_pattern_part_type__skip_syntax : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"SKIP_SYNTAX", b"Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#SKIP_SYNTAX>
pub fn MessagePattern_Part_Type::get_skip_syntax() -> MessagePattern_Part_Type {
  match f_message_pattern_part_type__skip_syntax.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MessagePattern_Part_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessagePattern_Part_Type::from_jobject(obj)
  }
}

///|
let m_message_pattern_part_type__has_numeric_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"hasNumericValue", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#hasNumericValue()>
pub fn MessagePattern_Part_Type::has_numeric_value(
  self : MessagePattern_Part_Type,
) -> Bool {
  let value = m_message_pattern_part_type__has_numeric_value.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_message_pattern_part_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#valueOf(java.lang.String)>
pub fn MessagePattern_Part_Type::value_of(
  name : String,
) -> MessagePattern_Part_Type? {
  let args = m_message_pattern_part_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_message_pattern_part_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_message_pattern_part_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(MessagePattern_Part_Type::from_jobject(obj))
  }
}

///|
let m_message_pattern_part_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MessagePattern$Part$Type", b"values", b"()[Landroid/icu/text/MessagePattern$Part$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MessagePattern.Part.Type#values()>
pub fn MessagePattern_Part_Type::values() -> @JniRuntime.JObjectArray[
  MessagePattern_Part_Type,
]? {
  let value = m_message_pattern_part_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MessagePattern_Part_Type::cast(
  obj : T,
) -> MessagePattern_Part_Type? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn MessagePattern_Part_Type::name(
  self : MessagePattern_Part_Type,
) -> String {
  let super_ : @JavaLang.Enum[MessagePattern_Part_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn MessagePattern_Part_Type::ordinal(
  self : MessagePattern_Part_Type,
) -> Int32 {
  let super_ : @JavaLang.Enum[MessagePattern_Part_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn MessagePattern_Part_Type::to_string_(
  self : MessagePattern_Part_Type,
) -> String {
  let super_ : @JavaLang.Enum[MessagePattern_Part_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MessagePattern_Part_Type::equals(
  self : MessagePattern_Part_Type,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[MessagePattern_Part_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn MessagePattern_Part_Type::hash_code(
  self : MessagePattern_Part_Type,
) -> Int32 {
  let super_ : @JavaLang.Enum[MessagePattern_Part_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn MessagePattern_Part_Type::clone(
  self : MessagePattern_Part_Type,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[MessagePattern_Part_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsMessagePattern_Part_Type] MessagePattern_Part_Type::compare_to(
  self : MessagePattern_Part_Type,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[MessagePattern_Part_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_message_pattern_part_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn MessagePattern_Part_Type::declaring_class(
  self : MessagePattern_Part_Type,
) -> @JavaLang.Class[MessagePattern_Part_Type] {
  let super_ : @JavaLang.Enum[MessagePattern_Part_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn MessagePattern_Part_Type::finalize(
  self : MessagePattern_Part_Type,
) -> Unit {
  let super_ : @JavaLang.Enum[MessagePattern_Part_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
