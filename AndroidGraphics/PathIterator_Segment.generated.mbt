///|
/// This class holds the data for a given segment in a path, as returned by `#next()`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator.Segment>
/// java: android.graphics.PathIterator$Segment
pub struct PathIterator_Segment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathIterator_Segment with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathIterator_Segment with fn from_jobject(
  obj,
) {
  PathIterator_Segment(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathIterator_Segment with fn static_class_name() {
  Some(b"android/graphics/PathIterator$Segment")
}

///|
pub impl Eq for PathIterator_Segment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathIterator_Segment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathIterator_Segment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathIterator_Segment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathIterator_Segment with Eq::{equal, not_equal}

///|
pub extend PathIterator_Segment with Hash::{hash_combine, hash}

///|
pub extend PathIterator_Segment with Show::{output, to_string}

///|
pub impl @debug.Debug for PathIterator_Segment with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PathIterator_Segment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PathIterator_Segment with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathIterator_Segment {
  fn as_path_iterator_segment(Self) -> PathIterator_Segment
}

///|
pub impl IsPathIterator_Segment for PathIterator_Segment with fn as_path_iterator_segment(
  self,
) {
  self
}

///|
pub extend PathIterator_Segment with IsPathIterator_Segment::{
  as_path_iterator_segment,
}

///|
pub impl @JavaLang.IsObject for PathIterator_Segment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathIterator_Segment with @JavaLang.IsObject::{as_object}

///|
let m_path_iterator_segment__conic_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathIterator$Segment", b"getConicWeight", b"()F", false,
)

///|
/// The weight for the conic operation in this segment.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator.Segment#getConicWeight()>
pub fn PathIterator_Segment::conic_weight(
  self : PathIterator_Segment,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_path_iterator_segment__conic_weight.invoke_f32_0(self.0)
  value
}

///|
pub fn PathIterator_Segment::conic_weight_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_path_iterator_segment__points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathIterator$Segment", b"getPoints", b"()[F", false,
)

///|
/// The point data for this segment.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator.Segment#getPoints()>
pub fn PathIterator_Segment::points(
  self : PathIterator_Segment,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_path_iterator_segment__points.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn PathIterator_Segment::points_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_path_iterator_segment__verb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathIterator$Segment", b"getVerb", b"()I", false,
)

///|
/// The operation for this segment.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator.Segment#getVerb()>
pub fn PathIterator_Segment::verb(
  self : PathIterator_Segment,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_path_iterator_segment__verb.invoke_i32_0(self.0)
  value
}

///|
pub fn PathIterator_Segment::verb_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] PathIterator_Segment::cast(
  obj : T,
) -> PathIterator_Segment? {
  @JniRuntime.cast(obj.as_jobject())
}
