///|
/// A consumer interface for accepting text shape result.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/TextShaper.GlyphsConsumer>
/// java: android.text.TextShaper$GlyphsConsumer
pub struct TextShaper_GlyphsConsumer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextShaper_GlyphsConsumer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextShaper_GlyphsConsumer with fn from_jobject(
  obj,
) {
  TextShaper_GlyphsConsumer(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextShaper_GlyphsConsumer with fn static_class_name() {
  Some(b"android/text/TextShaper$GlyphsConsumer")
}

///|
pub impl Eq for TextShaper_GlyphsConsumer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextShaper_GlyphsConsumer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextShaper_GlyphsConsumer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextShaper_GlyphsConsumer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextShaper_GlyphsConsumer with Eq::{equal, not_equal}

///|
pub extend TextShaper_GlyphsConsumer with Hash::{hash_combine, hash}

///|
pub extend TextShaper_GlyphsConsumer with Show::{output, to_string}

///|
pub impl @debug.Debug for TextShaper_GlyphsConsumer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextShaper_GlyphsConsumer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextShaper_GlyphsConsumer with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextShaper_GlyphsConsumer {
  fn as_text_shaper_glyphs_consumer(Self) -> TextShaper_GlyphsConsumer
}

///|
pub impl IsTextShaper_GlyphsConsumer for TextShaper_GlyphsConsumer with fn as_text_shaper_glyphs_consumer(
  self,
) {
  self
}

///|
pub extend TextShaper_GlyphsConsumer with IsTextShaper_GlyphsConsumer::{
  as_text_shaper_glyphs_consumer,
}

///|
pub impl @JavaLang.IsObject for TextShaper_GlyphsConsumer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextShaper_GlyphsConsumer with @JavaLang.IsObject::{as_object}

///|
let m_text_shaper_glyphs_consumer__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextShaper$GlyphsConsumer", b"accept", b"(IILandroid/graphics/text/PositionedGlyphs;Landroid/text/TextPaint;)V",
  false,
)

///|
/// Accept text shape result.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/TextShaper.GlyphsConsumer#accept(int,%20int,%20android.graphics.text.PositionedGlyphs,%20android.text.TextPaint)>
pub fn[T2 : @AndroidGraphicsText.IsPositionedGlyphs, T3 : IsTextPaint] TextShaper_GlyphsConsumer::accept(
  self : TextShaper_GlyphsConsumer,
  start : Int32,
  count : Int32,
  glyphs : T2,
  paint : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_text_shaper_glyphs_consumer__accept.borrow_args(4)
  args.set_i32(0, start)
  args.set_i32(1, count)
  let held2 = glyphs.as_positioned_glyphs().as_jobject()
  args.set_obj(2, held2)
  let held3 = paint.as_text_paint().as_jobject()
  args.set_obj(3, held3)
  m_text_shaper_glyphs_consumer__accept.invoke_void(self.0, args)
  m_text_shaper_glyphs_consumer__accept.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn TextShaper_GlyphsConsumer::accept_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextShaper_GlyphsConsumer::cast(
  obj : T,
) -> TextShaper_GlyphsConsumer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.TextShaper$GlyphsConsumer.accept`.
pub fn TextShaper_GlyphsConsumer::implement(
  accept : (Int32, Int32, @AndroidGraphicsText.PositionedGlyphs, TextPaint) -> Unit raise?,
) -> TextShaper_GlyphsConsumer raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/TextShaper$GlyphsConsumer"],
    (__sig, __args) => {
      if __sig ==
        "accept(IILandroid/graphics/text/PositionedGlyphs;Landroid/text/TextPaint;)V" &&
        __args.length() >= 4 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 : @AndroidGraphicsText.PositionedGlyphs = match __args[2] {
          None => {
            @JniRuntime.abort_null()
            @AndroidGraphicsText.PositionedGlyphs::from_jobject(
              @JniRuntime.null_object(),
            )
          }
          Some(obj) => @AndroidGraphicsText.PositionedGlyphs::from_jobject(obj)
        }
        let __a3 : TextPaint = match __args[3] {
          None => {
            @JniRuntime.abort_null()
            TextPaint::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => TextPaint::from_jobject(obj)
        }
        accept(__a0, __a1, __a2, __a3)
        None
      } else {
        None
      }
    },
  )
  TextShaper_GlyphsConsumer::from_jobject(__proxy)
}
