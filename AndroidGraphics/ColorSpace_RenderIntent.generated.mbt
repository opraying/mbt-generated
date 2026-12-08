///|
/// A render intent determines how a `ColorSpace.Connector connector` maps colors from one color space to another.
/// signature: Ljava/lang/Enum<Landroid/graphics/ColorSpace$RenderIntent;>;
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.RenderIntent>
/// java: android.graphics.ColorSpace$RenderIntent
pub struct ColorSpace_RenderIntent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorSpace_RenderIntent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_RenderIntent with fn from_jobject(
  obj,
) {
  ColorSpace_RenderIntent(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_RenderIntent with fn static_class_name() {
  Some(b"android/graphics/ColorSpace$RenderIntent")
}

///|
pub impl Eq for ColorSpace_RenderIntent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorSpace_RenderIntent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorSpace_RenderIntent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorSpace_RenderIntent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorSpace_RenderIntent with Eq::{equal, not_equal}

///|
pub extend ColorSpace_RenderIntent with Hash::{hash_combine, hash}

///|
pub extend ColorSpace_RenderIntent with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorSpace_RenderIntent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorSpace_RenderIntent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorSpace_RenderIntent with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorSpace_RenderIntent {
  fn as_color_space_render_intent(Self) -> ColorSpace_RenderIntent
}

///|
pub impl IsColorSpace_RenderIntent for ColorSpace_RenderIntent with fn as_color_space_render_intent(
  self,
) {
  self
}

///|
pub extend ColorSpace_RenderIntent with IsColorSpace_RenderIntent::{
  as_color_space_render_intent,
}

///|
pub impl @JavaIo.IsSerializable for ColorSpace_RenderIntent with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ColorSpace_RenderIntent with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for ColorSpace_RenderIntent with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ColorSpace_RenderIntent with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for ColorSpace_RenderIntent with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ColorSpace_RenderIntent with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ColorSpace_RenderIntent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorSpace_RenderIntent with @JavaLang.IsObject::{as_object}

///|
let f_color_space_render_intent__absolute : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$RenderIntent", b"ABSOLUTE", b"Landroid/graphics/ColorSpace$RenderIntent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.RenderIntent#ABSOLUTE>
pub fn ColorSpace_RenderIntent::get_absolute() -> ColorSpace_RenderIntent {
  match f_color_space_render_intent__absolute.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_RenderIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_RenderIntent::from_jobject(obj)
  }
}

///|
let f_color_space_render_intent__perceptual : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$RenderIntent", b"PERCEPTUAL", b"Landroid/graphics/ColorSpace$RenderIntent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.RenderIntent#PERCEPTUAL>
pub fn ColorSpace_RenderIntent::get_perceptual() -> ColorSpace_RenderIntent {
  match f_color_space_render_intent__perceptual.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_RenderIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_RenderIntent::from_jobject(obj)
  }
}

///|
let f_color_space_render_intent__relative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$RenderIntent", b"RELATIVE", b"Landroid/graphics/ColorSpace$RenderIntent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.RenderIntent#RELATIVE>
pub fn ColorSpace_RenderIntent::get_relative() -> ColorSpace_RenderIntent {
  match f_color_space_render_intent__relative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_RenderIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_RenderIntent::from_jobject(obj)
  }
}

///|
let f_color_space_render_intent__saturation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$RenderIntent", b"SATURATION", b"Landroid/graphics/ColorSpace$RenderIntent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.RenderIntent#SATURATION>
pub fn ColorSpace_RenderIntent::get_saturation() -> ColorSpace_RenderIntent {
  match f_color_space_render_intent__saturation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_RenderIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_RenderIntent::from_jobject(obj)
  }
}

///|
let m_color_space_render_intent__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$RenderIntent", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/ColorSpace$RenderIntent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.RenderIntent#valueOf(java.lang.String)>
pub fn ColorSpace_RenderIntent::value_of(
  name : String,
) -> ColorSpace_RenderIntent? {
  let args = m_color_space_render_intent__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_color_space_render_intent__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_color_space_render_intent__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ColorSpace_RenderIntent::from_jobject(obj))
  }
}

///|
let m_color_space_render_intent__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$RenderIntent", b"values", b"()[Landroid/graphics/ColorSpace$RenderIntent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.RenderIntent#values()>
pub fn ColorSpace_RenderIntent::values() -> @JniRuntime.JObjectArray[
  ColorSpace_RenderIntent,
]? {
  let value = m_color_space_render_intent__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorSpace_RenderIntent::cast(
  obj : T,
) -> ColorSpace_RenderIntent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ColorSpace_RenderIntent::name(self : ColorSpace_RenderIntent) -> String {
  let super_ : @JavaLang.Enum[ColorSpace_RenderIntent] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ColorSpace_RenderIntent::ordinal(
  self : ColorSpace_RenderIntent,
) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_RenderIntent] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ColorSpace_RenderIntent::to_string_(
  self : ColorSpace_RenderIntent,
) -> String {
  let super_ : @JavaLang.Enum[ColorSpace_RenderIntent] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ColorSpace_RenderIntent::equals(
  self : ColorSpace_RenderIntent,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ColorSpace_RenderIntent] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ColorSpace_RenderIntent::hash_code(
  self : ColorSpace_RenderIntent,
) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_RenderIntent] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ColorSpace_RenderIntent::clone(
  self : ColorSpace_RenderIntent,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ColorSpace_RenderIntent] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsColorSpace_RenderIntent] ColorSpace_RenderIntent::compare_to(
  self : ColorSpace_RenderIntent,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ColorSpace_RenderIntent] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_color_space_render_intent())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ColorSpace_RenderIntent::declaring_class(
  self : ColorSpace_RenderIntent,
) -> @JavaLang.Class[ColorSpace_RenderIntent] {
  let super_ : @JavaLang.Enum[ColorSpace_RenderIntent] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ColorSpace_RenderIntent::finalize(
  self : ColorSpace_RenderIntent,
) -> Unit {
  let super_ : @JavaLang.Enum[ColorSpace_RenderIntent] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
