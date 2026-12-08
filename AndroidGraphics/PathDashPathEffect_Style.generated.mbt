///|
/// signature: Ljava/lang/Enum<Landroid/graphics/PathDashPathEffect$Style;>;
/// Docs: <https://developer.android.com/reference/android/graphics/PathDashPathEffect.Style>
/// java: android.graphics.PathDashPathEffect$Style
pub struct PathDashPathEffect_Style(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathDashPathEffect_Style with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathDashPathEffect_Style with fn from_jobject(
  obj,
) {
  PathDashPathEffect_Style(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathDashPathEffect_Style with fn static_class_name() {
  Some(b"android/graphics/PathDashPathEffect$Style")
}

///|
pub impl Eq for PathDashPathEffect_Style with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathDashPathEffect_Style with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathDashPathEffect_Style with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathDashPathEffect_Style with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathDashPathEffect_Style with Eq::{equal, not_equal}

///|
pub extend PathDashPathEffect_Style with Hash::{hash_combine, hash}

///|
pub extend PathDashPathEffect_Style with Show::{output, to_string}

///|
pub impl @debug.Debug for PathDashPathEffect_Style with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PathDashPathEffect_Style",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PathDashPathEffect_Style with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathDashPathEffect_Style {
  fn as_path_dash_path_effect_style(Self) -> PathDashPathEffect_Style
}

///|
pub impl IsPathDashPathEffect_Style for PathDashPathEffect_Style with fn as_path_dash_path_effect_style(
  self,
) {
  self
}

///|
pub extend PathDashPathEffect_Style with IsPathDashPathEffect_Style::{
  as_path_dash_path_effect_style,
}

///|
pub impl @JavaIo.IsSerializable for PathDashPathEffect_Style with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PathDashPathEffect_Style with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for PathDashPathEffect_Style with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend PathDashPathEffect_Style with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for PathDashPathEffect_Style with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend PathDashPathEffect_Style with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for PathDashPathEffect_Style with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathDashPathEffect_Style with @JavaLang.IsObject::{as_object}

///|
let f_path_dash_path_effect_style__morph : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PathDashPathEffect$Style", b"MORPH", b"Landroid/graphics/PathDashPathEffect$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathDashPathEffect.Style#MORPH>
pub fn PathDashPathEffect_Style::get_morph() -> PathDashPathEffect_Style {
  match f_path_dash_path_effect_style__morph.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PathDashPathEffect_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PathDashPathEffect_Style::from_jobject(obj)
  }
}

///|
let f_path_dash_path_effect_style__rotate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PathDashPathEffect$Style", b"ROTATE", b"Landroid/graphics/PathDashPathEffect$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathDashPathEffect.Style#ROTATE>
pub fn PathDashPathEffect_Style::get_rotate() -> PathDashPathEffect_Style {
  match f_path_dash_path_effect_style__rotate.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PathDashPathEffect_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PathDashPathEffect_Style::from_jobject(obj)
  }
}

///|
let f_path_dash_path_effect_style__translate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/PathDashPathEffect$Style", b"TRANSLATE", b"Landroid/graphics/PathDashPathEffect$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathDashPathEffect.Style#TRANSLATE>
pub fn PathDashPathEffect_Style::get_translate() -> PathDashPathEffect_Style {
  match f_path_dash_path_effect_style__translate.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PathDashPathEffect_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PathDashPathEffect_Style::from_jobject(obj)
  }
}

///|
let m_path_dash_path_effect_style__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathDashPathEffect$Style", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/PathDashPathEffect$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathDashPathEffect.Style#valueOf(java.lang.String)>
pub fn PathDashPathEffect_Style::value_of(
  name : String,
) -> PathDashPathEffect_Style? {
  let args = m_path_dash_path_effect_style__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_path_dash_path_effect_style__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_path_dash_path_effect_style__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(PathDashPathEffect_Style::from_jobject(obj))
  }
}

///|
let m_path_dash_path_effect_style__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathDashPathEffect$Style", b"values", b"()[Landroid/graphics/PathDashPathEffect$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathDashPathEffect.Style#values()>
pub fn PathDashPathEffect_Style::values() -> @JniRuntime.JObjectArray[
  PathDashPathEffect_Style,
]? {
  let value = m_path_dash_path_effect_style__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PathDashPathEffect_Style::cast(
  obj : T,
) -> PathDashPathEffect_Style? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn PathDashPathEffect_Style::name(
  self : PathDashPathEffect_Style,
) -> String {
  let super_ : @JavaLang.Enum[PathDashPathEffect_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn PathDashPathEffect_Style::ordinal(
  self : PathDashPathEffect_Style,
) -> Int32 {
  let super_ : @JavaLang.Enum[PathDashPathEffect_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn PathDashPathEffect_Style::to_string_(
  self : PathDashPathEffect_Style,
) -> String {
  let super_ : @JavaLang.Enum[PathDashPathEffect_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PathDashPathEffect_Style::equals(
  self : PathDashPathEffect_Style,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[PathDashPathEffect_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn PathDashPathEffect_Style::hash_code(
  self : PathDashPathEffect_Style,
) -> Int32 {
  let super_ : @JavaLang.Enum[PathDashPathEffect_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn PathDashPathEffect_Style::clone(
  self : PathDashPathEffect_Style,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[PathDashPathEffect_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsPathDashPathEffect_Style] PathDashPathEffect_Style::compare_to(
  self : PathDashPathEffect_Style,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[PathDashPathEffect_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_path_dash_path_effect_style())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn PathDashPathEffect_Style::declaring_class(
  self : PathDashPathEffect_Style,
) -> @JavaLang.Class[PathDashPathEffect_Style] {
  let super_ : @JavaLang.Enum[PathDashPathEffect_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn PathDashPathEffect_Style::finalize(
  self : PathDashPathEffect_Style,
) -> Unit {
  let super_ : @JavaLang.Enum[PathDashPathEffect_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
