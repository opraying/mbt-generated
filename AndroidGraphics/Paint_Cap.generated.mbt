///|
/// The Cap specifies the treatment for the beginning and ending of stroked lines and paths.
/// signature: Ljava/lang/Enum<Landroid/graphics/Paint$Cap;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Cap>
/// java: android.graphics.Paint$Cap
pub struct Paint_Cap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Paint_Cap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Paint_Cap with fn from_jobject(obj) {
  Paint_Cap(obj)
}

///|
pub impl @JniRuntime.JavaObject for Paint_Cap with fn static_class_name() {
  Some(b"android/graphics/Paint$Cap")
}

///|
pub impl Eq for Paint_Cap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Paint_Cap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Paint_Cap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Paint_Cap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Paint_Cap with Eq::{equal, not_equal}

///|
pub extend Paint_Cap with Hash::{hash_combine, hash}

///|
pub extend Paint_Cap with Show::{output, to_string}

///|
pub impl @debug.Debug for Paint_Cap with fn to_repr(self) {
  @debug.Repr::opaque_("Paint_Cap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Paint_Cap with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaint_Cap {
  fn as_paint_cap(Self) -> Paint_Cap
}

///|
pub impl IsPaint_Cap for Paint_Cap with fn as_paint_cap(self) {
  self
}

///|
pub extend Paint_Cap with IsPaint_Cap::{as_paint_cap}

///|
pub impl @JavaIo.IsSerializable for Paint_Cap with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Paint_Cap with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Paint_Cap with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Paint_Cap with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Paint_Cap with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Paint_Cap with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Paint_Cap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Paint_Cap with @JavaLang.IsObject::{as_object}

///|
let f_paint_cap__butt : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$Cap", b"BUTT", b"Landroid/graphics/Paint$Cap;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Cap#BUTT>
pub fn Paint_Cap::get_butt() -> Paint_Cap {
  match f_paint_cap__butt.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Paint_Cap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Paint_Cap::from_jobject(obj)
  }
}

///|
let f_paint_cap__round : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$Cap", b"ROUND", b"Landroid/graphics/Paint$Cap;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Cap#ROUND>
pub fn Paint_Cap::get_round() -> Paint_Cap {
  match f_paint_cap__round.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Paint_Cap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Paint_Cap::from_jobject(obj)
  }
}

///|
let f_paint_cap__square : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$Cap", b"SQUARE", b"Landroid/graphics/Paint$Cap;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Cap#SQUARE>
pub fn Paint_Cap::get_square() -> Paint_Cap {
  match f_paint_cap__square.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Paint_Cap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Paint_Cap::from_jobject(obj)
  }
}

///|
let m_paint_cap__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$Cap", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Paint$Cap;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Cap#valueOf(java.lang.String)>
pub fn Paint_Cap::value_of(name : String) -> Paint_Cap? {
  let args = m_paint_cap__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_paint_cap__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_paint_cap__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Paint_Cap::from_jobject(obj))
  }
}

///|
let m_paint_cap__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$Cap", b"values", b"()[Landroid/graphics/Paint$Cap;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Cap#values()>
pub fn Paint_Cap::values() -> @JniRuntime.JObjectArray[Paint_Cap]? {
  let value = m_paint_cap__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Paint_Cap::cast(obj : T) -> Paint_Cap? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Paint_Cap::name(self : Paint_Cap) -> String {
  let super_ : @JavaLang.Enum[Paint_Cap] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Paint_Cap::ordinal(self : Paint_Cap) -> Int32 {
  let super_ : @JavaLang.Enum[Paint_Cap] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Paint_Cap::to_string_(self : Paint_Cap) -> String {
  let super_ : @JavaLang.Enum[Paint_Cap] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Paint_Cap::equals(
  self : Paint_Cap,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Paint_Cap] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Paint_Cap::hash_code(self : Paint_Cap) -> Int32 {
  let super_ : @JavaLang.Enum[Paint_Cap] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Paint_Cap::clone(
  self : Paint_Cap,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Paint_Cap] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsPaint_Cap] Paint_Cap::compare_to(self : Paint_Cap, o : T) -> Int32 {
  let super_ : @JavaLang.Enum[Paint_Cap] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(o.as_paint_cap())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Paint_Cap::declaring_class(
  self : Paint_Cap,
) -> @JavaLang.Class[Paint_Cap] {
  let super_ : @JavaLang.Enum[Paint_Cap] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Paint_Cap::finalize(self : Paint_Cap) -> Unit {
  let super_ : @JavaLang.Enum[Paint_Cap] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
