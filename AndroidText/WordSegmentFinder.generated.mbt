///|
/// Implementation of `SegmentFinder` using words as the text segment.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/WordSegmentFinder>
/// java: android.text.WordSegmentFinder
pub struct WordSegmentFinder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WordSegmentFinder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WordSegmentFinder with fn from_jobject(obj) {
  WordSegmentFinder(obj)
}

///|
pub impl @JniRuntime.JavaObject for WordSegmentFinder with fn static_class_name() {
  Some(b"android/text/WordSegmentFinder")
}

///|
pub impl Eq for WordSegmentFinder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WordSegmentFinder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WordSegmentFinder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WordSegmentFinder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WordSegmentFinder with Eq::{equal, not_equal}

///|
pub extend WordSegmentFinder with Hash::{hash_combine, hash}

///|
pub extend WordSegmentFinder with Show::{output, to_string}

///|
pub impl @debug.Debug for WordSegmentFinder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WordSegmentFinder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WordSegmentFinder with @debug.Debug::{to_repr}

///|
pub(open) trait IsWordSegmentFinder {
  fn as_word_segment_finder(Self) -> WordSegmentFinder
}

///|
pub impl IsWordSegmentFinder for WordSegmentFinder with fn as_word_segment_finder(
  self,
) {
  self
}

///|
pub extend WordSegmentFinder with IsWordSegmentFinder::{as_word_segment_finder}

///|
pub impl IsSegmentFinder for WordSegmentFinder with fn as_segment_finder(self) {
  SegmentFinder::from_jobject(self.0)
}

///|
pub extend WordSegmentFinder with IsSegmentFinder::{as_segment_finder}

///|
pub impl @JavaLang.IsObject for WordSegmentFinder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WordSegmentFinder with @JavaLang.IsObject::{as_object}

///|
let m_word_segment_finder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/WordSegmentFinder", b"<init>", b"(Ljava/lang/CharSequence;Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Constructs a WordSegmentFinder instance for the specified text which uses the provided locale to determine word boundaries.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/WordSegmentFinder#WordSegmentFinder(java.lang.CharSequence,%20android.icu.util.ULocale)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidIcuUtil.IsULocale] WordSegmentFinder::new(
  text : T0,
  locale : T1,
) -> WordSegmentFinder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_word_segment_finder__new.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_word_segment_finder__new.invoke_new(args)
  m_word_segment_finder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WordSegmentFinder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WordSegmentFinder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WordSegmentFinder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_word_segment_finder__next_end_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/WordSegmentFinder", b"nextEndBoundary", b"(I)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/WordSegmentFinder#nextEndBoundary(int)>
pub fn WordSegmentFinder::next_end_boundary(
  self : WordSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_word_segment_finder__next_end_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn WordSegmentFinder::next_end_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_word_segment_finder__next_start_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/WordSegmentFinder", b"nextStartBoundary", b"(I)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/WordSegmentFinder#nextStartBoundary(int)>
pub fn WordSegmentFinder::next_start_boundary(
  self : WordSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_word_segment_finder__next_start_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn WordSegmentFinder::next_start_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_word_segment_finder__previous_end_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/WordSegmentFinder", b"previousEndBoundary", b"(I)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/WordSegmentFinder#previousEndBoundary(int)>
pub fn WordSegmentFinder::previous_end_boundary(
  self : WordSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_word_segment_finder__previous_end_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn WordSegmentFinder::previous_end_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_word_segment_finder__previous_start_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/WordSegmentFinder", b"previousStartBoundary", b"(I)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/WordSegmentFinder#previousStartBoundary(int)>
pub fn WordSegmentFinder::previous_start_boundary(
  self : WordSegmentFinder,
  offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_word_segment_finder__previous_start_boundary.invoke_i32_i32(
    self.0,
    offset,
  )
  value
}

///|
pub fn WordSegmentFinder::previous_start_boundary_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] WordSegmentFinder::cast(
  obj : T,
) -> WordSegmentFinder? {
  @JniRuntime.cast(obj.as_jobject())
}
