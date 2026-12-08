///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder>
/// java: android.view.inputmethod.CursorAnchorInfo$Builder
pub struct CursorAnchorInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorAnchorInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorAnchorInfo_Builder with fn from_jobject(
  obj,
) {
  CursorAnchorInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorAnchorInfo_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/CursorAnchorInfo$Builder")
}

///|
pub impl Eq for CursorAnchorInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorAnchorInfo_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorAnchorInfo_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorAnchorInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorAnchorInfo_Builder with Eq::{equal, not_equal}

///|
pub extend CursorAnchorInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend CursorAnchorInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorAnchorInfo_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CursorAnchorInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CursorAnchorInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorAnchorInfo_Builder {
  fn as_cursor_anchor_info_builder(Self) -> CursorAnchorInfo_Builder
}

///|
pub impl IsCursorAnchorInfo_Builder for CursorAnchorInfo_Builder with fn as_cursor_anchor_info_builder(
  self,
) {
  self
}

///|
pub extend CursorAnchorInfo_Builder with IsCursorAnchorInfo_Builder::{
  as_cursor_anchor_info_builder,
}

///|
pub impl @JavaLang.IsObject for CursorAnchorInfo_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorAnchorInfo_Builder with @JavaLang.IsObject::{as_object}

///|
let m_cursor_anchor_info_builder__add_character_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"addCharacterBounds", b"(IFFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#addCharacterBounds(int,%20float,%20float,%20float,%20float,%20int)>
pub fn CursorAnchorInfo_Builder::add_character_bounds(
  self : CursorAnchorInfo_Builder,
  index : Int32,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  flags : Int32,
) -> CursorAnchorInfo_Builder {
  let args = m_cursor_anchor_info_builder__add_character_bounds.borrow_args(6)
  args.set_i32(0, index)
  args.set_f32(1, left)
  args.set_f32(2, top)
  args.set_f32(3, right)
  args.set_f32(4, bottom)
  args.set_i32(5, flags)
  let value = m_cursor_anchor_info_builder__add_character_bounds.invoke_obj(
    self.0,
    args,
  )
  m_cursor_anchor_info_builder__add_character_bounds.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorAnchorInfo_Builder::from_jobject(obj)
  }
}

///|
let m_cursor_anchor_info_builder__add_visible_line_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"addVisibleLineBounds",
  b"(FFFF)Landroid/view/inputmethod/CursorAnchorInfo$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#addVisibleLineBounds(float,%20float,%20float,%20float)>
pub fn CursorAnchorInfo_Builder::add_visible_line_bounds(
  self : CursorAnchorInfo_Builder,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> CursorAnchorInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_cursor_anchor_info_builder__add_visible_line_bounds.borrow_args(
    4,
  )
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let value = m_cursor_anchor_info_builder__add_visible_line_bounds.invoke_obj(
    self.0,
    args,
  )
  m_cursor_anchor_info_builder__add_visible_line_bounds.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorAnchorInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn CursorAnchorInfo_Builder::add_visible_line_bounds_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_cursor_anchor_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"build", b"()Landroid/view/inputmethod/CursorAnchorInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#build()>
pub fn CursorAnchorInfo_Builder::build(
  self : CursorAnchorInfo_Builder,
) -> CursorAnchorInfo? {
  let value = m_cursor_anchor_info_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CursorAnchorInfo::from_jobject(obj))
  }
}

///|
let m_cursor_anchor_info_builder__clear_visible_line_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"clearVisibleLineBounds",
  b"()Landroid/view/inputmethod/CursorAnchorInfo$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#clearVisibleLineBounds()>
pub fn CursorAnchorInfo_Builder::clear_visible_line_bounds(
  self : CursorAnchorInfo_Builder,
) -> CursorAnchorInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_cursor_anchor_info_builder__clear_visible_line_bounds.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorAnchorInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn CursorAnchorInfo_Builder::clear_visible_line_bounds_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_cursor_anchor_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#Builder()>
pub fn CursorAnchorInfo_Builder::new() -> CursorAnchorInfo_Builder {
  let made = m_cursor_anchor_info_builder__new.invoke_new_0()
  match made {
    Some(obj) => CursorAnchorInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_anchor_info_builder__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#reset()>
pub fn CursorAnchorInfo_Builder::reset(self : CursorAnchorInfo_Builder) -> Unit {
  m_cursor_anchor_info_builder__reset.invoke_void_0(self.0)
}

///|
let m_cursor_anchor_info_builder__set_composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"setComposingText", b"(ILjava/lang/CharSequence;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#setComposingText(int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CursorAnchorInfo_Builder::set_composing_text(
  self : CursorAnchorInfo_Builder,
  composing_text_start : Int32,
  composing_text : T,
) -> CursorAnchorInfo_Builder {
  let value = m_cursor_anchor_info_builder__set_composing_text.invoke_obj_i32_obj(
    self.0,
    composing_text_start,
    composing_text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorAnchorInfo_Builder::from_jobject(obj)
  }
}

///|
let m_cursor_anchor_info_builder__set_editor_bounds_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"setEditorBoundsInfo", b"(Landroid/view/inputmethod/EditorBoundsInfo;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#setEditorBoundsInfo(android.view.inputmethod.EditorBoundsInfo)>
pub fn[T : IsEditorBoundsInfo] CursorAnchorInfo_Builder::set_editor_bounds_info(
  self : CursorAnchorInfo_Builder,
  bounds : T?,
) -> CursorAnchorInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_editor_bounds_info().as_jobject()
  }
  let value = m_cursor_anchor_info_builder__set_editor_bounds_info.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorAnchorInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn CursorAnchorInfo_Builder::set_editor_bounds_info_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cursor_anchor_info_builder__set_insertion_marker_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"setInsertionMarkerLocation",
  b"(FFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#setInsertionMarkerLocation(float,%20float,%20float,%20float,%20int)>
pub fn CursorAnchorInfo_Builder::set_insertion_marker_location(
  self : CursorAnchorInfo_Builder,
  horizontal_position : Float,
  line_top : Float,
  line_baseline : Float,
  line_bottom : Float,
  flags : Int32,
) -> CursorAnchorInfo_Builder {
  let args = m_cursor_anchor_info_builder__set_insertion_marker_location.borrow_args(
    5,
  )
  args.set_f32(0, horizontal_position)
  args.set_f32(1, line_top)
  args.set_f32(2, line_baseline)
  args.set_f32(3, line_bottom)
  args.set_i32(4, flags)
  let value = m_cursor_anchor_info_builder__set_insertion_marker_location.invoke_obj(
    self.0,
    args,
  )
  m_cursor_anchor_info_builder__set_insertion_marker_location.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorAnchorInfo_Builder::from_jobject(obj)
  }
}

///|
let m_cursor_anchor_info_builder__set_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"setMatrix", b"(Landroid/graphics/Matrix;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#setMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] CursorAnchorInfo_Builder::set_matrix(
  self : CursorAnchorInfo_Builder,
  matrix : T,
) -> CursorAnchorInfo_Builder {
  let value = m_cursor_anchor_info_builder__set_matrix.invoke_obj_obj(
    self.0,
    matrix.as_matrix().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorAnchorInfo_Builder::from_jobject(obj)
  }
}

///|
let m_cursor_anchor_info_builder__set_selection_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"setSelectionRange", b"(II)Landroid/view/inputmethod/CursorAnchorInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#setSelectionRange(int,%20int)>
pub fn CursorAnchorInfo_Builder::set_selection_range(
  self : CursorAnchorInfo_Builder,
  new_start : Int32,
  new_end : Int32,
) -> CursorAnchorInfo_Builder {
  let value = m_cursor_anchor_info_builder__set_selection_range.invoke_obj_i32_i32(
    self.0,
    new_start,
    new_end,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorAnchorInfo_Builder::from_jobject(obj)
  }
}

///|
let m_cursor_anchor_info_builder__set_text_appearance_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo$Builder", b"setTextAppearanceInfo",
  b"(Landroid/view/inputmethod/TextAppearanceInfo;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo.Builder#setTextAppearanceInfo(android.view.inputmethod.TextAppearanceInfo)>
pub fn[T : IsTextAppearanceInfo] CursorAnchorInfo_Builder::set_text_appearance_info(
  self : CursorAnchorInfo_Builder,
  text_appearance_info : T?,
) -> CursorAnchorInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match text_appearance_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_appearance_info().as_jobject()
  }
  let value = m_cursor_anchor_info_builder__set_text_appearance_info.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorAnchorInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn CursorAnchorInfo_Builder::set_text_appearance_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorAnchorInfo_Builder::cast(
  obj : T,
) -> CursorAnchorInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
