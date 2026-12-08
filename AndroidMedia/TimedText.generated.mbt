///|
/// Class to hold the timed text's metadata, including: The characters for rendering The rendering position for the timed text
/// Docs: <https://developer.android.com/reference/android/media/TimedText>
/// java: android.media.TimedText
pub struct TimedText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimedText with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimedText with fn from_jobject(obj) {
  TimedText(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimedText with fn static_class_name() {
  Some(b"android/media/TimedText")
}

///|
pub impl Eq for TimedText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimedText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimedText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimedText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimedText with Eq::{equal, not_equal}

///|
pub extend TimedText with Hash::{hash_combine, hash}

///|
pub extend TimedText with Show::{output, to_string}

///|
pub impl @debug.Debug for TimedText with fn to_repr(self) {
  @debug.Repr::opaque_("TimedText", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TimedText with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimedText {
  fn as_timed_text(Self) -> TimedText
}

///|
pub impl IsTimedText for TimedText with fn as_timed_text(self) {
  self
}

///|
pub extend TimedText with IsTimedText::{as_timed_text}

///|
pub impl @JavaLang.IsObject for TimedText with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimedText with @JavaLang.IsObject::{as_object}

///|
let m_timed_text__bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/TimedText", b"getBounds", b"()Landroid/graphics/Rect;", false,
)

///|
/// Get the rectangle area or region for rendering the timed text as specified by a Rect object.
/// Docs: <https://developer.android.com/reference/android/media/TimedText#getBounds()>
pub fn TimedText::bounds(self : TimedText) -> @AndroidGraphics.Rect? {
  let value = m_timed_text__bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_timed_text__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/TimedText", b"getText", b"()Ljava/lang/String;", false,
)

///|
/// Get the characters in the timed text.
/// Docs: <https://developer.android.com/reference/android/media/TimedText#getText()>
pub fn TimedText::text(self : TimedText) -> String? {
  let value = m_timed_text__text.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TimedText::cast(obj : T) -> TimedText? {
  @JniRuntime.cast(obj.as_jobject())
}
