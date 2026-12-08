///|
/// Constant values used as parameters to `quickReject()` calls.
/// signature: Ljava/lang/Enum<Landroid/graphics/Canvas$EdgeType;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.EdgeType>
/// java: android.graphics.Canvas$EdgeType
pub struct Canvas_EdgeType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Canvas_EdgeType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Canvas_EdgeType with fn from_jobject(obj) {
  Canvas_EdgeType(obj)
}

///|
pub impl @JniRuntime.JavaObject for Canvas_EdgeType with fn static_class_name() {
  Some(b"android/graphics/Canvas$EdgeType")
}

///|
pub impl Eq for Canvas_EdgeType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Canvas_EdgeType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Canvas_EdgeType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Canvas_EdgeType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Canvas_EdgeType with Eq::{equal, not_equal}

///|
pub extend Canvas_EdgeType with Hash::{hash_combine, hash}

///|
pub extend Canvas_EdgeType with Show::{output, to_string}

///|
pub impl @debug.Debug for Canvas_EdgeType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Canvas_EdgeType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Canvas_EdgeType with @debug.Debug::{to_repr}

///|
pub(open) trait IsCanvas_EdgeType {
  fn as_canvas_edge_type(Self) -> Canvas_EdgeType
}

///|
pub impl IsCanvas_EdgeType for Canvas_EdgeType with fn as_canvas_edge_type(self) {
  self
}

///|
pub extend Canvas_EdgeType with IsCanvas_EdgeType::{as_canvas_edge_type}

///|
pub impl @JavaIo.IsSerializable for Canvas_EdgeType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Canvas_EdgeType with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Canvas_EdgeType with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Canvas_EdgeType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Canvas_EdgeType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Canvas_EdgeType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Canvas_EdgeType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Canvas_EdgeType with @JavaLang.IsObject::{as_object}

///|
let f_canvas_edge_type__aa : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Canvas$EdgeType", b"AA", b"Landroid/graphics/Canvas$EdgeType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.EdgeType#AA>
pub fn Canvas_EdgeType::get_aa() -> Canvas_EdgeType {
  match f_canvas_edge_type__aa.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Canvas_EdgeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Canvas_EdgeType::from_jobject(obj)
  }
}

///|
let f_canvas_edge_type__bw : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Canvas$EdgeType", b"BW", b"Landroid/graphics/Canvas$EdgeType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.EdgeType#BW>
pub fn Canvas_EdgeType::get_bw() -> Canvas_EdgeType {
  match f_canvas_edge_type__bw.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Canvas_EdgeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Canvas_EdgeType::from_jobject(obj)
  }
}

///|
let m_canvas_edge_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas$EdgeType", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Canvas$EdgeType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.EdgeType#valueOf(java.lang.String)>
pub fn Canvas_EdgeType::value_of(name : String) -> Canvas_EdgeType? {
  let args = m_canvas_edge_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_canvas_edge_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_canvas_edge_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Canvas_EdgeType::from_jobject(obj))
  }
}

///|
let m_canvas_edge_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas$EdgeType", b"values", b"()[Landroid/graphics/Canvas$EdgeType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.EdgeType#values()>
pub fn Canvas_EdgeType::values() -> @JniRuntime.JObjectArray[Canvas_EdgeType]? {
  let value = m_canvas_edge_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Canvas_EdgeType::cast(
  obj : T,
) -> Canvas_EdgeType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Canvas_EdgeType::name(self : Canvas_EdgeType) -> String {
  let super_ : @JavaLang.Enum[Canvas_EdgeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Canvas_EdgeType::ordinal(self : Canvas_EdgeType) -> Int32 {
  let super_ : @JavaLang.Enum[Canvas_EdgeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Canvas_EdgeType::to_string_(self : Canvas_EdgeType) -> String {
  let super_ : @JavaLang.Enum[Canvas_EdgeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Canvas_EdgeType::equals(
  self : Canvas_EdgeType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Canvas_EdgeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Canvas_EdgeType::hash_code(self : Canvas_EdgeType) -> Int32 {
  let super_ : @JavaLang.Enum[Canvas_EdgeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Canvas_EdgeType::clone(
  self : Canvas_EdgeType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Canvas_EdgeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsCanvas_EdgeType] Canvas_EdgeType::compare_to(
  self : Canvas_EdgeType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Canvas_EdgeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_canvas_edge_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Canvas_EdgeType::declaring_class(
  self : Canvas_EdgeType,
) -> @JavaLang.Class[Canvas_EdgeType] {
  let super_ : @JavaLang.Enum[Canvas_EdgeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Canvas_EdgeType::finalize(self : Canvas_EdgeType) -> Unit {
  let super_ : @JavaLang.Enum[Canvas_EdgeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
