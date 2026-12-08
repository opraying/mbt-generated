///|
/// Enum for the ways a path may be filled.
/// signature: Ljava/lang/Enum<Landroid/graphics/Path$FillType;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Path.FillType>
/// java: android.graphics.Path$FillType
pub struct Path_FillType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Path_FillType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Path_FillType with fn from_jobject(obj) {
  Path_FillType(obj)
}

///|
pub impl @JniRuntime.JavaObject for Path_FillType with fn static_class_name() {
  Some(b"android/graphics/Path$FillType")
}

///|
pub impl Eq for Path_FillType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Path_FillType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Path_FillType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Path_FillType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Path_FillType with Eq::{equal, not_equal}

///|
pub extend Path_FillType with Hash::{hash_combine, hash}

///|
pub extend Path_FillType with Show::{output, to_string}

///|
pub impl @debug.Debug for Path_FillType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Path_FillType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Path_FillType with @debug.Debug::{to_repr}

///|
pub(open) trait IsPath_FillType {
  fn as_path_fill_type(Self) -> Path_FillType
}

///|
pub impl IsPath_FillType for Path_FillType with fn as_path_fill_type(self) {
  self
}

///|
pub extend Path_FillType with IsPath_FillType::{as_path_fill_type}

///|
pub impl @JavaIo.IsSerializable for Path_FillType with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Path_FillType with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Path_FillType with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Path_FillType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Path_FillType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Path_FillType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Path_FillType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Path_FillType with @JavaLang.IsObject::{as_object}

///|
let f_path_fill_type__even_odd : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$FillType", b"EVEN_ODD", b"Landroid/graphics/Path$FillType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.FillType#EVEN_ODD>
pub fn Path_FillType::get_even_odd() -> Path_FillType {
  match f_path_fill_type__even_odd.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_FillType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_FillType::from_jobject(obj)
  }
}

///|
let f_path_fill_type__inverse_even_odd : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$FillType", b"INVERSE_EVEN_ODD", b"Landroid/graphics/Path$FillType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.FillType#INVERSE_EVEN_ODD>
pub fn Path_FillType::get_inverse_even_odd() -> Path_FillType {
  match f_path_fill_type__inverse_even_odd.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_FillType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_FillType::from_jobject(obj)
  }
}

///|
let f_path_fill_type__inverse_winding : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$FillType", b"INVERSE_WINDING", b"Landroid/graphics/Path$FillType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.FillType#INVERSE_WINDING>
pub fn Path_FillType::get_inverse_winding() -> Path_FillType {
  match f_path_fill_type__inverse_winding.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_FillType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_FillType::from_jobject(obj)
  }
}

///|
let f_path_fill_type__winding : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$FillType", b"WINDING", b"Landroid/graphics/Path$FillType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.FillType#WINDING>
pub fn Path_FillType::get_winding() -> Path_FillType {
  match f_path_fill_type__winding.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_FillType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_FillType::from_jobject(obj)
  }
}

///|
let m_path_fill_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Path$FillType", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Path$FillType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.FillType#valueOf(java.lang.String)>
pub fn Path_FillType::value_of(name : String) -> Path_FillType? {
  let args = m_path_fill_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_path_fill_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_path_fill_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Path_FillType::from_jobject(obj))
  }
}

///|
let m_path_fill_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Path$FillType", b"values", b"()[Landroid/graphics/Path$FillType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.FillType#values()>
pub fn Path_FillType::values() -> @JniRuntime.JObjectArray[Path_FillType]? {
  let value = m_path_fill_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Path_FillType::cast(
  obj : T,
) -> Path_FillType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Path_FillType::name(self : Path_FillType) -> String {
  let super_ : @JavaLang.Enum[Path_FillType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Path_FillType::ordinal(self : Path_FillType) -> Int32 {
  let super_ : @JavaLang.Enum[Path_FillType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Path_FillType::to_string_(self : Path_FillType) -> String {
  let super_ : @JavaLang.Enum[Path_FillType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Path_FillType::equals(
  self : Path_FillType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Path_FillType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Path_FillType::hash_code(self : Path_FillType) -> Int32 {
  let super_ : @JavaLang.Enum[Path_FillType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Path_FillType::clone(
  self : Path_FillType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Path_FillType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsPath_FillType] Path_FillType::compare_to(
  self : Path_FillType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Path_FillType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_path_fill_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Path_FillType::declaring_class(
  self : Path_FillType,
) -> @JavaLang.Class[Path_FillType] {
  let super_ : @JavaLang.Enum[Path_FillType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Path_FillType::finalize(self : Path_FillType) -> Unit {
  let super_ : @JavaLang.Enum[Path_FillType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
