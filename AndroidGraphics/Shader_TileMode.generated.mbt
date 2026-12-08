///|
/// signature: Ljava/lang/Enum<Landroid/graphics/Shader$TileMode;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Shader.TileMode>
/// java: android.graphics.Shader$TileMode
pub struct Shader_TileMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Shader_TileMode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Shader_TileMode with fn from_jobject(obj) {
  Shader_TileMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for Shader_TileMode with fn static_class_name() {
  Some(b"android/graphics/Shader$TileMode")
}

///|
pub impl Eq for Shader_TileMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Shader_TileMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Shader_TileMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Shader_TileMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Shader_TileMode with Eq::{equal, not_equal}

///|
pub extend Shader_TileMode with Hash::{hash_combine, hash}

///|
pub extend Shader_TileMode with Show::{output, to_string}

///|
pub impl @debug.Debug for Shader_TileMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Shader_TileMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Shader_TileMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsShader_TileMode {
  fn as_shader_tile_mode(Self) -> Shader_TileMode
}

///|
pub impl IsShader_TileMode for Shader_TileMode with fn as_shader_tile_mode(self) {
  self
}

///|
pub extend Shader_TileMode with IsShader_TileMode::{as_shader_tile_mode}

///|
pub impl @JavaIo.IsSerializable for Shader_TileMode with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Shader_TileMode with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Shader_TileMode with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Shader_TileMode with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Shader_TileMode with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Shader_TileMode with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Shader_TileMode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Shader_TileMode with @JavaLang.IsObject::{as_object}

///|
let f_shader_tile_mode__clamp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Shader$TileMode", b"CLAMP", b"Landroid/graphics/Shader$TileMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Shader.TileMode#CLAMP>
pub fn Shader_TileMode::get_clamp() -> Shader_TileMode {
  match f_shader_tile_mode__clamp.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Shader_TileMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Shader_TileMode::from_jobject(obj)
  }
}

///|
let f_shader_tile_mode__decal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Shader$TileMode", b"DECAL", b"Landroid/graphics/Shader$TileMode;",
  true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Shader.TileMode#DECAL>
pub fn Shader_TileMode::get_decal() -> Shader_TileMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_shader_tile_mode__decal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Shader_TileMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Shader_TileMode::from_jobject(obj)
  }
}

///|
pub fn Shader_TileMode::decal_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_shader_tile_mode__mirror : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Shader$TileMode", b"MIRROR", b"Landroid/graphics/Shader$TileMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Shader.TileMode#MIRROR>
pub fn Shader_TileMode::get_mirror() -> Shader_TileMode {
  match f_shader_tile_mode__mirror.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Shader_TileMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Shader_TileMode::from_jobject(obj)
  }
}

///|
let f_shader_tile_mode__repeat : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Shader$TileMode", b"REPEAT", b"Landroid/graphics/Shader$TileMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Shader.TileMode#REPEAT>
pub fn Shader_TileMode::get_repeat() -> Shader_TileMode {
  match f_shader_tile_mode__repeat.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Shader_TileMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Shader_TileMode::from_jobject(obj)
  }
}

///|
let m_shader_tile_mode__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Shader$TileMode", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Shader$TileMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Shader.TileMode#valueOf(java.lang.String)>
pub fn Shader_TileMode::value_of(name : String) -> Shader_TileMode? {
  let args = m_shader_tile_mode__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_shader_tile_mode__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_shader_tile_mode__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Shader_TileMode::from_jobject(obj))
  }
}

///|
let m_shader_tile_mode__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Shader$TileMode", b"values", b"()[Landroid/graphics/Shader$TileMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Shader.TileMode#values()>
pub fn Shader_TileMode::values() -> @JniRuntime.JObjectArray[Shader_TileMode]? {
  let value = m_shader_tile_mode__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Shader_TileMode::cast(
  obj : T,
) -> Shader_TileMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Shader_TileMode::name(self : Shader_TileMode) -> String {
  let super_ : @JavaLang.Enum[Shader_TileMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Shader_TileMode::ordinal(self : Shader_TileMode) -> Int32 {
  let super_ : @JavaLang.Enum[Shader_TileMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Shader_TileMode::to_string_(self : Shader_TileMode) -> String {
  let super_ : @JavaLang.Enum[Shader_TileMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Shader_TileMode::equals(
  self : Shader_TileMode,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Shader_TileMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Shader_TileMode::hash_code(self : Shader_TileMode) -> Int32 {
  let super_ : @JavaLang.Enum[Shader_TileMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Shader_TileMode::clone(
  self : Shader_TileMode,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Shader_TileMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsShader_TileMode] Shader_TileMode::compare_to(
  self : Shader_TileMode,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Shader_TileMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_shader_tile_mode())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Shader_TileMode::declaring_class(
  self : Shader_TileMode,
) -> @JavaLang.Class[Shader_TileMode] {
  let super_ : @JavaLang.Enum[Shader_TileMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Shader_TileMode::finalize(self : Shader_TileMode) -> Unit {
  let super_ : @JavaLang.Enum[Shader_TileMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
