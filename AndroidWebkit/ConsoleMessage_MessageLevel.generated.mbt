///|
/// signature: Ljava/lang/Enum<Landroid/webkit/ConsoleMessage$MessageLevel;>;
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage.MessageLevel>
/// java: android.webkit.ConsoleMessage$MessageLevel
pub struct ConsoleMessage_MessageLevel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConsoleMessage_MessageLevel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConsoleMessage_MessageLevel with fn from_jobject(
  obj,
) {
  ConsoleMessage_MessageLevel(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConsoleMessage_MessageLevel with fn static_class_name() {
  Some(b"android/webkit/ConsoleMessage$MessageLevel")
}

///|
pub impl Eq for ConsoleMessage_MessageLevel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConsoleMessage_MessageLevel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConsoleMessage_MessageLevel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConsoleMessage_MessageLevel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConsoleMessage_MessageLevel with Eq::{equal, not_equal}

///|
pub extend ConsoleMessage_MessageLevel with Hash::{hash_combine, hash}

///|
pub extend ConsoleMessage_MessageLevel with Show::{output, to_string}

///|
pub impl @debug.Debug for ConsoleMessage_MessageLevel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConsoleMessage_MessageLevel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConsoleMessage_MessageLevel with @debug.Debug::{to_repr}

///|
pub(open) trait IsConsoleMessage_MessageLevel {
  fn as_console_message_message_level(Self) -> ConsoleMessage_MessageLevel
}

///|
pub impl IsConsoleMessage_MessageLevel for ConsoleMessage_MessageLevel with fn as_console_message_message_level(
  self,
) {
  self
}

///|
pub extend ConsoleMessage_MessageLevel with IsConsoleMessage_MessageLevel::{
  as_console_message_message_level,
}

///|
pub impl @JavaIo.IsSerializable for ConsoleMessage_MessageLevel with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ConsoleMessage_MessageLevel with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for ConsoleMessage_MessageLevel with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ConsoleMessage_MessageLevel with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for ConsoleMessage_MessageLevel with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ConsoleMessage_MessageLevel with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ConsoleMessage_MessageLevel with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConsoleMessage_MessageLevel with @JavaLang.IsObject::{as_object}

///|
let f_console_message_message_level__debug : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/ConsoleMessage$MessageLevel", b"DEBUG", b"Landroid/webkit/ConsoleMessage$MessageLevel;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage.MessageLevel#DEBUG>
pub fn ConsoleMessage_MessageLevel::get_debug() -> ConsoleMessage_MessageLevel {
  match f_console_message_message_level__debug.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConsoleMessage_MessageLevel::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConsoleMessage_MessageLevel::from_jobject(obj)
  }
}

///|
let f_console_message_message_level__error : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/ConsoleMessage$MessageLevel", b"ERROR", b"Landroid/webkit/ConsoleMessage$MessageLevel;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage.MessageLevel#ERROR>
pub fn ConsoleMessage_MessageLevel::get_error() -> ConsoleMessage_MessageLevel {
  match f_console_message_message_level__error.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConsoleMessage_MessageLevel::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConsoleMessage_MessageLevel::from_jobject(obj)
  }
}

///|
let f_console_message_message_level__log : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/ConsoleMessage$MessageLevel", b"LOG", b"Landroid/webkit/ConsoleMessage$MessageLevel;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage.MessageLevel#LOG>
pub fn ConsoleMessage_MessageLevel::get_log() -> ConsoleMessage_MessageLevel {
  match f_console_message_message_level__log.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConsoleMessage_MessageLevel::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConsoleMessage_MessageLevel::from_jobject(obj)
  }
}

///|
let f_console_message_message_level__tip : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/ConsoleMessage$MessageLevel", b"TIP", b"Landroid/webkit/ConsoleMessage$MessageLevel;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage.MessageLevel#TIP>
pub fn ConsoleMessage_MessageLevel::get_tip() -> ConsoleMessage_MessageLevel {
  match f_console_message_message_level__tip.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConsoleMessage_MessageLevel::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConsoleMessage_MessageLevel::from_jobject(obj)
  }
}

///|
let f_console_message_message_level__warning : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/ConsoleMessage$MessageLevel", b"WARNING", b"Landroid/webkit/ConsoleMessage$MessageLevel;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage.MessageLevel#WARNING>
pub fn ConsoleMessage_MessageLevel::get_warning() -> ConsoleMessage_MessageLevel {
  match f_console_message_message_level__warning.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConsoleMessage_MessageLevel::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConsoleMessage_MessageLevel::from_jobject(obj)
  }
}

///|
let m_console_message_message_level__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ConsoleMessage$MessageLevel", b"valueOf", b"(Ljava/lang/String;)Landroid/webkit/ConsoleMessage$MessageLevel;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage.MessageLevel#valueOf(java.lang.String)>
pub fn ConsoleMessage_MessageLevel::value_of(
  name : String,
) -> ConsoleMessage_MessageLevel? {
  let args = m_console_message_message_level__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_console_message_message_level__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_console_message_message_level__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ConsoleMessage_MessageLevel::from_jobject(obj))
  }
}

///|
let m_console_message_message_level__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ConsoleMessage$MessageLevel", b"values", b"()[Landroid/webkit/ConsoleMessage$MessageLevel;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage.MessageLevel#values()>
pub fn ConsoleMessage_MessageLevel::values() -> @JniRuntime.JObjectArray[
  ConsoleMessage_MessageLevel,
]? {
  let value = m_console_message_message_level__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConsoleMessage_MessageLevel::cast(
  obj : T,
) -> ConsoleMessage_MessageLevel? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ConsoleMessage_MessageLevel::name(
  self : ConsoleMessage_MessageLevel,
) -> String {
  let super_ : @JavaLang.Enum[ConsoleMessage_MessageLevel] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ConsoleMessage_MessageLevel::ordinal(
  self : ConsoleMessage_MessageLevel,
) -> Int32 {
  let super_ : @JavaLang.Enum[ConsoleMessage_MessageLevel] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ConsoleMessage_MessageLevel::to_string_(
  self : ConsoleMessage_MessageLevel,
) -> String {
  let super_ : @JavaLang.Enum[ConsoleMessage_MessageLevel] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ConsoleMessage_MessageLevel::equals(
  self : ConsoleMessage_MessageLevel,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ConsoleMessage_MessageLevel] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ConsoleMessage_MessageLevel::hash_code(
  self : ConsoleMessage_MessageLevel,
) -> Int32 {
  let super_ : @JavaLang.Enum[ConsoleMessage_MessageLevel] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ConsoleMessage_MessageLevel::clone(
  self : ConsoleMessage_MessageLevel,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ConsoleMessage_MessageLevel] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsConsoleMessage_MessageLevel] ConsoleMessage_MessageLevel::compare_to(
  self : ConsoleMessage_MessageLevel,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ConsoleMessage_MessageLevel] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_console_message_message_level())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ConsoleMessage_MessageLevel::declaring_class(
  self : ConsoleMessage_MessageLevel,
) -> @JavaLang.Class[ConsoleMessage_MessageLevel] {
  let super_ : @JavaLang.Enum[ConsoleMessage_MessageLevel] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ConsoleMessage_MessageLevel::finalize(
  self : ConsoleMessage_MessageLevel,
) -> Unit {
  let super_ : @JavaLang.Enum[ConsoleMessage_MessageLevel] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
