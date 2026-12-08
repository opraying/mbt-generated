///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder>
/// java: android.view.inputmethod.TextBoundsInfo$Builder
pub struct TextBoundsInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextBoundsInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextBoundsInfo_Builder with fn from_jobject(
  obj,
) {
  TextBoundsInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextBoundsInfo_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/TextBoundsInfo$Builder")
}

///|
pub impl Eq for TextBoundsInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextBoundsInfo_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextBoundsInfo_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextBoundsInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextBoundsInfo_Builder with Eq::{equal, not_equal}

///|
pub extend TextBoundsInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend TextBoundsInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TextBoundsInfo_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextBoundsInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextBoundsInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextBoundsInfo_Builder {
  fn as_text_bounds_info_builder(Self) -> TextBoundsInfo_Builder
}

///|
pub impl IsTextBoundsInfo_Builder for TextBoundsInfo_Builder with fn as_text_bounds_info_builder(
  self,
) {
  self
}

///|
pub extend TextBoundsInfo_Builder with IsTextBoundsInfo_Builder::{
  as_text_bounds_info_builder,
}

///|
pub impl @JavaLang.IsObject for TextBoundsInfo_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextBoundsInfo_Builder with @JavaLang.IsObject::{as_object}

///|
let m_text_bounds_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"build", b"()Landroid/view/inputmethod/TextBoundsInfo;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#build()>
pub fn TextBoundsInfo_Builder::build(
  self : TextBoundsInfo_Builder,
) -> TextBoundsInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextBoundsInfo::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_builder__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"clear", b"()Landroid/view/inputmethod/TextBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#clear()>
pub fn TextBoundsInfo_Builder::clear(
  self : TextBoundsInfo_Builder,
) -> TextBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_builder__clear.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo_Builder::clear_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"<init>", b"(II)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#Builder(int,%20int)>
pub fn TextBoundsInfo_Builder::new(
  start : Int32,
  end : Int32,
) -> TextBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_bounds_info_builder__new.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let made = m_text_bounds_info_builder__new.invoke_new(args)
  m_text_bounds_info_builder__new.release_args()
  match made {
    Some(obj) => TextBoundsInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TextBoundsInfo_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_builder__set_character_bidi_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"setCharacterBidiLevel", b"([I)Landroid/view/inputmethod/TextBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#setCharacterBidiLevel(int[])>
pub fn TextBoundsInfo_Builder::set_character_bidi_level(
  self : TextBoundsInfo_Builder,
  character_bidi_levels : @JniRuntime.JIntArray,
) -> TextBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_builder__set_character_bidi_level.invoke_obj_obj(
    self.0,
    character_bidi_levels.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo_Builder::set_character_bidi_level_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_builder__set_character_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"setCharacterBounds", b"([F)Landroid/view/inputmethod/TextBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#setCharacterBounds(float[])>
pub fn TextBoundsInfo_Builder::set_character_bounds(
  self : TextBoundsInfo_Builder,
  character_bounds : @JniRuntime.JFloatArray,
) -> TextBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_builder__set_character_bounds.invoke_obj_obj(
    self.0,
    character_bounds.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo_Builder::set_character_bounds_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_builder__set_character_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"setCharacterFlags", b"([I)Landroid/view/inputmethod/TextBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#setCharacterFlags(int[])>
pub fn TextBoundsInfo_Builder::set_character_flags(
  self : TextBoundsInfo_Builder,
  character_flags : @JniRuntime.JIntArray,
) -> TextBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_builder__set_character_flags.invoke_obj_obj(
    self.0,
    character_flags.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo_Builder::set_character_flags_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_builder__set_grapheme_segment_finder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"setGraphemeSegmentFinder",
  b"(Landroid/text/SegmentFinder;)Landroid/view/inputmethod/TextBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#setGraphemeSegmentFinder(android.text.SegmentFinder)>
pub fn[T : @AndroidText.IsSegmentFinder] TextBoundsInfo_Builder::set_grapheme_segment_finder(
  self : TextBoundsInfo_Builder,
  grapheme_segment_finder : T,
) -> TextBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_builder__set_grapheme_segment_finder.invoke_obj_obj(
    self.0,
    grapheme_segment_finder.as_segment_finder().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo_Builder::set_grapheme_segment_finder_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_builder__set_line_segment_finder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"setLineSegmentFinder", b"(Landroid/text/SegmentFinder;)Landroid/view/inputmethod/TextBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#setLineSegmentFinder(android.text.SegmentFinder)>
pub fn[T : @AndroidText.IsSegmentFinder] TextBoundsInfo_Builder::set_line_segment_finder(
  self : TextBoundsInfo_Builder,
  line_segment_finder : T,
) -> TextBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_builder__set_line_segment_finder.invoke_obj_obj(
    self.0,
    line_segment_finder.as_segment_finder().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo_Builder::set_line_segment_finder_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_builder__set_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"setMatrix", b"(Landroid/graphics/Matrix;)Landroid/view/inputmethod/TextBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#setMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] TextBoundsInfo_Builder::set_matrix(
  self : TextBoundsInfo_Builder,
  matrix : T,
) -> TextBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_builder__set_matrix.invoke_obj_obj(
    self.0,
    matrix.as_matrix().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo_Builder::set_matrix_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_builder__set_start_and_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"setStartAndEnd", b"(II)Landroid/view/inputmethod/TextBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#setStartAndEnd(int,%20int)>
pub fn TextBoundsInfo_Builder::set_start_and_end(
  self : TextBoundsInfo_Builder,
  start : Int32,
  end : Int32,
) -> TextBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_builder__set_start_and_end.invoke_obj_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo_Builder::set_start_and_end_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_bounds_info_builder__set_word_segment_finder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextBoundsInfo$Builder", b"setWordSegmentFinder", b"(Landroid/text/SegmentFinder;)Landroid/view/inputmethod/TextBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextBoundsInfo.Builder#setWordSegmentFinder(android.text.SegmentFinder)>
pub fn[T : @AndroidText.IsSegmentFinder] TextBoundsInfo_Builder::set_word_segment_finder(
  self : TextBoundsInfo_Builder,
  word_segment_finder : T,
) -> TextBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_bounds_info_builder__set_word_segment_finder.invoke_obj_obj(
    self.0,
    word_segment_finder.as_segment_finder().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TextBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn TextBoundsInfo_Builder::set_word_segment_finder_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextBoundsInfo_Builder::cast(
  obj : T,
) -> TextBoundsInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
