///|
/// The default `SegmentFinder` implementation based on given segment ranges.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder.PrescribedSegmentFinder>
/// java: android.text.SegmentFinder$PrescribedSegmentFinder
pub struct SegmentFinder_PrescribedSegmentFinder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SegmentFinder_PrescribedSegmentFinder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SegmentFinder_PrescribedSegmentFinder with fn from_jobject(
  obj,
) {
  SegmentFinder_PrescribedSegmentFinder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SegmentFinder_PrescribedSegmentFinder with fn static_class_name() {
  Some(b"android/text/SegmentFinder$PrescribedSegmentFinder")
}

///|
pub impl Eq for SegmentFinder_PrescribedSegmentFinder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SegmentFinder_PrescribedSegmentFinder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SegmentFinder_PrescribedSegmentFinder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SegmentFinder_PrescribedSegmentFinder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SegmentFinder_PrescribedSegmentFinder with Eq::{equal, not_equal}

///|
pub extend SegmentFinder_PrescribedSegmentFinder with Hash::{hash_combine, hash}

///|
pub extend SegmentFinder_PrescribedSegmentFinder with Show::{output, to_string}

///|
pub impl @debug.Debug for SegmentFinder_PrescribedSegmentFinder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SegmentFinder_PrescribedSegmentFinder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SegmentFinder_PrescribedSegmentFinder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSegmentFinder_PrescribedSegmentFinder {
  fn as_segment_finder_prescribed_segment_finder(Self) -> SegmentFinder_PrescribedSegmentFinder
}

///|
pub impl IsSegmentFinder_PrescribedSegmentFinder for SegmentFinder_PrescribedSegmentFinder with fn as_segment_finder_prescribed_segment_finder(
  self,
) {
  self
}

///|
pub extend SegmentFinder_PrescribedSegmentFinder with IsSegmentFinder_PrescribedSegmentFinder::{
  as_segment_finder_prescribed_segment_finder,
}

///|
pub impl IsSegmentFinder for SegmentFinder_PrescribedSegmentFinder with fn as_segment_finder(
  self,
) {
  SegmentFinder::from_jobject(self.0)
}

///|
pub extend SegmentFinder_PrescribedSegmentFinder with IsSegmentFinder::{
  as_segment_finder,
}

///|
pub impl @JavaLang.IsObject for SegmentFinder_PrescribedSegmentFinder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SegmentFinder_PrescribedSegmentFinder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_segment_finder_prescribed_segment_finder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SegmentFinder$PrescribedSegmentFinder", b"<init>", b"([I)V", false,
)

///|
/// Create a SegmentFinder with segments stored in an array, where i-th segment's start is stored at segments[2 * i] and end is stored at segments[2 * i + 1] respectively.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder.PrescribedSegmentFinder#PrescribedSegmentFinder(int[])>
pub fn SegmentFinder_PrescribedSegmentFinder::new(
  segments : @JniRuntime.JIntArray,
) -> SegmentFinder_PrescribedSegmentFinder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_segment_finder_prescribed_segment_finder__new.invoke_new_obj(
    segments.as_jobject(),
  )
  match made {
    Some(obj) => SegmentFinder_PrescribedSegmentFinder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SegmentFinder_PrescribedSegmentFinder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn SegmentFinder_PrescribedSegmentFinder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_segment_finder_prescribed_segment_finder__next_end_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SegmentFinder$PrescribedSegmentFinder", b"nextEndBoundary", b"(I)I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder.PrescribedSegmentFinder#nextEndBoundary(int)>
pub fn SegmentFinder_PrescribedSegmentFinder::next_end_boundary(
  self : SegmentFinder_PrescribedSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_segment_finder_prescribed_segment_finder__next_end_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn SegmentFinder_PrescribedSegmentFinder::next_end_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_segment_finder_prescribed_segment_finder__next_start_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SegmentFinder$PrescribedSegmentFinder", b"nextStartBoundary", b"(I)I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder.PrescribedSegmentFinder#nextStartBoundary(int)>
pub fn SegmentFinder_PrescribedSegmentFinder::next_start_boundary(
  self : SegmentFinder_PrescribedSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_segment_finder_prescribed_segment_finder__next_start_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn SegmentFinder_PrescribedSegmentFinder::next_start_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_segment_finder_prescribed_segment_finder__previous_end_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SegmentFinder$PrescribedSegmentFinder", b"previousEndBoundary",
  b"(I)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder.PrescribedSegmentFinder#previousEndBoundary(int)>
pub fn SegmentFinder_PrescribedSegmentFinder::previous_end_boundary(
  self : SegmentFinder_PrescribedSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_segment_finder_prescribed_segment_finder__previous_end_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn SegmentFinder_PrescribedSegmentFinder::previous_end_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_segment_finder_prescribed_segment_finder__previous_start_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SegmentFinder$PrescribedSegmentFinder", b"previousStartBoundary",
  b"(I)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder.PrescribedSegmentFinder#previousStartBoundary(int)>
pub fn SegmentFinder_PrescribedSegmentFinder::previous_start_boundary(
  self : SegmentFinder_PrescribedSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_segment_finder_prescribed_segment_finder__previous_start_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn SegmentFinder_PrescribedSegmentFinder::previous_start_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] SegmentFinder_PrescribedSegmentFinder::cast(
  obj : T,
) -> SegmentFinder_PrescribedSegmentFinder? {
  @JniRuntime.cast(obj.as_jobject())
}
