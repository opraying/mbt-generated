///|
/// The type of a `Redirect`.
/// signature: Ljava/lang/Enum<Ljava/lang/ProcessBuilder$Redirect$Type;>;
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect.Type>
/// java: java.lang.ProcessBuilder$Redirect$Type
pub struct ProcessBuilder_Redirect_Type(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProcessBuilder_Redirect_Type with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProcessBuilder_Redirect_Type with fn from_jobject(
  obj,
) {
  ProcessBuilder_Redirect_Type(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProcessBuilder_Redirect_Type with fn static_class_name() {
  Some(b"java/lang/ProcessBuilder$Redirect$Type")
}

///|
pub impl Eq for ProcessBuilder_Redirect_Type with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProcessBuilder_Redirect_Type with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProcessBuilder_Redirect_Type with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProcessBuilder_Redirect_Type with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProcessBuilder_Redirect_Type with Eq::{equal, not_equal}

///|
pub extend ProcessBuilder_Redirect_Type with Hash::{hash_combine, hash}

///|
pub extend ProcessBuilder_Redirect_Type with Show::{output, to_string}

///|
pub impl @debug.Debug for ProcessBuilder_Redirect_Type with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProcessBuilder_Redirect_Type",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProcessBuilder_Redirect_Type with @debug.Debug::{to_repr}

///|
pub(open) trait IsProcessBuilder_Redirect_Type {
  fn as_process_builder_redirect_type(Self) -> ProcessBuilder_Redirect_Type
}

///|
pub impl IsProcessBuilder_Redirect_Type for ProcessBuilder_Redirect_Type with fn as_process_builder_redirect_type(
  self,
) {
  self
}

///|
pub extend ProcessBuilder_Redirect_Type with IsProcessBuilder_Redirect_Type::{
  as_process_builder_redirect_type,
}

///|
pub fn ProcessBuilder_Redirect_Type::as_serializable(
  self : ProcessBuilder_Redirect_Type,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for ProcessBuilder_Redirect_Type with fn as_comparable(
  self,
) {
  Comparable::from_jobject(self.0)
}

///|
pub extend ProcessBuilder_Redirect_Type with IsComparable::{as_comparable}

///|
pub impl IsEnum for ProcessBuilder_Redirect_Type with fn as_enum(self) {
  Enum::from_jobject(self.0)
}

///|
pub extend ProcessBuilder_Redirect_Type with IsEnum::{as_enum}

///|
pub impl IsObject for ProcessBuilder_Redirect_Type with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ProcessBuilder_Redirect_Type with IsObject::{as_object}

///|
let f_process_builder_redirect_type__append : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/ProcessBuilder$Redirect$Type", b"APPEND", b"Ljava/lang/ProcessBuilder$Redirect$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect.Type#APPEND>
pub fn ProcessBuilder_Redirect_Type::get_append() -> ProcessBuilder_Redirect_Type {
  match f_process_builder_redirect_type__append.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder_Redirect_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder_Redirect_Type::from_jobject(obj)
  }
}

///|
let f_process_builder_redirect_type__inherit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/ProcessBuilder$Redirect$Type", b"INHERIT", b"Ljava/lang/ProcessBuilder$Redirect$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect.Type#INHERIT>
pub fn ProcessBuilder_Redirect_Type::get_inherit() -> ProcessBuilder_Redirect_Type {
  match f_process_builder_redirect_type__inherit.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder_Redirect_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder_Redirect_Type::from_jobject(obj)
  }
}

///|
let f_process_builder_redirect_type__pipe : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/ProcessBuilder$Redirect$Type", b"PIPE", b"Ljava/lang/ProcessBuilder$Redirect$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect.Type#PIPE>
pub fn ProcessBuilder_Redirect_Type::get_pipe() -> ProcessBuilder_Redirect_Type {
  match f_process_builder_redirect_type__pipe.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder_Redirect_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder_Redirect_Type::from_jobject(obj)
  }
}

///|
let f_process_builder_redirect_type__read : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/ProcessBuilder$Redirect$Type", b"READ", b"Ljava/lang/ProcessBuilder$Redirect$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect.Type#READ>
pub fn ProcessBuilder_Redirect_Type::get_read() -> ProcessBuilder_Redirect_Type {
  match f_process_builder_redirect_type__read.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder_Redirect_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder_Redirect_Type::from_jobject(obj)
  }
}

///|
let f_process_builder_redirect_type__write : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/ProcessBuilder$Redirect$Type", b"WRITE", b"Ljava/lang/ProcessBuilder$Redirect$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect.Type#WRITE>
pub fn ProcessBuilder_Redirect_Type::get_write() -> ProcessBuilder_Redirect_Type {
  match f_process_builder_redirect_type__write.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder_Redirect_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder_Redirect_Type::from_jobject(obj)
  }
}

///|
let m_process_builder_redirect_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder$Redirect$Type", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/ProcessBuilder$Redirect$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect.Type#valueOf(java.lang.String)>
pub fn ProcessBuilder_Redirect_Type::value_of(
  name : String,
) -> ProcessBuilder_Redirect_Type? {
  let args = m_process_builder_redirect_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_process_builder_redirect_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_process_builder_redirect_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ProcessBuilder_Redirect_Type::from_jobject(obj))
  }
}

///|
let m_process_builder_redirect_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder$Redirect$Type", b"values", b"()[Ljava/lang/ProcessBuilder$Redirect$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder.Redirect.Type#values()>
pub fn ProcessBuilder_Redirect_Type::values() -> @JniRuntime.JObjectArray[
  ProcessBuilder_Redirect_Type,
]? {
  let value = m_process_builder_redirect_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProcessBuilder_Redirect_Type::cast(
  obj : T,
) -> ProcessBuilder_Redirect_Type? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ProcessBuilder_Redirect_Type::name(
  self : ProcessBuilder_Redirect_Type,
) -> String {
  let super_ : Enum[ProcessBuilder_Redirect_Type] = Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ProcessBuilder_Redirect_Type::ordinal(
  self : ProcessBuilder_Redirect_Type,
) -> Int32 {
  let super_ : Enum[ProcessBuilder_Redirect_Type] = Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ProcessBuilder_Redirect_Type::to_string_(
  self : ProcessBuilder_Redirect_Type,
) -> String {
  let super_ : Enum[ProcessBuilder_Redirect_Type] = Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : IsObject] ProcessBuilder_Redirect_Type::equals(
  self : ProcessBuilder_Redirect_Type,
  other : T?,
) -> Bool {
  let super_ : Enum[ProcessBuilder_Redirect_Type] = Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ProcessBuilder_Redirect_Type::hash_code(
  self : ProcessBuilder_Redirect_Type,
) -> Int32 {
  let super_ : Enum[ProcessBuilder_Redirect_Type] = Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ProcessBuilder_Redirect_Type::clone(
  self : ProcessBuilder_Redirect_Type,
) -> Object raise @JniRuntime.JniError {
  let super_ : Enum[ProcessBuilder_Redirect_Type] = Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsProcessBuilder_Redirect_Type] ProcessBuilder_Redirect_Type::compare_to(
  self : ProcessBuilder_Redirect_Type,
  o : T,
) -> Int32 {
  let super_ : Enum[ProcessBuilder_Redirect_Type] = Enum::from_jobject(self.0)
  super_.compare_to(o.as_process_builder_redirect_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ProcessBuilder_Redirect_Type::declaring_class(
  self : ProcessBuilder_Redirect_Type,
) -> Class[ProcessBuilder_Redirect_Type] {
  let super_ : Enum[ProcessBuilder_Redirect_Type] = Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ProcessBuilder_Redirect_Type::finalize(
  self : ProcessBuilder_Redirect_Type,
) -> Unit {
  let super_ : Enum[ProcessBuilder_Redirect_Type] = Enum::from_jobject(self.0)
  super_.finalize()
}
