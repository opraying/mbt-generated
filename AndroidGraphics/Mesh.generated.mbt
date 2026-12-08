///|
/// Class representing a mesh object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh>
/// java: android.graphics.Mesh
pub struct Mesh(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Mesh with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Mesh with fn from_jobject(obj) {
  Mesh(obj)
}

///|
pub impl @JniRuntime.JavaObject for Mesh with fn static_class_name() {
  Some(b"android/graphics/Mesh")
}

///|
pub impl Eq for Mesh with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Mesh with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Mesh with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Mesh with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Mesh with Eq::{equal, not_equal}

///|
pub extend Mesh with Hash::{hash_combine, hash}

///|
pub extend Mesh with Show::{output, to_string}

///|
pub impl @debug.Debug for Mesh with fn to_repr(self) {
  @debug.Repr::opaque_("Mesh", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Mesh with @debug.Debug::{to_repr}

///|
pub(open) trait IsMesh {
  fn as_mesh(Self) -> Mesh
}

///|
pub impl IsMesh for Mesh with fn as_mesh(self) {
  self
}

///|
pub extend Mesh with IsMesh::{as_mesh}

///|
pub impl @JavaLang.IsObject for Mesh with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Mesh with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#TRIANGLES>
pub const Mesh_TRIANGLES : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#TRIANGLE_STRIP>
pub const Mesh_TRIANGLE_STRIP : Int32 = 1

///|
let m_mesh__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"<init>", b"(Landroid/graphics/MeshSpecification;ILjava/nio/Buffer;ILandroid/graphics/RectF;)V",
  false,
)

///|
/// Constructor for a non-indexed Mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#Mesh(android.graphics.MeshSpecification,%20int,%20java.nio.Buffer,%20int,%20android.graphics.RectF)>
pub fn[T0 : IsMeshSpecification, T2 : @JavaNio.IsBuffer, T4 : IsRectF] Mesh::new(
  mesh_spec : T0,
  mode : Int32,
  vertex_buffer : T2,
  vertex_count : Int32,
  bounds : T4,
) -> Mesh raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__new.borrow_args(5)
  let held0 = mesh_spec.as_mesh_specification().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode)
  let held2 = vertex_buffer.as_buffer().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, vertex_count)
  let held4 = bounds.as_rect_f().as_jobject()
  args.set_obj(4, held4)
  let made = m_mesh__new.invoke_new(args)
  m_mesh__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => Mesh::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Mesh::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Mesh::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__new_short_buffer_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"<init>", b"(Landroid/graphics/MeshSpecification;ILjava/nio/Buffer;ILjava/nio/ShortBuffer;Landroid/graphics/RectF;)V",
  false,
)

///|
/// Constructor for an indexed Mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#Mesh(android.graphics.MeshSpecification,%20int,%20java.nio.Buffer,%20int,%20java.nio.ShortBuffer,%20android.graphics.RectF)>
pub fn[
  T0 : IsMeshSpecification,
  T2 : @JavaNio.IsBuffer,
  T4 : @JavaNio.IsShortBuffer,
  T5 : IsRectF,
] Mesh::new_short_buffer_rect_f(
  mesh_spec : T0,
  mode : Int32,
  vertex_buffer : T2,
  vertex_count : Int32,
  index_buffer : T4,
  bounds : T5,
) -> Mesh raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__new_short_buffer_rect_f.borrow_args(6)
  let held0 = mesh_spec.as_mesh_specification().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode)
  let held2 = vertex_buffer.as_buffer().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, vertex_count)
  let held4 = index_buffer.as_short_buffer().as_jobject()
  args.set_obj(4, held4)
  let held5 = bounds.as_rect_f().as_jobject()
  args.set_obj(5, held5)
  let made = m_mesh__new_short_buffer_rect_f.invoke_new(args)
  m_mesh__new_short_buffer_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => Mesh::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Mesh::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Mesh::new_short_buffer_rect_f_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_color_uniform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setColorUniform", b"(Ljava/lang/String;Landroid/graphics/Color;)V",
  false,
)

///|
/// Sets the uniform color value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setColorUniform(java.lang.String,%20android.graphics.Color)>
pub fn[T : IsColor] Mesh::set_color_uniform(
  self : Mesh,
  uniform_name : String,
  color : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_color_uniform.borrow_args(2)
  args.set_string(0, uniform_name)
  let held1 = color.as_color().as_jobject()
  args.set_obj(1, held1)
  m_mesh__set_color_uniform.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_color_uniform.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn Mesh::set_color_uniform_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_color_uniform_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setColorUniform", b"(Ljava/lang/String;I)V", false,
)

///|
/// Sets the uniform color value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setColorUniform(java.lang.String,%20int)>
pub fn Mesh::set_color_uniform_int(
  self : Mesh,
  uniform_name : String,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_color_uniform_int.borrow_args(2)
  args.set_string(0, uniform_name)
  args.set_i32(1, color)
  m_mesh__set_color_uniform_int.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_color_uniform_int.release_args()
}

///|
pub fn Mesh::set_color_uniform_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_color_uniform_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setColorUniform", b"(Ljava/lang/String;J)V", false,
)

///|
/// Sets the uniform color value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setColorUniform(java.lang.String,%20long)>
pub fn Mesh::set_color_uniform_long(
  self : Mesh,
  uniform_name : String,
  color : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_color_uniform_long.borrow_args(2)
  args.set_string(0, uniform_name)
  args.set_i64(1, color)
  m_mesh__set_color_uniform_long.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_color_uniform_long.release_args()
}

///|
pub fn Mesh::set_color_uniform_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_float_uniform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setFloatUniform", b"(Ljava/lang/String;[F)V", false,
)

///|
/// Sets the uniform value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setFloatUniform(java.lang.String,%20float[])>
pub fn Mesh::set_float_uniform(
  self : Mesh,
  uniform_name : String,
  values : @JniRuntime.JFloatArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_float_uniform.borrow_args(2)
  args.set_string(0, uniform_name)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  m_mesh__set_float_uniform.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_float_uniform.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn Mesh::set_float_uniform_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_float_uniform_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setFloatUniform", b"(Ljava/lang/String;F)V", false,
)

///|
/// Sets the uniform value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setFloatUniform(java.lang.String,%20float)>
pub fn Mesh::set_float_uniform_float(
  self : Mesh,
  uniform_name : String,
  value : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_float_uniform_float.borrow_args(2)
  args.set_string(0, uniform_name)
  args.set_f32(1, value)
  m_mesh__set_float_uniform_float.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_float_uniform_float.release_args()
}

///|
pub fn Mesh::set_float_uniform_float_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_float_uniform_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setFloatUniform", b"(Ljava/lang/String;FF)V", false,
)

///|
/// Sets the uniform value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setFloatUniform(java.lang.String,%20float,%20float)>
pub fn Mesh::set_float_uniform_float_float(
  self : Mesh,
  uniform_name : String,
  value1 : Float,
  value2 : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_float_uniform_float_float.borrow_args(3)
  args.set_string(0, uniform_name)
  args.set_f32(1, value1)
  args.set_f32(2, value2)
  m_mesh__set_float_uniform_float_float.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_float_uniform_float_float.release_args()
}

///|
pub fn Mesh::set_float_uniform_float_float_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_float_uniform_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setFloatUniform", b"(Ljava/lang/String;FFF)V", false,
)

///|
/// Sets the uniform value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setFloatUniform(java.lang.String,%20float,%20float,%20float)>
pub fn Mesh::set_float_uniform_float_float_float(
  self : Mesh,
  uniform_name : String,
  value1 : Float,
  value2 : Float,
  value3 : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_float_uniform_float_float_float.borrow_args(4)
  args.set_string(0, uniform_name)
  args.set_f32(1, value1)
  args.set_f32(2, value2)
  args.set_f32(3, value3)
  m_mesh__set_float_uniform_float_float_float.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_float_uniform_float_float_float.release_args()
}

///|
pub fn Mesh::set_float_uniform_float_float_float_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_float_uniform_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setFloatUniform", b"(Ljava/lang/String;FFFF)V", false,
)

///|
/// Sets the uniform value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setFloatUniform(java.lang.String,%20float,%20float,%20float,%20float)>
pub fn Mesh::set_float_uniform_float_float_float_float(
  self : Mesh,
  uniform_name : String,
  value1 : Float,
  value2 : Float,
  value3 : Float,
  value4 : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_float_uniform_float_float_float_float.borrow_args(5)
  args.set_string(0, uniform_name)
  args.set_f32(1, value1)
  args.set_f32(2, value2)
  args.set_f32(3, value3)
  args.set_f32(4, value4)
  m_mesh__set_float_uniform_float_float_float_float.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_float_uniform_float_float_float_float.release_args()
}

///|
pub fn Mesh::set_float_uniform_float_float_float_float_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_int_uniform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setIntUniform", b"(Ljava/lang/String;[I)V", false,
)

///|
/// Sets the uniform value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setIntUniform(java.lang.String,%20int[])>
pub fn Mesh::set_int_uniform(
  self : Mesh,
  uniform_name : String,
  values : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_int_uniform.borrow_args(2)
  args.set_string(0, uniform_name)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  m_mesh__set_int_uniform.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_int_uniform.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn Mesh::set_int_uniform_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_int_uniform_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setIntUniform", b"(Ljava/lang/String;I)V", false,
)

///|
/// Sets the uniform value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setIntUniform(java.lang.String,%20int)>
pub fn Mesh::set_int_uniform_int(
  self : Mesh,
  uniform_name : String,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_int_uniform_int.borrow_args(2)
  args.set_string(0, uniform_name)
  args.set_i32(1, value)
  m_mesh__set_int_uniform_int.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_int_uniform_int.release_args()
}

///|
pub fn Mesh::set_int_uniform_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_int_uniform_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setIntUniform", b"(Ljava/lang/String;II)V", false,
)

///|
/// Sets the uniform value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setIntUniform(java.lang.String,%20int,%20int)>
pub fn Mesh::set_int_uniform_int_int(
  self : Mesh,
  uniform_name : String,
  value1 : Int32,
  value2 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_int_uniform_int_int.borrow_args(3)
  args.set_string(0, uniform_name)
  args.set_i32(1, value1)
  args.set_i32(2, value2)
  m_mesh__set_int_uniform_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_int_uniform_int_int.release_args()
}

///|
pub fn Mesh::set_int_uniform_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_int_uniform_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setIntUniform", b"(Ljava/lang/String;III)V", false,
)

///|
/// Sets the uniform value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setIntUniform(java.lang.String,%20int,%20int,%20int)>
pub fn Mesh::set_int_uniform_int_int_int(
  self : Mesh,
  uniform_name : String,
  value1 : Int32,
  value2 : Int32,
  value3 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_int_uniform_int_int_int.borrow_args(4)
  args.set_string(0, uniform_name)
  args.set_i32(1, value1)
  args.set_i32(2, value2)
  args.set_i32(3, value3)
  m_mesh__set_int_uniform_int_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_int_uniform_int_int_int.release_args()
}

///|
pub fn Mesh::set_int_uniform_int_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh__set_int_uniform_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Mesh", b"setIntUniform", b"(Ljava/lang/String;IIII)V", false,
)

///|
/// Sets the uniform value corresponding to the shader assigned to the mesh.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Mesh#setIntUniform(java.lang.String,%20int,%20int,%20int,%20int)>
pub fn Mesh::set_int_uniform_int_int_int_int(
  self : Mesh,
  uniform_name : String,
  value1 : Int32,
  value2 : Int32,
  value3 : Int32,
  value4 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh__set_int_uniform_int_int_int_int.borrow_args(5)
  args.set_string(0, uniform_name)
  args.set_i32(1, value1)
  args.set_i32(2, value2)
  args.set_i32(3, value3)
  args.set_i32(4, value4)
  m_mesh__set_int_uniform_int_int_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_mesh__set_int_uniform_int_int_int_int.release_args()
}

///|
pub fn Mesh::set_int_uniform_int_int_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Mesh::cast(obj : T) -> Mesh? {
  @JniRuntime.cast(obj.as_jobject())
}
