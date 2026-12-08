///|
/// signature: Ljava/lang/Enum<Landroid/graphics/Canvas$VertexMode;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.VertexMode>
/// java: android.graphics.Canvas$VertexMode
pub struct Canvas_VertexMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Canvas_VertexMode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Canvas_VertexMode with fn from_jobject(obj) {
  Canvas_VertexMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for Canvas_VertexMode with fn static_class_name() {
  Some(b"android/graphics/Canvas$VertexMode")
}

///|
pub impl Eq for Canvas_VertexMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Canvas_VertexMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Canvas_VertexMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Canvas_VertexMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Canvas_VertexMode with Eq::{equal, not_equal}

///|
pub extend Canvas_VertexMode with Hash::{hash_combine, hash}

///|
pub extend Canvas_VertexMode with Show::{output, to_string}

///|
pub impl @debug.Debug for Canvas_VertexMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Canvas_VertexMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Canvas_VertexMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsCanvas_VertexMode {
  fn as_canvas_vertex_mode(Self) -> Canvas_VertexMode
}

///|
pub impl IsCanvas_VertexMode for Canvas_VertexMode with fn as_canvas_vertex_mode(
  self,
) {
  self
}

///|
pub extend Canvas_VertexMode with IsCanvas_VertexMode::{as_canvas_vertex_mode}

///|
pub impl @JavaIo.IsSerializable for Canvas_VertexMode with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Canvas_VertexMode with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Canvas_VertexMode with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Canvas_VertexMode with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Canvas_VertexMode with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Canvas_VertexMode with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Canvas_VertexMode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Canvas_VertexMode with @JavaLang.IsObject::{as_object}

///|
let f_canvas_vertex_mode__triangles : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Canvas$VertexMode", b"TRIANGLES", b"Landroid/graphics/Canvas$VertexMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.VertexMode#TRIANGLES>
pub fn Canvas_VertexMode::get_triangles() -> Canvas_VertexMode {
  match f_canvas_vertex_mode__triangles.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Canvas_VertexMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Canvas_VertexMode::from_jobject(obj)
  }
}

///|
let f_canvas_vertex_mode__triangle_fan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Canvas$VertexMode", b"TRIANGLE_FAN", b"Landroid/graphics/Canvas$VertexMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.VertexMode#TRIANGLE_FAN>
pub fn Canvas_VertexMode::get_triangle_fan() -> Canvas_VertexMode {
  match f_canvas_vertex_mode__triangle_fan.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Canvas_VertexMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Canvas_VertexMode::from_jobject(obj)
  }
}

///|
let f_canvas_vertex_mode__triangle_strip : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Canvas$VertexMode", b"TRIANGLE_STRIP", b"Landroid/graphics/Canvas$VertexMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.VertexMode#TRIANGLE_STRIP>
pub fn Canvas_VertexMode::get_triangle_strip() -> Canvas_VertexMode {
  match f_canvas_vertex_mode__triangle_strip.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Canvas_VertexMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Canvas_VertexMode::from_jobject(obj)
  }
}

///|
let m_canvas_vertex_mode__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas$VertexMode", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Canvas$VertexMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.VertexMode#valueOf(java.lang.String)>
pub fn Canvas_VertexMode::value_of(name : String) -> Canvas_VertexMode? {
  let args = m_canvas_vertex_mode__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_canvas_vertex_mode__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_canvas_vertex_mode__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Canvas_VertexMode::from_jobject(obj))
  }
}

///|
let m_canvas_vertex_mode__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas$VertexMode", b"values", b"()[Landroid/graphics/Canvas$VertexMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas.VertexMode#values()>
pub fn Canvas_VertexMode::values() -> @JniRuntime.JObjectArray[
  Canvas_VertexMode,
]? {
  let value = m_canvas_vertex_mode__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Canvas_VertexMode::cast(
  obj : T,
) -> Canvas_VertexMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Canvas_VertexMode::name(self : Canvas_VertexMode) -> String {
  let super_ : @JavaLang.Enum[Canvas_VertexMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Canvas_VertexMode::ordinal(self : Canvas_VertexMode) -> Int32 {
  let super_ : @JavaLang.Enum[Canvas_VertexMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Canvas_VertexMode::to_string_(self : Canvas_VertexMode) -> String {
  let super_ : @JavaLang.Enum[Canvas_VertexMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Canvas_VertexMode::equals(
  self : Canvas_VertexMode,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Canvas_VertexMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Canvas_VertexMode::hash_code(self : Canvas_VertexMode) -> Int32 {
  let super_ : @JavaLang.Enum[Canvas_VertexMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Canvas_VertexMode::clone(
  self : Canvas_VertexMode,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Canvas_VertexMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsCanvas_VertexMode] Canvas_VertexMode::compare_to(
  self : Canvas_VertexMode,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Canvas_VertexMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_canvas_vertex_mode())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Canvas_VertexMode::declaring_class(
  self : Canvas_VertexMode,
) -> @JavaLang.Class[Canvas_VertexMode] {
  let super_ : @JavaLang.Enum[Canvas_VertexMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Canvas_VertexMode::finalize(self : Canvas_VertexMode) -> Unit {
  let super_ : @JavaLang.Enum[Canvas_VertexMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
