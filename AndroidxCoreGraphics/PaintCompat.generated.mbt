///|
/// Helper for accessing features in `Paint`.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PaintCompat>
/// java: androidx.core.graphics.PaintCompat
pub struct PaintCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PaintCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PaintCompat with fn from_jobject(obj) {
  PaintCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PaintCompat with fn static_class_name() {
  Some(b"androidx/core/graphics/PaintCompat")
}

///|
pub impl Eq for PaintCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PaintCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PaintCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PaintCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PaintCompat with Eq::{equal, not_equal}

///|
pub extend PaintCompat with Hash::{hash_combine, hash}

///|
pub extend PaintCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PaintCompat with fn to_repr(self) {
  @debug.Repr::opaque_("PaintCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PaintCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaintCompat {
  fn as_paint_compat(Self) -> PaintCompat
}

///|
pub impl IsPaintCompat for PaintCompat with fn as_paint_compat(self) {
  self
}

///|
pub extend PaintCompat with IsPaintCompat::{as_paint_compat}

///|
pub impl @JavaLang.IsObject for PaintCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PaintCompat with @JavaLang.IsObject::{as_object}

///|
let m_paint_compat__has_glyph : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PaintCompat", b"hasGlyph", b"(Landroid/graphics/Paint;Ljava/lang/String;)Z",
  true,
)

///|
/// Determine whether the typeface set on the paint has a glyph supporting the string in a backwards compatible way.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PaintCompat#hasGlyph(android.graphics.Paint,%20java.lang.String)>
pub fn[T : @AndroidGraphics.IsPaint] PaintCompat::has_glyph(
  paint : T,
  string : String,
) -> Bool {
  let args = m_paint_compat__has_glyph.borrow_args(2)
  let held0 = paint.as_paint().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, string)
  let value = m_paint_compat__has_glyph.invoke_static_bool(args)
  args.drop_locals()
  m_paint_compat__has_glyph.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_paint_compat__set_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PaintCompat", b"setBlendMode", b"(Landroid/graphics/Paint;Landroidx/core/graphics/BlendModeCompat;)Z",
  true,
)

///|
/// Configure the corresponding BlendMode on the given paint.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PaintCompat#setBlendMode(android.graphics.Paint,%20androidx.core.graphics.BlendModeCompat)>
pub fn[T0 : @AndroidGraphics.IsPaint, T1 : IsBlendModeCompat] PaintCompat::set_blend_mode(
  paint : T0,
  blend_mode : T1?,
) -> Bool {
  let args = m_paint_compat__set_blend_mode.borrow_args(2)
  let held0 = paint.as_paint().as_jobject()
  args.set_obj(0, held0)
  let held1 = match blend_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode_compat().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_paint_compat__set_blend_mode.invoke_static_bool(args)
  m_paint_compat__set_blend_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PaintCompat::cast(obj : T) -> PaintCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
