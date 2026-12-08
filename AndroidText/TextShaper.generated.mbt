///|
/// Provides text shaping for multi-styled text.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/TextShaper>
/// java: android.text.TextShaper
pub struct TextShaper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextShaper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextShaper with fn from_jobject(obj) {
  TextShaper(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextShaper with fn static_class_name() {
  Some(b"android/text/TextShaper")
}

///|
pub impl Eq for TextShaper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextShaper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextShaper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextShaper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextShaper with Eq::{equal, not_equal}

///|
pub extend TextShaper with Hash::{hash_combine, hash}

///|
pub extend TextShaper with Show::{output, to_string}

///|
pub impl @debug.Debug for TextShaper with fn to_repr(self) {
  @debug.Repr::opaque_("TextShaper", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TextShaper with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextShaper {
  fn as_text_shaper(Self) -> TextShaper
}

///|
pub impl IsTextShaper for TextShaper with fn as_text_shaper(self) {
  self
}

///|
pub extend TextShaper with IsTextShaper::{as_text_shaper}

///|
pub impl @JavaLang.IsObject for TextShaper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextShaper with @JavaLang.IsObject::{as_object}

///|
let m_text_shaper__shape_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextShaper", b"shapeText", b"(Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;Landroid/text/TextPaint;Landroid/text/TextShaper$GlyphsConsumer;)V",
  true,
)

///|
/// Shape multi-styled text.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/TextShaper#shapeText(java.lang.CharSequence,%20int,%20int,%20android.text.TextDirectionHeuristic,%20android.text.TextPaint,%20android.text.TextShaper.GlyphsConsumer)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T3 : IsTextDirectionHeuristic,
  T4 : IsTextPaint,
  T5 : IsTextShaper_GlyphsConsumer,
] TextShaper::shape_text(
  text : T0,
  start : Int32,
  count : Int32,
  dir : T3,
  paint : T4,
  consumer : T5,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_text_shaper__shape_text.borrow_args(6)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, count)
  let held3 = dir.as_text_direction_heuristic().as_jobject()
  args.set_obj(3, held3)
  let held4 = paint.as_text_paint().as_jobject()
  args.set_obj(4, held4)
  let held5 = consumer.as_text_shaper_glyphs_consumer().as_jobject()
  args.set_obj(5, held5)
  m_text_shaper__shape_text.invoke_static_void(args)
  m_text_shaper__shape_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

///|
pub fn TextShaper::shape_text_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextShaper::cast(obj : T) -> TextShaper? {
  @JniRuntime.cast(obj.as_jobject())
}
