///|
/// List of common, named color spaces.
/// signature: Ljava/lang/Enum<Landroid/graphics/ColorSpace$Named;>;
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named>
/// java: android.graphics.ColorSpace$Named
pub struct ColorSpace_Named(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Named with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Named with fn from_jobject(obj) {
  ColorSpace_Named(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Named with fn static_class_name() {
  Some(b"android/graphics/ColorSpace$Named")
}

///|
pub impl Eq for ColorSpace_Named with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorSpace_Named with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorSpace_Named with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorSpace_Named with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorSpace_Named with Eq::{equal, not_equal}

///|
pub extend ColorSpace_Named with Hash::{hash_combine, hash}

///|
pub extend ColorSpace_Named with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorSpace_Named with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorSpace_Named",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorSpace_Named with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorSpace_Named {
  fn as_color_space_named(Self) -> ColorSpace_Named
}

///|
pub impl IsColorSpace_Named for ColorSpace_Named with fn as_color_space_named(
  self,
) {
  self
}

///|
pub extend ColorSpace_Named with IsColorSpace_Named::{as_color_space_named}

///|
pub impl @JavaIo.IsSerializable for ColorSpace_Named with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ColorSpace_Named with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for ColorSpace_Named with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ColorSpace_Named with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for ColorSpace_Named with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ColorSpace_Named with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ColorSpace_Named with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorSpace_Named with @JavaLang.IsObject::{as_object}

///|
let f_color_space_named__aces : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"ACES", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#ACES>
pub fn ColorSpace_Named::get_aces() -> ColorSpace_Named {
  match f_color_space_named__aces.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__acescg : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"ACESCG", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#ACESCG>
pub fn ColorSpace_Named::get_acescg() -> ColorSpace_Named {
  match f_color_space_named__acescg.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__adobe_rgb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"ADOBE_RGB", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#ADOBE_RGB>
pub fn ColorSpace_Named::get_adobe_rgb() -> ColorSpace_Named {
  match f_color_space_named__adobe_rgb.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__bt2020 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"BT2020", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#BT2020>
pub fn ColorSpace_Named::get_bt2020() -> ColorSpace_Named {
  match f_color_space_named__bt2020.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__bt2020_hlg : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"BT2020_HLG", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#BT2020_HLG>
pub fn ColorSpace_Named::get_bt2020_hlg() -> ColorSpace_Named raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_color_space_named__bt2020_hlg.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
pub fn ColorSpace_Named::bt2020_hlg_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_color_space_named__bt2020_pq : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"BT2020_PQ", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#BT2020_PQ>
pub fn ColorSpace_Named::get_bt2020_pq() -> ColorSpace_Named raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_color_space_named__bt2020_pq.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
pub fn ColorSpace_Named::bt2020_pq_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_color_space_named__bt709 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"BT709", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#BT709>
pub fn ColorSpace_Named::get_bt709() -> ColorSpace_Named {
  match f_color_space_named__bt709.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__cie_lab : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"CIE_LAB", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#CIE_LAB>
pub fn ColorSpace_Named::get_cie_lab() -> ColorSpace_Named {
  match f_color_space_named__cie_lab.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__cie_xyz : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"CIE_XYZ", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#CIE_XYZ>
pub fn ColorSpace_Named::get_cie_xyz() -> ColorSpace_Named {
  match f_color_space_named__cie_xyz.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__dci_p3 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"DCI_P3", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#DCI_P3>
pub fn ColorSpace_Named::get_dci_p3() -> ColorSpace_Named {
  match f_color_space_named__dci_p3.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__display_p3 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"DISPLAY_P3", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#DISPLAY_P3>
pub fn ColorSpace_Named::get_display_p3() -> ColorSpace_Named {
  match f_color_space_named__display_p3.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__extended_srgb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"EXTENDED_SRGB", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#EXTENDED_SRGB>
pub fn ColorSpace_Named::get_extended_srgb() -> ColorSpace_Named {
  match f_color_space_named__extended_srgb.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__linear_extended_srgb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"LINEAR_EXTENDED_SRGB", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#LINEAR_EXTENDED_SRGB>
pub fn ColorSpace_Named::get_linear_extended_srgb() -> ColorSpace_Named {
  match f_color_space_named__linear_extended_srgb.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__linear_srgb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"LINEAR_SRGB", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#LINEAR_SRGB>
pub fn ColorSpace_Named::get_linear_srgb() -> ColorSpace_Named {
  match f_color_space_named__linear_srgb.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__ntsc_1953 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"NTSC_1953", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#NTSC_1953>
pub fn ColorSpace_Named::get_ntsc_1953() -> ColorSpace_Named {
  match f_color_space_named__ntsc_1953.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__pro_photo_rgb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"PRO_PHOTO_RGB", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#PRO_PHOTO_RGB>
pub fn ColorSpace_Named::get_pro_photo_rgb() -> ColorSpace_Named {
  match f_color_space_named__pro_photo_rgb.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__smpte_c : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"SMPTE_C", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#SMPTE_C>
pub fn ColorSpace_Named::get_smpte_c() -> ColorSpace_Named {
  match f_color_space_named__smpte_c.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let f_color_space_named__srgb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Named", b"SRGB", b"Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#SRGB>
pub fn ColorSpace_Named::get_srgb() -> ColorSpace_Named {
  match f_color_space_named__srgb.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Named::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Named::from_jobject(obj)
  }
}

///|
let m_color_space_named__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Named", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#valueOf(java.lang.String)>
pub fn ColorSpace_Named::value_of(name : String) -> ColorSpace_Named? {
  let args = m_color_space_named__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_color_space_named__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_color_space_named__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ColorSpace_Named::from_jobject(obj))
  }
}

///|
let m_color_space_named__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Named", b"values", b"()[Landroid/graphics/ColorSpace$Named;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Named#values()>
pub fn ColorSpace_Named::values() -> @JniRuntime.JObjectArray[ColorSpace_Named]? {
  let value = m_color_space_named__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorSpace_Named::cast(
  obj : T,
) -> ColorSpace_Named? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ColorSpace_Named::name(self : ColorSpace_Named) -> String {
  let super_ : @JavaLang.Enum[ColorSpace_Named] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ColorSpace_Named::ordinal(self : ColorSpace_Named) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_Named] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ColorSpace_Named::to_string_(self : ColorSpace_Named) -> String {
  let super_ : @JavaLang.Enum[ColorSpace_Named] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ColorSpace_Named::equals(
  self : ColorSpace_Named,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ColorSpace_Named] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ColorSpace_Named::hash_code(self : ColorSpace_Named) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_Named] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ColorSpace_Named::clone(
  self : ColorSpace_Named,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ColorSpace_Named] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsColorSpace_Named] ColorSpace_Named::compare_to(
  self : ColorSpace_Named,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_Named] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_color_space_named())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ColorSpace_Named::declaring_class(
  self : ColorSpace_Named,
) -> @JavaLang.Class[ColorSpace_Named] {
  let super_ : @JavaLang.Enum[ColorSpace_Named] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ColorSpace_Named::finalize(self : ColorSpace_Named) -> Unit {
  let super_ : @JavaLang.Enum[ColorSpace_Named] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
