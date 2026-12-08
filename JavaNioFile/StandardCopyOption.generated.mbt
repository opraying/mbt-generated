///|
/// signature: Ljava/lang/Enum<Ljava/nio/file/StandardCopyOption;>;Ljava/nio/file/CopyOption;
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardCopyOption>
/// java: java.nio.file.StandardCopyOption
pub struct StandardCopyOption(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StandardCopyOption with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StandardCopyOption with fn from_jobject(obj) {
  StandardCopyOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for StandardCopyOption with fn static_class_name() {
  Some(b"java/nio/file/StandardCopyOption")
}

///|
pub impl Eq for StandardCopyOption with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StandardCopyOption with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StandardCopyOption with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StandardCopyOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StandardCopyOption with Eq::{equal, not_equal}

///|
pub extend StandardCopyOption with Hash::{hash_combine, hash}

///|
pub extend StandardCopyOption with Show::{output, to_string}

///|
pub impl @debug.Debug for StandardCopyOption with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StandardCopyOption",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StandardCopyOption with @debug.Debug::{to_repr}

///|
pub(open) trait IsStandardCopyOption {
  fn as_standard_copy_option(Self) -> StandardCopyOption
}

///|
pub impl IsStandardCopyOption for StandardCopyOption with fn as_standard_copy_option(
  self,
) {
  self
}

///|
pub extend StandardCopyOption with IsStandardCopyOption::{
  as_standard_copy_option,
}

///|
pub impl @JavaIo.IsSerializable for StandardCopyOption with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend StandardCopyOption with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for StandardCopyOption with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend StandardCopyOption with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for StandardCopyOption with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend StandardCopyOption with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for StandardCopyOption with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StandardCopyOption with @JavaLang.IsObject::{as_object}

///|
pub impl IsCopyOption for StandardCopyOption with fn as_copy_option(self) {
  CopyOption::from_jobject(self.0)
}

///|
pub extend StandardCopyOption with IsCopyOption::{as_copy_option}

///|
let f_standard_copy_option__atomic_move : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardCopyOption", b"ATOMIC_MOVE", b"Ljava/nio/file/StandardCopyOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardCopyOption#ATOMIC_MOVE>
pub fn StandardCopyOption::get_atomic_move() -> StandardCopyOption {
  match f_standard_copy_option__atomic_move.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardCopyOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardCopyOption::from_jobject(obj)
  }
}

///|
let f_standard_copy_option__copy_attributes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardCopyOption", b"COPY_ATTRIBUTES", b"Ljava/nio/file/StandardCopyOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardCopyOption#COPY_ATTRIBUTES>
pub fn StandardCopyOption::get_copy_attributes() -> StandardCopyOption {
  match f_standard_copy_option__copy_attributes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardCopyOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardCopyOption::from_jobject(obj)
  }
}

///|
let f_standard_copy_option__replace_existing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardCopyOption", b"REPLACE_EXISTING", b"Ljava/nio/file/StandardCopyOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardCopyOption#REPLACE_EXISTING>
pub fn StandardCopyOption::get_replace_existing() -> StandardCopyOption {
  match f_standard_copy_option__replace_existing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardCopyOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardCopyOption::from_jobject(obj)
  }
}

///|
let m_standard_copy_option__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/StandardCopyOption", b"valueOf", b"(Ljava/lang/String;)Ljava/nio/file/StandardCopyOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardCopyOption#valueOf(java.lang.String)>
pub fn StandardCopyOption::value_of(name : String) -> StandardCopyOption? {
  let args = m_standard_copy_option__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_standard_copy_option__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_standard_copy_option__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(StandardCopyOption::from_jobject(obj))
  }
}

///|
let m_standard_copy_option__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/StandardCopyOption", b"values", b"()[Ljava/nio/file/StandardCopyOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardCopyOption#values()>
pub fn StandardCopyOption::values() -> @JniRuntime.JObjectArray[
  StandardCopyOption,
]? {
  let value = m_standard_copy_option__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StandardCopyOption::cast(
  obj : T,
) -> StandardCopyOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn StandardCopyOption::name(self : StandardCopyOption) -> String {
  let super_ : @JavaLang.Enum[StandardCopyOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn StandardCopyOption::ordinal(self : StandardCopyOption) -> Int32 {
  let super_ : @JavaLang.Enum[StandardCopyOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn StandardCopyOption::to_string_(self : StandardCopyOption) -> String {
  let super_ : @JavaLang.Enum[StandardCopyOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] StandardCopyOption::equals(
  self : StandardCopyOption,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[StandardCopyOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn StandardCopyOption::hash_code(self : StandardCopyOption) -> Int32 {
  let super_ : @JavaLang.Enum[StandardCopyOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn StandardCopyOption::clone(
  self : StandardCopyOption,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[StandardCopyOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsStandardCopyOption] StandardCopyOption::compare_to(
  self : StandardCopyOption,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[StandardCopyOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_standard_copy_option())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn StandardCopyOption::declaring_class(
  self : StandardCopyOption,
) -> @JavaLang.Class[StandardCopyOption] {
  let super_ : @JavaLang.Enum[StandardCopyOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn StandardCopyOption::finalize(self : StandardCopyOption) -> Unit {
  let super_ : @JavaLang.Enum[StandardCopyOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
