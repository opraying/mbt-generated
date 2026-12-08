///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RendererKt>
/// java: androidx.wear.watchface.RendererKt
pub struct RendererKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RendererKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RendererKt with fn from_jobject(obj) {
  RendererKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for RendererKt with fn static_class_name() {
  Some(b"androidx/wear/watchface/RendererKt")
}

///|
pub impl Eq for RendererKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RendererKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RendererKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RendererKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RendererKt with Eq::{equal, not_equal}

///|
pub extend RendererKt with Hash::{hash_combine, hash}

///|
pub extend RendererKt with Show::{output, to_string}

///|
pub impl @debug.Debug for RendererKt with fn to_repr(self) {
  @debug.Repr::opaque_("RendererKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RendererKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsRendererKt {
  fn as_renderer_kt(Self) -> RendererKt
}

///|
pub impl IsRendererKt for RendererKt with fn as_renderer_kt(self) {
  self
}

///|
pub extend RendererKt with IsRendererKt::{as_renderer_kt}

///|
pub impl @JavaLang.IsObject for RendererKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RendererKt with @JavaLang.IsObject::{as_object}

///|
let m_renderer_kt__egl_config_attrib_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RendererKt", b"getEGL_CONFIG_ATTRIB_LIST", b"()[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RendererKt#getEGL_CONFIG_ATTRIB_LIST()>
pub fn RendererKt::egl_config_attrib_list() -> @JniRuntime.JIntArray {
  let value = m_renderer_kt__egl_config_attrib_list.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_renderer_kt__egl_surface_attrib_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RendererKt", b"getEGL_SURFACE_ATTRIB_LIST", b"()[I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RendererKt#getEGL_SURFACE_ATTRIB_LIST()>
pub fn RendererKt::egl_surface_attrib_list() -> @JniRuntime.JIntArray {
  let value = m_renderer_kt__egl_surface_attrib_list.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_renderer_kt__vertical_flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RendererKt", b"verticalFlip", b"(Ljava/nio/ByteBuffer;II)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RendererKt#verticalFlip(java.nio.ByteBuffer,%20int,%20int)>
pub fn[T : @JavaNio.IsByteBuffer] RendererKt::vertical_flip(
  buffer : T,
  width : Int32,
  height : Int32,
) -> Unit {
  let args = m_renderer_kt__vertical_flip.borrow_args(3)
  let held0 = buffer.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  m_renderer_kt__vertical_flip.invoke_static_void(args)
  m_renderer_kt__vertical_flip.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] RendererKt::cast(obj : T) -> RendererKt? {
  @JniRuntime.cast(obj.as_jobject())
}
