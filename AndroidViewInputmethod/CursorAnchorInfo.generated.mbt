///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo>
/// java: android.view.inputmethod.CursorAnchorInfo
pub struct CursorAnchorInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorAnchorInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorAnchorInfo with fn from_jobject(obj) {
  CursorAnchorInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorAnchorInfo with fn static_class_name() {
  Some(b"android/view/inputmethod/CursorAnchorInfo")
}

///|
pub impl Eq for CursorAnchorInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorAnchorInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorAnchorInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorAnchorInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorAnchorInfo with Eq::{equal, not_equal}

///|
pub extend CursorAnchorInfo with Hash::{hash_combine, hash}

///|
pub extend CursorAnchorInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorAnchorInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CursorAnchorInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CursorAnchorInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorAnchorInfo {
  fn as_cursor_anchor_info(Self) -> CursorAnchorInfo
}

///|
pub impl IsCursorAnchorInfo for CursorAnchorInfo with fn as_cursor_anchor_info(
  self,
) {
  self
}

///|
pub extend CursorAnchorInfo with IsCursorAnchorInfo::{as_cursor_anchor_info}

///|
pub impl @AndroidOs.IsParcelable for CursorAnchorInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend CursorAnchorInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for CursorAnchorInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorAnchorInfo with @JavaLang.IsObject::{as_object}

///|
let f_cursor_anchor_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/CursorAnchorInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#CREATOR>
pub fn CursorAnchorInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_cursor_anchor_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#FLAG_HAS_INVISIBLE_REGION>
pub const CursorAnchorInfo_FLAG_HAS_INVISIBLE_REGION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#FLAG_HAS_VISIBLE_REGION>
pub const CursorAnchorInfo_FLAG_HAS_VISIBLE_REGION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#FLAG_IS_RTL>
pub const CursorAnchorInfo_FLAG_IS_RTL : Int32 = 4

///|
let m_cursor_anchor_info__composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getComposingText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getComposingText()>
pub fn CursorAnchorInfo::composing_text(
  self : CursorAnchorInfo,
) -> @JavaLang.CharSequence? {
  let value = m_cursor_anchor_info__composing_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_cursor_anchor_info__composing_text_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getComposingTextStart", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getComposingTextStart()>
pub fn CursorAnchorInfo::composing_text_start(self : CursorAnchorInfo) -> Int32 {
  let value = m_cursor_anchor_info__composing_text_start.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_anchor_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#describeContents()>
pub fn CursorAnchorInfo::describe_contents(self : CursorAnchorInfo) -> Int32 {
  let value = m_cursor_anchor_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_anchor_info__editor_bounds_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getEditorBoundsInfo", b"()Landroid/view/inputmethod/EditorBoundsInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getEditorBoundsInfo()>
pub fn CursorAnchorInfo::editor_bounds_info(
  self : CursorAnchorInfo,
) -> EditorBoundsInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_cursor_anchor_info__editor_bounds_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(EditorBoundsInfo::from_jobject(obj))
  }
}

///|
pub fn CursorAnchorInfo::editor_bounds_info_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cursor_anchor_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CursorAnchorInfo::equals(
  self : CursorAnchorInfo,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_cursor_anchor_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_cursor_anchor_info__get_character_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getCharacterBounds", b"(I)Landroid/graphics/RectF;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getCharacterBounds(int)>
pub fn CursorAnchorInfo::get_character_bounds(
  self : CursorAnchorInfo,
  index : Int32,
) -> @AndroidGraphics.RectF? {
  let value = m_cursor_anchor_info__get_character_bounds.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.RectF::from_jobject(obj))
  }
}

///|
let m_cursor_anchor_info__get_character_bounds_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getCharacterBoundsFlags", b"(I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getCharacterBoundsFlags(int)>
pub fn CursorAnchorInfo::get_character_bounds_flags(
  self : CursorAnchorInfo,
  index : Int32,
) -> Int32 {
  let value = m_cursor_anchor_info__get_character_bounds_flags.invoke_i32_i32(
    self.0,
    index,
  )
  value
}

///|
let m_cursor_anchor_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#hashCode()>
pub fn CursorAnchorInfo::hash_code(self : CursorAnchorInfo) -> Int32 {
  let value = m_cursor_anchor_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_anchor_info__insertion_marker_baseline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getInsertionMarkerBaseline", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getInsertionMarkerBaseline()>
pub fn CursorAnchorInfo::insertion_marker_baseline(
  self : CursorAnchorInfo,
) -> Float {
  let value = m_cursor_anchor_info__insertion_marker_baseline.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_cursor_anchor_info__insertion_marker_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getInsertionMarkerBottom", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getInsertionMarkerBottom()>
pub fn CursorAnchorInfo::insertion_marker_bottom(
  self : CursorAnchorInfo,
) -> Float {
  let value = m_cursor_anchor_info__insertion_marker_bottom.invoke_f32_0(self.0)
  value
}

///|
let m_cursor_anchor_info__insertion_marker_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getInsertionMarkerFlags", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getInsertionMarkerFlags()>
pub fn CursorAnchorInfo::insertion_marker_flags(
  self : CursorAnchorInfo,
) -> Int32 {
  let value = m_cursor_anchor_info__insertion_marker_flags.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_anchor_info__insertion_marker_horizontal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getInsertionMarkerHorizontal",
  b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getInsertionMarkerHorizontal()>
pub fn CursorAnchorInfo::insertion_marker_horizontal(
  self : CursorAnchorInfo,
) -> Float {
  let value = m_cursor_anchor_info__insertion_marker_horizontal.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_cursor_anchor_info__insertion_marker_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getInsertionMarkerTop", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getInsertionMarkerTop()>
pub fn CursorAnchorInfo::insertion_marker_top(self : CursorAnchorInfo) -> Float {
  let value = m_cursor_anchor_info__insertion_marker_top.invoke_f32_0(self.0)
  value
}

///|
let m_cursor_anchor_info__matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getMatrix", b"()Landroid/graphics/Matrix;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getMatrix()>
pub fn CursorAnchorInfo::matrix(
  self : CursorAnchorInfo,
) -> @AndroidGraphics.Matrix? {
  let value = m_cursor_anchor_info__matrix.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Matrix::from_jobject(obj))
  }
}

///|
let m_cursor_anchor_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#CursorAnchorInfo(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] CursorAnchorInfo::new(
  source : T,
) -> CursorAnchorInfo {
  let made = m_cursor_anchor_info__new.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => CursorAnchorInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorAnchorInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_anchor_info__selection_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getSelectionEnd", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getSelectionEnd()>
pub fn CursorAnchorInfo::selection_end(self : CursorAnchorInfo) -> Int32 {
  let value = m_cursor_anchor_info__selection_end.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_anchor_info__selection_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getSelectionStart", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getSelectionStart()>
pub fn CursorAnchorInfo::selection_start(self : CursorAnchorInfo) -> Int32 {
  let value = m_cursor_anchor_info__selection_start.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_anchor_info__text_appearance_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getTextAppearanceInfo", b"()Landroid/view/inputmethod/TextAppearanceInfo;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getTextAppearanceInfo()>
pub fn CursorAnchorInfo::text_appearance_info(
  self : CursorAnchorInfo,
) -> TextAppearanceInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_cursor_anchor_info__text_appearance_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TextAppearanceInfo::from_jobject(obj))
  }
}

///|
pub fn CursorAnchorInfo::text_appearance_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_cursor_anchor_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#toString()>
pub fn CursorAnchorInfo::to_string_(self : CursorAnchorInfo) -> String? {
  let value = m_cursor_anchor_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_cursor_anchor_info__visible_line_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"getVisibleLineBounds", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/graphics/RectF;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#getVisibleLineBounds()>
pub fn CursorAnchorInfo::visible_line_bounds(
  self : CursorAnchorInfo,
) -> @JavaUtil.List[@AndroidGraphics.RectF] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_cursor_anchor_info__visible_line_bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn CursorAnchorInfo::visible_line_bounds_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_cursor_anchor_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/CursorAnchorInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/CursorAnchorInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] CursorAnchorInfo::write_to_parcel(
  self : CursorAnchorInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_cursor_anchor_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorAnchorInfo::cast(
  obj : T,
) -> CursorAnchorInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
