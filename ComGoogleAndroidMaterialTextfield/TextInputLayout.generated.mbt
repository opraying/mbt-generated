///|
/// Layout which wraps a `TextInputEditText`, `android.widget.EditText`, or descendant to show a floating label when the hint is hidden while the user inputs text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout>
/// java: com.google.android.material.textfield.TextInputLayout
pub struct TextInputLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextInputLayout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextInputLayout with fn from_jobject(obj) {
  TextInputLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextInputLayout with fn static_class_name() {
  Some(b"com/google/android/material/textfield/TextInputLayout")
}

///|
pub impl Eq for TextInputLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextInputLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextInputLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextInputLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextInputLayout with Eq::{equal, not_equal}

///|
pub extend TextInputLayout with Hash::{hash_combine, hash}

///|
pub extend TextInputLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for TextInputLayout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextInputLayout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextInputLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextInputLayout {
  fn as_text_input_layout(Self) -> TextInputLayout
}

///|
pub impl IsTextInputLayout for TextInputLayout with fn as_text_input_layout(
  self,
) {
  self
}

///|
pub extend TextInputLayout with IsTextInputLayout::{as_text_input_layout}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for TextInputLayout with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend TextInputLayout with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for TextInputLayout with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend TextInputLayout with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for TextInputLayout with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend TextInputLayout with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewGroup for TextInputLayout with fn as_view_group(
  self,
) {
  @AndroidView.ViewGroup::from_jobject(self.0)
}

///|
pub extend TextInputLayout with @AndroidView.IsViewGroup::{as_view_group}

///|
pub impl @AndroidView.IsViewManager for TextInputLayout with fn as_view_manager(
  self,
) {
  @AndroidView.ViewManager::from_jobject(self.0)
}

///|
pub extend TextInputLayout with @AndroidView.IsViewManager::{as_view_manager}

///|
pub impl @AndroidView.IsViewParent for TextInputLayout with fn as_view_parent(
  self,
) {
  @AndroidView.ViewParent::from_jobject(self.0)
}

///|
pub extend TextInputLayout with @AndroidView.IsViewParent::{as_view_parent}

///|
pub impl @AndroidView.IsViewTreeObserver_OnGlobalLayoutListener for TextInputLayout with fn as_view_tree_observer_on_global_layout_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnGlobalLayoutListener::from_jobject(self.0)
}

///|
pub extend TextInputLayout with @AndroidView.IsViewTreeObserver_OnGlobalLayoutListener::{
  as_view_tree_observer_on_global_layout_listener,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for TextInputLayout with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend TextInputLayout with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @AndroidWidget.IsLinearLayout for TextInputLayout with fn as_linear_layout(
  self,
) {
  @AndroidWidget.LinearLayout::from_jobject(self.0)
}

///|
pub extend TextInputLayout with @AndroidWidget.IsLinearLayout::{
  as_linear_layout,
}

///|
pub impl @JavaLang.IsObject for TextInputLayout with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextInputLayout with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#BOX_BACKGROUND_FILLED>
pub const TextInputLayout_BOX_BACKGROUND_FILLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#BOX_BACKGROUND_NONE>
pub const TextInputLayout_BOX_BACKGROUND_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#BOX_BACKGROUND_OUTLINE>
pub const TextInputLayout_BOX_BACKGROUND_OUTLINE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#END_ICON_CLEAR_TEXT>
pub const TextInputLayout_END_ICON_CLEAR_TEXT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#END_ICON_CUSTOM>
pub const TextInputLayout_END_ICON_CUSTOM : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#END_ICON_DROPDOWN_MENU>
pub const TextInputLayout_END_ICON_DROPDOWN_MENU : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#END_ICON_NONE>
pub const TextInputLayout_END_ICON_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#END_ICON_PASSWORD_TOGGLE>
pub const TextInputLayout_END_ICON_PASSWORD_TOGGLE : Int32 = 1

///|
let m_text_input_layout__add_on_edit_text_attached_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"addOnEditTextAttachedListener",
  b"(Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;)V",
  false,
)

///|
/// Add a `OnEditTextAttachedListener` that will be invoked when the edit text is attached, or from this method if the EditText is already present.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#addOnEditTextAttachedListener(com.google.android.material.textfield.TextInputLayout.OnEditTextAttachedListener)>
pub fn[T : IsTextInputLayout_OnEditTextAttachedListener] TextInputLayout::add_on_edit_text_attached_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit {
  m_text_input_layout__add_on_edit_text_attached_listener.invoke_void_obj(
    self.0,
    listener.as_text_input_layout_on_edit_text_attached_listener().as_jobject(),
  )
}

///|
let m_text_input_layout__add_on_end_icon_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"addOnEndIconChangedListener",
  b"(Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;)V",
  false,
)

///|
/// Add a `TextInputLayout.OnEndIconChangedListener` that will be invoked when the end icon gets changed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#addOnEndIconChangedListener(com.google.android.material.textfield.TextInputLayout.OnEndIconChangedListener)>
pub fn[T : IsTextInputLayout_OnEndIconChangedListener] TextInputLayout::add_on_end_icon_changed_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit {
  m_text_input_layout__add_on_end_icon_changed_listener.invoke_void_obj(
    self.0,
    listener.as_text_input_layout_on_end_icon_changed_listener().as_jobject(),
  )
}

///|
let m_text_input_layout__add_view_int_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"addView", b"(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#addView(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] TextInputLayout::add_view_int_layout_params(
  self : TextInputLayout,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  let args = m_text_input_layout__add_view_int_layout_params.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let held2 = params.as_view_group_layout_params().as_jobject()
  args.set_obj(2, held2)
  m_text_input_layout__add_view_int_layout_params.invoke_void(self.0, args)
  m_text_input_layout__add_view_int_layout_params.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_text_input_layout__baseline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBaseline", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBaseline()>
pub fn TextInputLayout::baseline(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__baseline.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__box_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxBackgroundColor",
  b"()I", false,
)

///|
/// Returns the filled box's default background color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxBackgroundColor()>
pub fn TextInputLayout::box_background_color(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__box_background_color.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__box_background_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxBackgroundMode",
  b"()I", false,
)

///|
/// Get the box background mode (filled, outline, or none).
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxBackgroundMode()>
pub fn TextInputLayout::box_background_mode(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__box_background_mode.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__box_collapsed_padding_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxCollapsedPaddingTop",
  b"()I", false,
)

///|
/// Returns the EditText's collapsed top padding
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxCollapsedPaddingTop()>
pub fn TextInputLayout::box_collapsed_padding_top(
  self : TextInputLayout,
) -> Int32 {
  let value = m_text_input_layout__box_collapsed_padding_top.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__box_corner_radius_bottom_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxCornerRadiusBottomEnd",
  b"()F", false,
)

///|
/// Returns the box's bottom end corner radius.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxCornerRadiusBottomEnd()>
pub fn TextInputLayout::box_corner_radius_bottom_end(
  self : TextInputLayout,
) -> Float {
  let value = m_text_input_layout__box_corner_radius_bottom_end.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__box_corner_radius_bottom_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxCornerRadiusBottomStart",
  b"()F", false,
)

///|
/// Returns the box's bottom start corner radius.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxCornerRadiusBottomStart()>
pub fn TextInputLayout::box_corner_radius_bottom_start(
  self : TextInputLayout,
) -> Float {
  let value = m_text_input_layout__box_corner_radius_bottom_start.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__box_corner_radius_top_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxCornerRadiusTopEnd",
  b"()F", false,
)

///|
/// Returns the box's top end corner radius.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxCornerRadiusTopEnd()>
pub fn TextInputLayout::box_corner_radius_top_end(
  self : TextInputLayout,
) -> Float {
  let value = m_text_input_layout__box_corner_radius_top_end.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__box_corner_radius_top_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxCornerRadiusTopStart",
  b"()F", false,
)

///|
/// Returns the box's top start corner radius.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxCornerRadiusTopStart()>
pub fn TextInputLayout::box_corner_radius_top_start(
  self : TextInputLayout,
) -> Float {
  let value = m_text_input_layout__box_corner_radius_top_start.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__box_stroke_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxStrokeColor",
  b"()I", false,
)

///|
/// Returns the box's stroke focused color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxStrokeColor()>
pub fn TextInputLayout::box_stroke_color(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__box_stroke_color.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__box_stroke_error_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxStrokeErrorColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the box's stroke color when an error is being displayed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxStrokeErrorColor()>
pub fn TextInputLayout::box_stroke_error_color(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_input_layout__box_stroke_error_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_input_layout__box_stroke_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxStrokeWidth",
  b"()I", false,
)

///|
/// Returns the box's stroke width.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxStrokeWidth()>
pub fn TextInputLayout::box_stroke_width(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__box_stroke_width.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__box_stroke_width_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getBoxStrokeWidthFocused",
  b"()I", false,
)

///|
/// Returns the box's stroke focused width.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getBoxStrokeWidthFocused()>
pub fn TextInputLayout::box_stroke_width_focused(
  self : TextInputLayout,
) -> Int32 {
  let value = m_text_input_layout__box_stroke_width_focused.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__clear_on_edit_text_attached_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"clearOnEditTextAttachedListeners",
  b"()V", false,
)

///|
/// Remove all previously added `OnEditTextAttachedListener`s.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#clearOnEditTextAttachedListeners()>
pub fn TextInputLayout::clear_on_edit_text_attached_listeners(
  self : TextInputLayout,
) -> Unit {
  m_text_input_layout__clear_on_edit_text_attached_listeners.invoke_void_0(
    self.0,
  )
}

///|
let m_text_input_layout__clear_on_end_icon_changed_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"clearOnEndIconChangedListeners",
  b"()V", false,
)

///|
/// Remove all previously added `TextInputLayout.OnEndIconChangedListener`s.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#clearOnEndIconChangedListeners()>
pub fn TextInputLayout::clear_on_end_icon_changed_listeners(
  self : TextInputLayout,
) -> Unit {
  m_text_input_layout__clear_on_end_icon_changed_listeners.invoke_void_0(self.0)
}

///|
let m_text_input_layout__counter_max_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getCounterMaxLength",
  b"()I", false,
)

///|
/// Returns the max length shown at the character counter.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getCounterMaxLength()>
pub fn TextInputLayout::counter_max_length(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__counter_max_length.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__counter_overflow_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getCounterOverflowTextColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the text color used for the overflowed character counter, or null if one has not been set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getCounterOverflowTextColor()>
pub fn TextInputLayout::counter_overflow_text_color(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_input_layout__counter_overflow_text_color.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_input_layout__counter_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getCounterTextColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the text color used for the character counter, or null if one has not been set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getCounterTextColor()>
pub fn TextInputLayout::counter_text_color(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_input_layout__counter_text_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_input_layout__cursor_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getCursorColor", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Returns the cursor color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getCursorColor()>
pub fn TextInputLayout::cursor_color(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_input_layout__cursor_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_input_layout__cursor_error_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getCursorErrorColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the cursor error color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getCursorErrorColor()>
pub fn TextInputLayout::cursor_error_color(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_input_layout__cursor_error_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_input_layout__default_hint_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getDefaultHintTextColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the text color used by the hint in both the collapsed and expanded states, or null if no color has been set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getDefaultHintTextColor()>
pub fn TextInputLayout::default_hint_text_color(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_input_layout__default_hint_text_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_input_layout__dispatch_provide_autofill_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"dispatchProvideAutofillStructure",
  b"(Landroid/view/ViewStructure;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] TextInputLayout::dispatch_provide_autofill_structure(
  self : TextInputLayout,
  structure : T,
  flags : Int32,
) -> Unit {
  m_text_input_layout__dispatch_provide_autofill_structure.invoke_void_obj_i32(
    self.0,
    structure.as_view_structure().as_jobject(),
    flags,
  )
}

///|
let m_text_input_layout__dispatch_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"dispatchRestoreInstanceState",
  b"(Landroid/util/SparseArray;)V", false,
)

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextInputLayout::dispatch_restore_instance_state(
  self : TextInputLayout,
  container : T,
) -> Unit {
  m_text_input_layout__dispatch_restore_instance_state.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_text_input_layout__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TextInputLayout::draw(
  self : TextInputLayout,
  canvas : T,
) -> Unit {
  m_text_input_layout__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_text_input_layout__drawable_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"drawableStateChanged",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#drawableStateChanged()>
pub fn TextInputLayout::drawable_state_changed(self : TextInputLayout) -> Unit {
  m_text_input_layout__drawable_state_changed.invoke_void_0(self.0)
}

///|
let m_text_input_layout__edit_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getEditText", b"()Landroid/widget/EditText;",
  false,
)

///|
/// Returns the `android.widget.EditText` used for text input.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getEditText()>
pub fn TextInputLayout::edit_text(
  self : TextInputLayout,
) -> @AndroidWidget.EditText? {
  let value = m_text_input_layout__edit_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.EditText::from_jobject(obj))
  }
}

///|
let m_text_input_layout__end_icon_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getEndIconContentDescription",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the currently configured content description for the end icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getEndIconContentDescription()>
pub fn TextInputLayout::end_icon_content_description(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  let value = m_text_input_layout__end_icon_content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_input_layout__end_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getEndIconDrawable",
  b"()Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Returns the drawable currently used for the end icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getEndIconDrawable()>
pub fn TextInputLayout::end_icon_drawable(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_text_input_layout__end_icon_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_text_input_layout__end_icon_min_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getEndIconMinSize",
  b"()I", false,
)

///|
/// Returns the minimum size of the end icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getEndIconMinSize()>
pub fn TextInputLayout::end_icon_min_size(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__end_icon_min_size.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__end_icon_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getEndIconMode", b"()I",
  false,
)

///|
/// Returns the current end icon mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getEndIconMode()>
pub fn TextInputLayout::end_icon_mode(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__end_icon_mode.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__end_icon_scale_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getEndIconScaleType",
  b"()Landroid/widget/ImageView$ScaleType;", false,
)

///|
/// Returns the `ScaleType` for the end icon's ImageButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getEndIconScaleType()>
pub fn TextInputLayout::end_icon_scale_type(
  self : TextInputLayout,
) -> @AndroidWidget.ImageView_ScaleType {
  let value = m_text_input_layout__end_icon_scale_type.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.ImageView_ScaleType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidWidget.ImageView_ScaleType::from_jobject(obj)
  }
}

///|
let m_text_input_layout__error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getError", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the error message that was set to be displayed with `#setError(CharSequence)`, or null if no error was set or if error displaying is not enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getError()>
pub fn TextInputLayout::error(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  let value = m_text_input_layout__error.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_input_layout__error_accessibility_live_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getErrorAccessibilityLiveRegion",
  b"()I", false,
)

///|
/// Returns the accessibility live region of the error message.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getErrorAccessibilityLiveRegion()>
pub fn TextInputLayout::error_accessibility_live_region(
  self : TextInputLayout,
) -> Int32 {
  let value = m_text_input_layout__error_accessibility_live_region.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__error_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getErrorContentDescription",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the content description of the error message, or null if not set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getErrorContentDescription()>
pub fn TextInputLayout::error_content_description(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  let value = m_text_input_layout__error_content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_input_layout__error_current_text_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getErrorCurrentTextColors",
  b"()I", false,
)

///|
/// Returns the text color used by the error message in current state.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getErrorCurrentTextColors()>
pub fn TextInputLayout::error_current_text_colors(
  self : TextInputLayout,
) -> Int32 {
  let value = m_text_input_layout__error_current_text_colors.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__error_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getErrorIconDrawable",
  b"()Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Returns the drawable currently used for the error icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getErrorIconDrawable()>
pub fn TextInputLayout::error_icon_drawable(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_text_input_layout__error_icon_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_text_input_layout__helper_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getHelperText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the helper message that was set to be displayed with #setHelperText(CharSequence)}, or null if no helper text was set or if helper text functionality is not enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getHelperText()>
pub fn TextInputLayout::helper_text(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  let value = m_text_input_layout__helper_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_input_layout__helper_text_current_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getHelperTextCurrentTextColor",
  b"()I", false,
)

///|
/// Returns the text color used by the helper text in the current states.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getHelperTextCurrentTextColor()>
pub fn TextInputLayout::helper_text_current_text_color(
  self : TextInputLayout,
) -> Int32 {
  let value = m_text_input_layout__helper_text_current_text_color.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getHint", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the hint which is displayed in the floating label, if enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getHint()>
pub fn TextInputLayout::hint(self : TextInputLayout) -> @JavaLang.CharSequence? {
  let value = m_text_input_layout__hint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_input_layout__hint_max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getHintMaxLines", b"()I",
  false,
)

///|
/// Gets the max number of lines for the hint text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getHintMaxLines()>
pub fn TextInputLayout::hint_max_lines(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__hint_max_lines.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__hint_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getHintTextColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Gets the collapsed hint text color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getHintTextColor()>
pub fn TextInputLayout::hint_text_color(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_input_layout__hint_text_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_input_layout__is_counter_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isCounterEnabled",
  b"()Z", false,
)

///|
/// Returns whether the character counter functionality is enabled or not in this layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isCounterEnabled()>
pub fn TextInputLayout::is_counter_enabled(self : TextInputLayout) -> Bool {
  let value = m_text_input_layout__is_counter_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_text_input_layout__is_end_icon_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isEndIconCheckable",
  b"()Z", false,
)

///|
/// Returns whether the end icon is checkable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isEndIconCheckable()>
pub fn TextInputLayout::is_end_icon_checkable(self : TextInputLayout) -> Bool {
  let value = m_text_input_layout__is_end_icon_checkable.invoke_bool_0(self.0)
  value
}

///|
let m_text_input_layout__is_end_icon_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isEndIconVisible",
  b"()Z", false,
)

///|
/// Returns whether the current end icon is visible.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isEndIconVisible()>
pub fn TextInputLayout::is_end_icon_visible(self : TextInputLayout) -> Bool {
  let value = m_text_input_layout__is_end_icon_visible.invoke_bool_0(self.0)
  value
}

///|
let m_text_input_layout__is_error_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isErrorEnabled", b"()Z",
  false,
)

///|
/// Returns whether the error functionality is enabled or not in this layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isErrorEnabled()>
pub fn TextInputLayout::is_error_enabled(self : TextInputLayout) -> Bool {
  let value = m_text_input_layout__is_error_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_text_input_layout__is_expanded_hint_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isExpandedHintEnabled",
  b"()Z", false,
)

///|
/// Returns whether the hint expands to occupy the input area when the text field is unpopulated and not focused.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isExpandedHintEnabled()>
pub fn TextInputLayout::is_expanded_hint_enabled(
  self : TextInputLayout,
) -> Bool {
  let value = m_text_input_layout__is_expanded_hint_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__is_helper_text_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isHelperTextEnabled",
  b"()Z", false,
)

///|
/// Returns whether the helper text functionality is enabled or not in this layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isHelperTextEnabled()>
pub fn TextInputLayout::is_helper_text_enabled(self : TextInputLayout) -> Bool {
  let value = m_text_input_layout__is_helper_text_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_text_input_layout__is_hint_animation_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isHintAnimationEnabled",
  b"()Z", false,
)

///|
/// Returns whether any hint state changes, due to being focused or non-empty text, are animated.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isHintAnimationEnabled()>
pub fn TextInputLayout::is_hint_animation_enabled(
  self : TextInputLayout,
) -> Bool {
  let value = m_text_input_layout__is_hint_animation_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__is_hint_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isHintEnabled", b"()Z",
  false,
)

///|
/// Returns whether the floating label functionality is enabled or not in this layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isHintEnabled()>
pub fn TextInputLayout::is_hint_enabled(self : TextInputLayout) -> Bool {
  let value = m_text_input_layout__is_hint_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_text_input_layout__is_password_visibility_toggle_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isPasswordVisibilityToggleEnabled",
  b"()Z", false,
)

///|
/// Returns whether the password visibility toggle functionality is currently enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isPasswordVisibilityToggleEnabled()>
pub fn TextInputLayout::is_password_visibility_toggle_enabled(
  self : TextInputLayout,
) -> Bool {
  let value = m_text_input_layout__is_password_visibility_toggle_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__is_providing_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isProvidingHint", b"()Z",
  false,
)

///|
/// Returns whether or not this layout is actively managing a child `EditText`'s hint.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isProvidingHint()>
pub fn TextInputLayout::is_providing_hint(self : TextInputLayout) -> Bool {
  let value = m_text_input_layout__is_providing_hint.invoke_bool_0(self.0)
  value
}

///|
let m_text_input_layout__is_start_icon_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isStartIconCheckable",
  b"()Z", false,
)

///|
/// Returns whether the start icon is checkable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isStartIconCheckable()>
pub fn TextInputLayout::is_start_icon_checkable(self : TextInputLayout) -> Bool {
  let value = m_text_input_layout__is_start_icon_checkable.invoke_bool_0(self.0)
  value
}

///|
let m_text_input_layout__is_start_icon_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"isStartIconVisible",
  b"()Z", false,
)

///|
/// Returns whether the current start icon is visible.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#isStartIconVisible()>
pub fn TextInputLayout::is_start_icon_visible(self : TextInputLayout) -> Bool {
  let value = m_text_input_layout__is_start_icon_visible.invoke_bool_0(self.0)
  value
}

///|
let m_text_input_layout__length_counter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getLengthCounter",
  b"()Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;", false,
)

///|
/// Returns the counting method used to count the length of the text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getLengthCounter()>
pub fn TextInputLayout::length_counter(
  self : TextInputLayout,
) -> TextInputLayout_LengthCounter {
  let value = m_text_input_layout__length_counter.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TextInputLayout_LengthCounter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextInputLayout_LengthCounter::from_jobject(obj)
  }
}

///|
let m_text_input_layout__max_ems : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getMaxEms", b"()I",
  false,
)

///|
/// Returns the text field's maximum width in terms of ems, or -1 if no maximum width is set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getMaxEms()>
pub fn TextInputLayout::max_ems(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__max_ems.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__max_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getMaxWidth", b"()I",
  false,
)

///|
/// Returns the text field's maximum width, or -1 if no maximum width is set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getMaxWidth()>
pub fn TextInputLayout::max_width(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__max_width.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__min_ems : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getMinEms", b"()I",
  false,
)

///|
/// Returns the text field's minimum width in terms of ems, or -1 if no minimum width is set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getMinEms()>
pub fn TextInputLayout::min_ems(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__min_ems.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__min_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getMinWidth", b"()I",
  false,
)

///|
/// Returns the text field's minimum width, or -1 if no minimum width is set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getMinWidth()>
pub fn TextInputLayout::min_width(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__min_width.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#TextInputLayout(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] TextInputLayout::new(
  context : T,
) -> TextInputLayout {
  let made = m_text_input_layout__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => TextInputLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextInputLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_input_layout__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#TextInputLayout(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TextInputLayout::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> TextInputLayout {
  let args = m_text_input_layout__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_text_input_layout__new_attribute_set.invoke_new(args)
  m_text_input_layout__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TextInputLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextInputLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_input_layout__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#TextInputLayout(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TextInputLayout::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> TextInputLayout {
  let args = m_text_input_layout__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_text_input_layout__new_attribute_set_int.invoke_new(args)
  m_text_input_layout__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TextInputLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextInputLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_input_layout__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"onConfigurationChanged",
  b"(Landroid/content/res/Configuration;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] TextInputLayout::on_configuration_changed(
  self : TextInputLayout,
  new_config : T,
) -> Unit {
  m_text_input_layout__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_text_input_layout__on_global_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"onGlobalLayout", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#onGlobalLayout()>
pub fn TextInputLayout::on_global_layout(self : TextInputLayout) -> Unit {
  m_text_input_layout__on_global_layout.invoke_void_0(self.0)
}

///|
let m_text_input_layout__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"onLayout", b"(ZIIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn TextInputLayout::on_layout(
  self : TextInputLayout,
  changed : Bool,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_text_input_layout__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_text_input_layout__on_layout.invoke_void(self.0, args)
  m_text_input_layout__on_layout.release_args()
}

///|
let m_text_input_layout__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"onMeasure", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#onMeasure(int,%20int)>
pub fn TextInputLayout::on_measure(
  self : TextInputLayout,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_text_input_layout__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_text_input_layout__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"onRestoreInstanceState",
  b"(Landroid/os/Parcelable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] TextInputLayout::on_restore_instance_state(
  self : TextInputLayout,
  state : T?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  m_text_input_layout__on_restore_instance_state.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__on_rtl_properties_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"onRtlPropertiesChanged",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#onRtlPropertiesChanged(int)>
pub fn TextInputLayout::on_rtl_properties_changed(
  self : TextInputLayout,
  layout_direction : Int32,
) -> Unit {
  m_text_input_layout__on_rtl_properties_changed.invoke_void_i32(
    self.0,
    layout_direction,
  )
}

///|
let m_text_input_layout__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"onSaveInstanceState",
  b"()Landroid/os/Parcelable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#onSaveInstanceState()>
pub fn TextInputLayout::on_save_instance_state(
  self : TextInputLayout,
) -> @AndroidOs.Parcelable? {
  let value = m_text_input_layout__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_text_input_layout__password_visibility_toggle_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getPasswordVisibilityToggleContentDescription",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the currently configured content description for the password visibility toggle button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getPasswordVisibilityToggleContentDescription()>
pub fn TextInputLayout::password_visibility_toggle_content_description(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  let value = m_text_input_layout__password_visibility_toggle_content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_input_layout__password_visibility_toggle_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getPasswordVisibilityToggleDrawable",
  b"()Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Returns the icon currently used for the password visibility toggle button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getPasswordVisibilityToggleDrawable()>
pub fn TextInputLayout::password_visibility_toggle_drawable(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_text_input_layout__password_visibility_toggle_drawable.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_text_input_layout__password_visibility_toggle_requested : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"passwordVisibilityToggleRequested",
  b"(Z)V", false,
)

///|
/// Handles visibility for a password toggle icon when changing obfuscation in a password edit text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#passwordVisibilityToggleRequested(boolean)>
pub fn TextInputLayout::password_visibility_toggle_requested(
  self : TextInputLayout,
  should_skip_animations : Bool,
) -> Unit {
  m_text_input_layout__password_visibility_toggle_requested.invoke_void_bool(
    self.0,
    should_skip_animations,
  )
}

///|
let m_text_input_layout__placeholder_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getPlaceholderText",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the placeholder text that was set to be displayed with #setPlaceholderText(CharSequence)}, or null if there is no placeholder text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getPlaceholderText()>
pub fn TextInputLayout::placeholder_text(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  let value = m_text_input_layout__placeholder_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_input_layout__placeholder_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getPlaceholderTextAppearance",
  b"()I", false,
)

///|
/// Returns the TextAppearance resource used for the placeholder text color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getPlaceholderTextAppearance()>
pub fn TextInputLayout::placeholder_text_appearance(
  self : TextInputLayout,
) -> Int32 {
  let value = m_text_input_layout__placeholder_text_appearance.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_text_input_layout__placeholder_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getPlaceholderTextColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the ColorStateList used for the placeholder text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getPlaceholderTextColor()>
pub fn TextInputLayout::placeholder_text_color(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_input_layout__placeholder_text_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_input_layout__prefix_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getPrefixText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the prefix text that was set to be displayed with `#setPrefixText(CharSequence)`, or null if there is no prefix text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getPrefixText()>
pub fn TextInputLayout::prefix_text(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  let value = m_text_input_layout__prefix_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_input_layout__prefix_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getPrefixTextColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the ColorStateList used for the prefix text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getPrefixTextColor()>
pub fn TextInputLayout::prefix_text_color(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_input_layout__prefix_text_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_input_layout__prefix_text_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getPrefixTextView",
  b"()Landroid/widget/TextView;", false,
)

///|
/// Returns the prefix text view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getPrefixTextView()>
pub fn TextInputLayout::prefix_text_view(
  self : TextInputLayout,
) -> @AndroidWidget.TextView {
  let value = m_text_input_layout__prefix_text_view.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.TextView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWidget.TextView::from_jobject(obj)
  }
}

///|
let m_text_input_layout__refresh_end_icon_drawable_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"refreshEndIconDrawableState",
  b"()V", false,
)

///|
/// This method should be called from within your icon's click listener if your icon's tint list has a color for a state that depends on a click (such as checked state).
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#refreshEndIconDrawableState()>
pub fn TextInputLayout::refresh_end_icon_drawable_state(
  self : TextInputLayout,
) -> Unit {
  m_text_input_layout__refresh_end_icon_drawable_state.invoke_void_0(self.0)
}

///|
let m_text_input_layout__refresh_error_icon_drawable_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"refreshErrorIconDrawableState",
  b"()V", false,
)

///|
/// This method should be called from within your icon's click listener if your icon's tint list has a color for a state that depends on a click (such as checked state).
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#refreshErrorIconDrawableState()>
pub fn TextInputLayout::refresh_error_icon_drawable_state(
  self : TextInputLayout,
) -> Unit {
  m_text_input_layout__refresh_error_icon_drawable_state.invoke_void_0(self.0)
}

///|
let m_text_input_layout__refresh_start_icon_drawable_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"refreshStartIconDrawableState",
  b"()V", false,
)

///|
/// This method should be called from within your icon's click listener if your icon's tint list has a color for a state that depends on a click (such as checked state).
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#refreshStartIconDrawableState()>
pub fn TextInputLayout::refresh_start_icon_drawable_state(
  self : TextInputLayout,
) -> Unit {
  m_text_input_layout__refresh_start_icon_drawable_state.invoke_void_0(self.0)
}

///|
let m_text_input_layout__remove_on_edit_text_attached_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"removeOnEditTextAttachedListener",
  b"(Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;)V",
  false,
)

///|
/// Remove the given `OnEditTextAttachedListener` that was previously added via #addOnEditTextAttachedListener(OnEditTextAttachedListener)}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#removeOnEditTextAttachedListener(com.google.android.material.textfield.TextInputLayout.OnEditTextAttachedListener)>
pub fn[T : IsTextInputLayout_OnEditTextAttachedListener] TextInputLayout::remove_on_edit_text_attached_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit {
  m_text_input_layout__remove_on_edit_text_attached_listener.invoke_void_obj(
    self.0,
    listener.as_text_input_layout_on_edit_text_attached_listener().as_jobject(),
  )
}

///|
let m_text_input_layout__remove_on_end_icon_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"removeOnEndIconChangedListener",
  b"(Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;)V",
  false,
)

///|
/// Remove the given `TextInputLayout.OnEndIconChangedListener` that was previously added via `#addOnEndIconChangedListener(OnEndIconChangedListener)`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#removeOnEndIconChangedListener(com.google.android.material.textfield.TextInputLayout.OnEndIconChangedListener)>
pub fn[T : IsTextInputLayout_OnEndIconChangedListener] TextInputLayout::remove_on_end_icon_changed_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit {
  m_text_input_layout__remove_on_end_icon_changed_listener.invoke_void_obj(
    self.0,
    listener.as_text_input_layout_on_end_icon_changed_listener().as_jobject(),
  )
}

///|
let m_text_input_layout__set_box_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxBackgroundColor",
  b"(I)V", false,
)

///|
/// Sets the filled box's default background color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxBackgroundColor(int)>
pub fn TextInputLayout::set_box_background_color(
  self : TextInputLayout,
  box_background_color : Int32,
) -> Unit {
  m_text_input_layout__set_box_background_color.invoke_void_i32(
    self.0,
    box_background_color,
  )
}

///|
let m_text_input_layout__set_box_background_color_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxBackgroundColorResource",
  b"(I)V", false,
)

///|
/// Set the resource used for the filled box's background color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxBackgroundColorResource(int)>
pub fn TextInputLayout::set_box_background_color_resource(
  self : TextInputLayout,
  box_background_color_id : Int32,
) -> Unit {
  m_text_input_layout__set_box_background_color_resource.invoke_void_i32(
    self.0,
    box_background_color_id,
  )
}

///|
let m_text_input_layout__set_box_background_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxBackgroundColorStateList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the box's background color state list.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxBackgroundColorStateList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_box_background_color_state_list(
  self : TextInputLayout,
  box_background_color_state_list : T,
) -> Unit {
  m_text_input_layout__set_box_background_color_state_list.invoke_void_obj(
    self.0,
    box_background_color_state_list.as_color_state_list().as_jobject(),
  )
}

///|
let m_text_input_layout__set_box_background_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxBackgroundMode",
  b"(I)V", false,
)

///|
/// Set the box background mode (filled, outline, or none).
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxBackgroundMode(int)>
pub fn TextInputLayout::set_box_background_mode(
  self : TextInputLayout,
  box_background_mode : Int32,
) -> Unit {
  m_text_input_layout__set_box_background_mode.invoke_void_i32(
    self.0,
    box_background_mode,
  )
}

///|
let m_text_input_layout__set_box_collapsed_padding_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxCollapsedPaddingTop",
  b"(I)V", false,
)

///|
/// Set the value to use for the EditText's collapsed top padding in box mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxCollapsedPaddingTop(int)>
pub fn TextInputLayout::set_box_collapsed_padding_top(
  self : TextInputLayout,
  box_collapsed_padding_top : Int32,
) -> Unit {
  m_text_input_layout__set_box_collapsed_padding_top.invoke_void_i32(
    self.0,
    box_collapsed_padding_top,
  )
}

///|
let m_text_input_layout__set_box_corner_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxCornerFamily",
  b"(I)V", false,
)

///|
/// Sets the box's corner family for all corners of the text field.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxCornerFamily(int)>
pub fn TextInputLayout::set_box_corner_family(
  self : TextInputLayout,
  corner_family : Int32,
) -> Unit {
  m_text_input_layout__set_box_corner_family.invoke_void_i32(
    self.0,
    corner_family,
  )
}

///|
let m_text_input_layout__set_box_corner_radii : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxCornerRadii",
  b"(FFFF)V", false,
)

///|
/// Set the box's corner radii.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxCornerRadii(float,%20float,%20float,%20float)>
pub fn TextInputLayout::set_box_corner_radii(
  self : TextInputLayout,
  box_corner_radius_top_start : Float,
  box_corner_radius_top_end : Float,
  box_corner_radius_bottom_start : Float,
  box_corner_radius_bottom_end : Float,
) -> Unit {
  m_text_input_layout__set_box_corner_radii.invoke_void_f32_f32_f32_f32(
    self.0,
    box_corner_radius_top_start,
    box_corner_radius_top_end,
    box_corner_radius_bottom_start,
    box_corner_radius_bottom_end,
  )
}

///|
let m_text_input_layout__set_box_corner_radii_resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxCornerRadiiResources",
  b"(IIII)V", false,
)

///|
/// Set the resources used for the box's corner radii.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxCornerRadiiResources(int,%20int,%20int,%20int)>
pub fn TextInputLayout::set_box_corner_radii_resources(
  self : TextInputLayout,
  box_corner_radius_top_start_id : Int32,
  box_corner_radius_top_end_id : Int32,
  box_corner_radius_bottom_end_id : Int32,
  box_corner_radius_bottom_start_id : Int32,
) -> Unit {
  m_text_input_layout__set_box_corner_radii_resources.invoke_void_i32_i32_i32_i32(
    self.0,
    box_corner_radius_top_start_id,
    box_corner_radius_top_end_id,
    box_corner_radius_bottom_end_id,
    box_corner_radius_bottom_start_id,
  )
}

///|
let m_text_input_layout__set_box_stroke_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxStrokeColor",
  b"(I)V", false,
)

///|
/// Set the outline box's stroke focused color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxStrokeColor(int)>
pub fn TextInputLayout::set_box_stroke_color(
  self : TextInputLayout,
  box_stroke_color : Int32,
) -> Unit {
  m_text_input_layout__set_box_stroke_color.invoke_void_i32(
    self.0,
    box_stroke_color,
  )
}

///|
let m_text_input_layout__set_box_stroke_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxStrokeColorStateList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Set the box's stroke color state list.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxStrokeColorStateList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_box_stroke_color_state_list(
  self : TextInputLayout,
  box_stroke_color_state_list : T,
) -> Unit {
  m_text_input_layout__set_box_stroke_color_state_list.invoke_void_obj(
    self.0,
    box_stroke_color_state_list.as_color_state_list().as_jobject(),
  )
}

///|
let m_text_input_layout__set_box_stroke_error_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxStrokeErrorColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Set the outline box's stroke color when an error is being displayed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxStrokeErrorColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_box_stroke_error_color(
  self : TextInputLayout,
  stroke_error_color : T?,
) -> Unit {
  let held0 = match stroke_error_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_box_stroke_error_color.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_box_stroke_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxStrokeWidth",
  b"(I)V", false,
)

///|
/// Set the value to use for the box's stroke when in outline box mode, or for the underline stroke in filled mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxStrokeWidth(int)>
pub fn TextInputLayout::set_box_stroke_width(
  self : TextInputLayout,
  box_stroke_width : Int32,
) -> Unit {
  m_text_input_layout__set_box_stroke_width.invoke_void_i32(
    self.0,
    box_stroke_width,
  )
}

///|
let m_text_input_layout__set_box_stroke_width_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxStrokeWidthFocused",
  b"(I)V", false,
)

///|
/// Set the value to use for the focused box's stroke when in outline box mode, or for the focused underline stroke in filled mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxStrokeWidthFocused(int)>
pub fn TextInputLayout::set_box_stroke_width_focused(
  self : TextInputLayout,
  box_stroke_width_focused : Int32,
) -> Unit {
  m_text_input_layout__set_box_stroke_width_focused.invoke_void_i32(
    self.0,
    box_stroke_width_focused,
  )
}

///|
let m_text_input_layout__set_box_stroke_width_focused_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxStrokeWidthFocusedResource",
  b"(I)V", false,
)

///|
/// Set the resource dimension to use for the focused box's stroke when in outline box mode, or for the focused underline stroke in filled mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxStrokeWidthFocusedResource(int)>
pub fn TextInputLayout::set_box_stroke_width_focused_resource(
  self : TextInputLayout,
  box_stroke_width_focused_res_id : Int32,
) -> Unit {
  m_text_input_layout__set_box_stroke_width_focused_resource.invoke_void_i32(
    self.0,
    box_stroke_width_focused_res_id,
  )
}

///|
let m_text_input_layout__set_box_stroke_width_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setBoxStrokeWidthResource",
  b"(I)V", false,
)

///|
/// Set the resource dimension to use for the box's stroke when in outline box mode, or for the underline stroke in filled mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setBoxStrokeWidthResource(int)>
pub fn TextInputLayout::set_box_stroke_width_resource(
  self : TextInputLayout,
  box_stroke_width_res_id : Int32,
) -> Unit {
  m_text_input_layout__set_box_stroke_width_resource.invoke_void_i32(
    self.0,
    box_stroke_width_res_id,
  )
}

///|
let m_text_input_layout__set_counter_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setCounterEnabled",
  b"(Z)V", false,
)

///|
/// Whether the character counter functionality is enabled or not in this layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setCounterEnabled(boolean)>
pub fn TextInputLayout::set_counter_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  m_text_input_layout__set_counter_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_text_input_layout__set_counter_max_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setCounterMaxLength",
  b"(I)V", false,
)

///|
/// Sets the max length to display at the character counter.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setCounterMaxLength(int)>
pub fn TextInputLayout::set_counter_max_length(
  self : TextInputLayout,
  max_length : Int32,
) -> Unit {
  m_text_input_layout__set_counter_max_length.invoke_void_i32(
    self.0,
    max_length,
  )
}

///|
let m_text_input_layout__set_counter_overflow_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setCounterOverflowTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the overflowed character counter using the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setCounterOverflowTextAppearance(int)>
pub fn TextInputLayout::set_counter_overflow_text_appearance(
  self : TextInputLayout,
  counter_overflow_text_appearance : Int32,
) -> Unit {
  m_text_input_layout__set_counter_overflow_text_appearance.invoke_void_i32(
    self.0,
    counter_overflow_text_appearance,
  )
}

///|
let m_text_input_layout__set_counter_overflow_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setCounterOverflowTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text color for the overflowed character counter using a ColorStateList.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setCounterOverflowTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_counter_overflow_text_color(
  self : TextInputLayout,
  counter_overflow_text_color : T?,
) -> Unit {
  let held0 = match counter_overflow_text_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_counter_overflow_text_color.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_counter_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setCounterTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the character counter using the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setCounterTextAppearance(int)>
pub fn TextInputLayout::set_counter_text_appearance(
  self : TextInputLayout,
  counter_text_appearance : Int32,
) -> Unit {
  m_text_input_layout__set_counter_text_appearance.invoke_void_i32(
    self.0,
    counter_text_appearance,
  )
}

///|
let m_text_input_layout__set_counter_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setCounterTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text color for the character counter using a ColorStateList.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setCounterTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_counter_text_color(
  self : TextInputLayout,
  counter_text_color : T?,
) -> Unit {
  let held0 = match counter_text_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_counter_text_color.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_cursor_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setCursorColor", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Sets the cursor color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setCursorColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_cursor_color(
  self : TextInputLayout,
  cursor_color : T?,
) -> Unit {
  let held0 = match cursor_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_cursor_color.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_cursor_error_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setCursorErrorColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the cursor color when an error is being displayed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setCursorErrorColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_cursor_error_color(
  self : TextInputLayout,
  cursor_error_color : T?,
) -> Unit {
  let held0 = match cursor_error_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_cursor_error_color.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_default_hint_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setDefaultHintTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text color used by the hint in both the collapsed and expanded states.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setDefaultHintTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_default_hint_text_color(
  self : TextInputLayout,
  text_color : T?,
) -> Unit {
  let held0 = match text_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_default_hint_text_color.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEnabled(boolean)>
pub fn TextInputLayout::set_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  m_text_input_layout__set_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_text_input_layout__set_end_icon_activated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconActivated",
  b"(Z)V", false,
)

///|
/// Sets the current end icon's state to be activated or not.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconActivated(boolean)>
pub fn TextInputLayout::set_end_icon_activated(
  self : TextInputLayout,
  end_icon_activated : Bool,
) -> Unit {
  m_text_input_layout__set_end_icon_activated.invoke_void_bool(
    self.0,
    end_icon_activated,
  )
}

///|
let m_text_input_layout__set_end_icon_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconCheckable",
  b"(Z)V", false,
)

///|
/// Sets the current end icon to be checkable or not.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconCheckable(boolean)>
pub fn TextInputLayout::set_end_icon_checkable(
  self : TextInputLayout,
  end_icon_checkable : Bool,
) -> Unit {
  m_text_input_layout__set_end_icon_checkable.invoke_void_bool(
    self.0,
    end_icon_checkable,
  )
}

///|
let m_text_input_layout__set_end_icon_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconContentDescription",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Set a content description for the end icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_end_icon_content_description(
  self : TextInputLayout,
  end_icon_content_description : T,
) -> Unit {
  m_text_input_layout__set_end_icon_content_description.invoke_void_obj(
    self.0,
    end_icon_content_description.to_char_sequence(),
  )
}

///|
let m_text_input_layout__set_end_icon_content_description_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconContentDescription",
  b"(I)V", false,
)

///|
/// Set a content description for the end icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconContentDescription(int)>
pub fn TextInputLayout::set_end_icon_content_description_int(
  self : TextInputLayout,
  res_id : Int32,
) -> Unit {
  m_text_input_layout__set_end_icon_content_description_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_text_input_layout__set_end_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconDrawable",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Set the icon to use for the end icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_end_icon_drawable(
  self : TextInputLayout,
  end_icon_drawable : T?,
) -> Unit {
  let held0 = match end_icon_drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_text_input_layout__set_end_icon_drawable.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_end_icon_drawable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconDrawable",
  b"(I)V", false,
)

///|
/// Set the icon to use for the end icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconDrawable(int)>
pub fn TextInputLayout::set_end_icon_drawable_int(
  self : TextInputLayout,
  res_id : Int32,
) -> Unit {
  m_text_input_layout__set_end_icon_drawable_int.invoke_void_i32(self.0, res_id)
}

///|
let m_text_input_layout__set_end_icon_min_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconMinSize",
  b"(I)V", false,
)

///|
/// Sets the width and height of the end icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconMinSize(int)>
pub fn TextInputLayout::set_end_icon_min_size(
  self : TextInputLayout,
  icon_size : Int32,
) -> Unit {
  m_text_input_layout__set_end_icon_min_size.invoke_void_i32(self.0, icon_size)
}

///|
let m_text_input_layout__set_end_icon_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconMode", b"(I)V",
  false,
)

///|
/// Set up the end icon mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconMode(int)>
pub fn TextInputLayout::set_end_icon_mode(
  self : TextInputLayout,
  end_icon_mode : Int32,
) -> Unit {
  m_text_input_layout__set_end_icon_mode.invoke_void_i32(self.0, end_icon_mode)
}

///|
let m_text_input_layout__set_end_icon_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconOnClickListener",
  b"(Landroid/view/View$OnClickListener;)V", false,
)

///|
/// Sets the end icon's functionality that is performed when the icon is clicked.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] TextInputLayout::set_end_icon_on_click_listener(
  self : TextInputLayout,
  end_icon_on_click_listener : T?,
) -> Unit {
  let held0 = match end_icon_on_click_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_on_click_listener().as_jobject()
  }
  m_text_input_layout__set_end_icon_on_click_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_end_icon_on_long_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconOnLongClickListener",
  b"(Landroid/view/View$OnLongClickListener;)V", false,
)

///|
/// Sets the end icon's functionality that is performed when the end icon is long clicked.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] TextInputLayout::set_end_icon_on_long_click_listener(
  self : TextInputLayout,
  end_icon_on_long_click_listener : T?,
) -> Unit {
  let held0 = match end_icon_on_long_click_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_on_long_click_listener().as_jobject()
  }
  m_text_input_layout__set_end_icon_on_long_click_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_end_icon_scale_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconScaleType",
  b"(Landroid/widget/ImageView$ScaleType;)V", false,
)

///|
/// Sets `ScaleType` for the end icon's ImageButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconScaleType(android.widget.ImageView.ScaleType)>
pub fn[T : @AndroidWidget.IsImageView_ScaleType] TextInputLayout::set_end_icon_scale_type(
  self : TextInputLayout,
  scale_type : T,
) -> Unit {
  m_text_input_layout__set_end_icon_scale_type.invoke_void_obj(
    self.0,
    scale_type.as_image_view_scale_type().as_jobject(),
  )
}

///|
let m_text_input_layout__set_end_icon_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconTintList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Applies a tint to the end icon drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_end_icon_tint_list(
  self : TextInputLayout,
  end_icon_tint_list : T?,
) -> Unit {
  let held0 = match end_icon_tint_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_end_icon_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_end_icon_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconTintMode",
  b"(Landroid/graphics/PorterDuff$Mode;)V", false,
)

///|
/// Specifies the blending mode used to apply the tint specified by #setEndIconTintList(ColorStateList)} to the end icon drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TextInputLayout::set_end_icon_tint_mode(
  self : TextInputLayout,
  end_icon_tint_mode : T?,
) -> Unit {
  let held0 = match end_icon_tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_text_input_layout__set_end_icon_tint_mode.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_end_icon_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setEndIconVisible",
  b"(Z)V", false,
)

///|
/// Sets the current end icon to be VISIBLE or GONE.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setEndIconVisible(boolean)>
pub fn TextInputLayout::set_end_icon_visible(
  self : TextInputLayout,
  visible : Bool,
) -> Unit {
  m_text_input_layout__set_end_icon_visible.invoke_void_bool(self.0, visible)
}

///|
let m_text_input_layout__set_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setError", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets an error message that will be displayed below our `EditText`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setError(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_error(
  self : TextInputLayout,
  error_text : T,
) -> Unit {
  m_text_input_layout__set_error.invoke_void_obj(
    self.0,
    error_text.to_char_sequence(),
  )
}

///|
let m_text_input_layout__set_error_accessibility_live_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorAccessibilityLiveRegion",
  b"(I)V", false,
)

///|
/// Sets an accessibility live region for the error message.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorAccessibilityLiveRegion(int)>
pub fn TextInputLayout::set_error_accessibility_live_region(
  self : TextInputLayout,
  error_accessibility_live_region : Int32,
) -> Unit {
  m_text_input_layout__set_error_accessibility_live_region.invoke_void_i32(
    self.0,
    error_accessibility_live_region,
  )
}

///|
let m_text_input_layout__set_error_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorContentDescription",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Sets a content description for the error message.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_error_content_description(
  self : TextInputLayout,
  error_content_description : T,
) -> Unit {
  m_text_input_layout__set_error_content_description.invoke_void_obj(
    self.0,
    error_content_description.to_char_sequence(),
  )
}

///|
let m_text_input_layout__set_error_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorEnabled", b"(Z)V",
  false,
)

///|
/// Whether the error functionality is enabled or not in this layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorEnabled(boolean)>
pub fn TextInputLayout::set_error_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  m_text_input_layout__set_error_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_text_input_layout__set_error_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorIconDrawable",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Set the drawable to use for the error icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorIconDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_error_icon_drawable(
  self : TextInputLayout,
  error_icon_drawable : T?,
) -> Unit {
  let held0 = match error_icon_drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_text_input_layout__set_error_icon_drawable.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_error_icon_drawable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorIconDrawable",
  b"(I)V", false,
)

///|
/// Set the drawable to use for the error icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorIconDrawable(int)>
pub fn TextInputLayout::set_error_icon_drawable_int(
  self : TextInputLayout,
  res_id : Int32,
) -> Unit {
  m_text_input_layout__set_error_icon_drawable_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_text_input_layout__set_error_icon_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorIconOnClickListener",
  b"(Landroid/view/View$OnClickListener;)V", false,
)

///|
/// Sets the error icon's functionality that is performed when the icon is clicked.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorIconOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] TextInputLayout::set_error_icon_on_click_listener(
  self : TextInputLayout,
  error_icon_on_click_listener : T?,
) -> Unit {
  let held0 = match error_icon_on_click_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_on_click_listener().as_jobject()
  }
  m_text_input_layout__set_error_icon_on_click_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_error_icon_on_long_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorIconOnLongClickListener",
  b"(Landroid/view/View$OnLongClickListener;)V", false,
)

///|
/// Sets the error icon's functionality that is performed when the end icon is long clicked.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorIconOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] TextInputLayout::set_error_icon_on_long_click_listener(
  self : TextInputLayout,
  error_icon_on_long_click_listener : T?,
) -> Unit {
  let held0 = match error_icon_on_long_click_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_on_long_click_listener().as_jobject()
  }
  m_text_input_layout__set_error_icon_on_long_click_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_error_icon_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorIconTintList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Applies a tint to the error icon drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorIconTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_error_icon_tint_list(
  self : TextInputLayout,
  error_icon_tint_list : T?,
) -> Unit {
  let held0 = match error_icon_tint_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_error_icon_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_error_icon_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorIconTintMode",
  b"(Landroid/graphics/PorterDuff$Mode;)V", false,
)

///|
/// Specifies the blending mode used to apply tint to the end icon drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorIconTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TextInputLayout::set_error_icon_tint_mode(
  self : TextInputLayout,
  error_icon_tint_mode : T?,
) -> Unit {
  let held0 = match error_icon_tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_text_input_layout__set_error_icon_tint_mode.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_error_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the error message from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorTextAppearance(int)>
pub fn TextInputLayout::set_error_text_appearance(
  self : TextInputLayout,
  error_text_appearance : Int32,
) -> Unit {
  m_text_input_layout__set_error_text_appearance.invoke_void_i32(
    self.0,
    error_text_appearance,
  )
}

///|
let m_text_input_layout__set_error_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setErrorTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text color used by the error message in all states.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setErrorTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_error_text_color(
  self : TextInputLayout,
  error_text_color : T?,
) -> Unit {
  let held0 = match error_text_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_error_text_color.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_expanded_hint_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setExpandedHintEnabled",
  b"(Z)V", false,
)

///|
/// Sets whether the hint should expand to occupy the input area when the text field is unpopulated and not focused.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setExpandedHintEnabled(boolean)>
pub fn TextInputLayout::set_expanded_hint_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  m_text_input_layout__set_expanded_hint_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_text_input_layout__set_helper_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHelperText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets a helper message that will be displayed below the `EditText`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHelperText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_helper_text(
  self : TextInputLayout,
  helper_text : T,
) -> Unit {
  m_text_input_layout__set_helper_text.invoke_void_obj(
    self.0,
    helper_text.to_char_sequence(),
  )
}

///|
let m_text_input_layout__set_helper_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHelperTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text color used by the helper text in all states.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHelperTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_helper_text_color(
  self : TextInputLayout,
  helper_text_color : T?,
) -> Unit {
  let held0 = match helper_text_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_helper_text_color.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_helper_text_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHelperTextEnabled",
  b"(Z)V", false,
)

///|
/// Whether the helper text functionality is enabled or not in this layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHelperTextEnabled(boolean)>
pub fn TextInputLayout::set_helper_text_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  m_text_input_layout__set_helper_text_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_text_input_layout__set_helper_text_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHelperTextTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the helper text from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHelperTextTextAppearance(int)>
pub fn TextInputLayout::set_helper_text_text_appearance(
  self : TextInputLayout,
  helper_text_text_appearance : Int32,
) -> Unit {
  m_text_input_layout__set_helper_text_text_appearance.invoke_void_i32(
    self.0,
    helper_text_text_appearance,
  )
}

///|
let m_text_input_layout__set_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHint", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the hint to be displayed in the floating label, if enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHint(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_hint(
  self : TextInputLayout,
  hint : T,
) -> Unit {
  m_text_input_layout__set_hint.invoke_void_obj(self.0, hint.to_char_sequence())
}

///|
let m_text_input_layout__set_hint_animation_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHintAnimationEnabled",
  b"(Z)V", false,
)

///|
/// Set whether any hint state changes, due to being focused or non-empty text, are animated.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHintAnimationEnabled(boolean)>
pub fn TextInputLayout::set_hint_animation_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  m_text_input_layout__set_hint_animation_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_text_input_layout__set_hint_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHintEnabled", b"(Z)V",
  false,
)

///|
/// Sets whether the floating label functionality is enabled or not in this layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHintEnabled(boolean)>
pub fn TextInputLayout::set_hint_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  m_text_input_layout__set_hint_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_text_input_layout__set_hint_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHint", b"(I)V",
  false,
)

///|
/// Set the hint to be displayed in the floating label, if enabled, using the given resource id.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHint(int)>
pub fn TextInputLayout::set_hint_int(
  self : TextInputLayout,
  text_hint_id : Int32,
) -> Unit {
  m_text_input_layout__set_hint_int.invoke_void_i32(self.0, text_hint_id)
}

///|
let m_text_input_layout__set_hint_max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHintMaxLines", b"(I)V",
  false,
)

///|
/// Sets the max number of lines for the hint text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHintMaxLines(int)>
pub fn TextInputLayout::set_hint_max_lines(
  self : TextInputLayout,
  hint_max_lines : Int32,
) -> Unit {
  m_text_input_layout__set_hint_max_lines.invoke_void_i32(
    self.0,
    hint_max_lines,
  )
}

///|
let m_text_input_layout__set_hint_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHintTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the collapsed hint text color, size, style from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHintTextAppearance(int)>
pub fn TextInputLayout::set_hint_text_appearance(
  self : TextInputLayout,
  res_id : Int32,
) -> Unit {
  m_text_input_layout__set_hint_text_appearance.invoke_void_i32(self.0, res_id)
}

///|
let m_text_input_layout__set_hint_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setHintTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the collapsed hint text color from the specified ColorStateList resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setHintTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_hint_text_color(
  self : TextInputLayout,
  hint_text_color : T?,
) -> Unit {
  let held0 = match hint_text_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_hint_text_color.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_length_counter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setLengthCounter",
  b"(Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;)V", false,
)

///|
/// Set the counting method used to count the length of a text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setLengthCounter(com.google.android.material.textfield.TextInputLayout.LengthCounter)>
pub fn[T : IsTextInputLayout_LengthCounter] TextInputLayout::set_length_counter(
  self : TextInputLayout,
  length_counter : T,
) -> Unit {
  m_text_input_layout__set_length_counter.invoke_void_obj(
    self.0,
    length_counter.as_text_input_layout_length_counter().as_jobject(),
  )
}

///|
let m_text_input_layout__set_max_ems : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setMaxEms", b"(I)V",
  false,
)

///|
/// Sets the maximum width in terms of ems of the text field.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setMaxEms(int)>
pub fn TextInputLayout::set_max_ems(
  self : TextInputLayout,
  max_ems : Int32,
) -> Unit {
  m_text_input_layout__set_max_ems.invoke_void_i32(self.0, max_ems)
}

///|
let m_text_input_layout__set_max_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setMaxWidth", b"(I)V",
  false,
)

///|
/// Sets the maximum width of the text field.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setMaxWidth(int)>
pub fn TextInputLayout::set_max_width(
  self : TextInputLayout,
  max_width : Int32,
) -> Unit {
  m_text_input_layout__set_max_width.invoke_void_i32(self.0, max_width)
}

///|
let m_text_input_layout__set_max_width_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setMaxWidthResource",
  b"(I)V", false,
)

///|
/// Sets the maximum width of the text field.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setMaxWidthResource(int)>
pub fn TextInputLayout::set_max_width_resource(
  self : TextInputLayout,
  max_width_id : Int32,
) -> Unit {
  m_text_input_layout__set_max_width_resource.invoke_void_i32(
    self.0,
    max_width_id,
  )
}

///|
let m_text_input_layout__set_min_ems : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setMinEms", b"(I)V",
  false,
)

///|
/// Sets the minimum width in terms of ems of the text field.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setMinEms(int)>
pub fn TextInputLayout::set_min_ems(
  self : TextInputLayout,
  min_ems : Int32,
) -> Unit {
  m_text_input_layout__set_min_ems.invoke_void_i32(self.0, min_ems)
}

///|
let m_text_input_layout__set_min_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setMinWidth", b"(I)V",
  false,
)

///|
/// Sets the minimum width of the text field.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setMinWidth(int)>
pub fn TextInputLayout::set_min_width(
  self : TextInputLayout,
  min_width : Int32,
) -> Unit {
  m_text_input_layout__set_min_width.invoke_void_i32(self.0, min_width)
}

///|
let m_text_input_layout__set_min_width_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setMinWidthResource",
  b"(I)V", false,
)

///|
/// Sets the minimum width of the text field.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setMinWidthResource(int)>
pub fn TextInputLayout::set_min_width_resource(
  self : TextInputLayout,
  min_width_id : Int32,
) -> Unit {
  m_text_input_layout__set_min_width_resource.invoke_void_i32(
    self.0,
    min_width_id,
  )
}

///|
let m_text_input_layout__set_password_visibility_toggle_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPasswordVisibilityToggleContentDescription",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Set a content description for the navigation button if one is present.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPasswordVisibilityToggleContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_password_visibility_toggle_content_description(
  self : TextInputLayout,
  description : T,
) -> Unit {
  m_text_input_layout__set_password_visibility_toggle_content_description.invoke_void_obj(
    self.0,
    description.to_char_sequence(),
  )
}

///|
let m_text_input_layout__set_password_visibility_toggle_content_description_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPasswordVisibilityToggleContentDescription",
  b"(I)V", false,
)

///|
/// Set a content description for the navigation button if one is present.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPasswordVisibilityToggleContentDescription(int)>
pub fn TextInputLayout::set_password_visibility_toggle_content_description_int(
  self : TextInputLayout,
  res_id : Int32,
) -> Unit {
  m_text_input_layout__set_password_visibility_toggle_content_description_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_text_input_layout__set_password_visibility_toggle_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPasswordVisibilityToggleDrawable",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Set the icon to use for the password visibility toggle button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPasswordVisibilityToggleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_password_visibility_toggle_drawable(
  self : TextInputLayout,
  icon : T?,
) -> Unit {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_text_input_layout__set_password_visibility_toggle_drawable.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_password_visibility_toggle_drawable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPasswordVisibilityToggleDrawable",
  b"(I)V", false,
)

///|
/// Set the icon to use for the password visibility toggle button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPasswordVisibilityToggleDrawable(int)>
pub fn TextInputLayout::set_password_visibility_toggle_drawable_int(
  self : TextInputLayout,
  res_id : Int32,
) -> Unit {
  m_text_input_layout__set_password_visibility_toggle_drawable_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_text_input_layout__set_password_visibility_toggle_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPasswordVisibilityToggleEnabled",
  b"(Z)V", false,
)

///|
/// Enables or disable the password visibility toggle functionality.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPasswordVisibilityToggleEnabled(boolean)>
pub fn TextInputLayout::set_password_visibility_toggle_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  m_text_input_layout__set_password_visibility_toggle_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_text_input_layout__set_password_visibility_toggle_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPasswordVisibilityToggleTintList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Applies a tint to the password visibility toggle drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPasswordVisibilityToggleTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_password_visibility_toggle_tint_list(
  self : TextInputLayout,
  tint_list : T?,
) -> Unit {
  let held0 = match tint_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_password_visibility_toggle_tint_list.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_password_visibility_toggle_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPasswordVisibilityToggleTintMode",
  b"(Landroid/graphics/PorterDuff$Mode;)V", false,
)

///|
/// Specifies the blending mode used to apply the tint specified by #setPasswordVisibilityToggleTintList(ColorStateList)} to the password visibility toggle drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPasswordVisibilityToggleTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TextInputLayout::set_password_visibility_toggle_tint_mode(
  self : TextInputLayout,
  mode : T?,
) -> Unit {
  let held0 = match mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_text_input_layout__set_password_visibility_toggle_tint_mode.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_placeholder_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPlaceholderText",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Sets placeholder text that will be displayed in the input area when the hint is collapsed before text is entered.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPlaceholderText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_placeholder_text(
  self : TextInputLayout,
  placeholder_text : T,
) -> Unit {
  m_text_input_layout__set_placeholder_text.invoke_void_obj(
    self.0,
    placeholder_text.to_char_sequence(),
  )
}

///|
let m_text_input_layout__set_placeholder_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPlaceholderTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the placeholder text from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPlaceholderTextAppearance(int)>
pub fn TextInputLayout::set_placeholder_text_appearance(
  self : TextInputLayout,
  placeholder_text_appearance : Int32,
) -> Unit {
  m_text_input_layout__set_placeholder_text_appearance.invoke_void_i32(
    self.0,
    placeholder_text_appearance,
  )
}

///|
let m_text_input_layout__set_placeholder_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPlaceholderTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text color used by the placeholder text in all states.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPlaceholderTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_placeholder_text_color(
  self : TextInputLayout,
  placeholder_text_color : T?,
) -> Unit {
  let held0 = match placeholder_text_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_placeholder_text_color.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_prefix_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPrefixText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets prefix text that will be displayed in the input area when the hint is collapsed before text is entered.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPrefixText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_prefix_text(
  self : TextInputLayout,
  prefix_text : T,
) -> Unit {
  m_text_input_layout__set_prefix_text.invoke_void_obj(
    self.0,
    prefix_text.to_char_sequence(),
  )
}

///|
let m_text_input_layout__set_prefix_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPrefixTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the prefix text from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPrefixTextAppearance(int)>
pub fn TextInputLayout::set_prefix_text_appearance(
  self : TextInputLayout,
  prefix_text_appearance : Int32,
) -> Unit {
  m_text_input_layout__set_prefix_text_appearance.invoke_void_i32(
    self.0,
    prefix_text_appearance,
  )
}

///|
let m_text_input_layout__set_prefix_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setPrefixTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text color used by the prefix text in all states.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setPrefixTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_prefix_text_color(
  self : TextInputLayout,
  prefix_text_color : T,
) -> Unit {
  m_text_input_layout__set_prefix_text_color.invoke_void_obj(
    self.0,
    prefix_text_color.as_color_state_list().as_jobject(),
  )
}

///|
let m_text_input_layout__set_shape_appearance_model : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setShapeAppearanceModel",
  b"(Lcom/google/android/material/shape/ShapeAppearanceModel;)V", false,
)

///|
/// Sets the `ShapeAppearanceModel` of the text field's box background.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setShapeAppearanceModel(com.google.android.material.shape.ShapeAppearanceModel)>
pub fn[T : @ComGoogleAndroidMaterialShape.IsShapeAppearanceModel] TextInputLayout::set_shape_appearance_model(
  self : TextInputLayout,
  shape_appearance_model : T,
) -> Unit {
  m_text_input_layout__set_shape_appearance_model.invoke_void_obj(
    self.0,
    shape_appearance_model.as_shape_appearance_model().as_jobject(),
  )
}

///|
let m_text_input_layout__set_start_icon_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconCheckable",
  b"(Z)V", false,
)

///|
/// Sets the current start icon to be checkable or not.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconCheckable(boolean)>
pub fn TextInputLayout::set_start_icon_checkable(
  self : TextInputLayout,
  start_icon_checkable : Bool,
) -> Unit {
  m_text_input_layout__set_start_icon_checkable.invoke_void_bool(
    self.0,
    start_icon_checkable,
  )
}

///|
let m_text_input_layout__set_start_icon_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconContentDescription",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Set a content description for the start icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_start_icon_content_description(
  self : TextInputLayout,
  start_icon_content_description : T,
) -> Unit {
  m_text_input_layout__set_start_icon_content_description.invoke_void_obj(
    self.0,
    start_icon_content_description.to_char_sequence(),
  )
}

///|
let m_text_input_layout__set_start_icon_content_description_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconContentDescription",
  b"(I)V", false,
)

///|
/// Set a content description for the start icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconContentDescription(int)>
pub fn TextInputLayout::set_start_icon_content_description_int(
  self : TextInputLayout,
  res_id : Int32,
) -> Unit {
  m_text_input_layout__set_start_icon_content_description_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_text_input_layout__set_start_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconDrawable",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Sets the start icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_start_icon_drawable(
  self : TextInputLayout,
  start_icon_drawable : T?,
) -> Unit {
  let held0 = match start_icon_drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_text_input_layout__set_start_icon_drawable.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_start_icon_drawable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconDrawable",
  b"(I)V", false,
)

///|
/// Sets the start icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconDrawable(int)>
pub fn TextInputLayout::set_start_icon_drawable_int(
  self : TextInputLayout,
  res_id : Int32,
) -> Unit {
  m_text_input_layout__set_start_icon_drawable_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_text_input_layout__set_start_icon_min_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconMinSize",
  b"(I)V", false,
)

///|
/// Sets the width and height of the start icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconMinSize(int)>
pub fn TextInputLayout::set_start_icon_min_size(
  self : TextInputLayout,
  icon_size : Int32,
) -> Unit {
  m_text_input_layout__set_start_icon_min_size.invoke_void_i32(
    self.0,
    icon_size,
  )
}

///|
let m_text_input_layout__set_start_icon_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconOnClickListener",
  b"(Landroid/view/View$OnClickListener;)V", false,
)

///|
/// Sets the start icon's functionality that is performed when the start icon is clicked.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] TextInputLayout::set_start_icon_on_click_listener(
  self : TextInputLayout,
  start_icon_on_click_listener : T?,
) -> Unit {
  let held0 = match start_icon_on_click_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_on_click_listener().as_jobject()
  }
  m_text_input_layout__set_start_icon_on_click_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_start_icon_on_long_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconOnLongClickListener",
  b"(Landroid/view/View$OnLongClickListener;)V", false,
)

///|
/// Sets the start icon's functionality that is performed when the start icon is long clicked.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] TextInputLayout::set_start_icon_on_long_click_listener(
  self : TextInputLayout,
  start_icon_on_long_click_listener : T?,
) -> Unit {
  let held0 = match start_icon_on_long_click_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_on_long_click_listener().as_jobject()
  }
  m_text_input_layout__set_start_icon_on_long_click_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_start_icon_scale_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconScaleType",
  b"(Landroid/widget/ImageView$ScaleType;)V", false,
)

///|
/// Sets `ScaleType` for the start icon's ImageButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconScaleType(android.widget.ImageView.ScaleType)>
pub fn[T : @AndroidWidget.IsImageView_ScaleType] TextInputLayout::set_start_icon_scale_type(
  self : TextInputLayout,
  scale_type : T,
) -> Unit {
  m_text_input_layout__set_start_icon_scale_type.invoke_void_obj(
    self.0,
    scale_type.as_image_view_scale_type().as_jobject(),
  )
}

///|
let m_text_input_layout__set_start_icon_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconTintList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Applies a tint to the start icon drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_start_icon_tint_list(
  self : TextInputLayout,
  start_icon_tint_list : T?,
) -> Unit {
  let held0 = match start_icon_tint_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_input_layout__set_start_icon_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_start_icon_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconTintMode",
  b"(Landroid/graphics/PorterDuff$Mode;)V", false,
)

///|
/// Specifies the blending mode used to apply the tint specified by #setEndIconTintList(ColorStateList)} to the start icon drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TextInputLayout::set_start_icon_tint_mode(
  self : TextInputLayout,
  start_icon_tint_mode : T?,
) -> Unit {
  let held0 = match start_icon_tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_text_input_layout__set_start_icon_tint_mode.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__set_start_icon_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setStartIconVisible",
  b"(Z)V", false,
)

///|
/// Sets the start icon to be VISIBLE or GONE.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setStartIconVisible(boolean)>
pub fn TextInputLayout::set_start_icon_visible(
  self : TextInputLayout,
  visible : Bool,
) -> Unit {
  m_text_input_layout__set_start_icon_visible.invoke_void_bool(self.0, visible)
}

///|
let m_text_input_layout__set_suffix_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setSuffixText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets suffix text that will be displayed in the input area when the hint is collapsed before text is entered.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setSuffixText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_suffix_text(
  self : TextInputLayout,
  suffix_text : T,
) -> Unit {
  m_text_input_layout__set_suffix_text.invoke_void_obj(
    self.0,
    suffix_text.to_char_sequence(),
  )
}

///|
let m_text_input_layout__set_suffix_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setSuffixTextAppearance",
  b"(I)V", false,
)

///|
/// Sets the text color and size for the suffix text from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setSuffixTextAppearance(int)>
pub fn TextInputLayout::set_suffix_text_appearance(
  self : TextInputLayout,
  suffix_text_appearance : Int32,
) -> Unit {
  m_text_input_layout__set_suffix_text_appearance.invoke_void_i32(
    self.0,
    suffix_text_appearance,
  )
}

///|
let m_text_input_layout__set_suffix_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setSuffixTextColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the text color used by the suffix text in all states.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setSuffixTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_suffix_text_color(
  self : TextInputLayout,
  suffix_text_color : T,
) -> Unit {
  m_text_input_layout__set_suffix_text_color.invoke_void_obj(
    self.0,
    suffix_text_color.as_color_state_list().as_jobject(),
  )
}

///|
let m_text_input_layout__set_text_input_accessibility_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setTextInputAccessibilityDelegate",
  b"(Lcom/google/android/material/textfield/TextInputLayout$AccessibilityDelegate;)V",
  false,
)

///|
/// Sets an `TextInputLayout.AccessibilityDelegate` providing an accessibility implementation for the `EditText` used by this layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setTextInputAccessibilityDelegate(com.google.android.material.textfield.TextInputLayout.AccessibilityDelegate)>
pub fn[T : IsTextInputLayout_AccessibilityDelegate] TextInputLayout::set_text_input_accessibility_delegate(
  self : TextInputLayout,
  delegate : T?,
) -> Unit {
  let held0 = match delegate {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_input_layout_accessibility_delegate().as_jobject()
  }
  m_text_input_layout__set_text_input_accessibility_delegate.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_text_input_layout__set_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"setTypeface", b"(Landroid/graphics/Typeface;)V",
  false,
)

///|
/// Set the typeface to use for the hint and any label views (such as counter and error views).
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#setTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] TextInputLayout::set_typeface(
  self : TextInputLayout,
  typeface : T?,
) -> Unit {
  let held0 = match typeface {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  m_text_input_layout__set_typeface.invoke_void_obj(self.0, held0)
}

///|
let m_text_input_layout__shape_appearance_model : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getShapeAppearanceModel",
  b"()Lcom/google/android/material/shape/ShapeAppearanceModel;", false,
)

///|
/// Returns the `ShapeAppearanceModel` of the text field's box background.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getShapeAppearanceModel()>
pub fn TextInputLayout::shape_appearance_model(
  self : TextInputLayout,
) -> @ComGoogleAndroidMaterialShape.ShapeAppearanceModel {
  let value = m_text_input_layout__shape_appearance_model.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleAndroidMaterialShape.ShapeAppearanceModel::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleAndroidMaterialShape.ShapeAppearanceModel::from_jobject(obj)
  }
}

///|
let m_text_input_layout__start_icon_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getStartIconContentDescription",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the currently configured content description for the start icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getStartIconContentDescription()>
pub fn TextInputLayout::start_icon_content_description(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  let value = m_text_input_layout__start_icon_content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_input_layout__start_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getStartIconDrawable",
  b"()Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Returns the start icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getStartIconDrawable()>
pub fn TextInputLayout::start_icon_drawable(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_text_input_layout__start_icon_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_text_input_layout__start_icon_min_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getStartIconMinSize",
  b"()I", false,
)

///|
/// Returns the size of the start icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getStartIconMinSize()>
pub fn TextInputLayout::start_icon_min_size(self : TextInputLayout) -> Int32 {
  let value = m_text_input_layout__start_icon_min_size.invoke_i32_0(self.0)
  value
}

///|
let m_text_input_layout__start_icon_scale_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getStartIconScaleType",
  b"()Landroid/widget/ImageView$ScaleType;", false,
)

///|
/// Returns the `ScaleType` for the start icon's ImageButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getStartIconScaleType()>
pub fn TextInputLayout::start_icon_scale_type(
  self : TextInputLayout,
) -> @AndroidWidget.ImageView_ScaleType {
  let value = m_text_input_layout__start_icon_scale_type.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.ImageView_ScaleType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidWidget.ImageView_ScaleType::from_jobject(obj)
  }
}

///|
let m_text_input_layout__suffix_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getSuffixText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the suffix text that was set to be displayed with `#setSuffixText(CharSequence)`, or null if there is no suffix text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getSuffixText()>
pub fn TextInputLayout::suffix_text(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  let value = m_text_input_layout__suffix_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_input_layout__suffix_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getSuffixTextColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the ColorStateList used for the suffix text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getSuffixTextColor()>
pub fn TextInputLayout::suffix_text_color(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_input_layout__suffix_text_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_input_layout__suffix_text_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getSuffixTextView",
  b"()Landroid/widget/TextView;", false,
)

///|
/// Returns the suffix text view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getSuffixTextView()>
pub fn TextInputLayout::suffix_text_view(
  self : TextInputLayout,
) -> @AndroidWidget.TextView {
  let value = m_text_input_layout__suffix_text_view.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.TextView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWidget.TextView::from_jobject(obj)
  }
}

///|
let m_text_input_layout__typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/textfield/TextInputLayout", b"getTypeface", b"()Landroid/graphics/Typeface;",
  false,
)

///|
/// Returns the typeface used for the hint and any label views (such as counter and error views).
/// Docs: <https://developer.android.com/reference/com/google/android/material/textfield/TextInputLayout#getTypeface()>
pub fn TextInputLayout::typeface(
  self : TextInputLayout,
) -> @AndroidGraphics.Typeface? {
  let value = m_text_input_layout__typeface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TextInputLayout::cast(
  obj : T,
) -> TextInputLayout? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Set how dividers should be shown between items in this layout
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setShowDividers(int)>
pub fn TextInputLayout::set_show_dividers(
  self : TextInputLayout,
  show_dividers : Int32,
) -> Unit {
  self.as_linear_layout().set_show_dividers(show_dividers)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#shouldDelayChildPressedState()>
pub fn TextInputLayout::should_delay_child_pressed_state(
  self : TextInputLayout,
) -> Bool {
  self.as_linear_layout().should_delay_child_pressed_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#getShowDividers()>
pub fn TextInputLayout::show_dividers(self : TextInputLayout) -> Int32 {
  self.as_linear_layout().show_dividers()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#getDividerDrawable()>
pub fn TextInputLayout::divider_drawable(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_linear_layout().divider_drawable()
}

///|
/// Set a drawable to be used as a divider between items.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setDividerDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_divider_drawable(
  self : TextInputLayout,
  divider : T,
) -> Unit {
  self.as_linear_layout().set_divider_drawable(divider)
}

///|
/// Set padding displayed on both ends of dividers.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setDividerPadding(int)>
pub fn TextInputLayout::set_divider_padding(
  self : TextInputLayout,
  padding : Int32,
) -> Unit {
  self.as_linear_layout().set_divider_padding(padding)
}

///|
/// Get the padding size used to inset dividers in pixels
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#getDividerPadding()>
pub fn TextInputLayout::divider_padding(self : TextInputLayout) -> Int32 {
  self.as_linear_layout().divider_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TextInputLayout::on_draw(
  self : TextInputLayout,
  canvas : T,
) -> Unit {
  self.as_linear_layout().on_draw(canvas)
}

///|
/// Indicates whether widgets contained within this layout are aligned on their baseline or not.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#isBaselineAligned()>
pub fn TextInputLayout::is_baseline_aligned(self : TextInputLayout) -> Bool {
  self.as_linear_layout().is_baseline_aligned()
}

///|
/// Defines whether widgets contained in this layout are baseline-aligned or not.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setBaselineAligned(boolean)>
pub fn TextInputLayout::set_baseline_aligned(
  self : TextInputLayout,
  baseline_aligned : Bool,
) -> Unit {
  self.as_linear_layout().set_baseline_aligned(baseline_aligned)
}

///|
/// When true, all children with a weight will be considered having the minimum size of the largest child.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#isMeasureWithLargestChildEnabled()>
pub fn TextInputLayout::is_measure_with_largest_child_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_linear_layout().is_measure_with_largest_child_enabled()
}

///|
/// When set to true, all children with a weight will be considered having the minimum size of the largest child.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setMeasureWithLargestChildEnabled(boolean)>
pub fn TextInputLayout::set_measure_with_largest_child_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_linear_layout().set_measure_with_largest_child_enabled(enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#getBaselineAlignedChildIndex()>
pub fn TextInputLayout::baseline_aligned_child_index(
  self : TextInputLayout,
) -> Int32 {
  self.as_linear_layout().baseline_aligned_child_index()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setBaselineAlignedChildIndex(int)>
pub fn TextInputLayout::set_baseline_aligned_child_index(
  self : TextInputLayout,
  i : Int32,
) -> Unit {
  self.as_linear_layout().set_baseline_aligned_child_index(i)
}

///|
/// Returns the desired weights sum.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#getWeightSum()>
pub fn TextInputLayout::weight_sum(self : TextInputLayout) -> Float {
  self.as_linear_layout().weight_sum()
}

///|
/// Defines the desired weights sum.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setWeightSum(float)>
pub fn TextInputLayout::set_weight_sum(
  self : TextInputLayout,
  weight_sum : Float,
) -> Unit {
  self.as_linear_layout().set_weight_sum(weight_sum)
}

///|
/// Should the layout be a column or a row.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setOrientation(int)>
pub fn TextInputLayout::set_orientation(
  self : TextInputLayout,
  orientation : Int32,
) -> Unit {
  self.as_linear_layout().set_orientation(orientation)
}

///|
/// Returns the current orientation.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#getOrientation()>
pub fn TextInputLayout::orientation(self : TextInputLayout) -> Int32 {
  self.as_linear_layout().orientation()
}

///|
/// Describes how the child views are positioned.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setGravity(int)>
pub fn TextInputLayout::set_gravity(
  self : TextInputLayout,
  gravity : Int32,
) -> Unit {
  self.as_linear_layout().set_gravity(gravity)
}

///|
/// Returns the current gravity.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#getGravity()>
pub fn TextInputLayout::gravity(self : TextInputLayout) -> Int32 {
  self.as_linear_layout().gravity()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setHorizontalGravity(int)>
pub fn TextInputLayout::set_horizontal_gravity(
  self : TextInputLayout,
  horizontal_gravity : Int32,
) -> Unit {
  self.as_linear_layout().set_horizontal_gravity(horizontal_gravity)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#setVerticalGravity(int)>
pub fn TextInputLayout::set_vertical_gravity(
  self : TextInputLayout,
  vertical_gravity : Int32,
) -> Unit {
  self.as_linear_layout().set_vertical_gravity(vertical_gravity)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#generateLayoutParams(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] TextInputLayout::generate_layout_params(
  self : TextInputLayout,
  attrs : T,
) -> @AndroidWidget.LinearLayout_LayoutParams? {
  self.as_linear_layout().generate_layout_params(attrs)
}

///|
/// Returns a set of layout parameters with a width of `android.view.ViewGroup.LayoutParams#MATCH_PARENT` and a height of `android.view.ViewGroup.LayoutParams#WRAP_CONTENT` when the layout's
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#generateDefaultLayoutParams()>
pub fn TextInputLayout::generate_default_layout_params(
  self : TextInputLayout,
) -> @AndroidWidget.LinearLayout_LayoutParams? {
  self.as_linear_layout().generate_default_layout_params()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] TextInputLayout::generate_layout_params_layout_params(
  self : TextInputLayout,
  lp : T,
) -> @AndroidWidget.LinearLayout_LayoutParams? {
  self.as_linear_layout().generate_layout_params_layout_params(lp)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#checkLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] TextInputLayout::check_layout_params(
  self : TextInputLayout,
  p : T,
) -> Bool {
  self.as_linear_layout().check_layout_params(p)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout#getAccessibilityClassName()>
pub fn TextInputLayout::accessibility_class_name(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  self.as_linear_layout().accessibility_class_name()
}

///|
/// Gets the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getDescendantFocusability()>
pub fn TextInputLayout::descendant_focusability(
  self : TextInputLayout,
) -> Int32 {
  self.as_view_group().descendant_focusability()
}

///|
/// Set the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setDescendantFocusability(int)>
pub fn TextInputLayout::set_descendant_focusability(
  self : TextInputLayout,
  focusability : Int32,
) -> Unit {
  self.as_view_group().set_descendant_focusability(focusability)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] TextInputLayout::request_child_focus(
  self : TextInputLayout,
  child : T0,
  focused : T1,
) -> Unit {
  self.as_view_group().request_child_focus(child, focused)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusableViewAvailable(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::focusable_view_available(
  self : TextInputLayout,
  v : T,
) -> Unit {
  self.as_view_group().focusable_view_available(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::show_context_menu_for_child(
  self : TextInputLayout,
  original_view : T,
) -> Bool {
  self.as_view_group().show_context_menu_for_child(original_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] TextInputLayout::show_context_menu_for_child_float_float(
  self : TextInputLayout,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] TextInputLayout::start_action_mode_for_child(
  self : TextInputLayout,
  original_view : T0,
  callback : T1,
) -> @AndroidView.ActionMode? {
  self.as_view_group().start_action_mode_for_child(original_view, callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] TextInputLayout::start_action_mode_for_child_int(
  self : TextInputLayout,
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
pub fn[T : @AndroidView.IsView] TextInputLayout::focus_search_view_int(
  self : TextInputLayout,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view_group().focus_search_view_int(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] TextInputLayout::request_child_rectangle_on_screen(
  self : TextInputLayout,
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
pub fn[T : @AndroidView.IsView] TextInputLayout::child_has_transient_state_changed(
  self : TextInputLayout,
  child : T,
  child_has_transient_state : Bool,
) -> Unit {
  self
  .as_view_group()
  .child_has_transient_state_changed(child, child_has_transient_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasTransientState()>
pub fn TextInputLayout::has_transient_state(self : TextInputLayout) -> Bool {
  self.as_view_group().has_transient_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] TextInputLayout::dispatch_unhandled_move(
  self : TextInputLayout,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view_group().dispatch_unhandled_move(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearChildFocus(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::clear_child_focus(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().clear_child_focus(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearFocus()>
pub fn TextInputLayout::clear_focus(self : TextInputLayout) -> Unit {
  self.as_view_group().clear_focus()
}

///|
/// Returns the focused child of this view, if any.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getFocusedChild()>
pub fn TextInputLayout::focused_child(
  self : TextInputLayout,
) -> @AndroidView.View? {
  self.as_view_group().focused_child()
}

///|
/// Returns true if this view has or contains focus
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasFocus()>
pub fn TextInputLayout::has_focus(self : TextInputLayout) -> Bool {
  self.as_view_group().has_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findFocus()>
pub fn TextInputLayout::find_focus(
  self : TextInputLayout,
) -> @AndroidView.View? {
  self.as_view_group().find_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] TextInputLayout::add_focusables_int(
  self : TextInputLayout,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view_group().add_focusables_int(views, direction, focusable_mode)
}

///|
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] TextInputLayout::add_keyboard_navigation_clusters(
  self : TextInputLayout,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view_group().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Set whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTouchscreenBlocksFocus(boolean)>
pub fn TextInputLayout::set_touchscreen_blocks_focus(
  self : TextInputLayout,
  touchscreen_blocks_focus : Bool,
) -> Unit {
  self.as_view_group().set_touchscreen_blocks_focus(touchscreen_blocks_focus)
}

///|
/// Check whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getTouchscreenBlocksFocus()>
pub fn TextInputLayout::touchscreen_blocks_focus(
  self : TextInputLayout,
) -> Bool {
  self.as_view_group().touchscreen_blocks_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] TextInputLayout::find_views_with_text(
  self : TextInputLayout,
  out_views : T0,
  text : T1,
  flags : Int32,
) -> Unit {
  self.as_view_group().find_views_with_text(out_views, text, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowFocusChanged(boolean)>
pub fn TextInputLayout::dispatch_window_focus_changed(
  self : TextInputLayout,
  has_focus : Bool,
) -> Unit {
  self.as_view_group().dispatch_window_focus_changed(has_focus)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] TextInputLayout::add_touchables(
  self : TextInputLayout,
  views : T,
) -> Unit {
  self.as_view_group().add_touchables(views)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDisplayHint(int)>
pub fn TextInputLayout::dispatch_display_hint(
  self : TextInputLayout,
  hint : Int32,
) -> Unit {
  self.as_view_group().dispatch_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] TextInputLayout::dispatch_visibility_changed(
  self : TextInputLayout,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowVisibilityChanged(int)>
pub fn TextInputLayout::dispatch_window_visibility_changed(
  self : TextInputLayout,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] TextInputLayout::dispatch_configuration_changed(
  self : TextInputLayout,
  new_config : T,
) -> Unit {
  self.as_view_group().dispatch_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#recomputeViewAttributes(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::recompute_view_attributes(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().recompute_view_attributes(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#bringChildToFront(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::bring_child_to_front(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().bring_child_to_front(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] TextInputLayout::dispatch_drag_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn TextInputLayout::dispatch_window_system_ui_visiblity_changed(
  self : TextInputLayout,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSystemUiVisibilityChanged(int)>
pub fn TextInputLayout::dispatch_system_ui_visibility_changed(
  self : TextInputLayout,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_system_ui_visibility_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextInputLayout::dispatch_key_event_pre_ime(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event_pre_ime(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextInputLayout::dispatch_key_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextInputLayout::dispatch_key_shortcut_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::dispatch_trackball_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_trackball_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::dispatch_captured_pointer_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_captured_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchPointerCaptureChanged(boolean)>
pub fn TextInputLayout::dispatch_pointer_capture_changed(
  self : TextInputLayout,
  has_capture : Bool,
) -> Unit {
  self.as_view_group().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::on_resolve_pointer_icon(
  self : TextInputLayout,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_view_group().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::dispatch_hover_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_hover_event(event)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] TextInputLayout::add_children_for_accessibility(
  self : TextInputLayout,
  out_children : T,
) -> Unit {
  self.as_view_group().add_children_for_accessibility(out_children)
}

///|
/// Implement this method to intercept hover events before they are handled by child views.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::on_intercept_hover_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view_group().on_intercept_hover_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::dispatch_generic_pointer_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::dispatch_generic_focused_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_focused_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::dispatch_touch_event(
  self : TextInputLayout,
  ev : T,
) -> Bool {
  self.as_view_group().dispatch_touch_event(ev)
}

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setMotionEventSplittingEnabled(boolean)>
pub fn TextInputLayout::set_motion_event_splitting_enabled(
  self : TextInputLayout,
  split : Bool,
) -> Unit {
  self.as_view_group().set_motion_event_splitting_enabled(split)
}

///|
/// Returns true if MotionEvents dispatched to this ViewGroup can be split to multiple children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isMotionEventSplittingEnabled()>
pub fn TextInputLayout::is_motion_event_splitting_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view_group().is_motion_event_splitting_enabled()
}

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isTransitionGroup()>
pub fn TextInputLayout::is_transition_group(self : TextInputLayout) -> Bool {
  self.as_view_group().is_transition_group()
}

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTransitionGroup(boolean)>
pub fn TextInputLayout::set_transition_group(
  self : TextInputLayout,
  is_transition_group : Bool,
) -> Unit {
  self.as_view_group().set_transition_group(is_transition_group)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestDisallowInterceptTouchEvent(boolean)>
pub fn TextInputLayout::request_disallow_intercept_touch_event(
  self : TextInputLayout,
  disallow_intercept : Bool,
) -> Unit {
  self
  .as_view_group()
  .request_disallow_intercept_touch_event(disallow_intercept)
}

///|
/// Implement this method to intercept all touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::on_intercept_touch_event(
  self : TextInputLayout,
  ev : T,
) -> Bool {
  self.as_view_group().on_intercept_touch_event(ev)
}

///|
/// Looks for a view to give focus to respecting the setting specified by `#getDescendantFocusability()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::request_focus_int_rect(
  self : TextInputLayout,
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
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::on_request_focus_in_descendants(
  self : TextInputLayout,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .on_request_focus_in_descendants(direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#restoreDefaultFocus()>
pub fn TextInputLayout::restore_default_focus(self : TextInputLayout) -> Bool {
  self.as_view_group().restore_default_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchStartTemporaryDetach()>
pub fn TextInputLayout::dispatch_start_temporary_detach(
  self : TextInputLayout,
) -> Unit {
  self.as_view_group().dispatch_start_temporary_detach()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFinishTemporaryDetach()>
pub fn TextInputLayout::dispatch_finish_temporary_detach(
  self : TextInputLayout,
) -> Unit {
  self.as_view_group().dispatch_finish_temporary_detach()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] TextInputLayout::dispatch_provide_structure(
  self : TextInputLayout,
  structure : T,
) -> Unit {
  self.as_view_group().dispatch_provide_structure(structure)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] TextInputLayout::notify_subtree_accessibility_state_changed(
  self : TextInputLayout,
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
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] TextInputLayout::on_nested_pre_perform_accessibility_action(
  self : TextInputLayout,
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
pub fn[T : @AndroidUtil.IsSparseArray] TextInputLayout::dispatch_save_instance_state(
  self : TextInputLayout,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_save_instance_state(container)
}

///|
/// Perform dispatching of a `#saveHierarchyState(android.util.SparseArray)` freeze()} to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFreezeSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextInputLayout::dispatch_freeze_self_only(
  self : TextInputLayout,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_freeze_self_only(container)
}

///|
/// Perform dispatching of a `#restoreHierarchyState(android.util.SparseArray)` to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchThawSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextInputLayout::dispatch_thaw_self_only(
  self : TextInputLayout,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_thaw_self_only(container)
}

///|
/// Enables or disables the drawing cache for each child of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingCacheEnabled(boolean)>
pub fn TextInputLayout::set_children_drawing_cache_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_cache_enabled(enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TextInputLayout::dispatch_draw(
  self : TextInputLayout,
  canvas : T,
) -> Unit {
  self.as_view_group().dispatch_draw(canvas)
}

///|
/// Returns the ViewGroupOverlay for this view group, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getOverlay()>
pub fn TextInputLayout::overlay(
  self : TextInputLayout,
) -> @AndroidView.ViewGroupOverlay? {
  self.as_view_group().overlay()
}

///|
/// Converts drawing order position to container position.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int,%20int)>
pub fn TextInputLayout::get_child_drawing_order(
  self : TextInputLayout,
  child_count : Int32,
  drawing_position : Int32,
) -> Int32 {
  self.as_view_group().get_child_drawing_order(child_count, drawing_position)
}

///|
/// Converts drawing order position to container position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int)>
pub fn TextInputLayout::get_child_drawing_order_ret_int(
  self : TextInputLayout,
  drawing_position : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view_group().get_child_drawing_order_ret_int(drawing_position)
}

///|
/// Draw one child of this View Group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#drawChild(android.graphics.Canvas,%20android.view.View,%20long)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidView.IsView] TextInputLayout::draw_child(
  self : TextInputLayout,
  canvas : T0,
  child : T1,
  drawing_time : Int64,
) -> Bool {
  self.as_view_group().draw_child(canvas, child, drawing_time)
}

///|
/// Returns whether this group's children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipChildren()>
pub fn TextInputLayout::clip_children(self : TextInputLayout) -> Bool {
  self.as_view_group().clip_children()
}

///|
/// By default, children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipChildren(boolean)>
pub fn TextInputLayout::set_clip_children(
  self : TextInputLayout,
  clip_children : Bool,
) -> Unit {
  self.as_view_group().set_clip_children(clip_children)
}

///|
/// Sets whether this ViewGroup will clip its children to its padding and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipToPadding(boolean)>
pub fn TextInputLayout::set_clip_to_padding(
  self : TextInputLayout,
  clip_to_padding : Bool,
) -> Unit {
  self.as_view_group().set_clip_to_padding(clip_to_padding)
}

///|
/// Returns whether this ViewGroup will clip its children to its padding, and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipToPadding()>
pub fn TextInputLayout::clip_to_padding(self : TextInputLayout) -> Bool {
  self.as_view_group().clip_to_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetSelected(boolean)>
pub fn TextInputLayout::dispatch_set_selected(
  self : TextInputLayout,
  selected : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetActivated(boolean)>
pub fn TextInputLayout::dispatch_set_activated(
  self : TextInputLayout,
  activated : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_activated(activated)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetPressed(boolean)>
pub fn TextInputLayout::dispatch_set_pressed(
  self : TextInputLayout,
  pressed : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_pressed(pressed)
}

///|
/// Dispatches drawable hotspot changes to child views that meet at least one of the following criteria: Returns `false` from both `View#isClickable()` and `View#isLongClickable()` Requests
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDrawableHotspotChanged(float,%20float)>
pub fn TextInputLayout::dispatch_drawable_hotspot_changed(
  self : TextInputLayout,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view_group().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// When this property is set to true, this ViewGroup supports static transformations on children; this causes `#getChildStaticTransformation(View, android.view.animation.Transformation)`
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setStaticTransformationsEnabled(boolean)>
pub fn TextInputLayout::set_static_transformations_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_static_transformations_enabled(enabled)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::add_view(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().add_view(child)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] TextInputLayout::add_view_int(
  self : TextInputLayout,
  child : T,
  index : Int32,
) -> Unit {
  self.as_view_group().add_view_int(child, index)
}

///|
/// Adds a child view with this ViewGroup's default layout parameters and the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] TextInputLayout::add_view_int_int(
  self : TextInputLayout,
  child : T,
  width : Int32,
  height : Int32,
) -> Unit {
  self.as_view_group().add_view_int_int(child, width, height)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] TextInputLayout::add_view_layout_params(
  self : TextInputLayout,
  child : T0,
  params : T1,
) -> Unit {
  self.as_view_group().add_view_layout_params(child, params)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] TextInputLayout::update_view_layout(
  self : TextInputLayout,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_group().update_view_layout(view, params)
}

///|
/// Register a callback to be invoked when a child is added to or removed from this view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener)>
pub fn[T : @AndroidView.IsViewGroup_OnHierarchyChangeListener] TextInputLayout::set_on_hierarchy_change_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit {
  self.as_view_group().set_on_hierarchy_change_listener(listener)
}

///|
/// Called when a new child is added to this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewAdded(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::on_view_added(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().on_view_added(child)
}

///|
/// Called when a child view is removed from this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewRemoved(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::on_view_removed(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().on_view_removed(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onAttachedToWindow()>
pub fn TextInputLayout::on_attached_to_window(self : TextInputLayout) -> Unit {
  self.as_view_group().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDetachedFromWindow()>
pub fn TextInputLayout::on_detached_from_window(self : TextInputLayout) -> Unit {
  self.as_view_group().on_detached_from_window()
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] TextInputLayout::add_view_in_layout(
  self : TextInputLayout,
  child : T0,
  index : Int32,
  params : T2,
) -> Bool {
  self.as_view_group().add_view_in_layout(child, index, params)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] TextInputLayout::add_view_in_layout_bool(
  self : TextInputLayout,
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
pub fn[T : @AndroidView.IsView] TextInputLayout::cleanup_layout_state(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().cleanup_layout_state(child)
}

///|
/// Subclasses should override this method to set layout animation parameters on the supplied child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachLayoutAnimationParameters(android.view.View,%20android.view.ViewGroup.LayoutParams,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] TextInputLayout::attach_layout_animation_parameters(
  self : TextInputLayout,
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
pub fn[T : @AndroidView.IsView] TextInputLayout::remove_view(
  self : TextInputLayout,
  view : T,
) -> Unit {
  self.as_view_group().remove_view(view)
}

///|
/// Removes a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewInLayout(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::remove_view_in_layout(
  self : TextInputLayout,
  view : T,
) -> Unit {
  self.as_view_group().remove_view_in_layout(view)
}

///|
/// Removes a range of views during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewsInLayout(int,%20int)>
pub fn TextInputLayout::remove_views_in_layout(
  self : TextInputLayout,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views_in_layout(start, count)
}

///|
/// Removes the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewAt(int)>
pub fn TextInputLayout::remove_view_at(
  self : TextInputLayout,
  index : Int32,
) -> Unit {
  self.as_view_group().remove_view_at(index)
}

///|
/// Removes the specified range of views from the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViews(int,%20int)>
pub fn TextInputLayout::remove_views(
  self : TextInputLayout,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views(start, count)
}

///|
/// Call this method to remove all child views from the ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViews()>
pub fn TextInputLayout::remove_all_views(self : TextInputLayout) -> Unit {
  self.as_view_group().remove_all_views()
}

///|
/// Called by a ViewGroup subclass to remove child views from itself, when it must first know its size on screen before it can calculate how many child views it will render.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViewsInLayout()>
pub fn TextInputLayout::remove_all_views_in_layout(
  self : TextInputLayout,
) -> Unit {
  self.as_view_group().remove_all_views_in_layout()
}

///|
/// Finishes the removal of a detached view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeDetachedView(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] TextInputLayout::remove_detached_view(
  self : TextInputLayout,
  child : T,
  animate : Bool,
) -> Unit {
  self.as_view_group().remove_detached_view(child, animate)
}

///|
/// Attaches a view to this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachViewToParent(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] TextInputLayout::attach_view_to_parent(
  self : TextInputLayout,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().attach_view_to_parent(child, index, params)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::detach_view_from_parent(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().detach_view_from_parent(child)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(int)>
pub fn TextInputLayout::detach_view_from_parent_int(
  self : TextInputLayout,
  index : Int32,
) -> Unit {
  self.as_view_group().detach_view_from_parent_int(index)
}

///|
/// Detaches a range of views from their parents.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewsFromParent(int,%20int)>
pub fn TextInputLayout::detach_views_from_parent(
  self : TextInputLayout,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().detach_views_from_parent(start, count)
}

///|
/// Detaches all views from the parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachAllViewsFromParent()>
pub fn TextInputLayout::detach_all_views_from_parent(
  self : TextInputLayout,
) -> Unit {
  self.as_view_group().detach_all_views_from_parent()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] TextInputLayout::on_descendant_invalidated(
  self : TextInputLayout,
  child : T0,
  target : T1,
) -> Unit {
  self.as_view_group().on_descendant_invalidated(child, target)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] TextInputLayout::invalidate_child(
  self : TextInputLayout,
  child : T0,
  dirty : T1,
) -> Unit {
  self.as_view_group().invalidate_child(child, dirty)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::invalidate_child_in_parent(
  self : TextInputLayout,
  location : @JniRuntime.JIntArray,
  dirty : T,
) -> @AndroidView.ViewParent? {
  self.as_view_group().invalidate_child_in_parent(location, dirty)
}

///|
/// Offset a rectangle that is in a descendant's coordinate space into our coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetDescendantRectToMyCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] TextInputLayout::offset_descendant_rect_to_my_coords(
  self : TextInputLayout,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_descendant_rect_to_my_coords(descendant, rect)
}

///|
/// Offset a rectangle that is in our coordinate space into an ancestor's coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetRectIntoDescendantCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] TextInputLayout::offset_rect_into_descendant_coords(
  self : TextInputLayout,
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
] TextInputLayout::get_child_visible_rect(
  self : TextInputLayout,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  self.as_view_group().get_child_visible_rect(child, r, offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#layout(int,%20int,%20int,%20int)>
pub fn TextInputLayout::layout(
  self : TextInputLayout,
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
pub fn TextInputLayout::can_animate(self : TextInputLayout) -> Bool {
  self.as_view_group().can_animate()
}

///|
/// Runs the layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startLayoutAnimation()>
pub fn TextInputLayout::start_layout_animation(self : TextInputLayout) -> Unit {
  self.as_view_group().start_layout_animation()
}

///|
/// Schedules the layout animation to be played after the next layout pass of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#scheduleLayoutAnimation()>
pub fn TextInputLayout::schedule_layout_animation(
  self : TextInputLayout,
) -> Unit {
  self.as_view_group().schedule_layout_animation()
}

///|
/// Indicates whether the children's drawing cache is used during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAnimationCacheEnabled()>
pub fn TextInputLayout::is_animation_cache_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view_group().is_animation_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAnimationCacheEnabled(boolean)>
pub fn TextInputLayout::set_animation_cache_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_animation_cache_enabled(enabled)
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAlwaysDrawnWithCacheEnabled()>
pub fn TextInputLayout::is_always_drawn_with_cache_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view_group().is_always_drawn_with_cache_enabled()
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAlwaysDrawnWithCacheEnabled(boolean)>
pub fn TextInputLayout::set_always_drawn_with_cache_enabled(
  self : TextInputLayout,
  always : Bool,
) -> Unit {
  self.as_view_group().set_always_drawn_with_cache_enabled(always)
}

///|
/// Indicates whether the ViewGroup is currently drawing its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawnWithCacheEnabled()>
pub fn TextInputLayout::is_children_drawn_with_cache_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view_group().is_children_drawn_with_cache_enabled()
}

///|
/// Tells the ViewGroup to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawnWithCacheEnabled(boolean)>
pub fn TextInputLayout::set_children_drawn_with_cache_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawn_with_cache_enabled(enabled)
}

///|
/// Indicates whether the ViewGroup is drawing its children in the order defined by `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawingOrderEnabled()>
pub fn TextInputLayout::is_children_drawing_order_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view_group().is_children_drawing_order_enabled()
}

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingOrderEnabled(boolean)>
pub fn TextInputLayout::set_children_drawing_order_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_order_enabled(enabled)
}

///|
/// Returns an integer indicating what types of drawing caches are kept in memory.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getPersistentDrawingCache()>
pub fn TextInputLayout::persistent_drawing_cache(
  self : TextInputLayout,
) -> Int32 {
  self.as_view_group().persistent_drawing_cache()
}

///|
/// Indicates what types of drawing caches should be kept in memory after they have been created.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setPersistentDrawingCache(int)>
pub fn TextInputLayout::set_persistent_drawing_cache(
  self : TextInputLayout,
  drawing_cache_to_keep : Int32,
) -> Unit {
  self.as_view_group().set_persistent_drawing_cache(drawing_cache_to_keep)
}

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutMode()>
pub fn TextInputLayout::layout_mode(self : TextInputLayout) -> Int32 {
  self.as_view_group().layout_mode()
}

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutMode(int)>
pub fn TextInputLayout::set_layout_mode(
  self : TextInputLayout,
  layout_mode : Int32,
) -> Unit {
  self.as_view_group().set_layout_mode(layout_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#debug(int)>
pub fn TextInputLayout::debug(self : TextInputLayout, depth : Int32) -> Unit {
  self.as_view_group().debug(depth)
}

///|
/// Returns the position in the group of the specified child view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#indexOfChild(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::index_of_child(
  self : TextInputLayout,
  child : T,
) -> Int32 {
  self.as_view_group().index_of_child(child)
}

///|
/// Returns the number of children in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildCount()>
pub fn TextInputLayout::child_count(self : TextInputLayout) -> Int32 {
  self.as_view_group().child_count()
}

///|
/// Returns the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildAt(int)>
pub fn TextInputLayout::get_child_at(
  self : TextInputLayout,
  index : Int32,
) -> @AndroidView.View? {
  self.as_view_group().get_child_at(index)
}

///|
/// Ask all of the children of this view to measure themselves, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildren(int,%20int)>
pub fn TextInputLayout::measure_children(
  self : TextInputLayout,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view_group().measure_children(width_measure_spec, height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] TextInputLayout::measure_child(
  self : TextInputLayout,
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
pub fn[T : @AndroidView.IsView] TextInputLayout::measure_child_with_margins(
  self : TextInputLayout,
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
pub fn TextInputLayout::clear_disappearing_children(
  self : TextInputLayout,
) -> Unit {
  self.as_view_group().clear_disappearing_children()
}

///|
/// This method tells the ViewGroup that the given View object, which should have this ViewGroup as its parent, should be kept around (re-displayed when the ViewGroup draws its children)
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::start_view_transition(
  self : TextInputLayout,
  view : T,
) -> Unit {
  self.as_view_group().start_view_transition(view)
}

///|
/// This method should always be called following an earlier call to `#startViewTransition(View)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#endViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::end_view_transition(
  self : TextInputLayout,
  view : T,
) -> Unit {
  self.as_view_group().end_view_transition(view)
}

///|
/// Tells this ViewGroup to suppress all layout() calls until layout suppression is disabled with a later call to suppressLayout(false).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#suppressLayout(boolean)>
pub fn TextInputLayout::suppress_layout(
  self : TextInputLayout,
  suppress : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().suppress_layout(suppress)
}

///|
/// Returns whether layout calls on this container are currently being suppressed, due to an earlier call to `#suppressLayout(boolean)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isLayoutSuppressed()>
pub fn TextInputLayout::is_layout_suppressed(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view_group().is_layout_suppressed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] TextInputLayout::gather_transparent_region(
  self : TextInputLayout,
  region : T,
) -> Bool {
  self.as_view_group().gather_transparent_region(region)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestTransparentRegion(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::request_transparent_region(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().request_transparent_region(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] TextInputLayout::dispatch_apply_window_insets(
  self : TextInputLayout,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view_group().dispatch_apply_window_insets(insets)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] TextInputLayout::set_window_insets_animation_callback(
  self : TextInputLayout,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().set_window_insets_animation_callback(callback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] TextInputLayout::dispatch_window_insets_animation_prepare(
  self : TextInputLayout,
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
] TextInputLayout::dispatch_window_insets_animation_start(
  self : TextInputLayout,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] TextInputLayout::dispatch_window_insets_animation_progress(
  self : TextInputLayout,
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
pub fn[T : @AndroidView.IsWindowInsetsAnimation] TextInputLayout::dispatch_window_insets_animation_end(
  self : TextInputLayout,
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
] TextInputLayout::dispatch_scroll_capture_search(
  self : TextInputLayout,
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
pub fn TextInputLayout::jump_drawables_to_current_state(
  self : TextInputLayout,
) -> Unit {
  self.as_view_group().jump_drawables_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onCreateDrawableState(int)>
pub fn TextInputLayout::on_create_drawable_state(
  self : TextInputLayout,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_view_group().on_create_drawable_state(extra_space)
}

///|
/// Sets whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAddStatesFromChildren(boolean)>
pub fn TextInputLayout::set_add_states_from_children(
  self : TextInputLayout,
  adds_states : Bool,
) -> Unit {
  self.as_view_group().set_add_states_from_children(adds_states)
}

///|
/// Returns whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addStatesFromChildren()>
pub fn TextInputLayout::add_states_from_children(
  self : TextInputLayout,
) -> Bool {
  self.as_view_group().add_states_from_children()
}

///|
/// If `#addStatesFromChildren` is true, refreshes this group's drawable state (to include the states from its children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childDrawableStateChanged(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::child_drawable_state_changed(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().child_drawable_state_changed(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] TextInputLayout::on_start_nested_scroll(
  self : TextInputLayout,
  child : T0,
  target : T1,
  nested_scroll_axes : Int32,
) -> Bool {
  self.as_view_group().on_start_nested_scroll(child, target, nested_scroll_axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] TextInputLayout::on_nested_scroll_accepted(
  self : TextInputLayout,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  self.as_view_group().on_nested_scroll_accepted(child, target, axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::on_stop_nested_scroll(
  self : TextInputLayout,
  child : T,
) -> Unit {
  self.as_view_group().on_stop_nested_scroll(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] TextInputLayout::on_nested_scroll(
  self : TextInputLayout,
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
pub fn[T : @AndroidView.IsView] TextInputLayout::on_nested_pre_scroll(
  self : TextInputLayout,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view_group().on_nested_pre_scroll(target, dx, dy, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] TextInputLayout::on_nested_fling(
  self : TextInputLayout,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view_group().on_nested_fling(target, velocity_x, velocity_y, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] TextInputLayout::on_nested_pre_fling(
  self : TextInputLayout,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view_group().on_nested_pre_fling(target, velocity_x, velocity_y)
}

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getNestedScrollAxes()>
pub fn TextInputLayout::nested_scroll_axes(self : TextInputLayout) -> Int32 {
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
] TextInputLayout::dispatch_create_view_translation_request(
  self : TextInputLayout,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] TextInputLayout::find_on_back_invoked_dispatcher_for_child(
  self : TextInputLayout,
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
pub fn TextInputLayout::request_layout(self : TextInputLayout) -> Unit {
  self.as_view_parent().request_layout()
}

///|
/// Indicates whether layout was requested on this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutRequested()>
pub fn TextInputLayout::is_layout_requested(self : TextInputLayout) -> Bool {
  self.as_view_parent().is_layout_requested()
}

///|
/// Returns the parent if it exists, or null.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParent()>
pub fn TextInputLayout::parent(
  self : TextInputLayout,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent()
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] TextInputLayout::keyboard_navigation_cluster_search(
  self : TextInputLayout,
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
pub fn[T : @AndroidView.IsContextMenu] TextInputLayout::create_context_menu(
  self : TextInputLayout,
  menu : T,
) -> Unit {
  self.as_view_parent().create_context_menu(menu)
}

///|
/// Ask that a new dispatch of `View#fitSystemWindows(Rect)` View.fitSystemWindows(Rect)} be performed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestFitSystemWindows()>
pub fn TextInputLayout::request_fit_system_windows(
  self : TextInputLayout,
) -> Unit {
  self.as_view_parent().request_fit_system_windows()
}

///|
/// Gets the parent of a given View for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParentForAccessibility()>
pub fn TextInputLayout::parent_for_accessibility(
  self : TextInputLayout,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent_for_accessibility()
}

///|
/// Tells if this view parent can resolve the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveLayoutDirection()>
pub fn TextInputLayout::can_resolve_layout_direction(
  self : TextInputLayout,
) -> Bool {
  self.as_view_parent().can_resolve_layout_direction()
}

///|
/// Tells if this view parent layout direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutDirectionResolved()>
pub fn TextInputLayout::is_layout_direction_resolved(
  self : TextInputLayout,
) -> Bool {
  self.as_view_parent().is_layout_direction_resolved()
}

///|
/// Return this view parent layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getLayoutDirection()>
pub fn TextInputLayout::layout_direction(self : TextInputLayout) -> Int32 {
  self.as_view_parent().layout_direction()
}

///|
/// Tells if this view parent can resolve the text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextDirection()>
pub fn TextInputLayout::can_resolve_text_direction(
  self : TextInputLayout,
) -> Bool {
  self.as_view_parent().can_resolve_text_direction()
}

///|
/// Tells if this view parent text direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextDirectionResolved()>
pub fn TextInputLayout::is_text_direction_resolved(
  self : TextInputLayout,
) -> Bool {
  self.as_view_parent().is_text_direction_resolved()
}

///|
/// Return this view parent text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextDirection()>
pub fn TextInputLayout::text_direction(self : TextInputLayout) -> Int32 {
  self.as_view_parent().text_direction()
}

///|
/// Tells if this view parent can resolve the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextAlignment()>
pub fn TextInputLayout::can_resolve_text_alignment(
  self : TextInputLayout,
) -> Bool {
  self.as_view_parent().can_resolve_text_alignment()
}

///|
/// Tells if this view parent text alignment is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextAlignmentResolved()>
pub fn TextInputLayout::is_text_alignment_resolved(
  self : TextInputLayout,
) -> Bool {
  self.as_view_parent().is_text_alignment_resolved()
}

///|
/// Return this view parent text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextAlignment()>
pub fn TextInputLayout::text_alignment(self : TextInputLayout) -> Int32 {
  self.as_view_parent().text_alignment()
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn TextInputLayout::get_attribute_resolution_stack(
  self : TextInputLayout,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn TextInputLayout::attribute_source_resource_map(
  self : TextInputLayout,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn TextInputLayout::explicit_style(
  self : TextInputLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn TextInputLayout::is_showing_layout_bounds(
  self : TextInputLayout,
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
] TextInputLayout::save_attribute_data_for_styleable(
  self : TextInputLayout,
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
pub fn TextInputLayout::to_string_(self : TextInputLayout) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn TextInputLayout::vertical_fading_edge_length(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn TextInputLayout::set_fading_edge_length(
  self : TextInputLayout,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn TextInputLayout::clear_pending_credential_request(
  self : TextInputLayout,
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
] TextInputLayout::set_pending_credential_request(
  self : TextInputLayout,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn TextInputLayout::horizontal_fading_edge_length(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn TextInputLayout::vertical_scrollbar_width(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn TextInputLayout::horizontal_scrollbar_height(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_vertical_scrollbar_thumb_drawable(
  self : TextInputLayout,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_vertical_scrollbar_track_drawable(
  self : TextInputLayout,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_horizontal_scrollbar_thumb_drawable(
  self : TextInputLayout,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_horizontal_scrollbar_track_drawable(
  self : TextInputLayout,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn TextInputLayout::vertical_scrollbar_thumb_drawable(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn TextInputLayout::vertical_scrollbar_track_drawable(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn TextInputLayout::horizontal_scrollbar_thumb_drawable(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn TextInputLayout::horizontal_scrollbar_track_drawable(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn TextInputLayout::set_vertical_scrollbar_position(
  self : TextInputLayout,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn TextInputLayout::vertical_scrollbar_position(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn TextInputLayout::set_scroll_indicators(
  self : TextInputLayout,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn TextInputLayout::set_scroll_indicators_int(
  self : TextInputLayout,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn TextInputLayout::scroll_indicators(self : TextInputLayout) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] TextInputLayout::set_on_scroll_change_listener(
  self : TextInputLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] TextInputLayout::set_on_focus_change_listener(
  self : TextInputLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] TextInputLayout::add_on_layout_change_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] TextInputLayout::remove_on_layout_change_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] TextInputLayout::add_on_attach_state_change_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] TextInputLayout::remove_on_attach_state_change_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn TextInputLayout::on_focus_change_listener(
  self : TextInputLayout,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] TextInputLayout::set_on_click_listener(
  self : TextInputLayout,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn TextInputLayout::has_on_click_listeners(self : TextInputLayout) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] TextInputLayout::set_on_long_click_listener(
  self : TextInputLayout,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn TextInputLayout::has_on_long_click_listeners(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] TextInputLayout::set_on_context_click_listener(
  self : TextInputLayout,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] TextInputLayout::set_on_create_context_menu_listener(
  self : TextInputLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn TextInputLayout::perform_click(self : TextInputLayout) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn TextInputLayout::call_on_click(self : TextInputLayout) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn TextInputLayout::perform_long_click(self : TextInputLayout) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn TextInputLayout::perform_long_click_float_float(
  self : TextInputLayout,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn TextInputLayout::perform_context_click_float_float(
  self : TextInputLayout,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn TextInputLayout::perform_context_click(self : TextInputLayout) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn TextInputLayout::show_context_menu(self : TextInputLayout) -> Bool {
  self.as_view().show_context_menu()
}

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn TextInputLayout::show_context_menu_float_float(
  self : TextInputLayout,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().show_context_menu_float_float(x, y)
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] TextInputLayout::start_action_mode(
  self : TextInputLayout,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] TextInputLayout::start_action_mode_int(
  self : TextInputLayout,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] TextInputLayout::set_on_key_listener(
  self : TextInputLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] TextInputLayout::set_on_touch_listener(
  self : TextInputLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] TextInputLayout::set_on_generic_motion_listener(
  self : TextInputLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] TextInputLayout::set_on_hover_listener(
  self : TextInputLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] TextInputLayout::set_on_drag_listener(
  self : TextInputLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn TextInputLayout::set_reveal_on_focus_hint(
  self : TextInputLayout,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn TextInputLayout::reveal_on_focus_hint(self : TextInputLayout) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::request_rectangle_on_screen(
  self : TextInputLayout,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::request_rectangle_on_screen_bool(
  self : TextInputLayout,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn TextInputLayout::has_focusable(self : TextInputLayout) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn TextInputLayout::has_explicit_focusable(self : TextInputLayout) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Called by the view system when the focus state of this view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::on_focus_changed(
  self : TextInputLayout,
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
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_accessibility_pane_title(
  self : TextInputLayout,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn TextInputLayout::accessibility_pane_title(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn TextInputLayout::send_accessibility_event(
  self : TextInputLayout,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::announce_for_accessibility(
  self : TextInputLayout,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] TextInputLayout::on_provide_structure(
  self : TextInputLayout,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] TextInputLayout::on_provide_autofill_structure(
  self : TextInputLayout,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] TextInputLayout::on_provide_content_capture_structure(
  self : TextInputLayout,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] TextInputLayout::on_provide_virtual_structure(
  self : TextInputLayout,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] TextInputLayout::on_provide_autofill_virtual_structure(
  self : TextInputLayout,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] TextInputLayout::set_on_receive_content_listener(
  self : TextInputLayout,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] TextInputLayout::perform_receive_content(
  self : TextInputLayout,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] TextInputLayout::on_receive_content(
  self : TextInputLayout,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn TextInputLayout::receive_content_mime_types(
  self : TextInputLayout,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] TextInputLayout::autofill_autofill_value(
  self : TextInputLayout,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextInputLayout::autofill(
  self : TextInputLayout,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn TextInputLayout::autofill_id(
  self : TextInputLayout,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn TextInputLayout::pending_credential_request(
  self : TextInputLayout,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn TextInputLayout::pending_credential_callback(
  self : TextInputLayout,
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
pub fn[T : @AndroidViewAutofill.IsAutofillId] TextInputLayout::set_autofill_id(
  self : TextInputLayout,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn TextInputLayout::autofill_type(self : TextInputLayout) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn TextInputLayout::autofill_hints(
  self : TextInputLayout,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn TextInputLayout::autofill_value(
  self : TextInputLayout,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn TextInputLayout::important_for_autofill(self : TextInputLayout) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn TextInputLayout::set_important_for_autofill(
  self : TextInputLayout,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn TextInputLayout::is_important_for_autofill(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn TextInputLayout::set_content_sensitivity(
  self : TextInputLayout,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn TextInputLayout::content_sensitivity(
  self : TextInputLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn TextInputLayout::is_content_sensitive(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn TextInputLayout::important_for_content_capture(
  self : TextInputLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn TextInputLayout::set_important_for_content_capture(
  self : TextInputLayout,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn TextInputLayout::is_important_for_content_capture(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] TextInputLayout::set_content_capture_session(
  self : TextInputLayout,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn TextInputLayout::content_capture_session(
  self : TextInputLayout,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn TextInputLayout::is_visible_to_user_for_autofill(
  self : TextInputLayout,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn TextInputLayout::accessibility_delegate(
  self : TextInputLayout,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] TextInputLayout::set_accessibility_delegate(
  self : TextInputLayout,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn TextInputLayout::state_description(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn TextInputLayout::content_description(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_state_description(
  self : TextInputLayout,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_content_description(
  self : TextInputLayout,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn TextInputLayout::set_accessibility_traversal_before(
  self : TextInputLayout,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn TextInputLayout::accessibility_traversal_before(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn TextInputLayout::set_accessibility_traversal_after(
  self : TextInputLayout,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn TextInputLayout::accessibility_traversal_after(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn TextInputLayout::label_for(self : TextInputLayout) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn TextInputLayout::set_label_for(
  self : TextInputLayout,
  id : Int32,
) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn TextInputLayout::is_focused(self : TextInputLayout) -> Bool {
  self.as_view().is_focused()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn TextInputLayout::is_scroll_container(self : TextInputLayout) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn TextInputLayout::set_scroll_container(
  self : TextInputLayout,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn TextInputLayout::drawing_cache_quality(self : TextInputLayout) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn TextInputLayout::set_drawing_cache_quality(
  self : TextInputLayout,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn TextInputLayout::keep_screen_on(self : TextInputLayout) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn TextInputLayout::set_keep_screen_on(
  self : TextInputLayout,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn TextInputLayout::next_focus_left_id(self : TextInputLayout) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn TextInputLayout::set_next_focus_left_id(
  self : TextInputLayout,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn TextInputLayout::next_focus_right_id(self : TextInputLayout) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn TextInputLayout::set_next_focus_right_id(
  self : TextInputLayout,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn TextInputLayout::next_focus_up_id(self : TextInputLayout) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn TextInputLayout::set_next_focus_up_id(
  self : TextInputLayout,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn TextInputLayout::next_focus_down_id(self : TextInputLayout) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn TextInputLayout::set_next_focus_down_id(
  self : TextInputLayout,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn TextInputLayout::next_focus_forward_id(self : TextInputLayout) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn TextInputLayout::set_next_focus_forward_id(
  self : TextInputLayout,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn TextInputLayout::next_cluster_forward_id(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn TextInputLayout::set_next_cluster_forward_id(
  self : TextInputLayout,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn TextInputLayout::is_shown(self : TextInputLayout) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::fit_system_windows(
  self : TextInputLayout,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] TextInputLayout::on_apply_window_insets(
  self : TextInputLayout,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] TextInputLayout::set_on_apply_window_insets_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] TextInputLayout::set_system_gesture_exclusion_rects(
  self : TextInputLayout,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn TextInputLayout::system_gesture_exclusion_rects(
  self : TextInputLayout,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn TextInputLayout::set_prefer_keep_clear(
  self : TextInputLayout,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn TextInputLayout::is_prefer_keep_clear(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] TextInputLayout::set_prefer_keep_clear_rects(
  self : TextInputLayout,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn TextInputLayout::prefer_keep_clear_rects(
  self : TextInputLayout,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn TextInputLayout::set_handwriting_bounds_offsets(
  self : TextInputLayout,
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
pub fn TextInputLayout::handwriting_bounds_offset_left(
  self : TextInputLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn TextInputLayout::handwriting_bounds_offset_top(
  self : TextInputLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn TextInputLayout::handwriting_bounds_offset_right(
  self : TextInputLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn TextInputLayout::handwriting_bounds_offset_bottom(
  self : TextInputLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] TextInputLayout::set_handwriting_delegator_callback(
  self : TextInputLayout,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn TextInputLayout::handwriting_delegator_callback(
  self : TextInputLayout,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn TextInputLayout::set_allowed_handwriting_delegate_package(
  self : TextInputLayout,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn TextInputLayout::allowed_handwriting_delegate_package_name(
  self : TextInputLayout,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn TextInputLayout::set_is_handwriting_delegate(
  self : TextInputLayout,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn TextInputLayout::is_handwriting_delegate(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn TextInputLayout::set_allowed_handwriting_delegator_package(
  self : TextInputLayout,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn TextInputLayout::allowed_handwriting_delegator_package_name(
  self : TextInputLayout,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn TextInputLayout::set_handwriting_delegate_flags(
  self : TextInputLayout,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn TextInputLayout::handwriting_delegate_flags(
  self : TextInputLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn TextInputLayout::get_location_in_surface(
  self : TextInputLayout,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn TextInputLayout::root_window_insets(
  self : TextInputLayout,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn TextInputLayout::window_insets_controller(
  self : TextInputLayout,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn TextInputLayout::find_on_back_invoked_dispatcher(
  self : TextInputLayout,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] TextInputLayout::compute_system_window_insets(
  self : TextInputLayout,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn TextInputLayout::set_fits_system_windows(
  self : TextInputLayout,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn TextInputLayout::fits_system_windows(self : TextInputLayout) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn TextInputLayout::request_apply_insets(self : TextInputLayout) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn TextInputLayout::visibility(self : TextInputLayout) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn TextInputLayout::set_visibility(
  self : TextInputLayout,
  visibility : Int32,
) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn TextInputLayout::is_enabled(self : TextInputLayout) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn TextInputLayout::set_focusable(
  self : TextInputLayout,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn TextInputLayout::set_focusable_int(
  self : TextInputLayout,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn TextInputLayout::set_focusable_in_touch_mode(
  self : TextInputLayout,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn TextInputLayout::set_autofill_hints(
  self : TextInputLayout,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn TextInputLayout::set_sound_effects_enabled(
  self : TextInputLayout,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn TextInputLayout::is_sound_effects_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn TextInputLayout::set_haptic_feedback_enabled(
  self : TextInputLayout,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn TextInputLayout::is_haptic_feedback_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn TextInputLayout::set_layout_direction(
  self : TextInputLayout,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn TextInputLayout::set_has_transient_state(
  self : TextInputLayout,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn TextInputLayout::is_attached_to_window(self : TextInputLayout) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn TextInputLayout::is_laid_out(self : TextInputLayout) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn TextInputLayout::set_will_not_draw(
  self : TextInputLayout,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn TextInputLayout::will_not_draw(self : TextInputLayout) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn TextInputLayout::set_will_not_cache_drawing(
  self : TextInputLayout,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn TextInputLayout::will_not_cache_drawing(self : TextInputLayout) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn TextInputLayout::is_clickable(self : TextInputLayout) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn TextInputLayout::set_clickable(
  self : TextInputLayout,
  clickable : Bool,
) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn TextInputLayout::set_allow_click_when_disabled(
  self : TextInputLayout,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn TextInputLayout::is_long_clickable(self : TextInputLayout) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn TextInputLayout::set_long_clickable(
  self : TextInputLayout,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn TextInputLayout::is_context_clickable(self : TextInputLayout) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn TextInputLayout::set_context_clickable(
  self : TextInputLayout,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn TextInputLayout::set_pressed(
  self : TextInputLayout,
  pressed : Bool,
) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn TextInputLayout::is_pressed(self : TextInputLayout) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn TextInputLayout::is_save_enabled(self : TextInputLayout) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn TextInputLayout::set_save_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn TextInputLayout::filter_touches_when_obscured(
  self : TextInputLayout,
) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn TextInputLayout::set_filter_touches_when_obscured(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn TextInputLayout::is_save_from_parent_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn TextInputLayout::set_save_from_parent_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn TextInputLayout::is_focusable(self : TextInputLayout) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn TextInputLayout::focusable(self : TextInputLayout) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn TextInputLayout::is_focusable_in_touch_mode(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn TextInputLayout::is_screen_reader_focusable(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn TextInputLayout::set_screen_reader_focusable(
  self : TextInputLayout,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn TextInputLayout::is_accessibility_heading(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn TextInputLayout::set_accessibility_heading(
  self : TextInputLayout,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn TextInputLayout::focus_search(
  self : TextInputLayout,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn TextInputLayout::is_keyboard_navigation_cluster(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn TextInputLayout::set_keyboard_navigation_cluster(
  self : TextInputLayout,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn TextInputLayout::is_focused_by_default(self : TextInputLayout) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn TextInputLayout::set_focused_by_default(
  self : TextInputLayout,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn TextInputLayout::set_default_focus_highlight_enabled(
  self : TextInputLayout,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn TextInputLayout::default_focus_highlight_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn TextInputLayout::get_focusables(
  self : TextInputLayout,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] TextInputLayout::add_focusables(
  self : TextInputLayout,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn TextInputLayout::touchables(
  self : TextInputLayout,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn TextInputLayout::is_accessibility_focused(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn TextInputLayout::request_focus(self : TextInputLayout) -> Bool {
  self.as_view().request_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn TextInputLayout::request_focus_int(
  self : TextInputLayout,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn TextInputLayout::request_focus_from_touch(
  self : TextInputLayout,
) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn TextInputLayout::important_for_accessibility(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn TextInputLayout::set_accessibility_live_region(
  self : TextInputLayout,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn TextInputLayout::accessibility_live_region(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn TextInputLayout::set_important_for_accessibility(
  self : TextInputLayout,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn TextInputLayout::is_important_for_accessibility(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn TextInputLayout::is_accessibility_data_sensitive(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn TextInputLayout::set_accessibility_data_sensitive(
  self : TextInputLayout,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn TextInputLayout::set_transition_visibility(
  self : TextInputLayout,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TextInputLayout::dispatch_nested_pre_perform_accessibility_action(
  self : TextInputLayout,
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
pub fn[T : @AndroidOs.IsBundle] TextInputLayout::perform_accessibility_action(
  self : TextInputLayout,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn TextInputLayout::is_temporarily_detached(self : TextInputLayout) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn TextInputLayout::on_start_temporary_detach(
  self : TextInputLayout,
) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn TextInputLayout::on_finish_temporary_detach(
  self : TextInputLayout,
) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn TextInputLayout::key_dispatcher_state(
  self : TextInputLayout,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::on_filter_touch_event_for_security(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::dispatch_generic_motion_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Called when the window containing this view gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowFocusChanged(boolean)>
pub fn TextInputLayout::on_window_focus_changed(
  self : TextInputLayout,
  has_window_focus : Bool,
) -> Unit {
  self.as_view().on_window_focus_changed(has_window_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn TextInputLayout::has_window_focus(self : TextInputLayout) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] TextInputLayout::on_visibility_changed(
  self : TextInputLayout,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn TextInputLayout::on_display_hint(
  self : TextInputLayout,
  hint : Int32,
) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn TextInputLayout::on_window_visibility_changed(
  self : TextInputLayout,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn TextInputLayout::on_visibility_aggregated(
  self : TextInputLayout,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn TextInputLayout::window_visibility(self : TextInputLayout) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::get_window_visible_display_frame(
  self : TextInputLayout,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn TextInputLayout::is_in_touch_mode(self : TextInputLayout) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn TextInputLayout::context(
  self : TextInputLayout,
) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextInputLayout::on_key_pre_ime(
  self : TextInputLayout,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyDown(int, KeyEvent)` KeyEvent.Callback.onKeyDown()}: perform press of the view when `KeyEvent#KEYCODE_DPAD_CENTER` or `KeyEvent#KEYCODE_ENTER` is
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextInputLayout::on_key_down(
  self : TextInputLayout,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextInputLayout::on_key_long_press(
  self : TextInputLayout,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyUp(int, KeyEvent)` KeyEvent.Callback.onKeyUp()}: perform clicking of the view when `KeyEvent#KEYCODE_DPAD_CENTER`, `KeyEvent#KEYCODE_ENTER` or
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextInputLayout::on_key_up(
  self : TextInputLayout,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextInputLayout::on_key_multiple(
  self : TextInputLayout,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextInputLayout::on_key_shortcut(
  self : TextInputLayout,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn TextInputLayout::on_check_is_text_editor(self : TextInputLayout) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] TextInputLayout::check_input_connection_proxy(
  self : TextInputLayout,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn TextInputLayout::context_menu_info(
  self : TextInputLayout,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] TextInputLayout::on_create_context_menu(
  self : TextInputLayout,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::on_trackball_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view().on_trackball_event(event)
}

///|
/// Implement this method to handle generic motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::on_generic_motion_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view().on_generic_motion_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::on_hover_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn TextInputLayout::is_hovered(self : TextInputLayout) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn TextInputLayout::set_hovered(
  self : TextInputLayout,
  hovered : Bool,
) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn TextInputLayout::on_hover_changed(
  self : TextInputLayout,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Implement this method to handle touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::on_touch_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view().on_touch_event(event)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn TextInputLayout::cancel_long_press(self : TextInputLayout) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] TextInputLayout::set_touch_delegate(
  self : TextInputLayout,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn TextInputLayout::touch_delegate(
  self : TextInputLayout,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::request_unbuffered_dispatch(
  self : TextInputLayout,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn TextInputLayout::request_unbuffered_dispatch_int(
  self : TextInputLayout,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn TextInputLayout::bring_to_front(self : TextInputLayout) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn TextInputLayout::on_scroll_changed(
  self : TextInputLayout,
  l : Int32,
  t : Int32,
  oldl : Int32,
  oldt : Int32,
) -> Unit {
  self.as_view().on_scroll_changed(l, t, oldl, oldt)
}

///|
/// This is called during layout when the size of this view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onSizeChanged(int,%20int,%20int,%20int)>
pub fn TextInputLayout::on_size_changed(
  self : TextInputLayout,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  self.as_view().on_size_changed(w, h, oldw, oldh)
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn TextInputLayout::set_scroll_x(
  self : TextInputLayout,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn TextInputLayout::set_scroll_y(
  self : TextInputLayout,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn TextInputLayout::scroll_x(self : TextInputLayout) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn TextInputLayout::scroll_y(self : TextInputLayout) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn TextInputLayout::width(self : TextInputLayout) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn TextInputLayout::height(self : TextInputLayout) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::get_drawing_rect(
  self : TextInputLayout,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn TextInputLayout::measured_width(self : TextInputLayout) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn TextInputLayout::measured_width_and_state(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn TextInputLayout::measured_height(self : TextInputLayout) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn TextInputLayout::measured_height_and_state(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn TextInputLayout::measured_state(self : TextInputLayout) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn TextInputLayout::matrix(
  self : TextInputLayout,
) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn TextInputLayout::camera_distance(self : TextInputLayout) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn TextInputLayout::set_camera_distance(
  self : TextInputLayout,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn TextInputLayout::rotation(self : TextInputLayout) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn TextInputLayout::set_rotation(
  self : TextInputLayout,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn TextInputLayout::rotation_y(self : TextInputLayout) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn TextInputLayout::set_rotation_y(
  self : TextInputLayout,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn TextInputLayout::rotation_x(self : TextInputLayout) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn TextInputLayout::set_rotation_x(
  self : TextInputLayout,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn TextInputLayout::scale_x(self : TextInputLayout) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn TextInputLayout::set_scale_x(
  self : TextInputLayout,
  scale_x : Float,
) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn TextInputLayout::scale_y(self : TextInputLayout) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn TextInputLayout::set_scale_y(
  self : TextInputLayout,
  scale_y : Float,
) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn TextInputLayout::pivot_x(self : TextInputLayout) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn TextInputLayout::set_pivot_x(
  self : TextInputLayout,
  pivot_x : Float,
) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn TextInputLayout::pivot_y(self : TextInputLayout) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn TextInputLayout::set_pivot_y(
  self : TextInputLayout,
  pivot_y : Float,
) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn TextInputLayout::is_pivot_set(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn TextInputLayout::reset_pivot(
  self : TextInputLayout,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn TextInputLayout::alpha(self : TextInputLayout) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn TextInputLayout::force_has_overlapping_rendering(
  self : TextInputLayout,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn TextInputLayout::get_has_overlapping_rendering(
  self : TextInputLayout,
) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn TextInputLayout::has_overlapping_rendering(
  self : TextInputLayout,
) -> Bool {
  self.as_view().has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn TextInputLayout::set_alpha(
  self : TextInputLayout,
  alpha : Float,
) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn TextInputLayout::set_transition_alpha(
  self : TextInputLayout,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn TextInputLayout::transition_alpha(
  self : TextInputLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn TextInputLayout::set_force_dark_allowed(
  self : TextInputLayout,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn TextInputLayout::is_force_dark_allowed(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn TextInputLayout::top(self : TextInputLayout) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn TextInputLayout::set_top(self : TextInputLayout, top : Int32) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn TextInputLayout::bottom(self : TextInputLayout) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn TextInputLayout::is_dirty(self : TextInputLayout) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn TextInputLayout::set_bottom(
  self : TextInputLayout,
  bottom : Int32,
) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn TextInputLayout::left(self : TextInputLayout) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn TextInputLayout::set_left(self : TextInputLayout, left : Int32) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn TextInputLayout::right(self : TextInputLayout) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn TextInputLayout::set_right(
  self : TextInputLayout,
  right : Int32,
) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn TextInputLayout::x(self : TextInputLayout) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn TextInputLayout::set_x(self : TextInputLayout, x : Float) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn TextInputLayout::y(self : TextInputLayout) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn TextInputLayout::set_y(self : TextInputLayout, y : Float) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn TextInputLayout::z(self : TextInputLayout) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn TextInputLayout::set_z(self : TextInputLayout, z : Float) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn TextInputLayout::elevation(self : TextInputLayout) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn TextInputLayout::set_elevation(
  self : TextInputLayout,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn TextInputLayout::translation_x(self : TextInputLayout) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn TextInputLayout::set_translation_x(
  self : TextInputLayout,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn TextInputLayout::translation_y(self : TextInputLayout) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn TextInputLayout::set_translation_y(
  self : TextInputLayout,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn TextInputLayout::translation_z(self : TextInputLayout) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn TextInputLayout::set_translation_z(
  self : TextInputLayout,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] TextInputLayout::set_animation_matrix(
  self : TextInputLayout,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn TextInputLayout::animation_matrix(
  self : TextInputLayout,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn TextInputLayout::clip_to_outline(self : TextInputLayout) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn TextInputLayout::set_clip_to_outline(
  self : TextInputLayout,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] TextInputLayout::set_outline_provider(
  self : TextInputLayout,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn TextInputLayout::outline_provider(
  self : TextInputLayout,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn TextInputLayout::invalidate_outline(self : TextInputLayout) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn TextInputLayout::set_outline_spot_shadow_color(
  self : TextInputLayout,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn TextInputLayout::outline_spot_shadow_color(
  self : TextInputLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn TextInputLayout::set_outline_ambient_shadow_color(
  self : TextInputLayout,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn TextInputLayout::outline_ambient_shadow_color(
  self : TextInputLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::get_hit_rect(
  self : TextInputLayout,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::get_focused_rect(
  self : TextInputLayout,
  r : T,
) -> Unit {
  self.as_view().get_focused_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] TextInputLayout::get_global_visible_rect_point(
  self : TextInputLayout,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::get_global_visible_rect(
  self : TextInputLayout,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::get_local_visible_rect(
  self : TextInputLayout,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn TextInputLayout::offset_top_and_bottom(
  self : TextInputLayout,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn TextInputLayout::offset_left_and_right(
  self : TextInputLayout,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn TextInputLayout::layout_params(
  self : TextInputLayout,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] TextInputLayout::set_layout_params(
  self : TextInputLayout,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn TextInputLayout::scroll_to(
  self : TextInputLayout,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn TextInputLayout::scroll_by(
  self : TextInputLayout,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn TextInputLayout::awaken_scroll_bars(self : TextInputLayout) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn TextInputLayout::awaken_scroll_bars_int(
  self : TextInputLayout,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn TextInputLayout::awaken_scroll_bars_int_bool(
  self : TextInputLayout,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::invalidate_rect(
  self : TextInputLayout,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn TextInputLayout::invalidate_int_int_int_int(
  self : TextInputLayout,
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
pub fn TextInputLayout::invalidate(self : TextInputLayout) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn TextInputLayout::is_opaque(self : TextInputLayout) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn TextInputLayout::handler(self : TextInputLayout) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] TextInputLayout::post(
  self : TextInputLayout,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] TextInputLayout::post_delayed(
  self : TextInputLayout,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] TextInputLayout::post_on_animation(
  self : TextInputLayout,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] TextInputLayout::post_on_animation_delayed(
  self : TextInputLayout,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] TextInputLayout::remove_callbacks(
  self : TextInputLayout,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn TextInputLayout::post_invalidate(self : TextInputLayout) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn TextInputLayout::post_invalidate_int_int_int_int(
  self : TextInputLayout,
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
pub fn TextInputLayout::post_invalidate_delayed(
  self : TextInputLayout,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn TextInputLayout::post_invalidate_delayed_int_int_int_int(
  self : TextInputLayout,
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
pub fn TextInputLayout::post_invalidate_on_animation(
  self : TextInputLayout,
) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn TextInputLayout::post_invalidate_on_animation_int_int_int_int(
  self : TextInputLayout,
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
pub fn TextInputLayout::compute_scroll(self : TextInputLayout) -> Unit {
  self.as_view().compute_scroll()
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn TextInputLayout::is_horizontal_fading_edge_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn TextInputLayout::set_horizontal_fading_edge_enabled(
  self : TextInputLayout,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn TextInputLayout::is_vertical_fading_edge_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn TextInputLayout::set_vertical_fading_edge_enabled(
  self : TextInputLayout,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn TextInputLayout::top_fading_edge_strength(
  self : TextInputLayout,
) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn TextInputLayout::bottom_fading_edge_strength(
  self : TextInputLayout,
) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn TextInputLayout::left_fading_edge_strength(
  self : TextInputLayout,
) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn TextInputLayout::right_fading_edge_strength(
  self : TextInputLayout,
) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn TextInputLayout::is_horizontal_scroll_bar_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn TextInputLayout::set_horizontal_scroll_bar_enabled(
  self : TextInputLayout,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn TextInputLayout::is_vertical_scroll_bar_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn TextInputLayout::set_vertical_scroll_bar_enabled(
  self : TextInputLayout,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn TextInputLayout::set_scrollbar_fading_enabled(
  self : TextInputLayout,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn TextInputLayout::is_scrollbar_fading_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn TextInputLayout::scroll_bar_default_delay_before_fade(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn TextInputLayout::set_scroll_bar_default_delay_before_fade(
  self : TextInputLayout,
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
pub fn TextInputLayout::scroll_bar_fade_duration(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn TextInputLayout::set_scroll_bar_fade_duration(
  self : TextInputLayout,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn TextInputLayout::scroll_bar_size(self : TextInputLayout) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn TextInputLayout::set_scroll_bar_size(
  self : TextInputLayout,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn TextInputLayout::set_scroll_bar_style(
  self : TextInputLayout,
  style : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn TextInputLayout::scroll_bar_style(self : TextInputLayout) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollRange()>
pub fn TextInputLayout::compute_horizontal_scroll_range(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_range()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn TextInputLayout::compute_horizontal_scroll_offset(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn TextInputLayout::compute_horizontal_scroll_extent(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical range that the vertical scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollRange()>
pub fn TextInputLayout::compute_vertical_scroll_range(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().compute_vertical_scroll_range()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn TextInputLayout::compute_vertical_scroll_offset(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Compute the vertical extent of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollExtent()>
pub fn TextInputLayout::compute_vertical_scroll_extent(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().compute_vertical_scroll_extent()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn TextInputLayout::can_scroll_horizontally(
  self : TextInputLayout,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn TextInputLayout::can_scroll_vertically(
  self : TextInputLayout,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TextInputLayout::on_draw_scroll_bars(
  self : TextInputLayout,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn TextInputLayout::on_screen_state_changed(
  self : TextInputLayout,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn TextInputLayout::window_attach_count(self : TextInputLayout) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn TextInputLayout::window_token(
  self : TextInputLayout,
) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn TextInputLayout::window_id(
  self : TextInputLayout,
) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn TextInputLayout::application_window_token(
  self : TextInputLayout,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn TextInputLayout::display(
  self : TextInputLayout,
) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn TextInputLayout::cancel_pending_input_events(
  self : TextInputLayout,
) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn TextInputLayout::on_cancel_pending_input_events(
  self : TextInputLayout,
) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextInputLayout::save_hierarchy_state(
  self : TextInputLayout,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextInputLayout::restore_hierarchy_state(
  self : TextInputLayout,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn TextInputLayout::drawing_time(self : TextInputLayout) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn TextInputLayout::set_duplicate_parent_state_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn TextInputLayout::is_duplicate_parent_state_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] TextInputLayout::set_layer_type(
  self : TextInputLayout,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] TextInputLayout::set_render_effect(
  self : TextInputLayout,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] TextInputLayout::set_layer_paint(
  self : TextInputLayout,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn TextInputLayout::layer_type(self : TextInputLayout) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn TextInputLayout::build_layer(self : TextInputLayout) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn TextInputLayout::set_drawing_cache_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn TextInputLayout::is_drawing_cache_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn TextInputLayout::drawing_cache(
  self : TextInputLayout,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn TextInputLayout::get_drawing_cache(
  self : TextInputLayout,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn TextInputLayout::destroy_drawing_cache(self : TextInputLayout) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn TextInputLayout::set_drawing_cache_background_color(
  self : TextInputLayout,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn TextInputLayout::drawing_cache_background_color(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn TextInputLayout::build_drawing_cache(self : TextInputLayout) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn TextInputLayout::build_drawing_cache_bool(
  self : TextInputLayout,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn TextInputLayout::is_in_edit_mode(self : TextInputLayout) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn TextInputLayout::is_padding_offset_required(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_padding_offset_required()
}

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn TextInputLayout::left_padding_offset(self : TextInputLayout) -> Int32 {
  self.as_view().left_padding_offset()
}

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn TextInputLayout::right_padding_offset(self : TextInputLayout) -> Int32 {
  self.as_view().right_padding_offset()
}

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn TextInputLayout::top_padding_offset(self : TextInputLayout) -> Int32 {
  self.as_view().top_padding_offset()
}

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn TextInputLayout::bottom_padding_offset(self : TextInputLayout) -> Int32 {
  self.as_view().bottom_padding_offset()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn TextInputLayout::is_hardware_accelerated(self : TextInputLayout) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::set_clip_bounds(
  self : TextInputLayout,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn TextInputLayout::clip_bounds(
  self : TextInputLayout,
) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextInputLayout::get_clip_bounds(
  self : TextInputLayout,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn TextInputLayout::solid_color(self : TextInputLayout) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn TextInputLayout::set_left_top_right_bottom(
  self : TextInputLayout,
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
pub fn TextInputLayout::on_finish_inflate(self : TextInputLayout) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn TextInputLayout::resources(
  self : TextInputLayout,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::invalidate_drawable(
  self : TextInputLayout,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] TextInputLayout::schedule_drawable(
  self : TextInputLayout,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] TextInputLayout::unschedule_drawable_runnable(
  self : TextInputLayout,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::unschedule_drawable(
  self : TextInputLayout,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// If your view subclass is displaying its own Drawable objects, it should override this function and return true for any Drawable it is displaying.
/// Docs: <https://developer.android.com/reference/android/view/View#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::verify_drawable(
  self : TextInputLayout,
  who : T,
) -> Bool {
  self.as_view().verify_drawable(who)
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn TextInputLayout::drawable_hotspot_changed(
  self : TextInputLayout,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn TextInputLayout::refresh_drawable_state(self : TextInputLayout) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn TextInputLayout::drawable_state(
  self : TextInputLayout,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn TextInputLayout::set_background_color(
  self : TextInputLayout,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn TextInputLayout::set_background_resource(
  self : TextInputLayout,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_background(
  self : TextInputLayout,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_background_drawable(
  self : TextInputLayout,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn TextInputLayout::background(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_background_tint_list(
  self : TextInputLayout,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn TextInputLayout::background_tint_list(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TextInputLayout::set_background_tint_mode(
  self : TextInputLayout,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] TextInputLayout::set_background_tint_blend_mode(
  self : TextInputLayout,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn TextInputLayout::background_tint_mode(
  self : TextInputLayout,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn TextInputLayout::background_tint_blend_mode(
  self : TextInputLayout,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn TextInputLayout::foreground(
  self : TextInputLayout,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextInputLayout::set_foreground(
  self : TextInputLayout,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn TextInputLayout::foreground_gravity(self : TextInputLayout) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn TextInputLayout::set_foreground_gravity(
  self : TextInputLayout,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextInputLayout::set_foreground_tint_list(
  self : TextInputLayout,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn TextInputLayout::foreground_tint_list(
  self : TextInputLayout,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TextInputLayout::set_foreground_tint_mode(
  self : TextInputLayout,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] TextInputLayout::set_foreground_tint_blend_mode(
  self : TextInputLayout,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn TextInputLayout::foreground_tint_mode(
  self : TextInputLayout,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn TextInputLayout::foreground_tint_blend_mode(
  self : TextInputLayout,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TextInputLayout::on_draw_foreground(
  self : TextInputLayout,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn TextInputLayout::set_padding(
  self : TextInputLayout,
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
pub fn TextInputLayout::set_padding_relative(
  self : TextInputLayout,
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
pub fn TextInputLayout::source_layout_res_id(
  self : TextInputLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn TextInputLayout::padding_top(self : TextInputLayout) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn TextInputLayout::padding_bottom(self : TextInputLayout) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn TextInputLayout::padding_left(self : TextInputLayout) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn TextInputLayout::padding_start(self : TextInputLayout) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn TextInputLayout::padding_right(self : TextInputLayout) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn TextInputLayout::padding_end(self : TextInputLayout) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn TextInputLayout::is_padding_relative(self : TextInputLayout) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn TextInputLayout::set_selected(
  self : TextInputLayout,
  selected : Bool,
) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn TextInputLayout::is_selected(self : TextInputLayout) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn TextInputLayout::set_activated(
  self : TextInputLayout,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn TextInputLayout::is_activated(self : TextInputLayout) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn TextInputLayout::view_tree_observer(
  self : TextInputLayout,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn TextInputLayout::root_view(self : TextInputLayout) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] TextInputLayout::transform_matrix_to_global(
  self : TextInputLayout,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] TextInputLayout::transform_matrix_to_local(
  self : TextInputLayout,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn TextInputLayout::get_location_on_screen(
  self : TextInputLayout,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn TextInputLayout::get_location_in_window(
  self : TextInputLayout,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn TextInputLayout::find_view_by_id(
  self : TextInputLayout,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn TextInputLayout::require_view_by_id(
  self : TextInputLayout,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] TextInputLayout::find_view_with_tag(
  self : TextInputLayout,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn TextInputLayout::set_id(self : TextInputLayout, id : Int32) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn TextInputLayout::id(self : TextInputLayout) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn TextInputLayout::unique_drawing_id(
  self : TextInputLayout,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn TextInputLayout::tag(self : TextInputLayout) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TextInputLayout::set_tag(
  self : TextInputLayout,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn TextInputLayout::get_tag(
  self : TextInputLayout,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TextInputLayout::set_tag_int_object(
  self : TextInputLayout,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn TextInputLayout::is_in_layout(self : TextInputLayout) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn TextInputLayout::force_layout(self : TextInputLayout) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn TextInputLayout::measure(
  self : TextInputLayout,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn TextInputLayout::set_measured_dimension(
  self : TextInputLayout,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn TextInputLayout::suggested_minimum_height(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn TextInputLayout::suggested_minimum_width(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn TextInputLayout::minimum_height(self : TextInputLayout) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn TextInputLayout::set_minimum_height(
  self : TextInputLayout,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn TextInputLayout::minimum_width(self : TextInputLayout) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn TextInputLayout::set_minimum_width(
  self : TextInputLayout,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn TextInputLayout::clear_animation(self : TextInputLayout) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn TextInputLayout::on_animation_start(self : TextInputLayout) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn TextInputLayout::on_animation_end(self : TextInputLayout) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn TextInputLayout::on_set_alpha(
  self : TextInputLayout,
  alpha : Int32,
) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn TextInputLayout::play_sound_effect(
  self : TextInputLayout,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn TextInputLayout::perform_haptic_feedback(
  self : TextInputLayout,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn TextInputLayout::perform_haptic_feedback_int(
  self : TextInputLayout,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn TextInputLayout::set_system_ui_visibility(
  self : TextInputLayout,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn TextInputLayout::system_ui_visibility(self : TextInputLayout) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn TextInputLayout::window_system_ui_visibility(
  self : TextInputLayout,
) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn TextInputLayout::on_window_system_ui_visibility_changed(
  self : TextInputLayout,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] TextInputLayout::set_on_system_ui_visibility_change_listener(
  self : TextInputLayout,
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
] TextInputLayout::start_drag(
  self : TextInputLayout,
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
] TextInputLayout::start_drag_and_drop(
  self : TextInputLayout,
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
pub fn TextInputLayout::cancel_drag_and_drop(self : TextInputLayout) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] TextInputLayout::update_drag_shadow(
  self : TextInputLayout,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] TextInputLayout::on_drag_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn TextInputLayout::over_scroll_by(
  self : TextInputLayout,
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
pub fn TextInputLayout::on_over_scrolled(
  self : TextInputLayout,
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
pub fn TextInputLayout::over_scroll_mode(self : TextInputLayout) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn TextInputLayout::set_over_scroll_mode(
  self : TextInputLayout,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn TextInputLayout::set_nested_scrolling_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn TextInputLayout::is_nested_scrolling_enabled(
  self : TextInputLayout,
) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn TextInputLayout::start_nested_scroll(
  self : TextInputLayout,
  axes : Int32,
) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn TextInputLayout::stop_nested_scroll(self : TextInputLayout) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn TextInputLayout::has_nested_scrolling_parent(
  self : TextInputLayout,
) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn TextInputLayout::dispatch_nested_scroll(
  self : TextInputLayout,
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
pub fn TextInputLayout::dispatch_nested_pre_scroll(
  self : TextInputLayout,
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
pub fn TextInputLayout::dispatch_nested_fling(
  self : TextInputLayout,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn TextInputLayout::dispatch_nested_pre_fling(
  self : TextInputLayout,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn TextInputLayout::set_text_direction(
  self : TextInputLayout,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn TextInputLayout::set_text_alignment(
  self : TextInputLayout,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] TextInputLayout::set_pointer_icon(
  self : TextInputLayout,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn TextInputLayout::pointer_icon(
  self : TextInputLayout,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn TextInputLayout::has_pointer_capture(self : TextInputLayout) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn TextInputLayout::request_pointer_capture(self : TextInputLayout) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn TextInputLayout::release_pointer_capture(self : TextInputLayout) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn TextInputLayout::on_pointer_capture_change(
  self : TextInputLayout,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextInputLayout::on_captured_pointer_event(
  self : TextInputLayout,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] TextInputLayout::set_on_captured_pointer_listener(
  self : TextInputLayout,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn TextInputLayout::animate(
  self : TextInputLayout,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn TextInputLayout::set_transition_name(
  self : TextInputLayout,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn TextInputLayout::transition_name(self : TextInputLayout) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn TextInputLayout::scroll_capture_hint(
  self : TextInputLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn TextInputLayout::set_scroll_capture_hint(
  self : TextInputLayout,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] TextInputLayout::set_scroll_capture_callback(
  self : TextInputLayout,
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
] TextInputLayout::on_scroll_capture_search(
  self : TextInputLayout,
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
pub fn[T : @JavaLang.ToCharSequence] TextInputLayout::set_tooltip_text(
  self : TextInputLayout,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn TextInputLayout::tooltip_text(
  self : TextInputLayout,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] TextInputLayout::add_on_unhandled_key_event_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] TextInputLayout::remove_on_unhandled_key_event_listener(
  self : TextInputLayout,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn TextInputLayout::set_is_credential(
  self : TextInputLayout,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn TextInputLayout::is_credential(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn TextInputLayout::set_auto_handwriting_enabled(
  self : TextInputLayout,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn TextInputLayout::is_auto_handwriting_enabled(
  self : TextInputLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] TextInputLayout::on_create_view_translation_request(
  self : TextInputLayout,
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
pub fn[T : @JavaUtilFunction.IsConsumer] TextInputLayout::on_create_virtual_view_translation_requests(
  self : TextInputLayout,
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
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] TextInputLayout::set_view_translation_callback(
  self : TextInputLayout,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn TextInputLayout::clear_view_translation_callback(
  self : TextInputLayout,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn TextInputLayout::view_translation_response(
  self : TextInputLayout,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] TextInputLayout::on_view_translation_response(
  self : TextInputLayout,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] TextInputLayout::on_virtual_view_translation_responses(
  self : TextInputLayout,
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
] TextInputLayout::generate_display_hash(
  self : TextInputLayout,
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
pub fn TextInputLayout::root_surface_control(
  self : TextInputLayout,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn TextInputLayout::set_frame_content_velocity(
  self : TextInputLayout,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn TextInputLayout::frame_content_velocity(
  self : TextInputLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn TextInputLayout::set_requested_frame_rate(
  self : TextInputLayout,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn TextInputLayout::requested_frame_rate(
  self : TextInputLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
