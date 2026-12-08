///|
/// List of adaptation matrices that can be used for chromatic adaptation using the von Kries transform.
/// signature: Ljava/lang/Enum<Landroid/graphics/ColorSpace$Adaptation;>;
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Adaptation>
/// java: android.graphics.ColorSpace$Adaptation
pub struct ColorSpace_Adaptation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Adaptation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Adaptation with fn from_jobject(
  obj,
) {
  ColorSpace_Adaptation(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Adaptation with fn static_class_name() {
  Some(b"android/graphics/ColorSpace$Adaptation")
}

///|
pub impl Eq for ColorSpace_Adaptation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorSpace_Adaptation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorSpace_Adaptation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorSpace_Adaptation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorSpace_Adaptation with Eq::{equal, not_equal}

///|
pub extend ColorSpace_Adaptation with Hash::{hash_combine, hash}

///|
pub extend ColorSpace_Adaptation with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorSpace_Adaptation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorSpace_Adaptation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorSpace_Adaptation with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorSpace_Adaptation {
  fn as_color_space_adaptation(Self) -> ColorSpace_Adaptation
}

///|
pub impl IsColorSpace_Adaptation for ColorSpace_Adaptation with fn as_color_space_adaptation(
  self,
) {
  self
}

///|
pub extend ColorSpace_Adaptation with IsColorSpace_Adaptation::{
  as_color_space_adaptation,
}

///|
pub impl @JavaIo.IsSerializable for ColorSpace_Adaptation with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ColorSpace_Adaptation with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for ColorSpace_Adaptation with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ColorSpace_Adaptation with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for ColorSpace_Adaptation with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ColorSpace_Adaptation with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ColorSpace_Adaptation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorSpace_Adaptation with @JavaLang.IsObject::{as_object}

///|
let f_color_space_adaptation__bradford : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Adaptation", b"BRADFORD", b"Landroid/graphics/ColorSpace$Adaptation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Adaptation#BRADFORD>
pub fn ColorSpace_Adaptation::get_bradford() -> ColorSpace_Adaptation {
  match f_color_space_adaptation__bradford.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Adaptation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Adaptation::from_jobject(obj)
  }
}

///|
let f_color_space_adaptation__ciecat02 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Adaptation", b"CIECAT02", b"Landroid/graphics/ColorSpace$Adaptation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Adaptation#CIECAT02>
pub fn ColorSpace_Adaptation::get_ciecat02() -> ColorSpace_Adaptation {
  match f_color_space_adaptation__ciecat02.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Adaptation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Adaptation::from_jobject(obj)
  }
}

///|
let f_color_space_adaptation__von_kries : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Adaptation", b"VON_KRIES", b"Landroid/graphics/ColorSpace$Adaptation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Adaptation#VON_KRIES>
pub fn ColorSpace_Adaptation::get_von_kries() -> ColorSpace_Adaptation {
  match f_color_space_adaptation__von_kries.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Adaptation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Adaptation::from_jobject(obj)
  }
}

///|
let m_color_space_adaptation__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Adaptation", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/ColorSpace$Adaptation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Adaptation#valueOf(java.lang.String)>
pub fn ColorSpace_Adaptation::value_of(name : String) -> ColorSpace_Adaptation? {
  let args = m_color_space_adaptation__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_color_space_adaptation__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_color_space_adaptation__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ColorSpace_Adaptation::from_jobject(obj))
  }
}

///|
let m_color_space_adaptation__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Adaptation", b"values", b"()[Landroid/graphics/ColorSpace$Adaptation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Adaptation#values()>
pub fn ColorSpace_Adaptation::values() -> @JniRuntime.JObjectArray[
  ColorSpace_Adaptation,
]? {
  let value = m_color_space_adaptation__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorSpace_Adaptation::cast(
  obj : T,
) -> ColorSpace_Adaptation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ColorSpace_Adaptation::name(self : ColorSpace_Adaptation) -> String {
  let super_ : @JavaLang.Enum[ColorSpace_Adaptation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ColorSpace_Adaptation::ordinal(self : ColorSpace_Adaptation) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_Adaptation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ColorSpace_Adaptation::to_string_(
  self : ColorSpace_Adaptation,
) -> String {
  let super_ : @JavaLang.Enum[ColorSpace_Adaptation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ColorSpace_Adaptation::equals(
  self : ColorSpace_Adaptation,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ColorSpace_Adaptation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ColorSpace_Adaptation::hash_code(self : ColorSpace_Adaptation) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_Adaptation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ColorSpace_Adaptation::clone(
  self : ColorSpace_Adaptation,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ColorSpace_Adaptation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsColorSpace_Adaptation] ColorSpace_Adaptation::compare_to(
  self : ColorSpace_Adaptation,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_Adaptation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_color_space_adaptation())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ColorSpace_Adaptation::declaring_class(
  self : ColorSpace_Adaptation,
) -> @JavaLang.Class[ColorSpace_Adaptation] {
  let super_ : @JavaLang.Enum[ColorSpace_Adaptation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ColorSpace_Adaptation::finalize(self : ColorSpace_Adaptation) -> Unit {
  let super_ : @JavaLang.Enum[ColorSpace_Adaptation] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
