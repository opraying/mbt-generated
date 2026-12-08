///|
/// The set of emoji that should be drawn by the system with the default font for device consistency.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/EmojiConsistency>
/// java: android.text.EmojiConsistency
pub struct EmojiConsistency(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EmojiConsistency with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EmojiConsistency with fn from_jobject(obj) {
  EmojiConsistency(obj)
}

///|
pub impl @JniRuntime.JavaObject for EmojiConsistency with fn static_class_name() {
  Some(b"android/text/EmojiConsistency")
}

///|
pub impl Eq for EmojiConsistency with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EmojiConsistency with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EmojiConsistency with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EmojiConsistency with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EmojiConsistency with Eq::{equal, not_equal}

///|
pub extend EmojiConsistency with Hash::{hash_combine, hash}

///|
pub extend EmojiConsistency with Show::{output, to_string}

///|
pub impl @debug.Debug for EmojiConsistency with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EmojiConsistency",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EmojiConsistency with @debug.Debug::{to_repr}

///|
pub(open) trait IsEmojiConsistency {
  fn as_emoji_consistency(Self) -> EmojiConsistency
}

///|
pub impl IsEmojiConsistency for EmojiConsistency with fn as_emoji_consistency(
  self,
) {
  self
}

///|
pub extend EmojiConsistency with IsEmojiConsistency::{as_emoji_consistency}

///|
pub impl @JavaLang.IsObject for EmojiConsistency with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EmojiConsistency with @JavaLang.IsObject::{as_object}

///|
let m_emoji_consistency__emoji_consistency_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/EmojiConsistency", b"getEmojiConsistencySet", b"()Ljava/util/Set;",
  true,
)

///|
/// The set of emoji that should be drawn by the system with the default font for device consistency.
/// signature: ()Ljava/util/Set<[I>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/EmojiConsistency#getEmojiConsistencySet()>
pub fn EmojiConsistency::emoji_consistency_set() -> @JavaUtil.Set[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_emoji_consistency__emoji_consistency_set.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn EmojiConsistency::emoji_consistency_set_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] EmojiConsistency::cast(
  obj : T,
) -> EmojiConsistency? {
  @JniRuntime.cast(obj.as_jobject())
}
