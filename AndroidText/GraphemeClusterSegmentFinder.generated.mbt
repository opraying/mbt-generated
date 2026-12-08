///|
/// Implementation of `SegmentFinder` using grapheme clusters as the text segment.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/GraphemeClusterSegmentFinder>
/// java: android.text.GraphemeClusterSegmentFinder
pub struct GraphemeClusterSegmentFinder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GraphemeClusterSegmentFinder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GraphemeClusterSegmentFinder with fn from_jobject(
  obj,
) {
  GraphemeClusterSegmentFinder(obj)
}

///|
pub impl @JniRuntime.JavaObject for GraphemeClusterSegmentFinder with fn static_class_name() {
  Some(b"android/text/GraphemeClusterSegmentFinder")
}

///|
pub impl Eq for GraphemeClusterSegmentFinder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GraphemeClusterSegmentFinder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GraphemeClusterSegmentFinder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GraphemeClusterSegmentFinder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GraphemeClusterSegmentFinder with Eq::{equal, not_equal}

///|
pub extend GraphemeClusterSegmentFinder with Hash::{hash_combine, hash}

///|
pub extend GraphemeClusterSegmentFinder with Show::{output, to_string}

///|
pub impl @debug.Debug for GraphemeClusterSegmentFinder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GraphemeClusterSegmentFinder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GraphemeClusterSegmentFinder with @debug.Debug::{to_repr}

///|
pub(open) trait IsGraphemeClusterSegmentFinder {
  fn as_grapheme_cluster_segment_finder(Self) -> GraphemeClusterSegmentFinder
}

///|
pub impl IsGraphemeClusterSegmentFinder for GraphemeClusterSegmentFinder with fn as_grapheme_cluster_segment_finder(
  self,
) {
  self
}

///|
pub extend GraphemeClusterSegmentFinder with IsGraphemeClusterSegmentFinder::{
  as_grapheme_cluster_segment_finder,
}

///|
pub impl IsSegmentFinder for GraphemeClusterSegmentFinder with fn as_segment_finder(
  self,
) {
  SegmentFinder::from_jobject(self.0)
}

///|
pub extend GraphemeClusterSegmentFinder with IsSegmentFinder::{
  as_segment_finder,
}

///|
pub impl @JavaLang.IsObject for GraphemeClusterSegmentFinder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GraphemeClusterSegmentFinder with @JavaLang.IsObject::{as_object}

///|
let m_grapheme_cluster_segment_finder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/GraphemeClusterSegmentFinder", b"<init>", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;)V",
  false,
)

///|
/// Constructs a GraphemeClusterSegmentFinder instance for the specified text which uses the provided TextPaint to determine grapheme cluster boundaries.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/GraphemeClusterSegmentFinder#GraphemeClusterSegmentFinder(java.lang.CharSequence,%20android.text.TextPaint)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextPaint] GraphemeClusterSegmentFinder::new(
  text : T0,
  text_paint : T1,
) -> GraphemeClusterSegmentFinder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_grapheme_cluster_segment_finder__new.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = text_paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  let made = m_grapheme_cluster_segment_finder__new.invoke_new(args)
  m_grapheme_cluster_segment_finder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GraphemeClusterSegmentFinder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GraphemeClusterSegmentFinder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GraphemeClusterSegmentFinder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_grapheme_cluster_segment_finder__next_end_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/GraphemeClusterSegmentFinder", b"nextEndBoundary", b"(I)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/GraphemeClusterSegmentFinder#nextEndBoundary(int)>
pub fn GraphemeClusterSegmentFinder::next_end_boundary(
  self : GraphemeClusterSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_grapheme_cluster_segment_finder__next_end_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn GraphemeClusterSegmentFinder::next_end_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_grapheme_cluster_segment_finder__next_start_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/GraphemeClusterSegmentFinder", b"nextStartBoundary", b"(I)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/GraphemeClusterSegmentFinder#nextStartBoundary(int)>
pub fn GraphemeClusterSegmentFinder::next_start_boundary(
  self : GraphemeClusterSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_grapheme_cluster_segment_finder__next_start_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn GraphemeClusterSegmentFinder::next_start_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_grapheme_cluster_segment_finder__previous_end_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/GraphemeClusterSegmentFinder", b"previousEndBoundary", b"(I)I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/GraphemeClusterSegmentFinder#previousEndBoundary(int)>
pub fn GraphemeClusterSegmentFinder::previous_end_boundary(
  self : GraphemeClusterSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_grapheme_cluster_segment_finder__previous_end_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn GraphemeClusterSegmentFinder::previous_end_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_grapheme_cluster_segment_finder__previous_start_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/GraphemeClusterSegmentFinder", b"previousStartBoundary", b"(I)I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/GraphemeClusterSegmentFinder#previousStartBoundary(int)>
pub fn GraphemeClusterSegmentFinder::previous_start_boundary(
  self : GraphemeClusterSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_grapheme_cluster_segment_finder__previous_start_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn GraphemeClusterSegmentFinder::previous_start_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] GraphemeClusterSegmentFinder::cast(
  obj : T,
) -> GraphemeClusterSegmentFinder? {
  @JniRuntime.cast(obj.as_jobject())
}
