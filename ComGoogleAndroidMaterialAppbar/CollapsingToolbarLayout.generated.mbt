///|
/// CollapsingToolbarLayout is a wrapper for `Toolbar` which implements a collapsing app bar.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout>
/// java: com.google.android.material.appbar.CollapsingToolbarLayout
pub struct CollapsingToolbarLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout with fn from_jobject(
  obj,
) {
  CollapsingToolbarLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout with fn static_class_name() {
  Some(b"com/google/android/material/appbar/CollapsingToolbarLayout")
}

///|
pub impl Eq for CollapsingToolbarLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CollapsingToolbarLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CollapsingToolbarLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CollapsingToolbarLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CollapsingToolbarLayout with Eq::{equal, not_equal}

///|
pub extend CollapsingToolbarLayout with Hash::{hash_combine, hash}

///|
pub extend CollapsingToolbarLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for CollapsingToolbarLayout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CollapsingToolbarLayout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CollapsingToolbarLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsCollapsingToolbarLayout {
  fn as_collapsing_toolbar_layout(Self) -> CollapsingToolbarLayout
}

///|
pub impl IsCollapsingToolbarLayout for CollapsingToolbarLayout with fn as_collapsing_toolbar_layout(
  self,
) {
  self
}

///|
pub extend CollapsingToolbarLayout with IsCollapsingToolbarLayout::{
  as_collapsing_toolbar_layout,
}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for CollapsingToolbarLayout with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for CollapsingToolbarLayout with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for CollapsingToolbarLayout with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewGroup for CollapsingToolbarLayout with fn as_view_group(
  self,
) {
  @AndroidView.ViewGroup::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout with @AndroidView.IsViewGroup::{
  as_view_group,
}

///|
pub impl @AndroidView.IsViewManager for CollapsingToolbarLayout with fn as_view_manager(
  self,
) {
  @AndroidView.ViewManager::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout with @AndroidView.IsViewManager::{
  as_view_manager,
}

///|
pub impl @AndroidView.IsViewParent for CollapsingToolbarLayout with fn as_view_parent(
  self,
) {
  @AndroidView.ViewParent::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout with @AndroidView.IsViewParent::{
  as_view_parent,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for CollapsingToolbarLayout with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @AndroidWidget.IsFrameLayout for CollapsingToolbarLayout with fn as_frame_layout(
  self,
) {
  @AndroidWidget.FrameLayout::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout with @AndroidWidget.IsFrameLayout::{
  as_frame_layout,
}

///|
pub impl @JavaLang.IsObject for CollapsingToolbarLayout with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#TITLE_COLLAPSE_MODE_FADE>
pub const CollapsingToolbarLayout_TITLE_COLLAPSE_MODE_FADE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#TITLE_COLLAPSE_MODE_SCALE>
pub const CollapsingToolbarLayout_TITLE_COLLAPSE_MODE_SCALE : Int32 = 0

///|
let m_collapsing_toolbar_layout__check_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"checkLayoutParams",
  b"(Landroid/view/ViewGroup$LayoutParams;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#checkLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout::check_layout_params(
  self : CollapsingToolbarLayout,
  p : T,
) -> Bool {
  let value = m_collapsing_toolbar_layout__check_layout_params.invoke_bool_obj(
    self.0,
    p.as_view_group_layout_params().as_jobject(),
  )
  value
}

///|
let m_collapsing_toolbar_layout__collapsed_subtitle_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getCollapsedSubtitleTextSize",
  b"()F", false,
)

///|
/// Returns the text size of the collapsed subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getCollapsedSubtitleTextSize()>
pub fn CollapsingToolbarLayout::collapsed_subtitle_text_size(
  self : CollapsingToolbarLayout,
) -> Float {
  let value = m_collapsing_toolbar_layout__collapsed_subtitle_text_size.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__collapsed_subtitle_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getCollapsedSubtitleTypeface",
  b"()Landroid/graphics/Typeface;", false,
)

///|
/// Returns the typeface used for the collapsed subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getCollapsedSubtitleTypeface()>
pub fn CollapsingToolbarLayout::collapsed_subtitle_typeface(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.Typeface {
  let value = m_collapsing_toolbar_layout__collapsed_subtitle_typeface.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Typeface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Typeface::from_jobject(obj)
  }
}

///|
let m_collapsing_toolbar_layout__collapsed_title_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getCollapsedTitleGravity",
  b"()I", false,
)

///|
/// Returns the horizontal and vertical alignment for titles when collapsed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getCollapsedTitleGravity()>
pub fn CollapsingToolbarLayout::collapsed_title_gravity(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__collapsed_title_gravity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__collapsed_title_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getCollapsedTitleTextSize",
  b"()F", false,
)

///|
/// Returns the text size of the collapsed title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getCollapsedTitleTextSize()>
pub fn CollapsingToolbarLayout::collapsed_title_text_size(
  self : CollapsingToolbarLayout,
) -> Float {
  let value = m_collapsing_toolbar_layout__collapsed_title_text_size.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__collapsed_title_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getCollapsedTitleTypeface",
  b"()Landroid/graphics/Typeface;", false,
)

///|
/// Returns the typeface used for the collapsed title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getCollapsedTitleTypeface()>
pub fn CollapsingToolbarLayout::collapsed_title_typeface(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.Typeface {
  let value = m_collapsing_toolbar_layout__collapsed_title_typeface.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Typeface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Typeface::from_jobject(obj)
  }
}

///|
let m_collapsing_toolbar_layout__content_scrim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getContentScrim",
  b"()Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Returns the drawable which is used for the foreground scrim.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getContentScrim()>
pub fn CollapsingToolbarLayout::content_scrim(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_collapsing_toolbar_layout__content_scrim.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_collapsing_toolbar_layout__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] CollapsingToolbarLayout::draw(
  self : CollapsingToolbarLayout,
  canvas : T,
) -> Unit {
  m_collapsing_toolbar_layout__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_collapsing_toolbar_layout__draw_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"drawChild", b"(Landroid/graphics/Canvas;Landroid/view/View;J)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#drawChild(android.graphics.Canvas,%20android.view.View,%20long)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidView.IsView] CollapsingToolbarLayout::draw_child(
  self : CollapsingToolbarLayout,
  canvas : T0,
  child : T1,
  drawing_time : Int64,
) -> Bool {
  let args = m_collapsing_toolbar_layout__draw_child.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, drawing_time)
  let value = m_collapsing_toolbar_layout__draw_child.invoke_bool(self.0, args)
  m_collapsing_toolbar_layout__draw_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_collapsing_toolbar_layout__drawable_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"drawableStateChanged",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#drawableStateChanged()>
pub fn CollapsingToolbarLayout::drawable_state_changed(
  self : CollapsingToolbarLayout,
) -> Unit {
  m_collapsing_toolbar_layout__drawable_state_changed.invoke_void_0(self.0)
}

///|
let m_collapsing_toolbar_layout__expanded_subtitle_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getExpandedSubtitleTextSize",
  b"()F", false,
)

///|
/// Returns the text size of the expanded subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getExpandedSubtitleTextSize()>
pub fn CollapsingToolbarLayout::expanded_subtitle_text_size(
  self : CollapsingToolbarLayout,
) -> Float {
  let value = m_collapsing_toolbar_layout__expanded_subtitle_text_size.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__expanded_subtitle_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getExpandedSubtitleTypeface",
  b"()Landroid/graphics/Typeface;", false,
)

///|
/// Returns the typeface used for the expanded subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getExpandedSubtitleTypeface()>
pub fn CollapsingToolbarLayout::expanded_subtitle_typeface(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.Typeface {
  let value = m_collapsing_toolbar_layout__expanded_subtitle_typeface.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Typeface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Typeface::from_jobject(obj)
  }
}

///|
let m_collapsing_toolbar_layout__expanded_title_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getExpandedTitleGravity",
  b"()I", false,
)

///|
/// Returns the horizontal and vertical alignment for titles when expanded.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getExpandedTitleGravity()>
pub fn CollapsingToolbarLayout::expanded_title_gravity(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__expanded_title_gravity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__expanded_title_margin_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getExpandedTitleMarginBottom",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getExpandedTitleMarginBottom()>
pub fn CollapsingToolbarLayout::expanded_title_margin_bottom(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__expanded_title_margin_bottom.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__expanded_title_margin_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getExpandedTitleMarginEnd",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getExpandedTitleMarginEnd()>
pub fn CollapsingToolbarLayout::expanded_title_margin_end(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__expanded_title_margin_end.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__expanded_title_margin_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getExpandedTitleMarginStart",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getExpandedTitleMarginStart()>
pub fn CollapsingToolbarLayout::expanded_title_margin_start(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__expanded_title_margin_start.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__expanded_title_margin_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getExpandedTitleMarginTop",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getExpandedTitleMarginTop()>
pub fn CollapsingToolbarLayout::expanded_title_margin_top(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__expanded_title_margin_top.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__expanded_title_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getExpandedTitleSpacing",
  b"()I", false,
)

///|
/// Returns the spacing between the expanded title and subtitle in pixels
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getExpandedTitleSpacing()>
pub fn CollapsingToolbarLayout::expanded_title_spacing(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__expanded_title_spacing.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__expanded_title_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getExpandedTitleTextSize",
  b"()F", false,
)

///|
/// Returns the text size of the expanded title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getExpandedTitleTextSize()>
pub fn CollapsingToolbarLayout::expanded_title_text_size(
  self : CollapsingToolbarLayout,
) -> Float {
  let value = m_collapsing_toolbar_layout__expanded_title_text_size.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__expanded_title_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getExpandedTitleTypeface",
  b"()Landroid/graphics/Typeface;", false,
)

///|
/// Returns the typeface used for the expanded title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getExpandedTitleTypeface()>
pub fn CollapsingToolbarLayout::expanded_title_typeface(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.Typeface {
  let value = m_collapsing_toolbar_layout__expanded_title_typeface.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Typeface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Typeface::from_jobject(obj)
  }
}

///|
let m_collapsing_toolbar_layout__generate_default_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"generateDefaultLayoutParams",
  b"()Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#generateDefaultLayoutParams()>
pub fn CollapsingToolbarLayout::generate_default_layout_params(
  self : CollapsingToolbarLayout,
) -> CollapsingToolbarLayout_LayoutParams? {
  let value = m_collapsing_toolbar_layout__generate_default_layout_params.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(CollapsingToolbarLayout_LayoutParams::from_jobject(obj))
  }
}

///|
let m_collapsing_toolbar_layout__generate_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"generateLayoutParams",
  b"(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#generateLayoutParams(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] CollapsingToolbarLayout::generate_layout_params(
  self : CollapsingToolbarLayout,
  attrs : T,
) -> @AndroidWidget.FrameLayout_LayoutParams? {
  let value = m_collapsing_toolbar_layout__generate_layout_params.invoke_obj_obj(
    self.0,
    attrs.as_attribute_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidWidget.FrameLayout_LayoutParams::from_jobject(obj))
  }
}

///|
let m_collapsing_toolbar_layout__generate_layout_params_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"generateLayoutParams",
  b"(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/FrameLayout$LayoutParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout::generate_layout_params_layout_params(
  self : CollapsingToolbarLayout,
  p : T,
) -> @AndroidWidget.FrameLayout_LayoutParams? {
  let value = m_collapsing_toolbar_layout__generate_layout_params_layout_params.invoke_obj_obj(
    self.0,
    p.as_view_group_layout_params().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidWidget.FrameLayout_LayoutParams::from_jobject(obj))
  }
}

///|
let m_collapsing_toolbar_layout__hyphenation_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getHyphenationFrequency",
  b"()I", false,
)

///|
/// Gets the hyphenation frequency of the title text, or -1 if not set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getHyphenationFrequency()>
pub fn CollapsingToolbarLayout::hyphenation_frequency(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__hyphenation_frequency.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__is_extra_multiline_height_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"isExtraMultilineHeightEnabled",
  b"()Z", false,
)

///|
/// Gets whether extra height should be added when the title text spans across multiple lines.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#isExtraMultilineHeightEnabled()>
pub fn CollapsingToolbarLayout::is_extra_multiline_height_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  let value = m_collapsing_toolbar_layout__is_extra_multiline_height_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__is_force_apply_system_window_inset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"isForceApplySystemWindowInsetTop",
  b"()Z", false,
)

///|
/// Gets whether the top system window inset should be respected regardless of what the layout_height} of the `CollapsingToolbarLayout` is set to.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#isForceApplySystemWindowInsetTop()>
pub fn CollapsingToolbarLayout::is_force_apply_system_window_inset_top(
  self : CollapsingToolbarLayout,
) -> Bool {
  let value = m_collapsing_toolbar_layout__is_force_apply_system_window_inset_top.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__is_rtl_text_direction_heuristics_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"isRtlTextDirectionHeuristicsEnabled",
  b"()Z", false,
)

///|
/// Gets whether `TextDirectionHeuristics` should be used to determine whether the title text is RTL.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#isRtlTextDirectionHeuristicsEnabled()>
pub fn CollapsingToolbarLayout::is_rtl_text_direction_heuristics_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  let value = m_collapsing_toolbar_layout__is_rtl_text_direction_heuristics_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__is_title_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"isTitleEnabled",
  b"()Z", false,
)

///|
/// Returns whether this view is currently displaying its own title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#isTitleEnabled()>
pub fn CollapsingToolbarLayout::is_title_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  let value = m_collapsing_toolbar_layout__is_title_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__line_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getLineCount",
  b"()I", false,
)

///|
/// Gets the current number of lines of the title text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getLineCount()>
pub fn CollapsingToolbarLayout::line_count(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__line_count.invoke_i32_0(self.0)
  value
}

///|
let m_collapsing_toolbar_layout__line_spacing_add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getLineSpacingAdd",
  b"()F", false,
)

///|
/// Gets the line spacing addition of the title text, or -1 if not set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getLineSpacingAdd()>
pub fn CollapsingToolbarLayout::line_spacing_add(
  self : CollapsingToolbarLayout,
) -> Float {
  let value = m_collapsing_toolbar_layout__line_spacing_add.invoke_f32_0(self.0)
  value
}

///|
let m_collapsing_toolbar_layout__line_spacing_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getLineSpacingMultiplier",
  b"()F", false,
)

///|
/// Gets the line spacing multiplier of the title text, or -1 if not set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getLineSpacingMultiplier()>
pub fn CollapsingToolbarLayout::line_spacing_multiplier(
  self : CollapsingToolbarLayout,
) -> Float {
  let value = m_collapsing_toolbar_layout__line_spacing_multiplier.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getMaxLines",
  b"()I", false,
)

///|
/// Gets the maximum number of lines to display in the expanded state.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getMaxLines()>
pub fn CollapsingToolbarLayout::max_lines(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__max_lines.invoke_i32_0(self.0)
  value
}

///|
let m_collapsing_toolbar_layout__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#CollapsingToolbarLayout(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] CollapsingToolbarLayout::new(
  context : T,
) -> CollapsingToolbarLayout {
  let made = m_collapsing_toolbar_layout__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => CollapsingToolbarLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollapsingToolbarLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_collapsing_toolbar_layout__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#CollapsingToolbarLayout(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] CollapsingToolbarLayout::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> CollapsingToolbarLayout {
  let args = m_collapsing_toolbar_layout__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_collapsing_toolbar_layout__new_attribute_set.invoke_new(args)
  m_collapsing_toolbar_layout__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CollapsingToolbarLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollapsingToolbarLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_collapsing_toolbar_layout__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#CollapsingToolbarLayout(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] CollapsingToolbarLayout::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> CollapsingToolbarLayout {
  let args = m_collapsing_toolbar_layout__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_collapsing_toolbar_layout__new_attribute_set_int.invoke_new(args)
  m_collapsing_toolbar_layout__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CollapsingToolbarLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollapsingToolbarLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_collapsing_toolbar_layout__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"onAttachedToWindow",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#onAttachedToWindow()>
pub fn CollapsingToolbarLayout::on_attached_to_window(
  self : CollapsingToolbarLayout,
) -> Unit {
  m_collapsing_toolbar_layout__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_collapsing_toolbar_layout__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"onConfigurationChanged",
  b"(Landroid/content/res/Configuration;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] CollapsingToolbarLayout::on_configuration_changed(
  self : CollapsingToolbarLayout,
  new_config : T,
) -> Unit {
  m_collapsing_toolbar_layout__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_collapsing_toolbar_layout__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"onDetachedFromWindow",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#onDetachedFromWindow()>
pub fn CollapsingToolbarLayout::on_detached_from_window(
  self : CollapsingToolbarLayout,
) -> Unit {
  m_collapsing_toolbar_layout__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_collapsing_toolbar_layout__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"onLayout", b"(ZIIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::on_layout(
  self : CollapsingToolbarLayout,
  changed : Bool,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_collapsing_toolbar_layout__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_collapsing_toolbar_layout__on_layout.invoke_void(self.0, args)
  m_collapsing_toolbar_layout__on_layout.release_args()
}

///|
let m_collapsing_toolbar_layout__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"onMeasure", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#onMeasure(int,%20int)>
pub fn CollapsingToolbarLayout::on_measure(
  self : CollapsingToolbarLayout,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_collapsing_toolbar_layout__on_size_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"onSizeChanged",
  b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#onSizeChanged(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::on_size_changed(
  self : CollapsingToolbarLayout,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__on_size_changed.invoke_void_i32_i32_i32_i32(
    self.0,
    w,
    h,
    oldw,
    oldh,
  )
}

///|
let m_collapsing_toolbar_layout__scrim_animation_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getScrimAnimationDuration",
  b"()J", false,
)

///|
/// Returns the duration in milliseconds used for scrim visibility animations.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getScrimAnimationDuration()>
pub fn CollapsingToolbarLayout::scrim_animation_duration(
  self : CollapsingToolbarLayout,
) -> Int64 {
  let value = m_collapsing_toolbar_layout__scrim_animation_duration.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__scrim_visible_height_trigger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getScrimVisibleHeightTrigger",
  b"()I", false,
)

///|
/// Returns the amount of visible height in pixels used to define when to trigger a scrim visibility change.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getScrimVisibleHeightTrigger()>
pub fn CollapsingToolbarLayout::scrim_visible_height_trigger(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__scrim_visible_height_trigger.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__set_collapsed_subtitle_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedSubtitleTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the collapsed subtitle from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedSubtitleTextAppearance(int)>
pub fn CollapsingToolbarLayout::set_collapsed_subtitle_text_appearance(
  self : CollapsingToolbarLayout,
  res_id : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_collapsed_subtitle_text_appearance.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_collapsing_toolbar_layout__set_collapsed_subtitle_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedSubtitleTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text colors of the collapsed subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedSubtitleTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] CollapsingToolbarLayout::set_collapsed_subtitle_text_color(
  self : CollapsingToolbarLayout,
  colors : T,
) -> Unit {
  m_collapsing_toolbar_layout__set_collapsed_subtitle_text_color.invoke_void_obj(
    self.0,
    colors.as_color_state_list().as_jobject(),
  )
}

///|
let m_collapsing_toolbar_layout__set_collapsed_subtitle_text_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedSubtitleTextColor",
  b"(I)V", false,
)

///|
/// Sets the text color of the collapsed subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedSubtitleTextColor(int)>
pub fn CollapsingToolbarLayout::set_collapsed_subtitle_text_color_int(
  self : CollapsingToolbarLayout,
  color : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_collapsed_subtitle_text_color_int.invoke_void_i32(
    self.0,
    color,
  )
}

///|
let m_collapsing_toolbar_layout__set_collapsed_subtitle_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedSubtitleTextSize",
  b"(F)V", false,
)

///|
/// Sets the text size of the collapsed subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedSubtitleTextSize(float)>
pub fn CollapsingToolbarLayout::set_collapsed_subtitle_text_size(
  self : CollapsingToolbarLayout,
  text_size : Float,
) -> Unit {
  m_collapsing_toolbar_layout__set_collapsed_subtitle_text_size.invoke_void_f32(
    self.0,
    text_size,
  )
}

///|
let m_collapsing_toolbar_layout__set_collapsed_subtitle_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedSubtitleTypeface",
  b"(Landroid/graphics/Typeface;)V", false,
)

///|
/// Set the typeface to use for the collapsed subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedSubtitleTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] CollapsingToolbarLayout::set_collapsed_subtitle_typeface(
  self : CollapsingToolbarLayout,
  typeface : T?,
) -> Unit {
  let held0 = match typeface {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  m_collapsing_toolbar_layout__set_collapsed_subtitle_typeface.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_collapsing_toolbar_layout__set_collapsed_title_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedTitleGravity",
  b"(I)V", false,
)

///|
/// Sets the horizontal alignment of the collapsed titles and the vertical gravity that will be used when there is extra space in the collapsed bounds beyond what is required for the title itself.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedTitleGravity(int)>
pub fn CollapsingToolbarLayout::set_collapsed_title_gravity(
  self : CollapsingToolbarLayout,
  gravity : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_collapsed_title_gravity.invoke_void_i32(
    self.0,
    gravity,
  )
}

///|
let m_collapsing_toolbar_layout__set_collapsed_title_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedTitleTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the collapsed title from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedTitleTextAppearance(int)>
pub fn CollapsingToolbarLayout::set_collapsed_title_text_appearance(
  self : CollapsingToolbarLayout,
  res_id : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_collapsed_title_text_appearance.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_collapsing_toolbar_layout__set_collapsed_title_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedTitleTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text colors of the collapsed title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedTitleTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] CollapsingToolbarLayout::set_collapsed_title_text_color(
  self : CollapsingToolbarLayout,
  colors : T,
) -> Unit {
  m_collapsing_toolbar_layout__set_collapsed_title_text_color.invoke_void_obj(
    self.0,
    colors.as_color_state_list().as_jobject(),
  )
}

///|
let m_collapsing_toolbar_layout__set_collapsed_title_text_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedTitleTextColor",
  b"(I)V", false,
)

///|
/// Sets the text color of the collapsed title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedTitleTextColor(int)>
pub fn CollapsingToolbarLayout::set_collapsed_title_text_color_int(
  self : CollapsingToolbarLayout,
  color : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_collapsed_title_text_color_int.invoke_void_i32(
    self.0,
    color,
  )
}

///|
let m_collapsing_toolbar_layout__set_collapsed_title_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedTitleTextSize",
  b"(F)V", false,
)

///|
/// Sets the text size of the collapsed title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedTitleTextSize(float)>
pub fn CollapsingToolbarLayout::set_collapsed_title_text_size(
  self : CollapsingToolbarLayout,
  text_size : Float,
) -> Unit {
  m_collapsing_toolbar_layout__set_collapsed_title_text_size.invoke_void_f32(
    self.0,
    text_size,
  )
}

///|
let m_collapsing_toolbar_layout__set_collapsed_title_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setCollapsedTitleTypeface",
  b"(Landroid/graphics/Typeface;)V", false,
)

///|
/// Set the typeface to use for the collapsed title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setCollapsedTitleTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] CollapsingToolbarLayout::set_collapsed_title_typeface(
  self : CollapsingToolbarLayout,
  typeface : T?,
) -> Unit {
  let held0 = match typeface {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  m_collapsing_toolbar_layout__set_collapsed_title_typeface.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_collapsing_toolbar_layout__set_content_scrim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setContentScrim",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Set the drawable to use for the content scrim from resources.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setContentScrim(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::set_content_scrim(
  self : CollapsingToolbarLayout,
  drawable : T?,
) -> Unit {
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_collapsing_toolbar_layout__set_content_scrim.invoke_void_obj(self.0, held0)
}

///|
let m_collapsing_toolbar_layout__set_content_scrim_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setContentScrimColor",
  b"(I)V", false,
)

///|
/// Set the color to use for the content scrim.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setContentScrimColor(int)>
pub fn CollapsingToolbarLayout::set_content_scrim_color(
  self : CollapsingToolbarLayout,
  color : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_content_scrim_color.invoke_void_i32(
    self.0,
    color,
  )
}

///|
let m_collapsing_toolbar_layout__set_content_scrim_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setContentScrimResource",
  b"(I)V", false,
)

///|
/// Set the drawable to use for the content scrim from resources.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setContentScrimResource(int)>
pub fn CollapsingToolbarLayout::set_content_scrim_resource(
  self : CollapsingToolbarLayout,
  res_id : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_content_scrim_resource.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_subtitle_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedSubtitleColor",
  b"(I)V", false,
)

///|
/// Sets the text color of the expanded subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedSubtitleColor(int)>
pub fn CollapsingToolbarLayout::set_expanded_subtitle_color(
  self : CollapsingToolbarLayout,
  color : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_subtitle_color.invoke_void_i32(
    self.0,
    color,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_subtitle_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedSubtitleTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the expanded subtitle from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedSubtitleTextAppearance(int)>
pub fn CollapsingToolbarLayout::set_expanded_subtitle_text_appearance(
  self : CollapsingToolbarLayout,
  res_id : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_subtitle_text_appearance.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_subtitle_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedSubtitleTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text colors of the expanded subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedSubtitleTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] CollapsingToolbarLayout::set_expanded_subtitle_text_color(
  self : CollapsingToolbarLayout,
  colors : T,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_subtitle_text_color.invoke_void_obj(
    self.0,
    colors.as_color_state_list().as_jobject(),
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_subtitle_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedSubtitleTextSize",
  b"(F)V", false,
)

///|
/// Sets the text size of the expanded subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedSubtitleTextSize(float)>
pub fn CollapsingToolbarLayout::set_expanded_subtitle_text_size(
  self : CollapsingToolbarLayout,
  text_size : Float,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_subtitle_text_size.invoke_void_f32(
    self.0,
    text_size,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_subtitle_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedSubtitleTypeface",
  b"(Landroid/graphics/Typeface;)V", false,
)

///|
/// Set the typeface to use for the expanded subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedSubtitleTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] CollapsingToolbarLayout::set_expanded_subtitle_typeface(
  self : CollapsingToolbarLayout,
  typeface : T?,
) -> Unit {
  let held0 = match typeface {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  m_collapsing_toolbar_layout__set_expanded_subtitle_typeface.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleColor",
  b"(I)V", false,
)

///|
/// Sets the text color of the expanded title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleColor(int)>
pub fn CollapsingToolbarLayout::set_expanded_title_color(
  self : CollapsingToolbarLayout,
  color : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_color.invoke_void_i32(
    self.0,
    color,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleGravity",
  b"(I)V", false,
)

///|
/// Sets the horizontal alignment of the expanded titles and the vertical gravity that will be used when there is extra space in the expanded bounds beyond what is required for the title
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleGravity(int)>
pub fn CollapsingToolbarLayout::set_expanded_title_gravity(
  self : CollapsingToolbarLayout,
  gravity : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_gravity.invoke_void_i32(
    self.0,
    gravity,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleMargin",
  b"(IIII)V", false,
)

///|
/// Sets the expanded title margins.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleMargin(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::set_expanded_title_margin(
  self : CollapsingToolbarLayout,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_margin.invoke_void_i32_i32_i32_i32(
    self.0,
    start,
    top,
    end,
    bottom,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_margin_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleMarginBottom",
  b"(I)V", false,
)

///|
/// Sets the bottom expanded title margin in pixels.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleMarginBottom(int)>
pub fn CollapsingToolbarLayout::set_expanded_title_margin_bottom(
  self : CollapsingToolbarLayout,
  margin : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_margin_bottom.invoke_void_i32(
    self.0,
    margin,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_margin_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleMarginEnd",
  b"(I)V", false,
)

///|
/// Sets the ending expanded title margin in pixels.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleMarginEnd(int)>
pub fn CollapsingToolbarLayout::set_expanded_title_margin_end(
  self : CollapsingToolbarLayout,
  margin : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_margin_end.invoke_void_i32(
    self.0,
    margin,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_margin_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleMarginStart",
  b"(I)V", false,
)

///|
/// Sets the starting expanded title margin in pixels.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleMarginStart(int)>
pub fn CollapsingToolbarLayout::set_expanded_title_margin_start(
  self : CollapsingToolbarLayout,
  margin : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_margin_start.invoke_void_i32(
    self.0,
    margin,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_margin_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleMarginTop",
  b"(I)V", false,
)

///|
/// Sets the top expanded title margin in pixels.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleMarginTop(int)>
pub fn CollapsingToolbarLayout::set_expanded_title_margin_top(
  self : CollapsingToolbarLayout,
  margin : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_margin_top.invoke_void_i32(
    self.0,
    margin,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleSpacing",
  b"(I)V", false,
)

///|
/// Sets the spacing between the expanded title and subtitle.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleSpacing(int)>
pub fn CollapsingToolbarLayout::set_expanded_title_spacing(
  self : CollapsingToolbarLayout,
  title_spacing : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_spacing.invoke_void_i32(
    self.0,
    title_spacing,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the expanded title from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleTextAppearance(int)>
pub fn CollapsingToolbarLayout::set_expanded_title_text_appearance(
  self : CollapsingToolbarLayout,
  res_id : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_text_appearance.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text colors of the expanded title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] CollapsingToolbarLayout::set_expanded_title_text_color(
  self : CollapsingToolbarLayout,
  colors : T,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_text_color.invoke_void_obj(
    self.0,
    colors.as_color_state_list().as_jobject(),
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleTextSize",
  b"(F)V", false,
)

///|
/// Sets the text size of the expanded title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleTextSize(float)>
pub fn CollapsingToolbarLayout::set_expanded_title_text_size(
  self : CollapsingToolbarLayout,
  text_size : Float,
) -> Unit {
  m_collapsing_toolbar_layout__set_expanded_title_text_size.invoke_void_f32(
    self.0,
    text_size,
  )
}

///|
let m_collapsing_toolbar_layout__set_expanded_title_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExpandedTitleTypeface",
  b"(Landroid/graphics/Typeface;)V", false,
)

///|
/// Set the typeface to use for the expanded title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExpandedTitleTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] CollapsingToolbarLayout::set_expanded_title_typeface(
  self : CollapsingToolbarLayout,
  typeface : T?,
) -> Unit {
  let held0 = match typeface {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  m_collapsing_toolbar_layout__set_expanded_title_typeface.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_collapsing_toolbar_layout__set_extra_multiline_height_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setExtraMultilineHeightEnabled",
  b"(Z)V", false,
)

///|
/// Sets whether extra height should be added when the title text spans across multiple lines.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setExtraMultilineHeightEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_extra_multiline_height_enabled(
  self : CollapsingToolbarLayout,
  extra_multiline_height_enabled : Bool,
) -> Unit {
  m_collapsing_toolbar_layout__set_extra_multiline_height_enabled.invoke_void_bool(
    self.0,
    extra_multiline_height_enabled,
  )
}

///|
let m_collapsing_toolbar_layout__set_force_apply_system_window_inset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setForceApplySystemWindowInsetTop",
  b"(Z)V", false,
)

///|
/// Sets whether the top system window inset should be respected regardless of what the layout_height} of the `CollapsingToolbarLayout` is set to.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setForceApplySystemWindowInsetTop(boolean)>
pub fn CollapsingToolbarLayout::set_force_apply_system_window_inset_top(
  self : CollapsingToolbarLayout,
  force_apply_system_window_inset_top : Bool,
) -> Unit {
  m_collapsing_toolbar_layout__set_force_apply_system_window_inset_top.invoke_void_bool(
    self.0,
    force_apply_system_window_inset_top,
  )
}

///|
let m_collapsing_toolbar_layout__set_hyphenation_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setHyphenationFrequency",
  b"(I)V", false,
)

///|
/// Sets the hyphenation frequency of the title text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setHyphenationFrequency(int)>
pub fn CollapsingToolbarLayout::set_hyphenation_frequency(
  self : CollapsingToolbarLayout,
  hyphenation_frequency : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_hyphenation_frequency.invoke_void_i32(
    self.0,
    hyphenation_frequency,
  )
}

///|
let m_collapsing_toolbar_layout__set_line_spacing_add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setLineSpacingAdd",
  b"(F)V", false,
)

///|
/// Sets the line spacing addition of the title text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setLineSpacingAdd(float)>
pub fn CollapsingToolbarLayout::set_line_spacing_add(
  self : CollapsingToolbarLayout,
  spacing_add : Float,
) -> Unit {
  m_collapsing_toolbar_layout__set_line_spacing_add.invoke_void_f32(
    self.0,
    spacing_add,
  )
}

///|
let m_collapsing_toolbar_layout__set_line_spacing_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setLineSpacingMultiplier",
  b"(F)V", false,
)

///|
/// Sets the line spacing multiplier of the title text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setLineSpacingMultiplier(float)>
pub fn CollapsingToolbarLayout::set_line_spacing_multiplier(
  self : CollapsingToolbarLayout,
  spacing_multiplier : Float,
) -> Unit {
  m_collapsing_toolbar_layout__set_line_spacing_multiplier.invoke_void_f32(
    self.0,
    spacing_multiplier,
  )
}

///|
let m_collapsing_toolbar_layout__set_max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setMaxLines",
  b"(I)V", false,
)

///|
/// Sets the maximum number of lines to display in the expanded state.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setMaxLines(int)>
pub fn CollapsingToolbarLayout::set_max_lines(
  self : CollapsingToolbarLayout,
  max_lines : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_max_lines.invoke_void_i32(self.0, max_lines)
}

///|
let m_collapsing_toolbar_layout__set_rtl_text_direction_heuristics_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setRtlTextDirectionHeuristicsEnabled",
  b"(Z)V", false,
)

///|
/// Sets whether `TextDirectionHeuristics` should be used to determine whether the title text is RTL.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setRtlTextDirectionHeuristicsEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_rtl_text_direction_heuristics_enabled(
  self : CollapsingToolbarLayout,
  rtl_text_direction_heuristics_enabled : Bool,
) -> Unit {
  m_collapsing_toolbar_layout__set_rtl_text_direction_heuristics_enabled.invoke_void_bool(
    self.0,
    rtl_text_direction_heuristics_enabled,
  )
}

///|
let m_collapsing_toolbar_layout__set_scrim_animation_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setScrimAnimationDuration",
  b"(J)V", false,
)

///|
/// Set the duration used for scrim visibility animations.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setScrimAnimationDuration(long)>
pub fn CollapsingToolbarLayout::set_scrim_animation_duration(
  self : CollapsingToolbarLayout,
  duration : Int64,
) -> Unit {
  m_collapsing_toolbar_layout__set_scrim_animation_duration.invoke_void_i64(
    self.0,
    duration,
  )
}

///|
let m_collapsing_toolbar_layout__set_scrim_visible_height_trigger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setScrimVisibleHeightTrigger",
  b"(I)V", false,
)

///|
/// Set the amount of visible height in pixels used to define when to trigger a scrim visibility change.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setScrimVisibleHeightTrigger(int)>
pub fn CollapsingToolbarLayout::set_scrim_visible_height_trigger(
  self : CollapsingToolbarLayout,
  height : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_scrim_visible_height_trigger.invoke_void_i32(
    self.0,
    height,
  )
}

///|
let m_collapsing_toolbar_layout__set_scrims_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setScrimsShown",
  b"(Z)V", false,
)

///|
/// Set whether the content scrim and/or status bar scrim should be shown or not.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setScrimsShown(boolean)>
pub fn CollapsingToolbarLayout::set_scrims_shown(
  self : CollapsingToolbarLayout,
  shown : Bool,
) -> Unit {
  m_collapsing_toolbar_layout__set_scrims_shown.invoke_void_bool(self.0, shown)
}

///|
let m_collapsing_toolbar_layout__set_scrims_shown_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setScrimsShown",
  b"(ZZ)V", false,
)

///|
/// Set whether the content scrim and/or status bar scrim should be shown or not.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setScrimsShown(boolean,%20boolean)>
pub fn CollapsingToolbarLayout::set_scrims_shown_bool(
  self : CollapsingToolbarLayout,
  shown : Bool,
  animate : Bool,
) -> Unit {
  let args = m_collapsing_toolbar_layout__set_scrims_shown_bool.borrow_args(2)
  args.set_bool(0, shown)
  args.set_bool(1, animate)
  m_collapsing_toolbar_layout__set_scrims_shown_bool.invoke_void(self.0, args)
  m_collapsing_toolbar_layout__set_scrims_shown_bool.release_args()
}

///|
let m_collapsing_toolbar_layout__set_static_layout_builder_configurer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setStaticLayoutBuilderConfigurer",
  b"(Lcom/google/android/material/appbar/CollapsingToolbarLayout$StaticLayoutBuilderConfigurer;)V",
  false,
)

///|
/// Sets the `StaticLayoutBuilderConfigurer` for the `android.text.StaticLayout` of the title text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setStaticLayoutBuilderConfigurer(com.google.android.material.appbar.CollapsingToolbarLayout.StaticLayoutBuilderConfigurer)>
pub fn[T : IsCollapsingToolbarLayout_StaticLayoutBuilderConfigurer] CollapsingToolbarLayout::set_static_layout_builder_configurer(
  self : CollapsingToolbarLayout,
  static_layout_builder_configurer : T?,
) -> Unit {
  let held0 = match static_layout_builder_configurer {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_collapsing_toolbar_layout_static_layout_builder_configurer()
      .as_jobject()
  }
  m_collapsing_toolbar_layout__set_static_layout_builder_configurer.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_collapsing_toolbar_layout__set_status_bar_scrim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setStatusBarScrim",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Set the drawable to use for the status bar scrim from resources.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setStatusBarScrim(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::set_status_bar_scrim(
  self : CollapsingToolbarLayout,
  drawable : T?,
) -> Unit {
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_collapsing_toolbar_layout__set_status_bar_scrim.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_collapsing_toolbar_layout__set_status_bar_scrim_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setStatusBarScrimColor",
  b"(I)V", false,
)

///|
/// Set the color to use for the status bar scrim.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setStatusBarScrimColor(int)>
pub fn CollapsingToolbarLayout::set_status_bar_scrim_color(
  self : CollapsingToolbarLayout,
  color : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_status_bar_scrim_color.invoke_void_i32(
    self.0,
    color,
  )
}

///|
let m_collapsing_toolbar_layout__set_status_bar_scrim_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setStatusBarScrimResource",
  b"(I)V", false,
)

///|
/// Set the drawable to use for the status bar scrim from resources.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setStatusBarScrimResource(int)>
pub fn CollapsingToolbarLayout::set_status_bar_scrim_resource(
  self : CollapsingToolbarLayout,
  res_id : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_status_bar_scrim_resource.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_collapsing_toolbar_layout__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setSubtitle",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Sets the subtitle to be displayed by this view, if enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CollapsingToolbarLayout::set_subtitle(
  self : CollapsingToolbarLayout,
  subtitle : T,
) -> Unit {
  m_collapsing_toolbar_layout__set_subtitle.invoke_void_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
}

///|
let m_collapsing_toolbar_layout__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the title to be displayed by this view, if enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CollapsingToolbarLayout::set_title(
  self : CollapsingToolbarLayout,
  title : T,
) -> Unit {
  m_collapsing_toolbar_layout__set_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_collapsing_toolbar_layout__set_title_collapse_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setTitleCollapseMode",
  b"(I)V", false,
)

///|
/// Sets the title collapse mode which determines the effect used to collapse and expand the title text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setTitleCollapseMode(int)>
pub fn CollapsingToolbarLayout::set_title_collapse_mode(
  self : CollapsingToolbarLayout,
  title_collapse_mode : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_title_collapse_mode.invoke_void_i32(
    self.0,
    title_collapse_mode,
  )
}

///|
let m_collapsing_toolbar_layout__set_title_ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setTitleEllipsize",
  b"(Landroid/text/TextUtils$TruncateAt;)V", false,
)

///|
/// Set ellipsizing on the title text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setTitleEllipsize(android.text.TextUtils.TruncateAt)>
pub fn[T : @AndroidText.IsTextUtils_TruncateAt] CollapsingToolbarLayout::set_title_ellipsize(
  self : CollapsingToolbarLayout,
  ellipsize : T,
) -> Unit {
  m_collapsing_toolbar_layout__set_title_ellipsize.invoke_void_obj(
    self.0,
    ellipsize.as_text_utils_truncate_at().as_jobject(),
  )
}

///|
let m_collapsing_toolbar_layout__set_title_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setTitleEnabled",
  b"(Z)V", false,
)

///|
/// Sets whether this view should display its own title.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setTitleEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_title_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  m_collapsing_toolbar_layout__set_title_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_collapsing_toolbar_layout__set_title_position_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setTitlePositionInterpolator",
  b"(Landroid/animation/TimeInterpolator;)V", false,
)

///|
/// Sets the interpolator to use when animating the title position from collapsed to expanded and vice versa.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setTitlePositionInterpolator(android.animation.TimeInterpolator)>
pub fn[T : @AndroidAnimation.IsTimeInterpolator] CollapsingToolbarLayout::set_title_position_interpolator(
  self : CollapsingToolbarLayout,
  interpolator : T?,
) -> Unit {
  let held0 = match interpolator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_time_interpolator().as_jobject()
  }
  m_collapsing_toolbar_layout__set_title_position_interpolator.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_collapsing_toolbar_layout__set_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"setVisibility",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#setVisibility(int)>
pub fn CollapsingToolbarLayout::set_visibility(
  self : CollapsingToolbarLayout,
  visibility : Int32,
) -> Unit {
  m_collapsing_toolbar_layout__set_visibility.invoke_void_i32(
    self.0,
    visibility,
  )
}

///|
let m_collapsing_toolbar_layout__status_bar_scrim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getStatusBarScrim",
  b"()Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Returns the drawable which is used for the status bar scrim.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getStatusBarScrim()>
pub fn CollapsingToolbarLayout::status_bar_scrim(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_collapsing_toolbar_layout__status_bar_scrim.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_collapsing_toolbar_layout__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getSubtitle",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the subtitle currently being displayed by this view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getSubtitle()>
pub fn CollapsingToolbarLayout::subtitle(
  self : CollapsingToolbarLayout,
) -> @JavaLang.CharSequence? {
  let value = m_collapsing_toolbar_layout__subtitle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_collapsing_toolbar_layout__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the title currently being displayed by this view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getTitle()>
pub fn CollapsingToolbarLayout::title(
  self : CollapsingToolbarLayout,
) -> @JavaLang.CharSequence? {
  let value = m_collapsing_toolbar_layout__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_collapsing_toolbar_layout__title_collapse_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getTitleCollapseMode",
  b"()I", false,
)

///|
/// Returns the current title collapse mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getTitleCollapseMode()>
pub fn CollapsingToolbarLayout::title_collapse_mode(
  self : CollapsingToolbarLayout,
) -> Int32 {
  let value = m_collapsing_toolbar_layout__title_collapse_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout__title_position_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getTitlePositionInterpolator",
  b"()Landroid/animation/TimeInterpolator;", false,
)

///|
/// Returns the interpolator being used to animate the title position from collapsed to expanded and vice versa.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getTitlePositionInterpolator()>
pub fn CollapsingToolbarLayout::title_position_interpolator(
  self : CollapsingToolbarLayout,
) -> @AndroidAnimation.TimeInterpolator? {
  let value = m_collapsing_toolbar_layout__title_position_interpolator.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidAnimation.TimeInterpolator::from_jobject(obj))
  }
}

///|
let m_collapsing_toolbar_layout__title_text_ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"getTitleTextEllipsize",
  b"()Landroid/text/TextUtils$TruncateAt;", false,
)

///|
/// Get ellipsizing currently applied on the title text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#getTitleTextEllipsize()>
pub fn CollapsingToolbarLayout::title_text_ellipsize(
  self : CollapsingToolbarLayout,
) -> @AndroidText.TextUtils_TruncateAt {
  let value = m_collapsing_toolbar_layout__title_text_ellipsize.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.TextUtils_TruncateAt::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidText.TextUtils_TruncateAt::from_jobject(obj)
  }
}

///|
let m_collapsing_toolbar_layout__verify_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout", b"verifyDrawable",
  b"(Landroid/graphics/drawable/Drawable;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::verify_drawable(
  self : CollapsingToolbarLayout,
  who : T,
) -> Bool {
  let value = m_collapsing_toolbar_layout__verify_drawable.invoke_bool_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CollapsingToolbarLayout::cast(
  obj : T,
) -> CollapsingToolbarLayout? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#setForegroundGravity(int)>
pub fn CollapsingToolbarLayout::set_foreground_gravity(
  self : CollapsingToolbarLayout,
  foreground_gravity : Int32,
) -> Unit {
  self.as_frame_layout().set_foreground_gravity(foreground_gravity)
}

///|
/// Sets whether to consider all children, or just those in the VISIBLE or INVISIBLE state, when measuring.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#setMeasureAllChildren(boolean)>
pub fn CollapsingToolbarLayout::set_measure_all_children(
  self : CollapsingToolbarLayout,
  measure_all : Bool,
) -> Unit {
  self.as_frame_layout().set_measure_all_children(measure_all)
}

///|
/// Determines whether all children, or just those in the VISIBLE or INVISIBLE state, are considered when measuring.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#getConsiderGoneChildrenWhenMeasuring()>
pub fn CollapsingToolbarLayout::consider_gone_children_when_measuring(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_frame_layout().consider_gone_children_when_measuring()
}

///|
/// Determines whether all children, or just those in the VISIBLE or INVISIBLE state, are considered when measuring.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#getMeasureAllChildren()>
pub fn CollapsingToolbarLayout::measure_all_children(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_frame_layout().measure_all_children()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#shouldDelayChildPressedState()>
pub fn CollapsingToolbarLayout::should_delay_child_pressed_state(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_frame_layout().should_delay_child_pressed_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#getAccessibilityClassName()>
pub fn CollapsingToolbarLayout::accessibility_class_name(
  self : CollapsingToolbarLayout,
) -> @JavaLang.CharSequence? {
  self.as_frame_layout().accessibility_class_name()
}

///|
/// Gets the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getDescendantFocusability()>
pub fn CollapsingToolbarLayout::descendant_focusability(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view_group().descendant_focusability()
}

///|
/// Set the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setDescendantFocusability(int)>
pub fn CollapsingToolbarLayout::set_descendant_focusability(
  self : CollapsingToolbarLayout,
  focusability : Int32,
) -> Unit {
  self.as_view_group().set_descendant_focusability(focusability)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] CollapsingToolbarLayout::request_child_focus(
  self : CollapsingToolbarLayout,
  child : T0,
  focused : T1,
) -> Unit {
  self.as_view_group().request_child_focus(child, focused)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusableViewAvailable(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::focusable_view_available(
  self : CollapsingToolbarLayout,
  v : T,
) -> Unit {
  self.as_view_group().focusable_view_available(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::show_context_menu_for_child(
  self : CollapsingToolbarLayout,
  original_view : T,
) -> Bool {
  self.as_view_group().show_context_menu_for_child(original_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::show_context_menu_for_child_float_float(
  self : CollapsingToolbarLayout,
  original_view : T,
  x : Float,
  y : Float,
) -> Bool {
  self
  .as_view_group()
  .show_context_menu_for_child_float_float(original_view, x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] CollapsingToolbarLayout::start_action_mode_for_child(
  self : CollapsingToolbarLayout,
  original_view : T0,
  callback : T1,
) -> @AndroidView.ActionMode? {
  self.as_view_group().start_action_mode_for_child(original_view, callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] CollapsingToolbarLayout::start_action_mode_for_child_int(
  self : CollapsingToolbarLayout,
  original_view : T0,
  callback : T1,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self
  .as_view_group()
  .start_action_mode_for_child_int(original_view, callback, type_)
}

///|
/// Find the nearest view in the specified direction that wants to take focus.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::focus_search_view_int(
  self : CollapsingToolbarLayout,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view_group().focus_search_view_int(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] CollapsingToolbarLayout::request_child_rectangle_on_screen(
  self : CollapsingToolbarLayout,
  child : T0,
  rectangle : T1,
  immediate : Bool,
) -> Bool {
  self
  .as_view_group()
  .request_child_rectangle_on_screen(child, rectangle, immediate)
}

///|
/// Called when a child view has changed whether or not it is tracking transient state.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childHasTransientStateChanged(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::child_has_transient_state_changed(
  self : CollapsingToolbarLayout,
  child : T,
  child_has_transient_state : Bool,
) -> Unit {
  self
  .as_view_group()
  .child_has_transient_state_changed(child, child_has_transient_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasTransientState()>
pub fn CollapsingToolbarLayout::has_transient_state(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().has_transient_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::dispatch_unhandled_move(
  self : CollapsingToolbarLayout,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view_group().dispatch_unhandled_move(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearChildFocus(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::clear_child_focus(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().clear_child_focus(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearFocus()>
pub fn CollapsingToolbarLayout::clear_focus(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_group().clear_focus()
}

///|
/// Returns the focused child of this view, if any.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getFocusedChild()>
pub fn CollapsingToolbarLayout::focused_child(
  self : CollapsingToolbarLayout,
) -> @AndroidView.View? {
  self.as_view_group().focused_child()
}

///|
/// Returns true if this view has or contains focus
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasFocus()>
pub fn CollapsingToolbarLayout::has_focus(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().has_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findFocus()>
pub fn CollapsingToolbarLayout::find_focus(
  self : CollapsingToolbarLayout,
) -> @AndroidView.View? {
  self.as_view_group().find_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] CollapsingToolbarLayout::add_focusables_int(
  self : CollapsingToolbarLayout,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view_group().add_focusables_int(views, direction, focusable_mode)
}

///|
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] CollapsingToolbarLayout::add_keyboard_navigation_clusters(
  self : CollapsingToolbarLayout,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view_group().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Set whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTouchscreenBlocksFocus(boolean)>
pub fn CollapsingToolbarLayout::set_touchscreen_blocks_focus(
  self : CollapsingToolbarLayout,
  touchscreen_blocks_focus : Bool,
) -> Unit {
  self.as_view_group().set_touchscreen_blocks_focus(touchscreen_blocks_focus)
}

///|
/// Check whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getTouchscreenBlocksFocus()>
pub fn CollapsingToolbarLayout::touchscreen_blocks_focus(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().touchscreen_blocks_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] CollapsingToolbarLayout::find_views_with_text(
  self : CollapsingToolbarLayout,
  out_views : T0,
  text : T1,
  flags : Int32,
) -> Unit {
  self.as_view_group().find_views_with_text(out_views, text, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowFocusChanged(boolean)>
pub fn CollapsingToolbarLayout::dispatch_window_focus_changed(
  self : CollapsingToolbarLayout,
  has_focus : Bool,
) -> Unit {
  self.as_view_group().dispatch_window_focus_changed(has_focus)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] CollapsingToolbarLayout::add_touchables(
  self : CollapsingToolbarLayout,
  views : T,
) -> Unit {
  self.as_view_group().add_touchables(views)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDisplayHint(int)>
pub fn CollapsingToolbarLayout::dispatch_display_hint(
  self : CollapsingToolbarLayout,
  hint : Int32,
) -> Unit {
  self.as_view_group().dispatch_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::dispatch_visibility_changed(
  self : CollapsingToolbarLayout,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowVisibilityChanged(int)>
pub fn CollapsingToolbarLayout::dispatch_window_visibility_changed(
  self : CollapsingToolbarLayout,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] CollapsingToolbarLayout::dispatch_configuration_changed(
  self : CollapsingToolbarLayout,
  new_config : T,
) -> Unit {
  self.as_view_group().dispatch_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#recomputeViewAttributes(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::recompute_view_attributes(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().recompute_view_attributes(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#bringChildToFront(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::bring_child_to_front(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().bring_child_to_front(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] CollapsingToolbarLayout::dispatch_drag_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn CollapsingToolbarLayout::dispatch_window_system_ui_visiblity_changed(
  self : CollapsingToolbarLayout,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSystemUiVisibilityChanged(int)>
pub fn CollapsingToolbarLayout::dispatch_system_ui_visibility_changed(
  self : CollapsingToolbarLayout,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_system_ui_visibility_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CollapsingToolbarLayout::dispatch_key_event_pre_ime(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event_pre_ime(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CollapsingToolbarLayout::dispatch_key_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CollapsingToolbarLayout::dispatch_key_shortcut_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::dispatch_trackball_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_trackball_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::dispatch_captured_pointer_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_captured_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchPointerCaptureChanged(boolean)>
pub fn CollapsingToolbarLayout::dispatch_pointer_capture_changed(
  self : CollapsingToolbarLayout,
  has_capture : Bool,
) -> Unit {
  self.as_view_group().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::on_resolve_pointer_icon(
  self : CollapsingToolbarLayout,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_view_group().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::dispatch_hover_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_hover_event(event)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] CollapsingToolbarLayout::add_children_for_accessibility(
  self : CollapsingToolbarLayout,
  out_children : T,
) -> Unit {
  self.as_view_group().add_children_for_accessibility(out_children)
}

///|
/// Implement this method to intercept hover events before they are handled by child views.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::on_intercept_hover_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view_group().on_intercept_hover_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::dispatch_generic_pointer_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::dispatch_generic_focused_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_focused_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::dispatch_touch_event(
  self : CollapsingToolbarLayout,
  ev : T,
) -> Bool {
  self.as_view_group().dispatch_touch_event(ev)
}

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setMotionEventSplittingEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_motion_event_splitting_enabled(
  self : CollapsingToolbarLayout,
  split : Bool,
) -> Unit {
  self.as_view_group().set_motion_event_splitting_enabled(split)
}

///|
/// Returns true if MotionEvents dispatched to this ViewGroup can be split to multiple children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isMotionEventSplittingEnabled()>
pub fn CollapsingToolbarLayout::is_motion_event_splitting_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().is_motion_event_splitting_enabled()
}

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isTransitionGroup()>
pub fn CollapsingToolbarLayout::is_transition_group(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().is_transition_group()
}

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTransitionGroup(boolean)>
pub fn CollapsingToolbarLayout::set_transition_group(
  self : CollapsingToolbarLayout,
  is_transition_group : Bool,
) -> Unit {
  self.as_view_group().set_transition_group(is_transition_group)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestDisallowInterceptTouchEvent(boolean)>
pub fn CollapsingToolbarLayout::request_disallow_intercept_touch_event(
  self : CollapsingToolbarLayout,
  disallow_intercept : Bool,
) -> Unit {
  self
  .as_view_group()
  .request_disallow_intercept_touch_event(disallow_intercept)
}

///|
/// Implement this method to intercept all touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::on_intercept_touch_event(
  self : CollapsingToolbarLayout,
  ev : T,
) -> Bool {
  self.as_view_group().on_intercept_touch_event(ev)
}

///|
/// Looks for a view to give focus to respecting the setting specified by `#getDescendantFocusability()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::request_focus_int_rect(
  self : CollapsingToolbarLayout,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Look for a descendant to call `View#requestFocus` on.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onRequestFocusInDescendants(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::on_request_focus_in_descendants(
  self : CollapsingToolbarLayout,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .on_request_focus_in_descendants(direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#restoreDefaultFocus()>
pub fn CollapsingToolbarLayout::restore_default_focus(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().restore_default_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchStartTemporaryDetach()>
pub fn CollapsingToolbarLayout::dispatch_start_temporary_detach(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_group().dispatch_start_temporary_detach()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFinishTemporaryDetach()>
pub fn CollapsingToolbarLayout::dispatch_finish_temporary_detach(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_group().dispatch_finish_temporary_detach()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] CollapsingToolbarLayout::dispatch_provide_structure(
  self : CollapsingToolbarLayout,
  structure : T,
) -> Unit {
  self.as_view_group().dispatch_provide_structure(structure)
}

///|
/// This implementation adds in all child views of the view group, in addition to calling the default `View` implementation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] CollapsingToolbarLayout::dispatch_provide_autofill_structure(
  self : CollapsingToolbarLayout,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view_group().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] CollapsingToolbarLayout::notify_subtree_accessibility_state_changed(
  self : CollapsingToolbarLayout,
  child : T0,
  source : T1,
  change_type : Int32,
) -> Unit {
  self
  .as_view_group()
  .notify_subtree_accessibility_state_changed(child, source, change_type)
}

///|
/// Subclasses should always call super.onNestedPrePerformAccessibilityAction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPrePerformAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] CollapsingToolbarLayout::on_nested_pre_perform_accessibility_action(
  self : CollapsingToolbarLayout,
  target : T0,
  action : Int32,
  args_ : T2,
) -> Bool {
  self
  .as_view_group()
  .on_nested_pre_perform_accessibility_action(target, action, args_)
}

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] CollapsingToolbarLayout::dispatch_save_instance_state(
  self : CollapsingToolbarLayout,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_save_instance_state(container)
}

///|
/// Perform dispatching of a `#saveHierarchyState(android.util.SparseArray)` freeze()} to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFreezeSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] CollapsingToolbarLayout::dispatch_freeze_self_only(
  self : CollapsingToolbarLayout,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_freeze_self_only(container)
}

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] CollapsingToolbarLayout::dispatch_restore_instance_state(
  self : CollapsingToolbarLayout,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_restore_instance_state(container)
}

///|
/// Perform dispatching of a `#restoreHierarchyState(android.util.SparseArray)` to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchThawSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] CollapsingToolbarLayout::dispatch_thaw_self_only(
  self : CollapsingToolbarLayout,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_thaw_self_only(container)
}

///|
/// Enables or disables the drawing cache for each child of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingCacheEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_children_drawing_cache_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_cache_enabled(enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] CollapsingToolbarLayout::dispatch_draw(
  self : CollapsingToolbarLayout,
  canvas : T,
) -> Unit {
  self.as_view_group().dispatch_draw(canvas)
}

///|
/// Returns the ViewGroupOverlay for this view group, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getOverlay()>
pub fn CollapsingToolbarLayout::overlay(
  self : CollapsingToolbarLayout,
) -> @AndroidView.ViewGroupOverlay? {
  self.as_view_group().overlay()
}

///|
/// Converts drawing order position to container position.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int,%20int)>
pub fn CollapsingToolbarLayout::get_child_drawing_order(
  self : CollapsingToolbarLayout,
  child_count : Int32,
  drawing_position : Int32,
) -> Int32 {
  self.as_view_group().get_child_drawing_order(child_count, drawing_position)
}

///|
/// Converts drawing order position to container position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int)>
pub fn CollapsingToolbarLayout::get_child_drawing_order_ret_int(
  self : CollapsingToolbarLayout,
  drawing_position : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view_group().get_child_drawing_order_ret_int(drawing_position)
}

///|
/// Returns whether this group's children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipChildren()>
pub fn CollapsingToolbarLayout::clip_children(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().clip_children()
}

///|
/// By default, children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipChildren(boolean)>
pub fn CollapsingToolbarLayout::set_clip_children(
  self : CollapsingToolbarLayout,
  clip_children : Bool,
) -> Unit {
  self.as_view_group().set_clip_children(clip_children)
}

///|
/// Sets whether this ViewGroup will clip its children to its padding and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipToPadding(boolean)>
pub fn CollapsingToolbarLayout::set_clip_to_padding(
  self : CollapsingToolbarLayout,
  clip_to_padding : Bool,
) -> Unit {
  self.as_view_group().set_clip_to_padding(clip_to_padding)
}

///|
/// Returns whether this ViewGroup will clip its children to its padding, and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipToPadding()>
pub fn CollapsingToolbarLayout::clip_to_padding(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().clip_to_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetSelected(boolean)>
pub fn CollapsingToolbarLayout::dispatch_set_selected(
  self : CollapsingToolbarLayout,
  selected : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetActivated(boolean)>
pub fn CollapsingToolbarLayout::dispatch_set_activated(
  self : CollapsingToolbarLayout,
  activated : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_activated(activated)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetPressed(boolean)>
pub fn CollapsingToolbarLayout::dispatch_set_pressed(
  self : CollapsingToolbarLayout,
  pressed : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_pressed(pressed)
}

///|
/// Dispatches drawable hotspot changes to child views that meet at least one of the following criteria: Returns `false` from both `View#isClickable()` and `View#isLongClickable()` Requests
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDrawableHotspotChanged(float,%20float)>
pub fn CollapsingToolbarLayout::dispatch_drawable_hotspot_changed(
  self : CollapsingToolbarLayout,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view_group().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// When this property is set to true, this ViewGroup supports static transformations on children; this causes `#getChildStaticTransformation(View, android.view.animation.Transformation)`
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setStaticTransformationsEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_static_transformations_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_static_transformations_enabled(enabled)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::add_view(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().add_view(child)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::add_view_int(
  self : CollapsingToolbarLayout,
  child : T,
  index : Int32,
) -> Unit {
  self.as_view_group().add_view_int(child, index)
}

///|
/// Adds a child view with this ViewGroup's default layout parameters and the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::add_view_int_int(
  self : CollapsingToolbarLayout,
  child : T,
  width : Int32,
  height : Int32,
) -> Unit {
  self.as_view_group().add_view_int_int(child, width, height)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout::add_view_layout_params(
  self : CollapsingToolbarLayout,
  child : T0,
  params : T1,
) -> Unit {
  self.as_view_group().add_view_layout_params(child, params)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout::add_view_int_layout_params(
  self : CollapsingToolbarLayout,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().add_view_int_layout_params(child, index, params)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout::update_view_layout(
  self : CollapsingToolbarLayout,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_group().update_view_layout(view, params)
}

///|
/// Register a callback to be invoked when a child is added to or removed from this view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener)>
pub fn[T : @AndroidView.IsViewGroup_OnHierarchyChangeListener] CollapsingToolbarLayout::set_on_hierarchy_change_listener(
  self : CollapsingToolbarLayout,
  listener : T,
) -> Unit {
  self.as_view_group().set_on_hierarchy_change_listener(listener)
}

///|
/// Called when a new child is added to this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewAdded(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::on_view_added(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().on_view_added(child)
}

///|
/// Called when a child view is removed from this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewRemoved(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::on_view_removed(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().on_view_removed(child)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout::add_view_in_layout(
  self : CollapsingToolbarLayout,
  child : T0,
  index : Int32,
  params : T2,
) -> Bool {
  self.as_view_group().add_view_in_layout(child, index, params)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout::add_view_in_layout_bool(
  self : CollapsingToolbarLayout,
  child : T0,
  index : Int32,
  params : T2,
  prevent_request_layout : Bool,
) -> Bool {
  self
  .as_view_group()
  .add_view_in_layout_bool(child, index, params, prevent_request_layout)
}

///|
/// Prevents the specified child to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#cleanupLayoutState(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::cleanup_layout_state(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().cleanup_layout_state(child)
}

///|
/// Subclasses should override this method to set layout animation parameters on the supplied child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachLayoutAnimationParameters(android.view.View,%20android.view.ViewGroup.LayoutParams,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout::attach_layout_animation_parameters(
  self : CollapsingToolbarLayout,
  child : T0,
  params : T1,
  index : Int32,
  count : Int32,
) -> Unit {
  self
  .as_view_group()
  .attach_layout_animation_parameters(child, params, index, count)
}

///|
/// Note: do not invoke this method from `#draw(android.graphics.Canvas)`, `#onDraw(android.graphics.Canvas)`, `#dispatchDraw(android.graphics.Canvas)` or any related method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeView(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::remove_view(
  self : CollapsingToolbarLayout,
  view : T,
) -> Unit {
  self.as_view_group().remove_view(view)
}

///|
/// Removes a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewInLayout(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::remove_view_in_layout(
  self : CollapsingToolbarLayout,
  view : T,
) -> Unit {
  self.as_view_group().remove_view_in_layout(view)
}

///|
/// Removes a range of views during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewsInLayout(int,%20int)>
pub fn CollapsingToolbarLayout::remove_views_in_layout(
  self : CollapsingToolbarLayout,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views_in_layout(start, count)
}

///|
/// Removes the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewAt(int)>
pub fn CollapsingToolbarLayout::remove_view_at(
  self : CollapsingToolbarLayout,
  index : Int32,
) -> Unit {
  self.as_view_group().remove_view_at(index)
}

///|
/// Removes the specified range of views from the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViews(int,%20int)>
pub fn CollapsingToolbarLayout::remove_views(
  self : CollapsingToolbarLayout,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views(start, count)
}

///|
/// Call this method to remove all child views from the ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViews()>
pub fn CollapsingToolbarLayout::remove_all_views(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_group().remove_all_views()
}

///|
/// Called by a ViewGroup subclass to remove child views from itself, when it must first know its size on screen before it can calculate how many child views it will render.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViewsInLayout()>
pub fn CollapsingToolbarLayout::remove_all_views_in_layout(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_group().remove_all_views_in_layout()
}

///|
/// Finishes the removal of a detached view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeDetachedView(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::remove_detached_view(
  self : CollapsingToolbarLayout,
  child : T,
  animate : Bool,
) -> Unit {
  self.as_view_group().remove_detached_view(child, animate)
}

///|
/// Attaches a view to this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachViewToParent(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout::attach_view_to_parent(
  self : CollapsingToolbarLayout,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().attach_view_to_parent(child, index, params)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::detach_view_from_parent(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().detach_view_from_parent(child)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(int)>
pub fn CollapsingToolbarLayout::detach_view_from_parent_int(
  self : CollapsingToolbarLayout,
  index : Int32,
) -> Unit {
  self.as_view_group().detach_view_from_parent_int(index)
}

///|
/// Detaches a range of views from their parents.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewsFromParent(int,%20int)>
pub fn CollapsingToolbarLayout::detach_views_from_parent(
  self : CollapsingToolbarLayout,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().detach_views_from_parent(start, count)
}

///|
/// Detaches all views from the parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachAllViewsFromParent()>
pub fn CollapsingToolbarLayout::detach_all_views_from_parent(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_group().detach_all_views_from_parent()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] CollapsingToolbarLayout::on_descendant_invalidated(
  self : CollapsingToolbarLayout,
  child : T0,
  target : T1,
) -> Unit {
  self.as_view_group().on_descendant_invalidated(child, target)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] CollapsingToolbarLayout::invalidate_child(
  self : CollapsingToolbarLayout,
  child : T0,
  dirty : T1,
) -> Unit {
  self.as_view_group().invalidate_child(child, dirty)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::invalidate_child_in_parent(
  self : CollapsingToolbarLayout,
  location : @JniRuntime.JIntArray,
  dirty : T,
) -> @AndroidView.ViewParent? {
  self.as_view_group().invalidate_child_in_parent(location, dirty)
}

///|
/// Offset a rectangle that is in a descendant's coordinate space into our coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetDescendantRectToMyCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] CollapsingToolbarLayout::offset_descendant_rect_to_my_coords(
  self : CollapsingToolbarLayout,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_descendant_rect_to_my_coords(descendant, rect)
}

///|
/// Offset a rectangle that is in our coordinate space into an ancestor's coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetRectIntoDescendantCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] CollapsingToolbarLayout::offset_rect_into_descendant_coords(
  self : CollapsingToolbarLayout,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_rect_into_descendant_coords(descendant, rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildVisibleRect(android.view.View,%20android.graphics.Rect,%20android.graphics.Point)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsPoint,
] CollapsingToolbarLayout::get_child_visible_rect(
  self : CollapsingToolbarLayout,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  self.as_view_group().get_child_visible_rect(child, r, offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#layout(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::layout(
  self : CollapsingToolbarLayout,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view_group().layout(l, t, r, b)
}

///|
/// Indicates whether the view group has the ability to animate its children after the first layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#canAnimate()>
pub fn CollapsingToolbarLayout::can_animate(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().can_animate()
}

///|
/// Runs the layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startLayoutAnimation()>
pub fn CollapsingToolbarLayout::start_layout_animation(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_group().start_layout_animation()
}

///|
/// Schedules the layout animation to be played after the next layout pass of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#scheduleLayoutAnimation()>
pub fn CollapsingToolbarLayout::schedule_layout_animation(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_group().schedule_layout_animation()
}

///|
/// Indicates whether the children's drawing cache is used during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAnimationCacheEnabled()>
pub fn CollapsingToolbarLayout::is_animation_cache_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().is_animation_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAnimationCacheEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_animation_cache_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_animation_cache_enabled(enabled)
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAlwaysDrawnWithCacheEnabled()>
pub fn CollapsingToolbarLayout::is_always_drawn_with_cache_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().is_always_drawn_with_cache_enabled()
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAlwaysDrawnWithCacheEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_always_drawn_with_cache_enabled(
  self : CollapsingToolbarLayout,
  always : Bool,
) -> Unit {
  self.as_view_group().set_always_drawn_with_cache_enabled(always)
}

///|
/// Indicates whether the ViewGroup is currently drawing its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawnWithCacheEnabled()>
pub fn CollapsingToolbarLayout::is_children_drawn_with_cache_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().is_children_drawn_with_cache_enabled()
}

///|
/// Tells the ViewGroup to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawnWithCacheEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_children_drawn_with_cache_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawn_with_cache_enabled(enabled)
}

///|
/// Indicates whether the ViewGroup is drawing its children in the order defined by `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawingOrderEnabled()>
pub fn CollapsingToolbarLayout::is_children_drawing_order_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().is_children_drawing_order_enabled()
}

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingOrderEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_children_drawing_order_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_order_enabled(enabled)
}

///|
/// Returns an integer indicating what types of drawing caches are kept in memory.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getPersistentDrawingCache()>
pub fn CollapsingToolbarLayout::persistent_drawing_cache(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view_group().persistent_drawing_cache()
}

///|
/// Indicates what types of drawing caches should be kept in memory after they have been created.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setPersistentDrawingCache(int)>
pub fn CollapsingToolbarLayout::set_persistent_drawing_cache(
  self : CollapsingToolbarLayout,
  drawing_cache_to_keep : Int32,
) -> Unit {
  self.as_view_group().set_persistent_drawing_cache(drawing_cache_to_keep)
}

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutMode()>
pub fn CollapsingToolbarLayout::layout_mode(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view_group().layout_mode()
}

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutMode(int)>
pub fn CollapsingToolbarLayout::set_layout_mode(
  self : CollapsingToolbarLayout,
  layout_mode : Int32,
) -> Unit {
  self.as_view_group().set_layout_mode(layout_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#debug(int)>
pub fn CollapsingToolbarLayout::debug(
  self : CollapsingToolbarLayout,
  depth : Int32,
) -> Unit {
  self.as_view_group().debug(depth)
}

///|
/// Returns the position in the group of the specified child view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#indexOfChild(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::index_of_child(
  self : CollapsingToolbarLayout,
  child : T,
) -> Int32 {
  self.as_view_group().index_of_child(child)
}

///|
/// Returns the number of children in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildCount()>
pub fn CollapsingToolbarLayout::child_count(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view_group().child_count()
}

///|
/// Returns the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildAt(int)>
pub fn CollapsingToolbarLayout::get_child_at(
  self : CollapsingToolbarLayout,
  index : Int32,
) -> @AndroidView.View? {
  self.as_view_group().get_child_at(index)
}

///|
/// Ask all of the children of this view to measure themselves, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildren(int,%20int)>
pub fn CollapsingToolbarLayout::measure_children(
  self : CollapsingToolbarLayout,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view_group().measure_children(width_measure_spec, height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::measure_child(
  self : CollapsingToolbarLayout,
  child : T,
  parent_width_measure_spec : Int32,
  parent_height_measure_spec : Int32,
) -> Unit {
  self
  .as_view_group()
  .measure_child(child, parent_width_measure_spec, parent_height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding and margins.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildWithMargins(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::measure_child_with_margins(
  self : CollapsingToolbarLayout,
  child : T,
  parent_width_measure_spec : Int32,
  width_used : Int32,
  parent_height_measure_spec : Int32,
  height_used : Int32,
) -> Unit {
  self
  .as_view_group()
  .measure_child_with_margins(
    child, parent_width_measure_spec, width_used, parent_height_measure_spec, height_used,
  )
}

///|
/// Removes any pending animations for views that have been removed.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearDisappearingChildren()>
pub fn CollapsingToolbarLayout::clear_disappearing_children(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_group().clear_disappearing_children()
}

///|
/// This method tells the ViewGroup that the given View object, which should have this ViewGroup as its parent, should be kept around (re-displayed when the ViewGroup draws its children)
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::start_view_transition(
  self : CollapsingToolbarLayout,
  view : T,
) -> Unit {
  self.as_view_group().start_view_transition(view)
}

///|
/// This method should always be called following an earlier call to `#startViewTransition(View)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#endViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::end_view_transition(
  self : CollapsingToolbarLayout,
  view : T,
) -> Unit {
  self.as_view_group().end_view_transition(view)
}

///|
/// Tells this ViewGroup to suppress all layout() calls until layout suppression is disabled with a later call to suppressLayout(false).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#suppressLayout(boolean)>
pub fn CollapsingToolbarLayout::suppress_layout(
  self : CollapsingToolbarLayout,
  suppress : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().suppress_layout(suppress)
}

///|
/// Returns whether layout calls on this container are currently being suppressed, due to an earlier call to `#suppressLayout(boolean)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isLayoutSuppressed()>
pub fn CollapsingToolbarLayout::is_layout_suppressed(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view_group().is_layout_suppressed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] CollapsingToolbarLayout::gather_transparent_region(
  self : CollapsingToolbarLayout,
  region : T,
) -> Bool {
  self.as_view_group().gather_transparent_region(region)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestTransparentRegion(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::request_transparent_region(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().request_transparent_region(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] CollapsingToolbarLayout::dispatch_apply_window_insets(
  self : CollapsingToolbarLayout,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view_group().dispatch_apply_window_insets(insets)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] CollapsingToolbarLayout::set_window_insets_animation_callback(
  self : CollapsingToolbarLayout,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().set_window_insets_animation_callback(callback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] CollapsingToolbarLayout::dispatch_window_insets_animation_prepare(
  self : CollapsingToolbarLayout,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_prepare(animation)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[
  T0 : @AndroidView.IsWindowInsetsAnimation,
  T1 : @AndroidView.IsWindowInsetsAnimation_Bounds,
] CollapsingToolbarLayout::dispatch_window_insets_animation_start(
  self : CollapsingToolbarLayout,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] CollapsingToolbarLayout::dispatch_window_insets_animation_progress(
  self : CollapsingToolbarLayout,
  insets : T0,
  running_animations : T1,
) -> @AndroidView.WindowInsets raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_window_insets_animation_progress(insets, running_animations)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationEnd(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] CollapsingToolbarLayout::dispatch_window_insets_animation_end(
  self : CollapsingToolbarLayout,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_end(animation)
}

///|
/// Handle the scroll capture search request by checking this view if applicable, then to each child view.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] CollapsingToolbarLayout::dispatch_scroll_capture_search(
  self : CollapsingToolbarLayout,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#jumpDrawablesToCurrentState()>
pub fn CollapsingToolbarLayout::jump_drawables_to_current_state(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_group().jump_drawables_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onCreateDrawableState(int)>
pub fn CollapsingToolbarLayout::on_create_drawable_state(
  self : CollapsingToolbarLayout,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_view_group().on_create_drawable_state(extra_space)
}

///|
/// Sets whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAddStatesFromChildren(boolean)>
pub fn CollapsingToolbarLayout::set_add_states_from_children(
  self : CollapsingToolbarLayout,
  adds_states : Bool,
) -> Unit {
  self.as_view_group().set_add_states_from_children(adds_states)
}

///|
/// Returns whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addStatesFromChildren()>
pub fn CollapsingToolbarLayout::add_states_from_children(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_group().add_states_from_children()
}

///|
/// If `#addStatesFromChildren` is true, refreshes this group's drawable state (to include the states from its children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childDrawableStateChanged(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::child_drawable_state_changed(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().child_drawable_state_changed(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] CollapsingToolbarLayout::on_start_nested_scroll(
  self : CollapsingToolbarLayout,
  child : T0,
  target : T1,
  nested_scroll_axes : Int32,
) -> Bool {
  self.as_view_group().on_start_nested_scroll(child, target, nested_scroll_axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] CollapsingToolbarLayout::on_nested_scroll_accepted(
  self : CollapsingToolbarLayout,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  self.as_view_group().on_nested_scroll_accepted(child, target, axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::on_stop_nested_scroll(
  self : CollapsingToolbarLayout,
  child : T,
) -> Unit {
  self.as_view_group().on_stop_nested_scroll(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::on_nested_scroll(
  self : CollapsingToolbarLayout,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  self
  .as_view_group()
  .on_nested_scroll(
    target, dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::on_nested_pre_scroll(
  self : CollapsingToolbarLayout,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view_group().on_nested_pre_scroll(target, dx, dy, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::on_nested_fling(
  self : CollapsingToolbarLayout,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view_group().on_nested_fling(target, velocity_x, velocity_y, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::on_nested_pre_fling(
  self : CollapsingToolbarLayout,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view_group().on_nested_pre_fling(target, velocity_x, velocity_y)
}

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getNestedScrollAxes()>
pub fn CollapsingToolbarLayout::nested_scroll_axes(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view_group().nested_scroll_axes()
}

///|
/// The implementation calls `#dispatchCreateViewTranslationRequest` for all the child views.
/// signature: (Ljava/util/Map<Landroid/view/autofill/AutofillId;[J>;[ILandroid/view/translation/TranslationCapability;Ljava/util/List<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCreateViewTranslationRequest(java.util.Map,%20int[],%20android.view.translation.TranslationCapability,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T2 : @AndroidViewTranslation.IsTranslationCapability,
  T3 : @JavaUtil.IsList,
] CollapsingToolbarLayout::dispatch_create_view_translation_request(
  self : CollapsingToolbarLayout,
  view_ids : T0,
  supported_formats : @JniRuntime.JIntArray,
  capability : T2?,
  requests : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_create_view_translation_request(
    view_ids, supported_formats, capability, requests,
  )
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findOnBackInvokedDispatcherForChild(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] CollapsingToolbarLayout::find_on_back_invoked_dispatcher_for_child(
  self : CollapsingToolbarLayout,
  child : T0,
  requester : T1,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self
  .as_view_group()
  .find_on_back_invoked_dispatcher_for_child(child, requester)
}

///|
/// Called when something has changed which has invalidated the layout of a child of this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestLayout()>
pub fn CollapsingToolbarLayout::request_layout(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_parent().request_layout()
}

///|
/// Indicates whether layout was requested on this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutRequested()>
pub fn CollapsingToolbarLayout::is_layout_requested(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_parent().is_layout_requested()
}

///|
/// Returns the parent if it exists, or null.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParent()>
pub fn CollapsingToolbarLayout::parent(
  self : CollapsingToolbarLayout,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent()
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::keyboard_navigation_cluster_search(
  self : CollapsingToolbarLayout,
  current_cluster : T,
  direction : Int32,
) -> @AndroidView.View? {
  self
  .as_view_parent()
  .keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// Have the parent populate the specified context menu if it has anything to add (and then recurse on its parent).
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#createContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] CollapsingToolbarLayout::create_context_menu(
  self : CollapsingToolbarLayout,
  menu : T,
) -> Unit {
  self.as_view_parent().create_context_menu(menu)
}

///|
/// Ask that a new dispatch of `View#fitSystemWindows(Rect)` View.fitSystemWindows(Rect)} be performed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestFitSystemWindows()>
pub fn CollapsingToolbarLayout::request_fit_system_windows(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view_parent().request_fit_system_windows()
}

///|
/// Gets the parent of a given View for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParentForAccessibility()>
pub fn CollapsingToolbarLayout::parent_for_accessibility(
  self : CollapsingToolbarLayout,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent_for_accessibility()
}

///|
/// Tells if this view parent can resolve the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveLayoutDirection()>
pub fn CollapsingToolbarLayout::can_resolve_layout_direction(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_parent().can_resolve_layout_direction()
}

///|
/// Tells if this view parent layout direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutDirectionResolved()>
pub fn CollapsingToolbarLayout::is_layout_direction_resolved(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_parent().is_layout_direction_resolved()
}

///|
/// Return this view parent layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getLayoutDirection()>
pub fn CollapsingToolbarLayout::layout_direction(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view_parent().layout_direction()
}

///|
/// Tells if this view parent can resolve the text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextDirection()>
pub fn CollapsingToolbarLayout::can_resolve_text_direction(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_parent().can_resolve_text_direction()
}

///|
/// Tells if this view parent text direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextDirectionResolved()>
pub fn CollapsingToolbarLayout::is_text_direction_resolved(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_parent().is_text_direction_resolved()
}

///|
/// Return this view parent text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextDirection()>
pub fn CollapsingToolbarLayout::text_direction(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view_parent().text_direction()
}

///|
/// Tells if this view parent can resolve the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextAlignment()>
pub fn CollapsingToolbarLayout::can_resolve_text_alignment(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_parent().can_resolve_text_alignment()
}

///|
/// Tells if this view parent text alignment is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextAlignmentResolved()>
pub fn CollapsingToolbarLayout::is_text_alignment_resolved(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view_parent().is_text_alignment_resolved()
}

///|
/// Return this view parent text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextAlignment()>
pub fn CollapsingToolbarLayout::text_alignment(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view_parent().text_alignment()
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn CollapsingToolbarLayout::get_attribute_resolution_stack(
  self : CollapsingToolbarLayout,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn CollapsingToolbarLayout::attribute_source_resource_map(
  self : CollapsingToolbarLayout,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn CollapsingToolbarLayout::explicit_style(
  self : CollapsingToolbarLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn CollapsingToolbarLayout::is_showing_layout_bounds(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_showing_layout_bounds()
}

///|
/// Stores debugging information about attributes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#saveAttributeDataForStyleable(android.content.Context,%20int[],%20android.util.AttributeSet,%20android.content.res.TypedArray,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsTypedArray,
] CollapsingToolbarLayout::save_attribute_data_for_styleable(
  self : CollapsingToolbarLayout,
  context : T0,
  styleable : @JniRuntime.JIntArray,
  attrs : T2?,
  t : T3,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .save_attribute_data_for_styleable(
    context, styleable, attrs, t, def_style_attr, def_style_res,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#toString()>
pub fn CollapsingToolbarLayout::to_string_(
  self : CollapsingToolbarLayout,
) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn CollapsingToolbarLayout::vertical_fading_edge_length(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn CollapsingToolbarLayout::set_fading_edge_length(
  self : CollapsingToolbarLayout,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn CollapsingToolbarLayout::clear_pending_credential_request(
  self : CollapsingToolbarLayout,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_pending_credential_request()
}

///|
/// Sets a `CredentialManager` request to retrieve credentials, when the user focuses on this given view.
/// signature: (Landroid/credentials/GetCredentialRequest;Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPendingCredentialRequest(android.credentials.GetCredentialRequest,%20android.os.OutcomeReceiver)>
pub fn[
  T0 : @AndroidCredentials.IsGetCredentialRequest,
  T1 : @AndroidOs.IsOutcomeReceiver,
] CollapsingToolbarLayout::set_pending_credential_request(
  self : CollapsingToolbarLayout,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn CollapsingToolbarLayout::horizontal_fading_edge_length(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn CollapsingToolbarLayout::vertical_scrollbar_width(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn CollapsingToolbarLayout::horizontal_scrollbar_height(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::set_vertical_scrollbar_thumb_drawable(
  self : CollapsingToolbarLayout,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::set_vertical_scrollbar_track_drawable(
  self : CollapsingToolbarLayout,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::set_horizontal_scrollbar_thumb_drawable(
  self : CollapsingToolbarLayout,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::set_horizontal_scrollbar_track_drawable(
  self : CollapsingToolbarLayout,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn CollapsingToolbarLayout::vertical_scrollbar_thumb_drawable(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn CollapsingToolbarLayout::vertical_scrollbar_track_drawable(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn CollapsingToolbarLayout::horizontal_scrollbar_thumb_drawable(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn CollapsingToolbarLayout::horizontal_scrollbar_track_drawable(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn CollapsingToolbarLayout::set_vertical_scrollbar_position(
  self : CollapsingToolbarLayout,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn CollapsingToolbarLayout::vertical_scrollbar_position(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn CollapsingToolbarLayout::set_scroll_indicators(
  self : CollapsingToolbarLayout,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn CollapsingToolbarLayout::set_scroll_indicators_int(
  self : CollapsingToolbarLayout,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn CollapsingToolbarLayout::scroll_indicators(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] CollapsingToolbarLayout::set_on_scroll_change_listener(
  self : CollapsingToolbarLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] CollapsingToolbarLayout::set_on_focus_change_listener(
  self : CollapsingToolbarLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] CollapsingToolbarLayout::add_on_layout_change_listener(
  self : CollapsingToolbarLayout,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] CollapsingToolbarLayout::remove_on_layout_change_listener(
  self : CollapsingToolbarLayout,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] CollapsingToolbarLayout::add_on_attach_state_change_listener(
  self : CollapsingToolbarLayout,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] CollapsingToolbarLayout::remove_on_attach_state_change_listener(
  self : CollapsingToolbarLayout,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn CollapsingToolbarLayout::on_focus_change_listener(
  self : CollapsingToolbarLayout,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] CollapsingToolbarLayout::set_on_click_listener(
  self : CollapsingToolbarLayout,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn CollapsingToolbarLayout::has_on_click_listeners(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] CollapsingToolbarLayout::set_on_long_click_listener(
  self : CollapsingToolbarLayout,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn CollapsingToolbarLayout::has_on_long_click_listeners(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] CollapsingToolbarLayout::set_on_context_click_listener(
  self : CollapsingToolbarLayout,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] CollapsingToolbarLayout::set_on_create_context_menu_listener(
  self : CollapsingToolbarLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn CollapsingToolbarLayout::perform_click(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn CollapsingToolbarLayout::call_on_click(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn CollapsingToolbarLayout::perform_long_click(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn CollapsingToolbarLayout::perform_long_click_float_float(
  self : CollapsingToolbarLayout,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn CollapsingToolbarLayout::perform_context_click_float_float(
  self : CollapsingToolbarLayout,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn CollapsingToolbarLayout::perform_context_click(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn CollapsingToolbarLayout::show_context_menu(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().show_context_menu()
}

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn CollapsingToolbarLayout::show_context_menu_float_float(
  self : CollapsingToolbarLayout,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().show_context_menu_float_float(x, y)
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] CollapsingToolbarLayout::start_action_mode(
  self : CollapsingToolbarLayout,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] CollapsingToolbarLayout::start_action_mode_int(
  self : CollapsingToolbarLayout,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] CollapsingToolbarLayout::set_on_key_listener(
  self : CollapsingToolbarLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] CollapsingToolbarLayout::set_on_touch_listener(
  self : CollapsingToolbarLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] CollapsingToolbarLayout::set_on_generic_motion_listener(
  self : CollapsingToolbarLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] CollapsingToolbarLayout::set_on_hover_listener(
  self : CollapsingToolbarLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] CollapsingToolbarLayout::set_on_drag_listener(
  self : CollapsingToolbarLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn CollapsingToolbarLayout::set_reveal_on_focus_hint(
  self : CollapsingToolbarLayout,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn CollapsingToolbarLayout::reveal_on_focus_hint(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::request_rectangle_on_screen(
  self : CollapsingToolbarLayout,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::request_rectangle_on_screen_bool(
  self : CollapsingToolbarLayout,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn CollapsingToolbarLayout::has_focusable(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn CollapsingToolbarLayout::has_explicit_focusable(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Called by the view system when the focus state of this view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::on_focus_changed(
  self : CollapsingToolbarLayout,
  gain_focus : Bool,
  direction : Int32,
  previously_focused_rect : T?,
) -> Unit {
  self
  .as_view()
  .on_focus_changed(gain_focus, direction, previously_focused_rect)
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CollapsingToolbarLayout::set_accessibility_pane_title(
  self : CollapsingToolbarLayout,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn CollapsingToolbarLayout::accessibility_pane_title(
  self : CollapsingToolbarLayout,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn CollapsingToolbarLayout::send_accessibility_event(
  self : CollapsingToolbarLayout,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CollapsingToolbarLayout::announce_for_accessibility(
  self : CollapsingToolbarLayout,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] CollapsingToolbarLayout::on_provide_structure(
  self : CollapsingToolbarLayout,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] CollapsingToolbarLayout::on_provide_autofill_structure(
  self : CollapsingToolbarLayout,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] CollapsingToolbarLayout::on_provide_content_capture_structure(
  self : CollapsingToolbarLayout,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] CollapsingToolbarLayout::on_provide_virtual_structure(
  self : CollapsingToolbarLayout,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] CollapsingToolbarLayout::on_provide_autofill_virtual_structure(
  self : CollapsingToolbarLayout,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] CollapsingToolbarLayout::set_on_receive_content_listener(
  self : CollapsingToolbarLayout,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] CollapsingToolbarLayout::perform_receive_content(
  self : CollapsingToolbarLayout,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] CollapsingToolbarLayout::on_receive_content(
  self : CollapsingToolbarLayout,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn CollapsingToolbarLayout::receive_content_mime_types(
  self : CollapsingToolbarLayout,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] CollapsingToolbarLayout::autofill_autofill_value(
  self : CollapsingToolbarLayout,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] CollapsingToolbarLayout::autofill(
  self : CollapsingToolbarLayout,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn CollapsingToolbarLayout::autofill_id(
  self : CollapsingToolbarLayout,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn CollapsingToolbarLayout::pending_credential_request(
  self : CollapsingToolbarLayout,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn CollapsingToolbarLayout::pending_credential_callback(
  self : CollapsingToolbarLayout,
) -> @AndroidOs.OutcomeReceiver[
  @AndroidCredentials.GetCredentialResponse,
  @AndroidCredentials.GetCredentialException,
]? raise @JniRuntime.JniError {
  self.as_view().pending_credential_callback()
}

///|
/// Sets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillId(android.view.autofill.AutofillId)>
pub fn[T : @AndroidViewAutofill.IsAutofillId] CollapsingToolbarLayout::set_autofill_id(
  self : CollapsingToolbarLayout,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn CollapsingToolbarLayout::autofill_type(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn CollapsingToolbarLayout::autofill_hints(
  self : CollapsingToolbarLayout,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn CollapsingToolbarLayout::autofill_value(
  self : CollapsingToolbarLayout,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn CollapsingToolbarLayout::important_for_autofill(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn CollapsingToolbarLayout::set_important_for_autofill(
  self : CollapsingToolbarLayout,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn CollapsingToolbarLayout::is_important_for_autofill(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn CollapsingToolbarLayout::set_content_sensitivity(
  self : CollapsingToolbarLayout,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn CollapsingToolbarLayout::content_sensitivity(
  self : CollapsingToolbarLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn CollapsingToolbarLayout::is_content_sensitive(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn CollapsingToolbarLayout::important_for_content_capture(
  self : CollapsingToolbarLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn CollapsingToolbarLayout::set_important_for_content_capture(
  self : CollapsingToolbarLayout,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn CollapsingToolbarLayout::is_important_for_content_capture(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] CollapsingToolbarLayout::set_content_capture_session(
  self : CollapsingToolbarLayout,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn CollapsingToolbarLayout::content_capture_session(
  self : CollapsingToolbarLayout,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn CollapsingToolbarLayout::is_visible_to_user_for_autofill(
  self : CollapsingToolbarLayout,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn CollapsingToolbarLayout::accessibility_delegate(
  self : CollapsingToolbarLayout,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] CollapsingToolbarLayout::set_accessibility_delegate(
  self : CollapsingToolbarLayout,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn CollapsingToolbarLayout::state_description(
  self : CollapsingToolbarLayout,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn CollapsingToolbarLayout::content_description(
  self : CollapsingToolbarLayout,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CollapsingToolbarLayout::set_state_description(
  self : CollapsingToolbarLayout,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CollapsingToolbarLayout::set_content_description(
  self : CollapsingToolbarLayout,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn CollapsingToolbarLayout::set_accessibility_traversal_before(
  self : CollapsingToolbarLayout,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn CollapsingToolbarLayout::accessibility_traversal_before(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn CollapsingToolbarLayout::set_accessibility_traversal_after(
  self : CollapsingToolbarLayout,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn CollapsingToolbarLayout::accessibility_traversal_after(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn CollapsingToolbarLayout::label_for(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn CollapsingToolbarLayout::set_label_for(
  self : CollapsingToolbarLayout,
  id : Int32,
) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn CollapsingToolbarLayout::is_focused(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_focused()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn CollapsingToolbarLayout::is_scroll_container(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn CollapsingToolbarLayout::set_scroll_container(
  self : CollapsingToolbarLayout,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn CollapsingToolbarLayout::drawing_cache_quality(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn CollapsingToolbarLayout::set_drawing_cache_quality(
  self : CollapsingToolbarLayout,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn CollapsingToolbarLayout::keep_screen_on(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn CollapsingToolbarLayout::set_keep_screen_on(
  self : CollapsingToolbarLayout,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn CollapsingToolbarLayout::next_focus_left_id(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn CollapsingToolbarLayout::set_next_focus_left_id(
  self : CollapsingToolbarLayout,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn CollapsingToolbarLayout::next_focus_right_id(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn CollapsingToolbarLayout::set_next_focus_right_id(
  self : CollapsingToolbarLayout,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn CollapsingToolbarLayout::next_focus_up_id(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn CollapsingToolbarLayout::set_next_focus_up_id(
  self : CollapsingToolbarLayout,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn CollapsingToolbarLayout::next_focus_down_id(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn CollapsingToolbarLayout::set_next_focus_down_id(
  self : CollapsingToolbarLayout,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn CollapsingToolbarLayout::next_focus_forward_id(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn CollapsingToolbarLayout::set_next_focus_forward_id(
  self : CollapsingToolbarLayout,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn CollapsingToolbarLayout::next_cluster_forward_id(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn CollapsingToolbarLayout::set_next_cluster_forward_id(
  self : CollapsingToolbarLayout,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn CollapsingToolbarLayout::is_shown(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::fit_system_windows(
  self : CollapsingToolbarLayout,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] CollapsingToolbarLayout::on_apply_window_insets(
  self : CollapsingToolbarLayout,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] CollapsingToolbarLayout::set_on_apply_window_insets_listener(
  self : CollapsingToolbarLayout,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] CollapsingToolbarLayout::set_system_gesture_exclusion_rects(
  self : CollapsingToolbarLayout,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn CollapsingToolbarLayout::system_gesture_exclusion_rects(
  self : CollapsingToolbarLayout,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn CollapsingToolbarLayout::set_prefer_keep_clear(
  self : CollapsingToolbarLayout,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn CollapsingToolbarLayout::is_prefer_keep_clear(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] CollapsingToolbarLayout::set_prefer_keep_clear_rects(
  self : CollapsingToolbarLayout,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn CollapsingToolbarLayout::prefer_keep_clear_rects(
  self : CollapsingToolbarLayout,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn CollapsingToolbarLayout::set_handwriting_bounds_offsets(
  self : CollapsingToolbarLayout,
  offset_left : Float,
  offset_top : Float,
  offset_right : Float,
  offset_bottom : Float,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .set_handwriting_bounds_offsets(
    offset_left, offset_top, offset_right, offset_bottom,
  )
}

///|
/// Return the amount of offset applied to the left edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetLeft()>
pub fn CollapsingToolbarLayout::handwriting_bounds_offset_left(
  self : CollapsingToolbarLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn CollapsingToolbarLayout::handwriting_bounds_offset_top(
  self : CollapsingToolbarLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn CollapsingToolbarLayout::handwriting_bounds_offset_right(
  self : CollapsingToolbarLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn CollapsingToolbarLayout::handwriting_bounds_offset_bottom(
  self : CollapsingToolbarLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] CollapsingToolbarLayout::set_handwriting_delegator_callback(
  self : CollapsingToolbarLayout,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn CollapsingToolbarLayout::handwriting_delegator_callback(
  self : CollapsingToolbarLayout,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn CollapsingToolbarLayout::set_allowed_handwriting_delegate_package(
  self : CollapsingToolbarLayout,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn CollapsingToolbarLayout::allowed_handwriting_delegate_package_name(
  self : CollapsingToolbarLayout,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn CollapsingToolbarLayout::set_is_handwriting_delegate(
  self : CollapsingToolbarLayout,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn CollapsingToolbarLayout::is_handwriting_delegate(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn CollapsingToolbarLayout::set_allowed_handwriting_delegator_package(
  self : CollapsingToolbarLayout,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn CollapsingToolbarLayout::allowed_handwriting_delegator_package_name(
  self : CollapsingToolbarLayout,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn CollapsingToolbarLayout::set_handwriting_delegate_flags(
  self : CollapsingToolbarLayout,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn CollapsingToolbarLayout::handwriting_delegate_flags(
  self : CollapsingToolbarLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn CollapsingToolbarLayout::get_location_in_surface(
  self : CollapsingToolbarLayout,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn CollapsingToolbarLayout::root_window_insets(
  self : CollapsingToolbarLayout,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn CollapsingToolbarLayout::window_insets_controller(
  self : CollapsingToolbarLayout,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn CollapsingToolbarLayout::find_on_back_invoked_dispatcher(
  self : CollapsingToolbarLayout,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] CollapsingToolbarLayout::compute_system_window_insets(
  self : CollapsingToolbarLayout,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn CollapsingToolbarLayout::set_fits_system_windows(
  self : CollapsingToolbarLayout,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn CollapsingToolbarLayout::fits_system_windows(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn CollapsingToolbarLayout::request_apply_insets(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn CollapsingToolbarLayout::visibility(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().visibility()
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn CollapsingToolbarLayout::is_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn CollapsingToolbarLayout::set_focusable(
  self : CollapsingToolbarLayout,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn CollapsingToolbarLayout::set_focusable_int(
  self : CollapsingToolbarLayout,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn CollapsingToolbarLayout::set_focusable_in_touch_mode(
  self : CollapsingToolbarLayout,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn CollapsingToolbarLayout::set_autofill_hints(
  self : CollapsingToolbarLayout,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_sound_effects_enabled(
  self : CollapsingToolbarLayout,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn CollapsingToolbarLayout::is_sound_effects_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_haptic_feedback_enabled(
  self : CollapsingToolbarLayout,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn CollapsingToolbarLayout::is_haptic_feedback_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn CollapsingToolbarLayout::set_layout_direction(
  self : CollapsingToolbarLayout,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn CollapsingToolbarLayout::set_has_transient_state(
  self : CollapsingToolbarLayout,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn CollapsingToolbarLayout::is_attached_to_window(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn CollapsingToolbarLayout::is_laid_out(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn CollapsingToolbarLayout::set_will_not_draw(
  self : CollapsingToolbarLayout,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn CollapsingToolbarLayout::will_not_draw(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn CollapsingToolbarLayout::set_will_not_cache_drawing(
  self : CollapsingToolbarLayout,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn CollapsingToolbarLayout::will_not_cache_drawing(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn CollapsingToolbarLayout::is_clickable(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn CollapsingToolbarLayout::set_clickable(
  self : CollapsingToolbarLayout,
  clickable : Bool,
) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn CollapsingToolbarLayout::set_allow_click_when_disabled(
  self : CollapsingToolbarLayout,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn CollapsingToolbarLayout::is_long_clickable(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn CollapsingToolbarLayout::set_long_clickable(
  self : CollapsingToolbarLayout,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn CollapsingToolbarLayout::is_context_clickable(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn CollapsingToolbarLayout::set_context_clickable(
  self : CollapsingToolbarLayout,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn CollapsingToolbarLayout::set_pressed(
  self : CollapsingToolbarLayout,
  pressed : Bool,
) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn CollapsingToolbarLayout::is_pressed(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn CollapsingToolbarLayout::is_save_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_save_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn CollapsingToolbarLayout::filter_touches_when_obscured(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn CollapsingToolbarLayout::set_filter_touches_when_obscured(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn CollapsingToolbarLayout::is_save_from_parent_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_save_from_parent_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn CollapsingToolbarLayout::is_focusable(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn CollapsingToolbarLayout::focusable(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn CollapsingToolbarLayout::is_focusable_in_touch_mode(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn CollapsingToolbarLayout::is_screen_reader_focusable(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn CollapsingToolbarLayout::set_screen_reader_focusable(
  self : CollapsingToolbarLayout,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn CollapsingToolbarLayout::is_accessibility_heading(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn CollapsingToolbarLayout::set_accessibility_heading(
  self : CollapsingToolbarLayout,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn CollapsingToolbarLayout::focus_search(
  self : CollapsingToolbarLayout,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn CollapsingToolbarLayout::is_keyboard_navigation_cluster(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn CollapsingToolbarLayout::set_keyboard_navigation_cluster(
  self : CollapsingToolbarLayout,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn CollapsingToolbarLayout::is_focused_by_default(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn CollapsingToolbarLayout::set_focused_by_default(
  self : CollapsingToolbarLayout,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_default_focus_highlight_enabled(
  self : CollapsingToolbarLayout,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn CollapsingToolbarLayout::default_focus_highlight_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn CollapsingToolbarLayout::get_focusables(
  self : CollapsingToolbarLayout,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] CollapsingToolbarLayout::add_focusables(
  self : CollapsingToolbarLayout,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn CollapsingToolbarLayout::touchables(
  self : CollapsingToolbarLayout,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn CollapsingToolbarLayout::is_accessibility_focused(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn CollapsingToolbarLayout::request_focus(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().request_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn CollapsingToolbarLayout::request_focus_int(
  self : CollapsingToolbarLayout,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn CollapsingToolbarLayout::request_focus_from_touch(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn CollapsingToolbarLayout::important_for_accessibility(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn CollapsingToolbarLayout::set_accessibility_live_region(
  self : CollapsingToolbarLayout,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn CollapsingToolbarLayout::accessibility_live_region(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn CollapsingToolbarLayout::set_important_for_accessibility(
  self : CollapsingToolbarLayout,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn CollapsingToolbarLayout::is_important_for_accessibility(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn CollapsingToolbarLayout::is_accessibility_data_sensitive(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn CollapsingToolbarLayout::set_accessibility_data_sensitive(
  self : CollapsingToolbarLayout,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn CollapsingToolbarLayout::set_transition_visibility(
  self : CollapsingToolbarLayout,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CollapsingToolbarLayout::dispatch_nested_pre_perform_accessibility_action(
  self : CollapsingToolbarLayout,
  action : Int32,
  arguments : T?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_pre_perform_accessibility_action(action, arguments)
}

///|
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/android/view/View#performAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CollapsingToolbarLayout::perform_accessibility_action(
  self : CollapsingToolbarLayout,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn CollapsingToolbarLayout::is_temporarily_detached(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn CollapsingToolbarLayout::on_start_temporary_detach(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn CollapsingToolbarLayout::on_finish_temporary_detach(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn CollapsingToolbarLayout::key_dispatcher_state(
  self : CollapsingToolbarLayout,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::on_filter_touch_event_for_security(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::dispatch_generic_motion_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Called when the window containing this view gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowFocusChanged(boolean)>
pub fn CollapsingToolbarLayout::on_window_focus_changed(
  self : CollapsingToolbarLayout,
  has_window_focus : Bool,
) -> Unit {
  self.as_view().on_window_focus_changed(has_window_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn CollapsingToolbarLayout::has_window_focus(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::on_visibility_changed(
  self : CollapsingToolbarLayout,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn CollapsingToolbarLayout::on_display_hint(
  self : CollapsingToolbarLayout,
  hint : Int32,
) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn CollapsingToolbarLayout::on_window_visibility_changed(
  self : CollapsingToolbarLayout,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn CollapsingToolbarLayout::on_visibility_aggregated(
  self : CollapsingToolbarLayout,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn CollapsingToolbarLayout::window_visibility(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::get_window_visible_display_frame(
  self : CollapsingToolbarLayout,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn CollapsingToolbarLayout::is_in_touch_mode(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn CollapsingToolbarLayout::context(
  self : CollapsingToolbarLayout,
) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CollapsingToolbarLayout::on_key_pre_ime(
  self : CollapsingToolbarLayout,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyDown(int, KeyEvent)` KeyEvent.Callback.onKeyDown()}: perform press of the view when `KeyEvent#KEYCODE_DPAD_CENTER` or `KeyEvent#KEYCODE_ENTER` is
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CollapsingToolbarLayout::on_key_down(
  self : CollapsingToolbarLayout,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CollapsingToolbarLayout::on_key_long_press(
  self : CollapsingToolbarLayout,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyUp(int, KeyEvent)` KeyEvent.Callback.onKeyUp()}: perform clicking of the view when `KeyEvent#KEYCODE_DPAD_CENTER`, `KeyEvent#KEYCODE_ENTER` or
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CollapsingToolbarLayout::on_key_up(
  self : CollapsingToolbarLayout,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CollapsingToolbarLayout::on_key_multiple(
  self : CollapsingToolbarLayout,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CollapsingToolbarLayout::on_key_shortcut(
  self : CollapsingToolbarLayout,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn CollapsingToolbarLayout::on_check_is_text_editor(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] CollapsingToolbarLayout::check_input_connection_proxy(
  self : CollapsingToolbarLayout,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn CollapsingToolbarLayout::context_menu_info(
  self : CollapsingToolbarLayout,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] CollapsingToolbarLayout::on_create_context_menu(
  self : CollapsingToolbarLayout,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::on_trackball_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view().on_trackball_event(event)
}

///|
/// Implement this method to handle generic motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::on_generic_motion_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view().on_generic_motion_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::on_hover_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn CollapsingToolbarLayout::is_hovered(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn CollapsingToolbarLayout::set_hovered(
  self : CollapsingToolbarLayout,
  hovered : Bool,
) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn CollapsingToolbarLayout::on_hover_changed(
  self : CollapsingToolbarLayout,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Implement this method to handle touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::on_touch_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view().on_touch_event(event)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn CollapsingToolbarLayout::cancel_long_press(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] CollapsingToolbarLayout::set_touch_delegate(
  self : CollapsingToolbarLayout,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn CollapsingToolbarLayout::touch_delegate(
  self : CollapsingToolbarLayout,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::request_unbuffered_dispatch(
  self : CollapsingToolbarLayout,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn CollapsingToolbarLayout::request_unbuffered_dispatch_int(
  self : CollapsingToolbarLayout,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn CollapsingToolbarLayout::bring_to_front(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::on_scroll_changed(
  self : CollapsingToolbarLayout,
  l : Int32,
  t : Int32,
  oldl : Int32,
  oldt : Int32,
) -> Unit {
  self.as_view().on_scroll_changed(l, t, oldl, oldt)
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn CollapsingToolbarLayout::set_scroll_x(
  self : CollapsingToolbarLayout,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn CollapsingToolbarLayout::set_scroll_y(
  self : CollapsingToolbarLayout,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn CollapsingToolbarLayout::scroll_x(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn CollapsingToolbarLayout::scroll_y(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn CollapsingToolbarLayout::width(self : CollapsingToolbarLayout) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn CollapsingToolbarLayout::height(self : CollapsingToolbarLayout) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::get_drawing_rect(
  self : CollapsingToolbarLayout,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn CollapsingToolbarLayout::measured_width(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn CollapsingToolbarLayout::measured_width_and_state(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn CollapsingToolbarLayout::measured_height(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn CollapsingToolbarLayout::measured_height_and_state(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn CollapsingToolbarLayout::measured_state(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn CollapsingToolbarLayout::matrix(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn CollapsingToolbarLayout::camera_distance(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn CollapsingToolbarLayout::set_camera_distance(
  self : CollapsingToolbarLayout,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn CollapsingToolbarLayout::rotation(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn CollapsingToolbarLayout::set_rotation(
  self : CollapsingToolbarLayout,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn CollapsingToolbarLayout::rotation_y(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn CollapsingToolbarLayout::set_rotation_y(
  self : CollapsingToolbarLayout,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn CollapsingToolbarLayout::rotation_x(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn CollapsingToolbarLayout::set_rotation_x(
  self : CollapsingToolbarLayout,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn CollapsingToolbarLayout::scale_x(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn CollapsingToolbarLayout::set_scale_x(
  self : CollapsingToolbarLayout,
  scale_x : Float,
) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn CollapsingToolbarLayout::scale_y(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn CollapsingToolbarLayout::set_scale_y(
  self : CollapsingToolbarLayout,
  scale_y : Float,
) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn CollapsingToolbarLayout::pivot_x(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn CollapsingToolbarLayout::set_pivot_x(
  self : CollapsingToolbarLayout,
  pivot_x : Float,
) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn CollapsingToolbarLayout::pivot_y(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn CollapsingToolbarLayout::set_pivot_y(
  self : CollapsingToolbarLayout,
  pivot_y : Float,
) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn CollapsingToolbarLayout::is_pivot_set(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn CollapsingToolbarLayout::reset_pivot(
  self : CollapsingToolbarLayout,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn CollapsingToolbarLayout::alpha(self : CollapsingToolbarLayout) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn CollapsingToolbarLayout::force_has_overlapping_rendering(
  self : CollapsingToolbarLayout,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn CollapsingToolbarLayout::get_has_overlapping_rendering(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn CollapsingToolbarLayout::has_overlapping_rendering(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn CollapsingToolbarLayout::set_alpha(
  self : CollapsingToolbarLayout,
  alpha : Float,
) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn CollapsingToolbarLayout::set_transition_alpha(
  self : CollapsingToolbarLayout,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn CollapsingToolbarLayout::transition_alpha(
  self : CollapsingToolbarLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn CollapsingToolbarLayout::set_force_dark_allowed(
  self : CollapsingToolbarLayout,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn CollapsingToolbarLayout::is_force_dark_allowed(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn CollapsingToolbarLayout::top(self : CollapsingToolbarLayout) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn CollapsingToolbarLayout::set_top(
  self : CollapsingToolbarLayout,
  top : Int32,
) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn CollapsingToolbarLayout::bottom(self : CollapsingToolbarLayout) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn CollapsingToolbarLayout::is_dirty(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn CollapsingToolbarLayout::set_bottom(
  self : CollapsingToolbarLayout,
  bottom : Int32,
) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn CollapsingToolbarLayout::left(self : CollapsingToolbarLayout) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn CollapsingToolbarLayout::set_left(
  self : CollapsingToolbarLayout,
  left : Int32,
) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn CollapsingToolbarLayout::right(self : CollapsingToolbarLayout) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn CollapsingToolbarLayout::set_right(
  self : CollapsingToolbarLayout,
  right : Int32,
) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn CollapsingToolbarLayout::x(self : CollapsingToolbarLayout) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn CollapsingToolbarLayout::set_x(
  self : CollapsingToolbarLayout,
  x : Float,
) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn CollapsingToolbarLayout::y(self : CollapsingToolbarLayout) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn CollapsingToolbarLayout::set_y(
  self : CollapsingToolbarLayout,
  y : Float,
) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn CollapsingToolbarLayout::z(self : CollapsingToolbarLayout) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn CollapsingToolbarLayout::set_z(
  self : CollapsingToolbarLayout,
  z : Float,
) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn CollapsingToolbarLayout::elevation(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn CollapsingToolbarLayout::set_elevation(
  self : CollapsingToolbarLayout,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn CollapsingToolbarLayout::translation_x(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn CollapsingToolbarLayout::set_translation_x(
  self : CollapsingToolbarLayout,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn CollapsingToolbarLayout::translation_y(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn CollapsingToolbarLayout::set_translation_y(
  self : CollapsingToolbarLayout,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn CollapsingToolbarLayout::translation_z(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn CollapsingToolbarLayout::set_translation_z(
  self : CollapsingToolbarLayout,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] CollapsingToolbarLayout::set_animation_matrix(
  self : CollapsingToolbarLayout,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn CollapsingToolbarLayout::animation_matrix(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn CollapsingToolbarLayout::clip_to_outline(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn CollapsingToolbarLayout::set_clip_to_outline(
  self : CollapsingToolbarLayout,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] CollapsingToolbarLayout::set_outline_provider(
  self : CollapsingToolbarLayout,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn CollapsingToolbarLayout::outline_provider(
  self : CollapsingToolbarLayout,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn CollapsingToolbarLayout::invalidate_outline(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn CollapsingToolbarLayout::set_outline_spot_shadow_color(
  self : CollapsingToolbarLayout,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn CollapsingToolbarLayout::outline_spot_shadow_color(
  self : CollapsingToolbarLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn CollapsingToolbarLayout::set_outline_ambient_shadow_color(
  self : CollapsingToolbarLayout,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn CollapsingToolbarLayout::outline_ambient_shadow_color(
  self : CollapsingToolbarLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::get_hit_rect(
  self : CollapsingToolbarLayout,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::get_focused_rect(
  self : CollapsingToolbarLayout,
  r : T,
) -> Unit {
  self.as_view().get_focused_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] CollapsingToolbarLayout::get_global_visible_rect_point(
  self : CollapsingToolbarLayout,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::get_global_visible_rect(
  self : CollapsingToolbarLayout,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::get_local_visible_rect(
  self : CollapsingToolbarLayout,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn CollapsingToolbarLayout::offset_top_and_bottom(
  self : CollapsingToolbarLayout,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn CollapsingToolbarLayout::offset_left_and_right(
  self : CollapsingToolbarLayout,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn CollapsingToolbarLayout::layout_params(
  self : CollapsingToolbarLayout,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout::set_layout_params(
  self : CollapsingToolbarLayout,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn CollapsingToolbarLayout::scroll_to(
  self : CollapsingToolbarLayout,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn CollapsingToolbarLayout::scroll_by(
  self : CollapsingToolbarLayout,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn CollapsingToolbarLayout::awaken_scroll_bars(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn CollapsingToolbarLayout::awaken_scroll_bars_int(
  self : CollapsingToolbarLayout,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn CollapsingToolbarLayout::awaken_scroll_bars_int_bool(
  self : CollapsingToolbarLayout,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::invalidate_rect(
  self : CollapsingToolbarLayout,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::invalidate_int_int_int_int(
  self : CollapsingToolbarLayout,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().invalidate_int_int_int_int(l, t, r, b)
}

///|
/// Invalidate the whole view.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate()>
pub fn CollapsingToolbarLayout::invalidate(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn CollapsingToolbarLayout::is_opaque(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn CollapsingToolbarLayout::handler(
  self : CollapsingToolbarLayout,
) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] CollapsingToolbarLayout::post(
  self : CollapsingToolbarLayout,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] CollapsingToolbarLayout::post_delayed(
  self : CollapsingToolbarLayout,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] CollapsingToolbarLayout::post_on_animation(
  self : CollapsingToolbarLayout,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] CollapsingToolbarLayout::post_on_animation_delayed(
  self : CollapsingToolbarLayout,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] CollapsingToolbarLayout::remove_callbacks(
  self : CollapsingToolbarLayout,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn CollapsingToolbarLayout::post_invalidate(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::post_invalidate_int_int_int_int(
  self : CollapsingToolbarLayout,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().post_invalidate_int_int_int_int(left, top, right, bottom)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long)>
pub fn CollapsingToolbarLayout::post_invalidate_delayed(
  self : CollapsingToolbarLayout,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::post_invalidate_delayed_int_int_int_int(
  self : CollapsingToolbarLayout,
  delay_milliseconds : Int64,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_delayed_int_int_int_int(
    delay_milliseconds, left, top, right, bottom,
  )
}

///|
/// Cause an invalidate to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation()>
pub fn CollapsingToolbarLayout::post_invalidate_on_animation(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::post_invalidate_on_animation_int_int_int_int(
  self : CollapsingToolbarLayout,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_on_animation_int_int_int_int(left, top, right, bottom)
}

///|
/// Called by a parent to request that a child update its values for mScrollX and mScrollY if necessary.
/// Docs: <https://developer.android.com/reference/android/view/View#computeScroll()>
pub fn CollapsingToolbarLayout::compute_scroll(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().compute_scroll()
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn CollapsingToolbarLayout::is_horizontal_fading_edge_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_horizontal_fading_edge_enabled(
  self : CollapsingToolbarLayout,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn CollapsingToolbarLayout::is_vertical_fading_edge_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_vertical_fading_edge_enabled(
  self : CollapsingToolbarLayout,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn CollapsingToolbarLayout::top_fading_edge_strength(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn CollapsingToolbarLayout::bottom_fading_edge_strength(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn CollapsingToolbarLayout::left_fading_edge_strength(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn CollapsingToolbarLayout::right_fading_edge_strength(
  self : CollapsingToolbarLayout,
) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn CollapsingToolbarLayout::is_horizontal_scroll_bar_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_horizontal_scroll_bar_enabled(
  self : CollapsingToolbarLayout,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn CollapsingToolbarLayout::is_vertical_scroll_bar_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_vertical_scroll_bar_enabled(
  self : CollapsingToolbarLayout,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_scrollbar_fading_enabled(
  self : CollapsingToolbarLayout,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn CollapsingToolbarLayout::is_scrollbar_fading_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn CollapsingToolbarLayout::scroll_bar_default_delay_before_fade(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn CollapsingToolbarLayout::set_scroll_bar_default_delay_before_fade(
  self : CollapsingToolbarLayout,
  scroll_bar_default_delay_before_fade : Int32,
) -> Unit {
  self
  .as_view()
  .set_scroll_bar_default_delay_before_fade(
    scroll_bar_default_delay_before_fade,
  )
}

///|
/// Returns the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarFadeDuration()>
pub fn CollapsingToolbarLayout::scroll_bar_fade_duration(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn CollapsingToolbarLayout::set_scroll_bar_fade_duration(
  self : CollapsingToolbarLayout,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn CollapsingToolbarLayout::scroll_bar_size(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn CollapsingToolbarLayout::set_scroll_bar_size(
  self : CollapsingToolbarLayout,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn CollapsingToolbarLayout::set_scroll_bar_style(
  self : CollapsingToolbarLayout,
  style : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn CollapsingToolbarLayout::scroll_bar_style(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollRange()>
pub fn CollapsingToolbarLayout::compute_horizontal_scroll_range(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_range()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn CollapsingToolbarLayout::compute_horizontal_scroll_offset(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn CollapsingToolbarLayout::compute_horizontal_scroll_extent(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical range that the vertical scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollRange()>
pub fn CollapsingToolbarLayout::compute_vertical_scroll_range(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().compute_vertical_scroll_range()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn CollapsingToolbarLayout::compute_vertical_scroll_offset(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Compute the vertical extent of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollExtent()>
pub fn CollapsingToolbarLayout::compute_vertical_scroll_extent(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().compute_vertical_scroll_extent()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn CollapsingToolbarLayout::can_scroll_horizontally(
  self : CollapsingToolbarLayout,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn CollapsingToolbarLayout::can_scroll_vertically(
  self : CollapsingToolbarLayout,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] CollapsingToolbarLayout::on_draw_scroll_bars(
  self : CollapsingToolbarLayout,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Implement this to do your drawing.
/// Docs: <https://developer.android.com/reference/android/view/View#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] CollapsingToolbarLayout::on_draw(
  self : CollapsingToolbarLayout,
  canvas : T,
) -> Unit {
  self.as_view().on_draw(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn CollapsingToolbarLayout::on_screen_state_changed(
  self : CollapsingToolbarLayout,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Called when any RTL property (layout direction or text direction or text alignment) has been changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onRtlPropertiesChanged(int)>
pub fn CollapsingToolbarLayout::on_rtl_properties_changed(
  self : CollapsingToolbarLayout,
  layout_direction : Int32,
) -> Unit {
  self.as_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn CollapsingToolbarLayout::window_attach_count(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn CollapsingToolbarLayout::window_token(
  self : CollapsingToolbarLayout,
) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn CollapsingToolbarLayout::window_id(
  self : CollapsingToolbarLayout,
) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn CollapsingToolbarLayout::application_window_token(
  self : CollapsingToolbarLayout,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn CollapsingToolbarLayout::display(
  self : CollapsingToolbarLayout,
) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn CollapsingToolbarLayout::cancel_pending_input_events(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn CollapsingToolbarLayout::on_cancel_pending_input_events(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] CollapsingToolbarLayout::save_hierarchy_state(
  self : CollapsingToolbarLayout,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Hook allowing a view to generate a representation of its internal state that can later be used to create a new instance with that same state.
/// Docs: <https://developer.android.com/reference/android/view/View#onSaveInstanceState()>
pub fn CollapsingToolbarLayout::on_save_instance_state(
  self : CollapsingToolbarLayout,
) -> @AndroidOs.Parcelable? {
  self.as_view().on_save_instance_state()
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] CollapsingToolbarLayout::restore_hierarchy_state(
  self : CollapsingToolbarLayout,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Hook allowing a view to re-apply a representation of its internal state that had previously been generated by `#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/android/view/View#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] CollapsingToolbarLayout::on_restore_instance_state(
  self : CollapsingToolbarLayout,
  state : T,
) -> Unit {
  self.as_view().on_restore_instance_state(state)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn CollapsingToolbarLayout::drawing_time(
  self : CollapsingToolbarLayout,
) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_duplicate_parent_state_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn CollapsingToolbarLayout::is_duplicate_parent_state_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] CollapsingToolbarLayout::set_layer_type(
  self : CollapsingToolbarLayout,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] CollapsingToolbarLayout::set_render_effect(
  self : CollapsingToolbarLayout,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] CollapsingToolbarLayout::set_layer_paint(
  self : CollapsingToolbarLayout,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn CollapsingToolbarLayout::layer_type(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn CollapsingToolbarLayout::build_layer(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_drawing_cache_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn CollapsingToolbarLayout::is_drawing_cache_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn CollapsingToolbarLayout::drawing_cache(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn CollapsingToolbarLayout::get_drawing_cache(
  self : CollapsingToolbarLayout,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn CollapsingToolbarLayout::destroy_drawing_cache(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn CollapsingToolbarLayout::set_drawing_cache_background_color(
  self : CollapsingToolbarLayout,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn CollapsingToolbarLayout::drawing_cache_background_color(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn CollapsingToolbarLayout::build_drawing_cache(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn CollapsingToolbarLayout::build_drawing_cache_bool(
  self : CollapsingToolbarLayout,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn CollapsingToolbarLayout::is_in_edit_mode(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn CollapsingToolbarLayout::is_padding_offset_required(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_padding_offset_required()
}

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn CollapsingToolbarLayout::left_padding_offset(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().left_padding_offset()
}

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn CollapsingToolbarLayout::right_padding_offset(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().right_padding_offset()
}

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn CollapsingToolbarLayout::top_padding_offset(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().top_padding_offset()
}

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn CollapsingToolbarLayout::bottom_padding_offset(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().bottom_padding_offset()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn CollapsingToolbarLayout::is_hardware_accelerated(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::set_clip_bounds(
  self : CollapsingToolbarLayout,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn CollapsingToolbarLayout::clip_bounds(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CollapsingToolbarLayout::get_clip_bounds(
  self : CollapsingToolbarLayout,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn CollapsingToolbarLayout::solid_color(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::set_left_top_right_bottom(
  self : CollapsingToolbarLayout,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_left_top_right_bottom(left, top, right, bottom)
}

///|
/// Finalize inflating a view from XML.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishInflate()>
pub fn CollapsingToolbarLayout::on_finish_inflate(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn CollapsingToolbarLayout::resources(
  self : CollapsingToolbarLayout,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::invalidate_drawable(
  self : CollapsingToolbarLayout,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] CollapsingToolbarLayout::schedule_drawable(
  self : CollapsingToolbarLayout,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] CollapsingToolbarLayout::unschedule_drawable_runnable(
  self : CollapsingToolbarLayout,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::unschedule_drawable(
  self : CollapsingToolbarLayout,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn CollapsingToolbarLayout::drawable_hotspot_changed(
  self : CollapsingToolbarLayout,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn CollapsingToolbarLayout::refresh_drawable_state(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn CollapsingToolbarLayout::drawable_state(
  self : CollapsingToolbarLayout,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn CollapsingToolbarLayout::set_background_color(
  self : CollapsingToolbarLayout,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn CollapsingToolbarLayout::set_background_resource(
  self : CollapsingToolbarLayout,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::set_background(
  self : CollapsingToolbarLayout,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::set_background_drawable(
  self : CollapsingToolbarLayout,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn CollapsingToolbarLayout::background(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] CollapsingToolbarLayout::set_background_tint_list(
  self : CollapsingToolbarLayout,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn CollapsingToolbarLayout::background_tint_list(
  self : CollapsingToolbarLayout,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] CollapsingToolbarLayout::set_background_tint_mode(
  self : CollapsingToolbarLayout,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] CollapsingToolbarLayout::set_background_tint_blend_mode(
  self : CollapsingToolbarLayout,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn CollapsingToolbarLayout::background_tint_mode(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn CollapsingToolbarLayout::background_tint_blend_mode(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn CollapsingToolbarLayout::foreground(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CollapsingToolbarLayout::set_foreground(
  self : CollapsingToolbarLayout,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn CollapsingToolbarLayout::foreground_gravity(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] CollapsingToolbarLayout::set_foreground_tint_list(
  self : CollapsingToolbarLayout,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn CollapsingToolbarLayout::foreground_tint_list(
  self : CollapsingToolbarLayout,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] CollapsingToolbarLayout::set_foreground_tint_mode(
  self : CollapsingToolbarLayout,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] CollapsingToolbarLayout::set_foreground_tint_blend_mode(
  self : CollapsingToolbarLayout,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn CollapsingToolbarLayout::foreground_tint_mode(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn CollapsingToolbarLayout::foreground_tint_blend_mode(
  self : CollapsingToolbarLayout,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] CollapsingToolbarLayout::on_draw_foreground(
  self : CollapsingToolbarLayout,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::set_padding(
  self : CollapsingToolbarLayout,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding(left, top, right, bottom)
}

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/android/view/View#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout::set_padding_relative(
  self : CollapsingToolbarLayout,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding_relative(start, top, end, bottom)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn CollapsingToolbarLayout::source_layout_res_id(
  self : CollapsingToolbarLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn CollapsingToolbarLayout::padding_top(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn CollapsingToolbarLayout::padding_bottom(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn CollapsingToolbarLayout::padding_left(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn CollapsingToolbarLayout::padding_start(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn CollapsingToolbarLayout::padding_right(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn CollapsingToolbarLayout::padding_end(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn CollapsingToolbarLayout::is_padding_relative(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn CollapsingToolbarLayout::set_selected(
  self : CollapsingToolbarLayout,
  selected : Bool,
) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn CollapsingToolbarLayout::is_selected(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn CollapsingToolbarLayout::set_activated(
  self : CollapsingToolbarLayout,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn CollapsingToolbarLayout::is_activated(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn CollapsingToolbarLayout::view_tree_observer(
  self : CollapsingToolbarLayout,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn CollapsingToolbarLayout::root_view(
  self : CollapsingToolbarLayout,
) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] CollapsingToolbarLayout::transform_matrix_to_global(
  self : CollapsingToolbarLayout,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] CollapsingToolbarLayout::transform_matrix_to_local(
  self : CollapsingToolbarLayout,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn CollapsingToolbarLayout::get_location_on_screen(
  self : CollapsingToolbarLayout,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn CollapsingToolbarLayout::get_location_in_window(
  self : CollapsingToolbarLayout,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn CollapsingToolbarLayout::find_view_by_id(
  self : CollapsingToolbarLayout,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn CollapsingToolbarLayout::require_view_by_id(
  self : CollapsingToolbarLayout,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] CollapsingToolbarLayout::find_view_with_tag(
  self : CollapsingToolbarLayout,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn CollapsingToolbarLayout::set_id(
  self : CollapsingToolbarLayout,
  id : Int32,
) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn CollapsingToolbarLayout::id(self : CollapsingToolbarLayout) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn CollapsingToolbarLayout::unique_drawing_id(
  self : CollapsingToolbarLayout,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn CollapsingToolbarLayout::tag(
  self : CollapsingToolbarLayout,
) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CollapsingToolbarLayout::set_tag(
  self : CollapsingToolbarLayout,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn CollapsingToolbarLayout::get_tag(
  self : CollapsingToolbarLayout,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CollapsingToolbarLayout::set_tag_int_object(
  self : CollapsingToolbarLayout,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/view/View#getBaseline()>
pub fn CollapsingToolbarLayout::baseline(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().baseline()
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn CollapsingToolbarLayout::is_in_layout(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn CollapsingToolbarLayout::force_layout(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn CollapsingToolbarLayout::measure(
  self : CollapsingToolbarLayout,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn CollapsingToolbarLayout::set_measured_dimension(
  self : CollapsingToolbarLayout,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn CollapsingToolbarLayout::suggested_minimum_height(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn CollapsingToolbarLayout::suggested_minimum_width(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn CollapsingToolbarLayout::minimum_height(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn CollapsingToolbarLayout::set_minimum_height(
  self : CollapsingToolbarLayout,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn CollapsingToolbarLayout::minimum_width(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn CollapsingToolbarLayout::set_minimum_width(
  self : CollapsingToolbarLayout,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn CollapsingToolbarLayout::clear_animation(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn CollapsingToolbarLayout::on_animation_start(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn CollapsingToolbarLayout::on_animation_end(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn CollapsingToolbarLayout::on_set_alpha(
  self : CollapsingToolbarLayout,
  alpha : Int32,
) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn CollapsingToolbarLayout::play_sound_effect(
  self : CollapsingToolbarLayout,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn CollapsingToolbarLayout::perform_haptic_feedback(
  self : CollapsingToolbarLayout,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn CollapsingToolbarLayout::perform_haptic_feedback_int(
  self : CollapsingToolbarLayout,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn CollapsingToolbarLayout::set_system_ui_visibility(
  self : CollapsingToolbarLayout,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn CollapsingToolbarLayout::system_ui_visibility(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn CollapsingToolbarLayout::window_system_ui_visibility(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn CollapsingToolbarLayout::on_window_system_ui_visibility_changed(
  self : CollapsingToolbarLayout,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] CollapsingToolbarLayout::set_on_system_ui_visibility_change_listener(
  self : CollapsingToolbarLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#startDrag(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] CollapsingToolbarLayout::start_drag(
  self : CollapsingToolbarLayout,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self.as_view().start_drag(data, shadow_builder, my_local_state, flags)
}

///|
/// Starts a drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#startDragAndDrop(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] CollapsingToolbarLayout::start_drag_and_drop(
  self : CollapsingToolbarLayout,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self
  .as_view()
  .start_drag_and_drop(data, shadow_builder, my_local_state, flags)
}

///|
/// Cancels an ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelDragAndDrop()>
pub fn CollapsingToolbarLayout::cancel_drag_and_drop(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] CollapsingToolbarLayout::update_drag_shadow(
  self : CollapsingToolbarLayout,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] CollapsingToolbarLayout::on_drag_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn CollapsingToolbarLayout::over_scroll_by(
  self : CollapsingToolbarLayout,
  delta_x : Int32,
  delta_y : Int32,
  scroll_x : Int32,
  scroll_y : Int32,
  scroll_range_x : Int32,
  scroll_range_y : Int32,
  max_over_scroll_x : Int32,
  max_over_scroll_y : Int32,
  is_touch_event : Bool,
) -> Bool {
  self
  .as_view()
  .over_scroll_by(
    delta_x, delta_y, scroll_x, scroll_y, scroll_range_x, scroll_range_y, max_over_scroll_x,
    max_over_scroll_y, is_touch_event,
  )
}

///|
/// Called by `#overScrollBy(int, int, int, int, int, int, int, int, boolean)` to respond to the results of an over-scroll operation.
/// Docs: <https://developer.android.com/reference/android/view/View#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn CollapsingToolbarLayout::on_over_scrolled(
  self : CollapsingToolbarLayout,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  self.as_view().on_over_scrolled(scroll_x, scroll_y, clamped_x, clamped_y)
}

///|
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverScrollMode()>
pub fn CollapsingToolbarLayout::over_scroll_mode(
  self : CollapsingToolbarLayout,
) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn CollapsingToolbarLayout::set_over_scroll_mode(
  self : CollapsingToolbarLayout,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_nested_scrolling_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn CollapsingToolbarLayout::is_nested_scrolling_enabled(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn CollapsingToolbarLayout::start_nested_scroll(
  self : CollapsingToolbarLayout,
  axes : Int32,
) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn CollapsingToolbarLayout::stop_nested_scroll(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn CollapsingToolbarLayout::has_nested_scrolling_parent(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn CollapsingToolbarLayout::dispatch_nested_scroll(
  self : CollapsingToolbarLayout,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_scroll(
    dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed, offset_in_window,
  )
}

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn CollapsingToolbarLayout::dispatch_nested_pre_scroll(
  self : CollapsingToolbarLayout,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self.as_view().dispatch_nested_pre_scroll(dx, dy, consumed, offset_in_window)
}

///|
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedFling(float,%20float,%20boolean)>
pub fn CollapsingToolbarLayout::dispatch_nested_fling(
  self : CollapsingToolbarLayout,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn CollapsingToolbarLayout::dispatch_nested_pre_fling(
  self : CollapsingToolbarLayout,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn CollapsingToolbarLayout::set_text_direction(
  self : CollapsingToolbarLayout,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn CollapsingToolbarLayout::set_text_alignment(
  self : CollapsingToolbarLayout,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] CollapsingToolbarLayout::set_pointer_icon(
  self : CollapsingToolbarLayout,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn CollapsingToolbarLayout::pointer_icon(
  self : CollapsingToolbarLayout,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn CollapsingToolbarLayout::has_pointer_capture(
  self : CollapsingToolbarLayout,
) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn CollapsingToolbarLayout::request_pointer_capture(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn CollapsingToolbarLayout::release_pointer_capture(
  self : CollapsingToolbarLayout,
) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn CollapsingToolbarLayout::on_pointer_capture_change(
  self : CollapsingToolbarLayout,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CollapsingToolbarLayout::on_captured_pointer_event(
  self : CollapsingToolbarLayout,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] CollapsingToolbarLayout::set_on_captured_pointer_listener(
  self : CollapsingToolbarLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn CollapsingToolbarLayout::animate(
  self : CollapsingToolbarLayout,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn CollapsingToolbarLayout::set_transition_name(
  self : CollapsingToolbarLayout,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn CollapsingToolbarLayout::transition_name(
  self : CollapsingToolbarLayout,
) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn CollapsingToolbarLayout::scroll_capture_hint(
  self : CollapsingToolbarLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn CollapsingToolbarLayout::set_scroll_capture_hint(
  self : CollapsingToolbarLayout,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] CollapsingToolbarLayout::set_scroll_capture_callback(
  self : CollapsingToolbarLayout,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_callback(callback)
}

///|
/// Called when scroll capture is requested, to search for appropriate content to scroll.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] CollapsingToolbarLayout::on_scroll_capture_search(
  self : CollapsingToolbarLayout,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Sets the tooltip text which will be displayed in a small popup next to the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CollapsingToolbarLayout::set_tooltip_text(
  self : CollapsingToolbarLayout,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn CollapsingToolbarLayout::tooltip_text(
  self : CollapsingToolbarLayout,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] CollapsingToolbarLayout::add_on_unhandled_key_event_listener(
  self : CollapsingToolbarLayout,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] CollapsingToolbarLayout::remove_on_unhandled_key_event_listener(
  self : CollapsingToolbarLayout,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn CollapsingToolbarLayout::set_is_credential(
  self : CollapsingToolbarLayout,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn CollapsingToolbarLayout::is_credential(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn CollapsingToolbarLayout::set_auto_handwriting_enabled(
  self : CollapsingToolbarLayout,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn CollapsingToolbarLayout::is_auto_handwriting_enabled(
  self : CollapsingToolbarLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] CollapsingToolbarLayout::on_create_view_translation_request(
  self : CollapsingToolbarLayout,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_view_translation_request(supported_formats, requests_collector)
}

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] CollapsingToolbarLayout::on_create_virtual_view_translation_requests(
  self : CollapsingToolbarLayout,
  virtual_ids : @JniRuntime.JLongArray,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_virtual_view_translation_requests(
    virtual_ids, supported_formats, requests_collector,
  )
}

///|
/// Sets a `ViewTranslationCallback` that is used to display/hide the translated information.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setViewTranslationCallback(android.view.translation.ViewTranslationCallback)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] CollapsingToolbarLayout::set_view_translation_callback(
  self : CollapsingToolbarLayout,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn CollapsingToolbarLayout::clear_view_translation_callback(
  self : CollapsingToolbarLayout,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn CollapsingToolbarLayout::view_translation_response(
  self : CollapsingToolbarLayout,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] CollapsingToolbarLayout::on_view_translation_response(
  self : CollapsingToolbarLayout,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] CollapsingToolbarLayout::on_virtual_view_translation_responses(
  self : CollapsingToolbarLayout,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_virtual_view_translation_responses(response)
}

///|
/// Called to generate a `DisplayHash` for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#generateDisplayHash(java.lang.String,%20android.graphics.Rect,%20java.util.concurrent.Executor,%20android.view.displayhash.DisplayHashResultCallback)>
pub fn[
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidViewDisplayhash.IsDisplayHashResultCallback,
] CollapsingToolbarLayout::generate_display_hash(
  self : CollapsingToolbarLayout,
  hash_algorithm : String,
  bounds : T1?,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .generate_display_hash(hash_algorithm, bounds, executor, callback)
}

///|
/// The AttachedSurfaceControl itself is not a View, it is just the interface to the windowing-system object that contains the entire view hierarchy.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRootSurfaceControl()>
pub fn CollapsingToolbarLayout::root_surface_control(
  self : CollapsingToolbarLayout,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn CollapsingToolbarLayout::set_frame_content_velocity(
  self : CollapsingToolbarLayout,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn CollapsingToolbarLayout::frame_content_velocity(
  self : CollapsingToolbarLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn CollapsingToolbarLayout::set_requested_frame_rate(
  self : CollapsingToolbarLayout,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn CollapsingToolbarLayout::requested_frame_rate(
  self : CollapsingToolbarLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
