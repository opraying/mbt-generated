///|
/// Specifies how closed shapes (e.g.
/// signature: Ljava/lang/Enum<Landroid/graphics/Path$Direction;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Direction>
/// java: android.graphics.Path$Direction
pub struct Path_Direction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Path_Direction with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Path_Direction with fn from_jobject(obj) {
  Path_Direction(obj)
}

///|
pub impl @JniRuntime.JavaObject for Path_Direction with fn static_class_name() {
  Some(b"android/graphics/Path$Direction")
}

///|
pub impl Eq for Path_Direction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Path_Direction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Path_Direction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Path_Direction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Path_Direction with Eq::{equal, not_equal}

///|
pub extend Path_Direction with Hash::{hash_combine, hash}

///|
pub extend Path_Direction with Show::{output, to_string}

///|
pub impl @debug.Debug for Path_Direction with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Path_Direction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Path_Direction with @debug.Debug::{to_repr}

///|
pub(open) trait IsPath_Direction {
  fn as_path_direction(Self) -> Path_Direction
}

///|
pub impl IsPath_Direction for Path_Direction with fn as_path_direction(self) {
  self
}

///|
pub extend Path_Direction with IsPath_Direction::{as_path_direction}

///|
pub impl @JavaIo.IsSerializable for Path_Direction with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Path_Direction with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Path_Direction with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Path_Direction with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Path_Direction with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Path_Direction with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Path_Direction with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Path_Direction with @JavaLang.IsObject::{as_object}

///|
let f_path_direction__ccw : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$Direction", b"CCW", b"Landroid/graphics/Path$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Direction#CCW>
pub fn Path_Direction::get_ccw() -> Path_Direction {
  match f_path_direction__ccw.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_Direction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_Direction::from_jobject(obj)
  }
}

///|
let f_path_direction__cw : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$Direction", b"CW", b"Landroid/graphics/Path$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Direction#CW>
pub fn Path_Direction::get_cw() -> Path_Direction {
  match f_path_direction__cw.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_Direction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_Direction::from_jobject(obj)
  }
}

///|
let m_path_direction__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Path$Direction", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Path$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Direction#valueOf(java.lang.String)>
pub fn Path_Direction::value_of(name : String) -> Path_Direction? {
  let args = m_path_direction__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_path_direction__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_path_direction__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Path_Direction::from_jobject(obj))
  }
}

///|
let m_path_direction__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Path$Direction", b"values", b"()[Landroid/graphics/Path$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Direction#values()>
pub fn Path_Direction::values() -> @JniRuntime.JObjectArray[Path_Direction]? {
  let value = m_path_direction__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Path_Direction::cast(
  obj : T,
) -> Path_Direction? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Path_Direction::name(self : Path_Direction) -> String {
  let super_ : @JavaLang.Enum[Path_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Path_Direction::ordinal(self : Path_Direction) -> Int32 {
  let super_ : @JavaLang.Enum[Path_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Path_Direction::to_string_(self : Path_Direction) -> String {
  let super_ : @JavaLang.Enum[Path_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Path_Direction::equals(
  self : Path_Direction,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Path_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Path_Direction::hash_code(self : Path_Direction) -> Int32 {
  let super_ : @JavaLang.Enum[Path_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Path_Direction::clone(
  self : Path_Direction,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Path_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsPath_Direction] Path_Direction::compare_to(
  self : Path_Direction,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Path_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_path_direction())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Path_Direction::declaring_class(
  self : Path_Direction,
) -> @JavaLang.Class[Path_Direction] {
  let super_ : @JavaLang.Enum[Path_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Path_Direction::finalize(self : Path_Direction) -> Unit {
  let super_ : @JavaLang.Enum[Path_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
