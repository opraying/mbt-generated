///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PaintKt>
/// java: androidx.core.graphics.PaintKt
pub struct PaintKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PaintKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PaintKt with fn from_jobject(obj) {
  PaintKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for PaintKt with fn static_class_name() {
  Some(b"androidx/core/graphics/PaintKt")
}

///|
pub impl Eq for PaintKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PaintKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PaintKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PaintKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PaintKt with Eq::{equal, not_equal}

///|
pub extend PaintKt with Hash::{hash_combine, hash}

///|
pub extend PaintKt with Show::{output, to_string}

///|
pub impl @debug.Debug for PaintKt with fn to_repr(self) {
  @debug.Repr::opaque_("PaintKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PaintKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaintKt {
  fn as_paint_kt(Self) -> PaintKt
}

///|
pub impl IsPaintKt for PaintKt with fn as_paint_kt(self) {
  self
}

///|
pub extend PaintKt with IsPaintKt::{as_paint_kt}

///|
pub impl @JavaLang.IsObject for PaintKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PaintKt with @JavaLang.IsObject::{as_object}

///|
let m_paint_kt__set_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PaintKt", b"setBlendMode", b"(Landroid/graphics/Paint;Landroidx/core/graphics/BlendModeCompat;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PaintKt#setBlendMode(android.graphics.Paint,%20androidx.core.graphics.BlendModeCompat)>
pub fn[T0 : @AndroidGraphics.IsPaint, T1 : IsBlendModeCompat] PaintKt::set_blend_mode(
  receiver : T0,
  blend_mode_compat : T1?,
) -> Bool {
  let args = m_paint_kt__set_blend_mode.borrow_args(2)
  let held0 = receiver.as_paint().as_jobject()
  args.set_obj(0, held0)
  let held1 = match blend_mode_compat {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode_compat().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_paint_kt__set_blend_mode.invoke_static_bool(args)
  m_paint_kt__set_blend_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PaintKt::cast(obj : T) -> PaintKt? {
  @JniRuntime.cast(obj.as_jobject())
}
