///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo>
/// java: android.view.inputmethod.TextBoundsInfo
pub struct TextBoundsInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextBoundsInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextBoundsInfo with fn from_jobject(obj) {
  TextBoundsInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextBoundsInfo with fn static_class_name() {
  Some(b"android/view/inputmethod/TextBoundsInfo")
}

///|
pub impl Eq for TextBoundsInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextBoundsInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextBoundsInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextBoundsInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextBoundsInfo with Eq::{equal, not_equal}

///|
pub extend TextBoundsInfo with Hash::{hash_combine, hash}

///|
pub extend TextBoundsInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for TextBoundsInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextBoundsInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextBoundsInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextBoundsInfo {
  fn as_text_bounds_info(Self) -> TextBoundsInfo
}

///|
pub impl IsTextBoundsInfo for TextBoundsInfo with fn as_text_bounds_info(self) {
  self
}

///|
pub extend TextBoundsInfo with IsTextBoundsInfo::{as_text_bounds_info}

///|
pub impl @AndroidOs.IsParcelable for TextBoundsInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TextBoundsInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for TextBoundsInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextBoundsInfo with @JavaLang.IsObject::{as_object}

///|
let f_text_bounds_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/TextBoundsInfo;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#CREATOR>
pub fn TextBoundsInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_text_bounds_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#FLAG_CHARACTER_LINEFEED>
pub const TextBoundsInfo_FLAG_CHARACTER_LINEFEED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#FLAG_CHARACTER_PUNCTUATION>
pub const TextBoundsInfo_FLAG_CHARACTER_PUNCTUATION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#FLAG_CHARACTER_WHITESPACE>
pub const TextBoundsInfo_FLAG_CHARACTER_WHITESPACE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#FLAG_LINE_IS_RTL>
pub const TextBoundsInfo_FLAG_LINE_IS_RTL : Int32 = 8

///|
let m_text_bounds_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#describeContents()>
pub fn TextBoundsInfo::describe_contents(
  self : TextBoundsInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn TextBoundsInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__end_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getEndIndex", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getEndIndex()>
pub fn TextBoundsInfo::end_index(
  self : TextBoundsInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info__end_index.invoke_i32_0(self.0)
  value
}

///|
pub fn TextBoundsInfo::end_index_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__get_character_bidi_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getCharacterBidiLevel", b"(I)I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getCharacterBidiLevel(int)>
pub fn TextBoundsInfo::get_character_bidi_level(
  self : TextBoundsInfo,
  index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info__get_character_bidi_level.invoke_i32_i32(
    self.0,
    index,
  )
  value
}

///|
pub fn TextBoundsInfo::get_character_bidi_level_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__get_character_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getCharacterBounds", b"(ILandroid/graphics/RectF;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getCharacterBounds(int,%20android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] TextBoundsInfo::get_character_bounds(
  self : TextBoundsInfo,
  index : Int32,
  bounds : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_text_bounds_info__get_character_bounds.invoke_void_i32_obj(
    self.0,
    index,
    bounds.as_rect_f().as_jobject(),
  )
}

///|
pub fn TextBoundsInfo::get_character_bounds_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__get_character_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getCharacterFlags", b"(I)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getCharacterFlags(int)>
pub fn TextBoundsInfo::get_character_flags(
  self : TextBoundsInfo,
  index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info__get_character_flags.invoke_i32_i32(
    self.0,
    index,
  )
  value
}

///|
pub fn TextBoundsInfo::get_character_flags_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__get_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getMatrix", b"(Landroid/graphics/Matrix;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] TextBoundsInfo::get_matrix(
  self : TextBoundsInfo,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_text_bounds_info__get_matrix.invoke_void_obj(
    self.0,
    matrix.as_matrix().as_jobject(),
  )
}

///|
pub fn TextBoundsInfo::get_matrix_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__get_offset_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getOffsetForPosition", b"(FF)I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getOffsetForPosition(float,%20float)>
pub fn TextBoundsInfo::get_offset_for_position(
  self : TextBoundsInfo,
  x : Float,
  y : Float,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_bounds_info__get_offset_for_position.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_text_bounds_info__get_offset_for_position.invoke_i32(
    self.0,
    args,
  )
  m_text_bounds_info__get_offset_for_position.release_args()
  value
}

///|
pub fn TextBoundsInfo::get_offset_for_position_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__get_range_for_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getRangeForRect", b"(Landroid/graphics/RectF;Landroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;)[I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getRangeForRect(android.graphics.RectF,%20android.text.SegmentFinder,%20android.text.Layout.TextInclusionStrategy)>
pub fn[
  T0 : @AndroidGraphics.IsRectF,
  T1 : @AndroidText.IsSegmentFinder,
  T2 : @AndroidText.IsLayout_TextInclusionStrategy,
] TextBoundsInfo::get_range_for_rect(
  self : TextBoundsInfo,
  area : T0,
  segment_finder : T1,
  inclusion_strategy : T2,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_bounds_info__get_range_for_rect.borrow_args(3)
  let held0 = area.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = segment_finder.as_segment_finder().as_jobject()
  args.set_obj(1, held1)
  let held2 = inclusion_strategy
    .as_layout_text_inclusion_strategy()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_text_bounds_info__get_range_for_rect.invoke_obj(self.0, args)
  m_text_bounds_info__get_range_for_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn TextBoundsInfo::get_range_for_rect_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__grapheme_segment_finder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getGraphemeSegmentFinder", b"()Landroid/text/SegmentFinder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getGraphemeSegmentFinder()>
pub fn TextBoundsInfo::grapheme_segment_finder(
  self : TextBoundsInfo,
) -> @AndroidText.SegmentFinder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info__grapheme_segment_finder.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.SegmentFinder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidText.SegmentFinder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo::grapheme_segment_finder_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__line_segment_finder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getLineSegmentFinder", b"()Landroid/text/SegmentFinder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getLineSegmentFinder()>
pub fn TextBoundsInfo::line_segment_finder(
  self : TextBoundsInfo,
) -> @AndroidText.SegmentFinder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info__line_segment_finder.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.SegmentFinder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidText.SegmentFinder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo::line_segment_finder_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__start_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getStartIndex", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getStartIndex()>
pub fn TextBoundsInfo::start_index(
  self : TextBoundsInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info__start_index.invoke_i32_0(self.0)
  value
}

///|
pub fn TextBoundsInfo::start_index_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__word_segment_finder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"getWordSegmentFinder", b"()Landroid/text/SegmentFinder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#getWordSegmentFinder()>
pub fn TextBoundsInfo::word_segment_finder(
  self : TextBoundsInfo,
) -> @AndroidText.SegmentFinder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info__word_segment_finder.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.SegmentFinder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidText.SegmentFinder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo::word_segment_finder_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TextBoundsInfo::write_to_parcel(
  self : TextBoundsInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_text_bounds_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn TextBoundsInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextBoundsInfo::cast(
  obj : T,
) -> TextBoundsInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
