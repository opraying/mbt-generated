///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList.Program>
/// java: androidx.wear.watchface.Gles2TexturedTriangleList$Program
pub struct Gles2TexturedTriangleList_Program(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Gles2TexturedTriangleList_Program with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Gles2TexturedTriangleList_Program with fn from_jobject(
  obj,
) {
  Gles2TexturedTriangleList_Program(obj)
}

///|
pub impl @JniRuntime.JavaObject for Gles2TexturedTriangleList_Program with fn static_class_name() {
  Some(b"androidx/wear/watchface/Gles2TexturedTriangleList$Program")
}

///|
pub impl Eq for Gles2TexturedTriangleList_Program with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Gles2TexturedTriangleList_Program with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Gles2TexturedTriangleList_Program with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Gles2TexturedTriangleList_Program with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Gles2TexturedTriangleList_Program with Eq::{equal, not_equal}

///|
pub extend Gles2TexturedTriangleList_Program with Hash::{hash_combine, hash}

///|
pub extend Gles2TexturedTriangleList_Program with Show::{output, to_string}

///|
pub impl @debug.Debug for Gles2TexturedTriangleList_Program with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Gles2TexturedTriangleList_Program",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Gles2TexturedTriangleList_Program with @debug.Debug::{to_repr}

///|
pub(open) trait IsGles2TexturedTriangleList_Program {
  fn as_gles2textured_triangle_list_program(Self) -> Gles2TexturedTriangleList_Program
}

///|
pub impl IsGles2TexturedTriangleList_Program for Gles2TexturedTriangleList_Program with fn as_gles2textured_triangle_list_program(
  self,
) {
  self
}

///|
pub extend Gles2TexturedTriangleList_Program with IsGles2TexturedTriangleList_Program::{
  as_gles2textured_triangle_list_program,
}

///|
pub impl @JavaLang.IsObject for Gles2TexturedTriangleList_Program with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Gles2TexturedTriangleList_Program with @JavaLang.IsObject::{
  as_object,
}

///|
let f_gles2textured_triangle_list_program__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/Gles2TexturedTriangleList$Program", b"Companion", b"Landroidx/wear/watchface/Gles2TexturedTriangleList$Program$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList.Program#Companion>
pub fn Gles2TexturedTriangleList_Program::get_companion() -> Gles2TexturedTriangleList_Program_Companion {
  match f_gles2textured_triangle_list_program__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Gles2TexturedTriangleList_Program_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => Gles2TexturedTriangleList_Program_Companion::from_jobject(obj)
  }
}

///|
let m_gles2textured_triangle_list_program__bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Gles2TexturedTriangleList$Program", b"bind", b"(Ljava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList.Program#bind(java.nio.FloatBuffer,%20java.nio.FloatBuffer)>
pub fn[T0 : @JavaNio.IsFloatBuffer, T1 : @JavaNio.IsFloatBuffer] Gles2TexturedTriangleList_Program::bind(
  self : Gles2TexturedTriangleList_Program,
  vertex_buffer : T0?,
  texture_coordinates_buffer : T1?,
) -> Unit {
  let held0 = match vertex_buffer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_float_buffer().as_jobject()
  }
  let held1 = match texture_coordinates_buffer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_float_buffer().as_jobject()
  }
  m_gles2textured_triangle_list_program__bind.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_gles2textured_triangle_list_program__bind_program_and_attribs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Gles2TexturedTriangleList$Program", b"bindProgramAndAttribs",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList.Program#bindProgramAndAttribs()>
pub fn Gles2TexturedTriangleList_Program::bind_program_and_attribs(
  self : Gles2TexturedTriangleList_Program,
) -> Unit {
  m_gles2textured_triangle_list_program__bind_program_and_attribs.invoke_void_0(
    self.0,
  )
}

///|
let m_gles2textured_triangle_list_program__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Gles2TexturedTriangleList$Program", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList.Program#Program()>
pub fn Gles2TexturedTriangleList_Program::new() -> Gles2TexturedTriangleList_Program {
  let made = m_gles2textured_triangle_list_program__new.invoke_new_0()
  match made {
    Some(obj) => Gles2TexturedTriangleList_Program::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Gles2TexturedTriangleList_Program::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gles2textured_triangle_list_program__unbind_attribs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Gles2TexturedTriangleList$Program", b"unbindAttribs",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList.Program#unbindAttribs()>
pub fn Gles2TexturedTriangleList_Program::unbind_attribs(
  self : Gles2TexturedTriangleList_Program,
) -> Unit {
  m_gles2textured_triangle_list_program__unbind_attribs.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Gles2TexturedTriangleList_Program::cast(
  obj : T,
) -> Gles2TexturedTriangleList_Program? {
  @JniRuntime.cast(obj.as_jobject())
}
