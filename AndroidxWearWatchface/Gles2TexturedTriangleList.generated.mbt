///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList>
/// java: androidx.wear.watchface.Gles2TexturedTriangleList
pub struct Gles2TexturedTriangleList(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Gles2TexturedTriangleList with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Gles2TexturedTriangleList with fn from_jobject(
  obj,
) {
  Gles2TexturedTriangleList(obj)
}

///|
pub impl @JniRuntime.JavaObject for Gles2TexturedTriangleList with fn static_class_name() {
  Some(b"androidx/wear/watchface/Gles2TexturedTriangleList")
}

///|
pub impl Eq for Gles2TexturedTriangleList with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Gles2TexturedTriangleList with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Gles2TexturedTriangleList with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Gles2TexturedTriangleList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Gles2TexturedTriangleList with Eq::{equal, not_equal}

///|
pub extend Gles2TexturedTriangleList with Hash::{hash_combine, hash}

///|
pub extend Gles2TexturedTriangleList with Show::{output, to_string}

///|
pub impl @debug.Debug for Gles2TexturedTriangleList with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Gles2TexturedTriangleList",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Gles2TexturedTriangleList with @debug.Debug::{to_repr}

///|
pub(open) trait IsGles2TexturedTriangleList {
  fn as_gles2textured_triangle_list(Self) -> Gles2TexturedTriangleList
}

///|
pub impl IsGles2TexturedTriangleList for Gles2TexturedTriangleList with fn as_gles2textured_triangle_list(
  self,
) {
  self
}

///|
pub extend Gles2TexturedTriangleList with IsGles2TexturedTriangleList::{
  as_gles2textured_triangle_list,
}

///|
pub impl @JavaLang.IsObject for Gles2TexturedTriangleList with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Gles2TexturedTriangleList with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList#BYTES_PER_FLOAT>
pub const Gles2TexturedTriangleList_BYTES_PER_FLOAT : Int32 = 4

///|
let f_gles2textured_triangle_list__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/Gles2TexturedTriangleList", b"Companion", b"Landroidx/wear/watchface/Gles2TexturedTriangleList$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList#Companion>
pub fn Gles2TexturedTriangleList::get_companion() -> Gles2TexturedTriangleList_Companion {
  match f_gles2textured_triangle_list__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Gles2TexturedTriangleList_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => Gles2TexturedTriangleList_Companion::from_jobject(obj)
  }
}

///|
let m_gles2textured_triangle_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Gles2TexturedTriangleList", b"<init>", b"(Landroidx/wear/watchface/Gles2TexturedTriangleList$Program;[F[F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList#Gles2TexturedTriangleList(androidx.wear.watchface.Gles2TexturedTriangleList.Program,%20float[],%20float[])>
pub fn[T : IsGles2TexturedTriangleList_Program] Gles2TexturedTriangleList::new(
  program : T,
  triangle_coords : @JniRuntime.JFloatArray,
  texture_coords : @JniRuntime.JFloatArray,
) -> Gles2TexturedTriangleList {
  let args = m_gles2textured_triangle_list__new.borrow_args(3)
  let held0 = program.as_gles2textured_triangle_list_program().as_jobject()
  args.set_obj(0, held0)
  let held1 = triangle_coords.as_jobject()
  args.set_obj(1, held1)
  let held2 = texture_coords.as_jobject()
  args.set_obj(2, held2)
  let made = m_gles2textured_triangle_list__new.invoke_new(args)
  m_gles2textured_triangle_list__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Gles2TexturedTriangleList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Gles2TexturedTriangleList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Gles2TexturedTriangleList::cast(
  obj : T,
) -> Gles2TexturedTriangleList? {
  @JniRuntime.cast(obj.as_jobject())
}
