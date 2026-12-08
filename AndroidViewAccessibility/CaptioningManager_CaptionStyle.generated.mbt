///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle>
/// java: android.view.accessibility.CaptioningManager$CaptionStyle
pub struct CaptioningManager_CaptionStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaptioningManager_CaptionStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaptioningManager_CaptionStyle with fn from_jobject(
  obj,
) {
  CaptioningManager_CaptionStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaptioningManager_CaptionStyle with fn static_class_name() {
  Some(b"android/view/accessibility/CaptioningManager$CaptionStyle")
}

///|
pub impl Eq for CaptioningManager_CaptionStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaptioningManager_CaptionStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaptioningManager_CaptionStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaptioningManager_CaptionStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaptioningManager_CaptionStyle with Eq::{equal, not_equal}

///|
pub extend CaptioningManager_CaptionStyle with Hash::{hash_combine, hash}

///|
pub extend CaptioningManager_CaptionStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for CaptioningManager_CaptionStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CaptioningManager_CaptionStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaptioningManager_CaptionStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaptioningManager_CaptionStyle {
  fn as_captioning_manager_caption_style(Self) -> CaptioningManager_CaptionStyle
}

///|
pub impl IsCaptioningManager_CaptionStyle for CaptioningManager_CaptionStyle with fn as_captioning_manager_caption_style(
  self,
) {
  self
}

///|
pub extend CaptioningManager_CaptionStyle with IsCaptioningManager_CaptionStyle::{
  as_captioning_manager_caption_style,
}

///|
pub impl @JavaLang.IsObject for CaptioningManager_CaptionStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaptioningManager_CaptionStyle with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#EDGE_TYPE_DEPRESSED>
pub const CaptioningManager_CaptionStyle_EDGE_TYPE_DEPRESSED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#EDGE_TYPE_DROP_SHADOW>
pub const CaptioningManager_CaptionStyle_EDGE_TYPE_DROP_SHADOW : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#EDGE_TYPE_NONE>
pub const CaptioningManager_CaptionStyle_EDGE_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#EDGE_TYPE_OUTLINE>
pub const CaptioningManager_CaptionStyle_EDGE_TYPE_OUTLINE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#EDGE_TYPE_RAISED>
pub const CaptioningManager_CaptionStyle_EDGE_TYPE_RAISED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#EDGE_TYPE_UNSPECIFIED>
pub const CaptioningManager_CaptionStyle_EDGE_TYPE_UNSPECIFIED : Int32 = -1

///|
let f_captioning_manager_caption_style__background_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"backgroundColor",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#backgroundColor>
pub fn CaptioningManager_CaptionStyle::get_background_color(
  self : CaptioningManager_CaptionStyle,
) -> Int32 {
  f_captioning_manager_caption_style__background_color.get_i32(self.0)
}

///|
let f_captioning_manager_caption_style__edge_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"edgeColor", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#edgeColor>
pub fn CaptioningManager_CaptionStyle::get_edge_color(
  self : CaptioningManager_CaptionStyle,
) -> Int32 {
  f_captioning_manager_caption_style__edge_color.get_i32(self.0)
}

///|
let f_captioning_manager_caption_style__edge_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"edgeType", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#edgeType>
pub fn CaptioningManager_CaptionStyle::get_edge_type(
  self : CaptioningManager_CaptionStyle,
) -> Int32 {
  f_captioning_manager_caption_style__edge_type.get_i32(self.0)
}

///|
let f_captioning_manager_caption_style__foreground_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"foregroundColor",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#foregroundColor>
pub fn CaptioningManager_CaptionStyle::get_foreground_color(
  self : CaptioningManager_CaptionStyle,
) -> Int32 {
  f_captioning_manager_caption_style__foreground_color.get_i32(self.0)
}

///|
let f_captioning_manager_caption_style__window_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"windowColor", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#windowColor>
pub fn CaptioningManager_CaptionStyle::get_window_color(
  self : CaptioningManager_CaptionStyle,
) -> Int32 {
  f_captioning_manager_caption_style__window_color.get_i32(self.0)
}

///|
let m_captioning_manager_caption_style__has_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"hasBackgroundColor",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#hasBackgroundColor()>
pub fn CaptioningManager_CaptionStyle::has_background_color(
  self : CaptioningManager_CaptionStyle,
) -> Bool {
  let value = m_captioning_manager_caption_style__has_background_color.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_captioning_manager_caption_style__has_edge_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"hasEdgeColor",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#hasEdgeColor()>
pub fn CaptioningManager_CaptionStyle::has_edge_color(
  self : CaptioningManager_CaptionStyle,
) -> Bool {
  let value = m_captioning_manager_caption_style__has_edge_color.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_captioning_manager_caption_style__has_edge_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"hasEdgeType", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#hasEdgeType()>
pub fn CaptioningManager_CaptionStyle::has_edge_type(
  self : CaptioningManager_CaptionStyle,
) -> Bool {
  let value = m_captioning_manager_caption_style__has_edge_type.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_captioning_manager_caption_style__has_foreground_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"hasForegroundColor",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#hasForegroundColor()>
pub fn CaptioningManager_CaptionStyle::has_foreground_color(
  self : CaptioningManager_CaptionStyle,
) -> Bool {
  let value = m_captioning_manager_caption_style__has_foreground_color.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_captioning_manager_caption_style__has_window_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"hasWindowColor",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#hasWindowColor()>
pub fn CaptioningManager_CaptionStyle::has_window_color(
  self : CaptioningManager_CaptionStyle,
) -> Bool {
  let value = m_captioning_manager_caption_style__has_window_color.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_captioning_manager_caption_style__typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptionStyle", b"getTypeface", b"()Landroid/graphics/Typeface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptionStyle#getTypeface()>
pub fn CaptioningManager_CaptionStyle::typeface(
  self : CaptioningManager_CaptionStyle,
) -> @AndroidGraphics.Typeface? {
  let value = m_captioning_manager_caption_style__typeface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CaptioningManager_CaptionStyle::cast(
  obj : T,
) -> CaptioningManager_CaptionStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
