///|
/// A color model is required by a `ColorSpace` to describe the way colors can be represented as tuples of numbers.
/// signature: Ljava/lang/Enum<Landroid/graphics/ColorSpace$Model;>;
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Model>
/// java: android.graphics.ColorSpace$Model
pub struct ColorSpace_Model(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Model with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Model with fn from_jobject(obj) {
  ColorSpace_Model(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Model with fn static_class_name() {
  Some(b"android/graphics/ColorSpace$Model")
}

///|
pub impl Eq for ColorSpace_Model with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorSpace_Model with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorSpace_Model with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorSpace_Model with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorSpace_Model with Eq::{equal, not_equal}

///|
pub extend ColorSpace_Model with Hash::{hash_combine, hash}

///|
pub extend ColorSpace_Model with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorSpace_Model with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorSpace_Model",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorSpace_Model with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorSpace_Model {
  fn as_color_space_model(Self) -> ColorSpace_Model
}

///|
pub impl IsColorSpace_Model for ColorSpace_Model with fn as_color_space_model(
  self,
) {
  self
}

///|
pub extend ColorSpace_Model with IsColorSpace_Model::{as_color_space_model}

///|
pub impl @JavaIo.IsSerializable for ColorSpace_Model with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ColorSpace_Model with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for ColorSpace_Model with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ColorSpace_Model with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for ColorSpace_Model with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ColorSpace_Model with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ColorSpace_Model with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorSpace_Model with @JavaLang.IsObject::{as_object}

///|
let f_color_space_model__cmyk : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Model", b"CMYK", b"Landroid/graphics/ColorSpace$Model;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Model#CMYK>
pub fn ColorSpace_Model::get_cmyk() -> ColorSpace_Model {
  match f_color_space_model__cmyk.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Model::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Model::from_jobject(obj)
  }
}

///|
let f_color_space_model__lab : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Model", b"LAB", b"Landroid/graphics/ColorSpace$Model;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Model#LAB>
pub fn ColorSpace_Model::get_lab() -> ColorSpace_Model {
  match f_color_space_model__lab.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Model::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Model::from_jobject(obj)
  }
}

///|
let f_color_space_model__rgb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Model", b"RGB", b"Landroid/graphics/ColorSpace$Model;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Model#RGB>
pub fn ColorSpace_Model::get_rgb() -> ColorSpace_Model {
  match f_color_space_model__rgb.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Model::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Model::from_jobject(obj)
  }
}

///|
let f_color_space_model__xyz : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Model", b"XYZ", b"Landroid/graphics/ColorSpace$Model;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Model#XYZ>
pub fn ColorSpace_Model::get_xyz() -> ColorSpace_Model {
  match f_color_space_model__xyz.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Model::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Model::from_jobject(obj)
  }
}

///|
let m_color_space_model__component_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Model", b"getComponentCount", b"()I", false,
)

///|
/// Returns the number of components for this color model.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Model#getComponentCount()>
pub fn ColorSpace_Model::component_count(self : ColorSpace_Model) -> Int32 {
  let value = m_color_space_model__component_count.invoke_i32_0(self.0)
  value
}

///|
let m_color_space_model__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Model", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/ColorSpace$Model;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Model#valueOf(java.lang.String)>
pub fn ColorSpace_Model::value_of(name : String) -> ColorSpace_Model? {
  let args = m_color_space_model__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_color_space_model__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_color_space_model__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ColorSpace_Model::from_jobject(obj))
  }
}

///|
let m_color_space_model__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Model", b"values", b"()[Landroid/graphics/ColorSpace$Model;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Model#values()>
pub fn ColorSpace_Model::values() -> @JniRuntime.JObjectArray[ColorSpace_Model]? {
  let value = m_color_space_model__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorSpace_Model::cast(
  obj : T,
) -> ColorSpace_Model? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ColorSpace_Model::name(self : ColorSpace_Model) -> String {
  let super_ : @JavaLang.Enum[ColorSpace_Model] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ColorSpace_Model::ordinal(self : ColorSpace_Model) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_Model] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ColorSpace_Model::to_string_(self : ColorSpace_Model) -> String {
  let super_ : @JavaLang.Enum[ColorSpace_Model] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ColorSpace_Model::equals(
  self : ColorSpace_Model,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ColorSpace_Model] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ColorSpace_Model::hash_code(self : ColorSpace_Model) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_Model] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ColorSpace_Model::clone(
  self : ColorSpace_Model,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ColorSpace_Model] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsColorSpace_Model] ColorSpace_Model::compare_to(
  self : ColorSpace_Model,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_Model] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_color_space_model())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ColorSpace_Model::declaring_class(
  self : ColorSpace_Model,
) -> @JavaLang.Class[ColorSpace_Model] {
  let super_ : @JavaLang.Enum[ColorSpace_Model] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ColorSpace_Model::finalize(self : ColorSpace_Model) -> Unit {
  let super_ : @JavaLang.Enum[ColorSpace_Model] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
