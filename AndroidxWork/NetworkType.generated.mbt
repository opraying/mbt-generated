///|
/// signature: Ljava/lang/Enum<Landroidx/work/NetworkType;>;
/// Docs: <https://developer.android.com/reference/androidx/work/NetworkType>
/// java: androidx.work.NetworkType
pub struct NetworkType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkType with fn from_jobject(obj) {
  NetworkType(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkType with fn static_class_name() {
  Some(b"androidx/work/NetworkType")
}

///|
pub impl Eq for NetworkType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkType with Eq::{equal, not_equal}

///|
pub extend NetworkType with Hash::{hash_combine, hash}

///|
pub extend NetworkType with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkType with fn to_repr(self) {
  @debug.Repr::opaque_("NetworkType", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NetworkType with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkType {
  fn as_network_type(Self) -> NetworkType
}

///|
pub impl IsNetworkType for NetworkType with fn as_network_type(self) {
  self
}

///|
pub extend NetworkType with IsNetworkType::{as_network_type}

///|
pub impl @JavaIo.IsSerializable for NetworkType with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NetworkType with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for NetworkType with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NetworkType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for NetworkType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NetworkType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for NetworkType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetworkType with @JavaLang.IsObject::{as_object}

///|
let f_network_type__connected : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/NetworkType", b"CONNECTED", b"Landroidx/work/NetworkType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/NetworkType#CONNECTED>
pub fn NetworkType::get_connected() -> NetworkType {
  match f_network_type__connected.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkType::from_jobject(obj)
  }
}

///|
let f_network_type__metered : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/NetworkType", b"METERED", b"Landroidx/work/NetworkType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/NetworkType#METERED>
pub fn NetworkType::get_metered() -> NetworkType {
  match f_network_type__metered.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkType::from_jobject(obj)
  }
}

///|
let f_network_type__not_required : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/NetworkType", b"NOT_REQUIRED", b"Landroidx/work/NetworkType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/NetworkType#NOT_REQUIRED>
pub fn NetworkType::get_not_required() -> NetworkType {
  match f_network_type__not_required.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkType::from_jobject(obj)
  }
}

///|
let f_network_type__not_roaming : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/NetworkType", b"NOT_ROAMING", b"Landroidx/work/NetworkType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/NetworkType#NOT_ROAMING>
pub fn NetworkType::get_not_roaming() -> NetworkType {
  match f_network_type__not_roaming.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkType::from_jobject(obj)
  }
}

///|
let f_network_type__temporarily_unmetered : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/NetworkType", b"TEMPORARILY_UNMETERED", b"Landroidx/work/NetworkType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/NetworkType#TEMPORARILY_UNMETERED>
pub fn NetworkType::get_temporarily_unmetered() -> NetworkType {
  match f_network_type__temporarily_unmetered.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkType::from_jobject(obj)
  }
}

///|
let f_network_type__unmetered : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/NetworkType", b"UNMETERED", b"Landroidx/work/NetworkType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/NetworkType#UNMETERED>
pub fn NetworkType::get_unmetered() -> NetworkType {
  match f_network_type__unmetered.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkType::from_jobject(obj)
  }
}

///|
let m_network_type__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/NetworkType", b"getEntries", b"()Lkotlin/enums/EnumEntries;", true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/work/NetworkType;>;
/// Docs: <https://developer.android.com/reference/androidx/work/NetworkType#getEntries()>
pub fn NetworkType::entries() -> @KotlinEnums.EnumEntries[NetworkType] {
  let value = m_network_type__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_network_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/NetworkType", b"valueOf", b"(Ljava/lang/String;)Landroidx/work/NetworkType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/NetworkType#valueOf(java.lang.String)>
pub fn NetworkType::value_of(name : String) -> NetworkType? {
  let args = m_network_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_network_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_network_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(NetworkType::from_jobject(obj))
  }
}

///|
let m_network_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/NetworkType", b"values", b"()[Landroidx/work/NetworkType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/NetworkType#values()>
pub fn NetworkType::values() -> @JniRuntime.JObjectArray[NetworkType]? {
  let value = m_network_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NetworkType::cast(obj : T) -> NetworkType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NetworkType::name(self : NetworkType) -> String {
  let super_ : @JavaLang.Enum[NetworkType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NetworkType::ordinal(self : NetworkType) -> Int32 {
  let super_ : @JavaLang.Enum[NetworkType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NetworkType::to_string_(self : NetworkType) -> String {
  let super_ : @JavaLang.Enum[NetworkType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NetworkType::equals(
  self : NetworkType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NetworkType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NetworkType::hash_code(self : NetworkType) -> Int32 {
  let super_ : @JavaLang.Enum[NetworkType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NetworkType::clone(
  self : NetworkType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NetworkType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNetworkType] NetworkType::compare_to(
  self : NetworkType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NetworkType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_network_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NetworkType::declaring_class(
  self : NetworkType,
) -> @JavaLang.Class[NetworkType] {
  let super_ : @JavaLang.Enum[NetworkType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NetworkType::finalize(self : NetworkType) -> Unit {
  let super_ : @JavaLang.Enum[NetworkType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
