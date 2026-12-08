///|
/// Finds text segment boundaries within text.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder>
/// java: android.text.SegmentFinder
pub struct SegmentFinder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SegmentFinder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SegmentFinder with fn from_jobject(obj) {
  SegmentFinder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SegmentFinder with fn static_class_name() {
  Some(b"android/text/SegmentFinder")
}

///|
pub impl Eq for SegmentFinder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SegmentFinder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SegmentFinder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SegmentFinder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SegmentFinder with Eq::{equal, not_equal}

///|
pub extend SegmentFinder with Hash::{hash_combine, hash}

///|
pub extend SegmentFinder with Show::{output, to_string}

///|
pub impl @debug.Debug for SegmentFinder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SegmentFinder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SegmentFinder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSegmentFinder {
  fn as_segment_finder(Self) -> SegmentFinder
}

///|
pub impl IsSegmentFinder for SegmentFinder with fn as_segment_finder(self) {
  self
}

///|
pub extend SegmentFinder with IsSegmentFinder::{as_segment_finder}

///|
pub impl @JavaLang.IsObject for SegmentFinder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SegmentFinder with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder#DONE>
pub const SegmentFinder_DONE : Int32 = -1

///|
let m_segment_finder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SegmentFinder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder#SegmentFinder()>
pub fn SegmentFinder::new() -> SegmentFinder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_segment_finder__new.invoke_new_0()
  match made {
    Some(obj) => SegmentFinder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SegmentFinder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SegmentFinder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_segment_finder__next_end_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SegmentFinder", b"nextEndBoundary", b"(I)I", false,
)

///|
/// Returns the character offset of the next text segment end boundary after the specified character offset, or `DONE` if there are none.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder#nextEndBoundary(int)>
pub fn SegmentFinder::next_end_boundary(
  self : SegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_segment_finder__next_end_boundary.invoke_i32_i32(self.0, offset)
  value
}

///|
pub fn SegmentFinder::next_end_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_segment_finder__next_start_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SegmentFinder", b"nextStartBoundary", b"(I)I", false,
)

///|
/// Returns the character offset of the next text segment start boundary after the specified character offset, or `DONE` if there are none.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder#nextStartBoundary(int)>
pub fn SegmentFinder::next_start_boundary(
  self : SegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_segment_finder__next_start_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn SegmentFinder::next_start_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_segment_finder__previous_end_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SegmentFinder", b"previousEndBoundary", b"(I)I", false,
)

///|
/// Returns the character offset of the previous text segment end boundary before the specified character offset, or `DONE` if there are none.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder#previousEndBoundary(int)>
pub fn SegmentFinder::previous_end_boundary(
  self : SegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_segment_finder__previous_end_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn SegmentFinder::previous_end_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_segment_finder__previous_start_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SegmentFinder", b"previousStartBoundary", b"(I)I", false,
)

///|
/// Returns the character offset of the previous text segment start boundary before the specified character offset, or `DONE` if there are none.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/SegmentFinder#previousStartBoundary(int)>
pub fn SegmentFinder::previous_start_boundary(
  self : SegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_segment_finder__previous_start_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn SegmentFinder::previous_start_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] SegmentFinder::cast(
  obj : T,
) -> SegmentFinder? {
  @JniRuntime.cast(obj.as_jobject())
}
