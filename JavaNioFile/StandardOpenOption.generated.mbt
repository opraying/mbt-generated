///|
/// signature: Ljava/lang/Enum<Ljava/nio/file/StandardOpenOption;>;Ljava/nio/file/OpenOption;
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption>
/// java: java.nio.file.StandardOpenOption
pub struct StandardOpenOption(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StandardOpenOption with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StandardOpenOption with fn from_jobject(obj) {
  StandardOpenOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for StandardOpenOption with fn static_class_name() {
  Some(b"java/nio/file/StandardOpenOption")
}

///|
pub impl Eq for StandardOpenOption with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StandardOpenOption with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StandardOpenOption with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StandardOpenOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StandardOpenOption with Eq::{equal, not_equal}

///|
pub extend StandardOpenOption with Hash::{hash_combine, hash}

///|
pub extend StandardOpenOption with Show::{output, to_string}

///|
pub impl @debug.Debug for StandardOpenOption with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StandardOpenOption",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StandardOpenOption with @debug.Debug::{to_repr}

///|
pub(open) trait IsStandardOpenOption {
  fn as_standard_open_option(Self) -> StandardOpenOption
}

///|
pub impl IsStandardOpenOption for StandardOpenOption with fn as_standard_open_option(
  self,
) {
  self
}

///|
pub extend StandardOpenOption with IsStandardOpenOption::{
  as_standard_open_option,
}

///|
pub impl @JavaIo.IsSerializable for StandardOpenOption with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend StandardOpenOption with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for StandardOpenOption with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend StandardOpenOption with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for StandardOpenOption with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend StandardOpenOption with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for StandardOpenOption with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StandardOpenOption with @JavaLang.IsObject::{as_object}

///|
pub impl IsOpenOption for StandardOpenOption with fn as_open_option(self) {
  OpenOption::from_jobject(self.0)
}

///|
pub extend StandardOpenOption with IsOpenOption::{as_open_option}

///|
let f_standard_open_option__append : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardOpenOption", b"APPEND", b"Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#APPEND>
pub fn StandardOpenOption::get_append() -> StandardOpenOption {
  match f_standard_open_option__append.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardOpenOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardOpenOption::from_jobject(obj)
  }
}

///|
let f_standard_open_option__create : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardOpenOption", b"CREATE", b"Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#CREATE>
pub fn StandardOpenOption::get_create() -> StandardOpenOption {
  match f_standard_open_option__create.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardOpenOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardOpenOption::from_jobject(obj)
  }
}

///|
let f_standard_open_option__create_new : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardOpenOption", b"CREATE_NEW", b"Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#CREATE_NEW>
pub fn StandardOpenOption::get_create_new() -> StandardOpenOption {
  match f_standard_open_option__create_new.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardOpenOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardOpenOption::from_jobject(obj)
  }
}

///|
let f_standard_open_option__delete_on_close : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardOpenOption", b"DELETE_ON_CLOSE", b"Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#DELETE_ON_CLOSE>
pub fn StandardOpenOption::get_delete_on_close() -> StandardOpenOption {
  match f_standard_open_option__delete_on_close.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardOpenOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardOpenOption::from_jobject(obj)
  }
}

///|
let f_standard_open_option__dsync : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardOpenOption", b"DSYNC", b"Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#DSYNC>
pub fn StandardOpenOption::get_dsync() -> StandardOpenOption {
  match f_standard_open_option__dsync.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardOpenOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardOpenOption::from_jobject(obj)
  }
}

///|
let f_standard_open_option__read : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardOpenOption", b"READ", b"Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#READ>
pub fn StandardOpenOption::get_read() -> StandardOpenOption {
  match f_standard_open_option__read.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardOpenOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardOpenOption::from_jobject(obj)
  }
}

///|
let f_standard_open_option__sparse : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardOpenOption", b"SPARSE", b"Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#SPARSE>
pub fn StandardOpenOption::get_sparse() -> StandardOpenOption {
  match f_standard_open_option__sparse.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardOpenOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardOpenOption::from_jobject(obj)
  }
}

///|
let f_standard_open_option__sync : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardOpenOption", b"SYNC", b"Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#SYNC>
pub fn StandardOpenOption::get_sync() -> StandardOpenOption {
  match f_standard_open_option__sync.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardOpenOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardOpenOption::from_jobject(obj)
  }
}

///|
let f_standard_open_option__truncate_existing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardOpenOption", b"TRUNCATE_EXISTING", b"Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#TRUNCATE_EXISTING>
pub fn StandardOpenOption::get_truncate_existing() -> StandardOpenOption {
  match f_standard_open_option__truncate_existing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardOpenOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardOpenOption::from_jobject(obj)
  }
}

///|
let f_standard_open_option__write : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardOpenOption", b"WRITE", b"Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#WRITE>
pub fn StandardOpenOption::get_write() -> StandardOpenOption {
  match f_standard_open_option__write.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardOpenOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardOpenOption::from_jobject(obj)
  }
}

///|
let m_standard_open_option__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/StandardOpenOption", b"valueOf", b"(Ljava/lang/String;)Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#valueOf(java.lang.String)>
pub fn StandardOpenOption::value_of(name : String) -> StandardOpenOption? {
  let args = m_standard_open_option__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_standard_open_option__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_standard_open_option__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(StandardOpenOption::from_jobject(obj))
  }
}

///|
let m_standard_open_option__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/StandardOpenOption", b"values", b"()[Ljava/nio/file/StandardOpenOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardOpenOption#values()>
pub fn StandardOpenOption::values() -> @JniRuntime.JObjectArray[
  StandardOpenOption,
]? {
  let value = m_standard_open_option__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StandardOpenOption::cast(
  obj : T,
) -> StandardOpenOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn StandardOpenOption::name(self : StandardOpenOption) -> String {
  let super_ : @JavaLang.Enum[StandardOpenOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn StandardOpenOption::ordinal(self : StandardOpenOption) -> Int32 {
  let super_ : @JavaLang.Enum[StandardOpenOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn StandardOpenOption::to_string_(self : StandardOpenOption) -> String {
  let super_ : @JavaLang.Enum[StandardOpenOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] StandardOpenOption::equals(
  self : StandardOpenOption,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[StandardOpenOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn StandardOpenOption::hash_code(self : StandardOpenOption) -> Int32 {
  let super_ : @JavaLang.Enum[StandardOpenOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn StandardOpenOption::clone(
  self : StandardOpenOption,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[StandardOpenOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsStandardOpenOption] StandardOpenOption::compare_to(
  self : StandardOpenOption,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[StandardOpenOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_standard_open_option())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn StandardOpenOption::declaring_class(
  self : StandardOpenOption,
) -> @JavaLang.Class[StandardOpenOption] {
  let super_ : @JavaLang.Enum[StandardOpenOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn StandardOpenOption::finalize(self : StandardOpenOption) -> Unit {
  let super_ : @JavaLang.Enum[StandardOpenOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
