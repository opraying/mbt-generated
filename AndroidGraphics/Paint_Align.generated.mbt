///|
/// Align specifies how drawText aligns its text relative to the [x,y] coordinates.
/// signature: Ljava/lang/Enum<Landroid/graphics/Paint$Align;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Align>
/// java: android.graphics.Paint$Align
pub struct Paint_Align(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Paint_Align with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Paint_Align with fn from_jobject(obj) {
  Paint_Align(obj)
}

///|
pub impl @JniRuntime.JavaObject for Paint_Align with fn static_class_name() {
  Some(b"android/graphics/Paint$Align")
}

///|
pub impl Eq for Paint_Align with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Paint_Align with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Paint_Align with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Paint_Align with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Paint_Align with Eq::{equal, not_equal}

///|
pub extend Paint_Align with Hash::{hash_combine, hash}

///|
pub extend Paint_Align with Show::{output, to_string}

///|
pub impl @debug.Debug for Paint_Align with fn to_repr(self) {
  @debug.Repr::opaque_("Paint_Align", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Paint_Align with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaint_Align {
  fn as_paint_align(Self) -> Paint_Align
}

///|
pub impl IsPaint_Align for Paint_Align with fn as_paint_align(self) {
  self
}

///|
pub extend Paint_Align with IsPaint_Align::{as_paint_align}

///|
pub impl @JavaIo.IsSerializable for Paint_Align with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Paint_Align with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Paint_Align with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Paint_Align with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Paint_Align with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Paint_Align with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Paint_Align with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Paint_Align with @JavaLang.IsObject::{as_object}

///|
let f_paint_align__center : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$Align", b"CENTER", b"Landroid/graphics/Paint$Align;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Align#CENTER>
pub fn Paint_Align::get_center() -> Paint_Align {
  match f_paint_align__center.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Paint_Align::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Paint_Align::from_jobject(obj)
  }
}

///|
let f_paint_align__left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$Align", b"LEFT", b"Landroid/graphics/Paint$Align;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Align#LEFT>
pub fn Paint_Align::get_left() -> Paint_Align {
  match f_paint_align__left.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Paint_Align::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Paint_Align::from_jobject(obj)
  }
}

///|
let f_paint_align__right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$Align", b"RIGHT", b"Landroid/graphics/Paint$Align;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Align#RIGHT>
pub fn Paint_Align::get_right() -> Paint_Align {
  match f_paint_align__right.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Paint_Align::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Paint_Align::from_jobject(obj)
  }
}

///|
let m_paint_align__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$Align", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Paint$Align;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Align#valueOf(java.lang.String)>
pub fn Paint_Align::value_of(name : String) -> Paint_Align? {
  let args = m_paint_align__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_paint_align__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_paint_align__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Paint_Align::from_jobject(obj))
  }
}

///|
let m_paint_align__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$Align", b"values", b"()[Landroid/graphics/Paint$Align;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Align#values()>
pub fn Paint_Align::values() -> @JniRuntime.JObjectArray[Paint_Align]? {
  let value = m_paint_align__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Paint_Align::cast(obj : T) -> Paint_Align? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Paint_Align::name(self : Paint_Align) -> String {
  let super_ : @JavaLang.Enum[Paint_Align] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Paint_Align::ordinal(self : Paint_Align) -> Int32 {
  let super_ : @JavaLang.Enum[Paint_Align] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Paint_Align::to_string_(self : Paint_Align) -> String {
  let super_ : @JavaLang.Enum[Paint_Align] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Paint_Align::equals(
  self : Paint_Align,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Paint_Align] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Paint_Align::hash_code(self : Paint_Align) -> Int32 {
  let super_ : @JavaLang.Enum[Paint_Align] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Paint_Align::clone(
  self : Paint_Align,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Paint_Align] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsPaint_Align] Paint_Align::compare_to(
  self : Paint_Align,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Paint_Align] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_paint_align())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Paint_Align::declaring_class(
  self : Paint_Align,
) -> @JavaLang.Class[Paint_Align] {
  let super_ : @JavaLang.Enum[Paint_Align] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Paint_Align::finalize(self : Paint_Align) -> Unit {
  let super_ : @JavaLang.Enum[Paint_Align] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
