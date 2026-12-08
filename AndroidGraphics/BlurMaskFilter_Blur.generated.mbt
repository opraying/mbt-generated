///|
/// signature: Ljava/lang/Enum<Landroid/graphics/BlurMaskFilter$Blur;>;
/// Docs: <https://developer.android.com/reference/android/graphics/BlurMaskFilter.Blur>
/// java: android.graphics.BlurMaskFilter$Blur
pub struct BlurMaskFilter_Blur(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BlurMaskFilter_Blur with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BlurMaskFilter_Blur with fn from_jobject(
  obj,
) {
  BlurMaskFilter_Blur(obj)
}

///|
pub impl @JniRuntime.JavaObject for BlurMaskFilter_Blur with fn static_class_name() {
  Some(b"android/graphics/BlurMaskFilter$Blur")
}

///|
pub impl Eq for BlurMaskFilter_Blur with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BlurMaskFilter_Blur with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BlurMaskFilter_Blur with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BlurMaskFilter_Blur with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BlurMaskFilter_Blur with Eq::{equal, not_equal}

///|
pub extend BlurMaskFilter_Blur with Hash::{hash_combine, hash}

///|
pub extend BlurMaskFilter_Blur with Show::{output, to_string}

///|
pub impl @debug.Debug for BlurMaskFilter_Blur with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BlurMaskFilter_Blur",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BlurMaskFilter_Blur with @debug.Debug::{to_repr}

///|
pub(open) trait IsBlurMaskFilter_Blur {
  fn as_blur_mask_filter_blur(Self) -> BlurMaskFilter_Blur
}

///|
pub impl IsBlurMaskFilter_Blur for BlurMaskFilter_Blur with fn as_blur_mask_filter_blur(
  self,
) {
  self
}

///|
pub extend BlurMaskFilter_Blur with IsBlurMaskFilter_Blur::{
  as_blur_mask_filter_blur,
}

///|
pub impl @JavaIo.IsSerializable for BlurMaskFilter_Blur with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BlurMaskFilter_Blur with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for BlurMaskFilter_Blur with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend BlurMaskFilter_Blur with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for BlurMaskFilter_Blur with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend BlurMaskFilter_Blur with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for BlurMaskFilter_Blur with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BlurMaskFilter_Blur with @JavaLang.IsObject::{as_object}

///|
let f_blur_mask_filter_blur__inner : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlurMaskFilter$Blur", b"INNER", b"Landroid/graphics/BlurMaskFilter$Blur;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BlurMaskFilter.Blur#INNER>
pub fn BlurMaskFilter_Blur::get_inner() -> BlurMaskFilter_Blur {
  match f_blur_mask_filter_blur__inner.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlurMaskFilter_Blur::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlurMaskFilter_Blur::from_jobject(obj)
  }
}

///|
let f_blur_mask_filter_blur__normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlurMaskFilter$Blur", b"NORMAL", b"Landroid/graphics/BlurMaskFilter$Blur;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BlurMaskFilter.Blur#NORMAL>
pub fn BlurMaskFilter_Blur::get_normal() -> BlurMaskFilter_Blur {
  match f_blur_mask_filter_blur__normal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlurMaskFilter_Blur::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlurMaskFilter_Blur::from_jobject(obj)
  }
}

///|
let f_blur_mask_filter_blur__outer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlurMaskFilter$Blur", b"OUTER", b"Landroid/graphics/BlurMaskFilter$Blur;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BlurMaskFilter.Blur#OUTER>
pub fn BlurMaskFilter_Blur::get_outer() -> BlurMaskFilter_Blur {
  match f_blur_mask_filter_blur__outer.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlurMaskFilter_Blur::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlurMaskFilter_Blur::from_jobject(obj)
  }
}

///|
let f_blur_mask_filter_blur__solid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlurMaskFilter$Blur", b"SOLID", b"Landroid/graphics/BlurMaskFilter$Blur;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BlurMaskFilter.Blur#SOLID>
pub fn BlurMaskFilter_Blur::get_solid() -> BlurMaskFilter_Blur {
  match f_blur_mask_filter_blur__solid.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlurMaskFilter_Blur::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlurMaskFilter_Blur::from_jobject(obj)
  }
}

///|
let m_blur_mask_filter_blur__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BlurMaskFilter$Blur", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/BlurMaskFilter$Blur;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BlurMaskFilter.Blur#valueOf(java.lang.String)>
pub fn BlurMaskFilter_Blur::value_of(name : String) -> BlurMaskFilter_Blur? {
  let args = m_blur_mask_filter_blur__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_blur_mask_filter_blur__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_blur_mask_filter_blur__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(BlurMaskFilter_Blur::from_jobject(obj))
  }
}

///|
let m_blur_mask_filter_blur__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BlurMaskFilter$Blur", b"values", b"()[Landroid/graphics/BlurMaskFilter$Blur;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BlurMaskFilter.Blur#values()>
pub fn BlurMaskFilter_Blur::values() -> @JniRuntime.JObjectArray[
  BlurMaskFilter_Blur,
]? {
  let value = m_blur_mask_filter_blur__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BlurMaskFilter_Blur::cast(
  obj : T,
) -> BlurMaskFilter_Blur? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn BlurMaskFilter_Blur::name(self : BlurMaskFilter_Blur) -> String {
  let super_ : @JavaLang.Enum[BlurMaskFilter_Blur] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn BlurMaskFilter_Blur::ordinal(self : BlurMaskFilter_Blur) -> Int32 {
  let super_ : @JavaLang.Enum[BlurMaskFilter_Blur] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn BlurMaskFilter_Blur::to_string_(self : BlurMaskFilter_Blur) -> String {
  let super_ : @JavaLang.Enum[BlurMaskFilter_Blur] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BlurMaskFilter_Blur::equals(
  self : BlurMaskFilter_Blur,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[BlurMaskFilter_Blur] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn BlurMaskFilter_Blur::hash_code(self : BlurMaskFilter_Blur) -> Int32 {
  let super_ : @JavaLang.Enum[BlurMaskFilter_Blur] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn BlurMaskFilter_Blur::clone(
  self : BlurMaskFilter_Blur,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[BlurMaskFilter_Blur] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsBlurMaskFilter_Blur] BlurMaskFilter_Blur::compare_to(
  self : BlurMaskFilter_Blur,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[BlurMaskFilter_Blur] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_blur_mask_filter_blur())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn BlurMaskFilter_Blur::declaring_class(
  self : BlurMaskFilter_Blur,
) -> @JavaLang.Class[BlurMaskFilter_Blur] {
  let super_ : @JavaLang.Enum[BlurMaskFilter_Blur] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn BlurMaskFilter_Blur::finalize(self : BlurMaskFilter_Blur) -> Unit {
  let super_ : @JavaLang.Enum[BlurMaskFilter_Blur] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
