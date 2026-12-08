///|
/// Class responsible for holding specifications for `Mesh` creations.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification>
/// java: android.graphics.MeshSpecification
pub struct MeshSpecification(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MeshSpecification with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MeshSpecification with fn from_jobject(obj) {
  MeshSpecification(obj)
}

///|
pub impl @JniRuntime.JavaObject for MeshSpecification with fn static_class_name() {
  Some(b"android/graphics/MeshSpecification")
}

///|
pub impl Eq for MeshSpecification with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MeshSpecification with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MeshSpecification with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MeshSpecification with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MeshSpecification with Eq::{equal, not_equal}

///|
pub extend MeshSpecification with Hash::{hash_combine, hash}

///|
pub extend MeshSpecification with Show::{output, to_string}

///|
pub impl @debug.Debug for MeshSpecification with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MeshSpecification",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MeshSpecification with @debug.Debug::{to_repr}

///|
pub(open) trait IsMeshSpecification {
  fn as_mesh_specification(Self) -> MeshSpecification
}

///|
pub impl IsMeshSpecification for MeshSpecification with fn as_mesh_specification(
  self,
) {
  self
}

///|
pub extend MeshSpecification with IsMeshSpecification::{as_mesh_specification}

///|
pub impl @JavaLang.IsObject for MeshSpecification with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MeshSpecification with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#ALPHA_TYPE_OPAQUE>
pub const MeshSpecification_ALPHA_TYPE_OPAQUE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#ALPHA_TYPE_PREMULTIPLIED>
pub const MeshSpecification_ALPHA_TYPE_PREMULTIPLIED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#ALPHA_TYPE_UNKNOWN>
pub const MeshSpecification_ALPHA_TYPE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#ALPHA_TYPE_UNPREMULTIPLIED>
pub const MeshSpecification_ALPHA_TYPE_UNPREMULTIPLIED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#TYPE_FLOAT>
pub const MeshSpecification_TYPE_FLOAT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#TYPE_FLOAT2>
pub const MeshSpecification_TYPE_FLOAT2 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#TYPE_FLOAT3>
pub const MeshSpecification_TYPE_FLOAT3 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#TYPE_FLOAT4>
pub const MeshSpecification_TYPE_FLOAT4 : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#TYPE_UBYTE4>
pub const MeshSpecification_TYPE_UBYTE4 : Int32 = 4

///|
let m_mesh_specification__make : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification", b"make", b"([Landroid/graphics/MeshSpecification$Attribute;I[Landroid/graphics/MeshSpecification$Varying;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/MeshSpecification;",
  true,
)

///|
/// Creates a `MeshSpecification` object for use within `Mesh`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#make(android.graphics.MeshSpecification.Attribute[],%20int,%20android.graphics.MeshSpecification.Varying[],%20java.lang.String,%20java.lang.String)>
pub fn MeshSpecification::make(
  attributes : @JniRuntime.JObjectArray[MeshSpecification_Attribute],
  vertex_stride : Int32,
  varyings : @JniRuntime.JObjectArray[MeshSpecification_Varying],
  vertex_shader : String,
  fragment_shader : String,
) -> MeshSpecification raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh_specification__make.borrow_args(5)
  let held0 = attributes.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, vertex_stride)
  let held2 = varyings.as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, vertex_shader)
  args.set_string(4, fragment_shader)
  let value = m_mesh_specification__make.invoke_static_obj(args)
  args.drop_locals()
  m_mesh_specification__make.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      MeshSpecification::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MeshSpecification::from_jobject(obj)
  }
}

///|
pub fn MeshSpecification::make_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh_specification__make_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification", b"make", b"([Landroid/graphics/MeshSpecification$Attribute;I[Landroid/graphics/MeshSpecification$Varying;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/ColorSpace;)Landroid/graphics/MeshSpecification;",
  true,
)

///|
/// Creates a `MeshSpecification` object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#make(android.graphics.MeshSpecification.Attribute[],%20int,%20android.graphics.MeshSpecification.Varying[],%20java.lang.String,%20java.lang.String,%20android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] MeshSpecification::make_color_space(
  attributes : @JniRuntime.JObjectArray[MeshSpecification_Attribute],
  vertex_stride : Int32,
  varyings : @JniRuntime.JObjectArray[MeshSpecification_Varying],
  vertex_shader : String,
  fragment_shader : String,
  color_space : T,
) -> MeshSpecification raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh_specification__make_color_space.borrow_args(6)
  let held0 = attributes.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, vertex_stride)
  let held2 = varyings.as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, vertex_shader)
  args.set_string(4, fragment_shader)
  let held5 = color_space.as_color_space().as_jobject()
  args.set_obj(5, held5)
  let value = m_mesh_specification__make_color_space.invoke_static_obj(args)
  args.drop_locals()
  m_mesh_specification__make_color_space.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      MeshSpecification::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MeshSpecification::from_jobject(obj)
  }
}

///|
pub fn MeshSpecification::make_color_space_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_mesh_specification__make_color_space_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/MeshSpecification", b"make", b"([Landroid/graphics/MeshSpecification$Attribute;I[Landroid/graphics/MeshSpecification$Varying;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/ColorSpace;I)Landroid/graphics/MeshSpecification;",
  true,
)

///|
/// Creates a `MeshSpecification` object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/MeshSpecification#make(android.graphics.MeshSpecification.Attribute[],%20int,%20android.graphics.MeshSpecification.Varying[],%20java.lang.String,%20java.lang.String,%20android.graphics.ColorSpace,%20int)>
pub fn[T : IsColorSpace] MeshSpecification::make_color_space_int(
  attributes : @JniRuntime.JObjectArray[MeshSpecification_Attribute],
  vertex_stride : Int32,
  varyings : @JniRuntime.JObjectArray[MeshSpecification_Varying],
  vertex_shader : String,
  fragment_shader : String,
  color_space : T,
  alpha_type : Int32,
) -> MeshSpecification raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_mesh_specification__make_color_space_int.borrow_args(7)
  let held0 = attributes.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, vertex_stride)
  let held2 = varyings.as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, vertex_shader)
  args.set_string(4, fragment_shader)
  let held5 = color_space.as_color_space().as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, alpha_type)
  let value = m_mesh_specification__make_color_space_int.invoke_static_obj(args)
  args.drop_locals()
  m_mesh_specification__make_color_space_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      MeshSpecification::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MeshSpecification::from_jobject(obj)
  }
}

///|
pub fn MeshSpecification::make_color_space_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MeshSpecification::cast(
  obj : T,
) -> MeshSpecification? {
  @JniRuntime.cast(obj.as_jobject())
}
