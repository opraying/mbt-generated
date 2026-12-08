///|
/// A user interface element that displays text to the user.
/// Docs: <https://developer.android.com/reference/android/widget/TextView>
/// java: android.widget.TextView
pub struct TextView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextView with fn from_jobject(obj) {
  TextView(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextView with fn static_class_name() {
  Some(b"android/widget/TextView")
}

///|
pub impl Eq for TextView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextView with Eq::{equal, not_equal}

///|
pub extend TextView with Hash::{hash_combine, hash}

///|
pub extend TextView with Show::{output, to_string}

///|
pub impl @debug.Debug for TextView with fn to_repr(self) {
  @debug.Repr::opaque_("TextView", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TextView with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextView {
  fn as_text_view(Self) -> TextView
}

///|
pub impl IsTextView for TextView with fn as_text_view(self) {
  self
}

///|
pub extend TextView with IsTextView::{as_text_view}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for TextView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend TextView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for TextView with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend TextView with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for TextView with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend TextView with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewTreeObserver_OnPreDrawListener for TextView with fn as_view_tree_observer_on_pre_draw_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnPreDrawListener::from_jobject(self.0)
}

///|
pub extend TextView with @AndroidView.IsViewTreeObserver_OnPreDrawListener::{
  as_view_tree_observer_on_pre_draw_listener,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for TextView with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend TextView with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @JavaLang.IsObject for TextView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextView with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#AUTO_SIZE_TEXT_TYPE_NONE>
pub const TextView_AUTO_SIZE_TEXT_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#AUTO_SIZE_TEXT_TYPE_UNIFORM>
pub const TextView_AUTO_SIZE_TEXT_TYPE_UNIFORM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#FOCUSED_SEARCH_RESULT_INDEX_NONE>
pub const TextView_FOCUSED_SEARCH_RESULT_INDEX_NONE : Int32 = -1

///|
let m_text_view__accessibility_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getAccessibilityClassName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAccessibilityClassName()>
pub fn TextView::accessibility_class_name(
  self : TextView,
) -> @JavaLang.CharSequence? {
  let value = m_text_view__accessibility_class_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_view__add_extra_data_to_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"addExtraDataToAccessibilityNodeInfo", b"(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#addExtraDataToAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidViewAccessibility.IsAccessibilityNodeInfo,
  T2 : @AndroidOs.IsBundle,
] TextView::add_extra_data_to_accessibility_node_info(
  self : TextView,
  info : T0,
  extra_data_key : String,
  arguments : T2,
) -> Unit {
  let args = m_text_view__add_extra_data_to_accessibility_node_info.borrow_args(
    3,
  )
  let held0 = info.as_accessibility_node_info().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, extra_data_key)
  let held2 = arguments.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_text_view__add_extra_data_to_accessibility_node_info.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_view__add_extra_data_to_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_text_view__add_text_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"addTextChangedListener", b"(Landroid/text/TextWatcher;)V",
  false,
)

///|
/// Adds a TextWatcher to the list of those whose methods are called whenever this TextView's text changes.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#addTextChangedListener(android.text.TextWatcher)>
pub fn[T : @AndroidText.IsTextWatcher] TextView::add_text_changed_listener(
  self : TextView,
  watcher : T,
) -> Unit {
  m_text_view__add_text_changed_listener.invoke_void_obj(
    self.0,
    watcher.as_text_watcher().as_jobject(),
  )
}

///|
let m_text_view__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"append", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Convenience method to append the specified text to the TextView's display buffer, upgrading it to `android.widget.TextView.BufferType#EDITABLE` if it was not already editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextView::append(
  self : TextView,
  text : T,
) -> Unit {
  m_text_view__append.invoke_void_obj(self.0, text.to_char_sequence())
}

///|
let m_text_view__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"append", b"(Ljava/lang/CharSequence;II)V", false,
)

///|
/// Convenience method to append the specified text slice to the TextView's display buffer, upgrading it to `android.widget.TextView.BufferType#EDITABLE` if it was not already editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextView::append_int_int(
  self : TextView,
  text : T,
  start : Int32,
  end : Int32,
) -> Unit {
  m_text_view__append_int_int.invoke_void_obj_i32_i32(
    self.0,
    text.to_char_sequence(),
    start,
    end,
  )
}

///|
let m_text_view__auto_link_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getAutoLinkMask", b"()I", false,
)

///|
/// Gets the autolink mask of the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoLinkMask()>
pub fn TextView::auto_link_mask(self : TextView) -> Int32 {
  let value = m_text_view__auto_link_mask.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__auto_size_max_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getAutoSizeMaxTextSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeMaxTextSize()>
pub fn TextView::auto_size_max_text_size(self : TextView) -> Int32 {
  let value = m_text_view__auto_size_max_text_size.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__auto_size_min_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getAutoSizeMinTextSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeMinTextSize()>
pub fn TextView::auto_size_min_text_size(self : TextView) -> Int32 {
  let value = m_text_view__auto_size_min_text_size.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__auto_size_step_granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getAutoSizeStepGranularity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeStepGranularity()>
pub fn TextView::auto_size_step_granularity(self : TextView) -> Int32 {
  let value = m_text_view__auto_size_step_granularity.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__auto_size_text_available_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getAutoSizeTextAvailableSizes", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeTextAvailableSizes()>
pub fn TextView::auto_size_text_available_sizes(
  self : TextView,
) -> @JniRuntime.JIntArray? {
  let value = m_text_view__auto_size_text_available_sizes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_text_view__auto_size_text_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getAutoSizeTextType", b"()I", false,
)

///|
/// Returns the type of auto-size set for this widget.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeTextType()>
pub fn TextView::auto_size_text_type(self : TextView) -> Int32 {
  let value = m_text_view__auto_size_text_type.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__autofill_autofill_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"autofill", b"(Landroid/view/autofill/AutofillValue;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] TextView::autofill_autofill_value(
  self : TextView,
  value : T,
) -> Unit {
  m_text_view__autofill_autofill_value.invoke_void_obj(
    self.0,
    value.as_autofill_value().as_jobject(),
  )
}

///|
let m_text_view__autofill_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getAutofillHints", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutofillHints()>
pub fn TextView::autofill_hints(
  self : TextView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_text_view__autofill_hints.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_text_view__autofill_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getAutofillType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutofillType()>
pub fn TextView::autofill_type(self : TextView) -> Int32 {
  let value = m_text_view__autofill_type.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__autofill_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getAutofillValue", b"()Landroid/view/autofill/AutofillValue;",
  false,
)

///|
/// Gets the `TextView`'s current text for AutoFill.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutofillValue()>
pub fn TextView::autofill_value(
  self : TextView,
) -> @AndroidViewAutofill.AutofillValue? {
  let value = m_text_view__autofill_value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidViewAutofill.AutofillValue::from_jobject(obj))
  }
}

///|
let m_text_view__baseline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getBaseline", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBaseline()>
pub fn TextView::baseline(self : TextView) -> Int32 {
  let value = m_text_view__baseline.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__begin_batch_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"beginBatchEdit", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#beginBatchEdit()>
pub fn TextView::begin_batch_edit(self : TextView) -> Unit {
  m_text_view__begin_batch_edit.invoke_void_0(self.0)
}

///|
let m_text_view__bottom_padding_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getBottomPaddingOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBottomPaddingOffset()>
pub fn TextView::bottom_padding_offset(self : TextView) -> Int32 {
  let value = m_text_view__bottom_padding_offset.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__break_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getBreakStrategy", b"()I", false,
)

///|
/// Gets the current strategy for breaking paragraphs into lines.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBreakStrategy()>
pub fn TextView::break_strategy(self : TextView) -> Int32 {
  let value = m_text_view__break_strategy.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__bring_point_into_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"bringPointIntoView", b"(I)Z", false,
)

///|
/// Move the point, specified by the offset, into the view if it is needed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#bringPointIntoView(int)>
pub fn TextView::bring_point_into_view(self : TextView, offset : Int32) -> Bool {
  let value = m_text_view__bring_point_into_view.invoke_bool_i32(self.0, offset)
  value
}

///|
let m_text_view__bring_point_into_view_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"bringPointIntoView", b"(IZ)Z", false,
)

///|
/// Move the insertion position of the given offset into visible area of the View.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#bringPointIntoView(int,%20boolean)>
pub fn TextView::bring_point_into_view_bool(
  self : TextView,
  offset : Int32,
  request_rect_without_focus : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_text_view__bring_point_into_view_bool.borrow_args(2)
  args.set_i32(0, offset)
  args.set_bool(1, request_rect_without_focus)
  let value = m_text_view__bring_point_into_view_bool.invoke_bool(self.0, args)
  m_text_view__bring_point_into_view_bool.release_args()
  value
}

///|
pub fn TextView::bring_point_into_view_bool_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__cancel_long_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"cancelLongPress", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#cancelLongPress()>
pub fn TextView::cancel_long_press(self : TextView) -> Unit {
  m_text_view__cancel_long_press.invoke_void_0(self.0)
}

///|
let m_text_view__clear_composing_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"clearComposingText", b"()V", false,
)

///|
/// Use `BaseInputConnection#removeComposingSpans` BaseInputConnection.removeComposingSpans()} to remove any IME composing state from this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#clearComposingText()>
pub fn TextView::clear_composing_text(self : TextView) -> Unit {
  m_text_view__clear_composing_text.invoke_void_0(self.0)
}

///|
let m_text_view__compound_drawable_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundDrawablePadding", b"()I", false,
)

///|
/// Returns the padding between the compound drawables and the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawablePadding()>
pub fn TextView::compound_drawable_padding(self : TextView) -> Int32 {
  let value = m_text_view__compound_drawable_padding.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__compound_drawable_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundDrawableTintBlendMode", b"()Landroid/graphics/BlendMode;",
  false,
)

///|
/// Returns the blending mode used to apply the tint to the compound drawables, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintBlendMode()>
pub fn TextView::compound_drawable_tint_blend_mode(
  self : TextView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_view__compound_drawable_tint_blend_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.BlendMode::from_jobject(obj))
  }
}

///|
pub fn TextView::compound_drawable_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__compound_drawable_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundDrawableTintList", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintList()>
pub fn TextView::compound_drawable_tint_list(
  self : TextView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_view__compound_drawable_tint_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_view__compound_drawable_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundDrawableTintMode", b"()Landroid/graphics/PorterDuff$Mode;",
  false,
)

///|
/// Returns the blending mode used to apply the tint to the compound drawables, if specified.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintMode()>
pub fn TextView::compound_drawable_tint_mode(
  self : TextView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_text_view__compound_drawable_tint_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_text_view__compound_drawables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundDrawables", b"()[Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns drawables for the left, top, right, and bottom borders.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawables()>
pub fn TextView::compound_drawables(
  self : TextView,
) -> @JniRuntime.JObjectArray[@AndroidGraphicsDrawable.Drawable] {
  let value = m_text_view__compound_drawables.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_text_view__compound_drawables_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundDrawablesRelative", b"()[Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns drawables for the start, top, end, and bottom borders.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawablesRelative()>
pub fn TextView::compound_drawables_relative(
  self : TextView,
) -> @JniRuntime.JObjectArray[@AndroidGraphicsDrawable.Drawable] {
  let value = m_text_view__compound_drawables_relative.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_text_view__compound_padding_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundPaddingBottom", b"()I", false,
)

///|
/// Returns the bottom padding of the view, plus space for the bottom Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingBottom()>
pub fn TextView::compound_padding_bottom(self : TextView) -> Int32 {
  let value = m_text_view__compound_padding_bottom.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__compound_padding_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundPaddingEnd", b"()I", false,
)

///|
/// Returns the end padding of the view, plus space for the end Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingEnd()>
pub fn TextView::compound_padding_end(self : TextView) -> Int32 {
  let value = m_text_view__compound_padding_end.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__compound_padding_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundPaddingLeft", b"()I", false,
)

///|
/// Returns the left padding of the view, plus space for the left Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingLeft()>
pub fn TextView::compound_padding_left(self : TextView) -> Int32 {
  let value = m_text_view__compound_padding_left.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__compound_padding_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundPaddingRight", b"()I", false,
)

///|
/// Returns the right padding of the view, plus space for the right Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingRight()>
pub fn TextView::compound_padding_right(self : TextView) -> Int32 {
  let value = m_text_view__compound_padding_right.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__compound_padding_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundPaddingStart", b"()I", false,
)

///|
/// Returns the start padding of the view, plus space for the start Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingStart()>
pub fn TextView::compound_padding_start(self : TextView) -> Int32 {
  let value = m_text_view__compound_padding_start.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__compound_padding_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCompoundPaddingTop", b"()I", false,
)

///|
/// Returns the top padding of the view, plus space for the top Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingTop()>
pub fn TextView::compound_padding_top(self : TextView) -> Int32 {
  let value = m_text_view__compound_padding_top.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__compute_horizontal_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"computeHorizontalScrollRange", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeHorizontalScrollRange()>
pub fn TextView::compute_horizontal_scroll_range(self : TextView) -> Int32 {
  let value = m_text_view__compute_horizontal_scroll_range.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__compute_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"computeScroll", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeScroll()>
pub fn TextView::compute_scroll(self : TextView) -> Unit {
  m_text_view__compute_scroll.invoke_void_0(self.0)
}

///|
let m_text_view__compute_vertical_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"computeVerticalScrollExtent", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeVerticalScrollExtent()>
pub fn TextView::compute_vertical_scroll_extent(self : TextView) -> Int32 {
  let value = m_text_view__compute_vertical_scroll_extent.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__compute_vertical_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"computeVerticalScrollRange", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeVerticalScrollRange()>
pub fn TextView::compute_vertical_scroll_range(self : TextView) -> Int32 {
  let value = m_text_view__compute_vertical_scroll_range.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__current_hint_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCurrentHintTextColor", b"()I", false,
)

///|
/// Return the current color selected to paint the hint text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCurrentHintTextColor()>
pub fn TextView::current_hint_text_color(self : TextView) -> Int32 {
  let value = m_text_view__current_hint_text_color.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__current_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCurrentTextColor", b"()I", false,
)

///|
/// Return the current color selected for normal text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCurrentTextColor()>
pub fn TextView::current_text_color(self : TextView) -> Int32 {
  let value = m_text_view__current_text_color.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__custom_insertion_action_mode_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCustomInsertionActionModeCallback", b"()Landroid/view/ActionMode$Callback;",
  false,
)

///|
/// Retrieves the value set in `#setCustomInsertionActionModeCallback`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCustomInsertionActionModeCallback()>
pub fn TextView::custom_insertion_action_mode_callback(
  self : TextView,
) -> @AndroidView.ActionMode_Callback? {
  let value = m_text_view__custom_insertion_action_mode_callback.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode_Callback::from_jobject(obj))
  }
}

///|
let m_text_view__custom_selection_action_mode_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getCustomSelectionActionModeCallback", b"()Landroid/view/ActionMode$Callback;",
  false,
)

///|
/// Retrieves the value set in `#setCustomSelectionActionModeCallback`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCustomSelectionActionModeCallback()>
pub fn TextView::custom_selection_action_mode_callback(
  self : TextView,
) -> @AndroidView.ActionMode_Callback? {
  let value = m_text_view__custom_selection_action_mode_callback.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode_Callback::from_jobject(obj))
  }
}

///|
let m_text_view__debug : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"debug", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#debug(int)>
pub fn TextView::debug(self : TextView, depth : Int32) -> Unit {
  m_text_view__debug.invoke_void_i32(self.0, depth)
}

///|
let m_text_view__default_editable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getDefaultEditable", b"()Z", false,
)

///|
/// Subclasses override this to specify that they have a KeyListener by default even if not specifically called for in the XML options.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getDefaultEditable()>
pub fn TextView::default_editable(self : TextView) -> Bool {
  let value = m_text_view__default_editable.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__default_movement_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getDefaultMovementMethod", b"()Landroid/text/method/MovementMethod;",
  false,
)

///|
/// Subclasses override this to specify a default movement method.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getDefaultMovementMethod()>
pub fn TextView::default_movement_method(
  self : TextView,
) -> @JniRuntime.JObject? {
  let value = m_text_view__default_movement_method.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_text_view__did_touch_focus_select : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"didTouchFocusSelect", b"()Z", false,
)

///|
/// Returns true, only while processing a touch gesture, if the initial touch down event caused focus to move to the text view and as a result its selection changed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#didTouchFocusSelect()>
pub fn TextView::did_touch_focus_select(self : TextView) -> Bool {
  let value = m_text_view__did_touch_focus_select.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__drawable_hotspot_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"drawableHotspotChanged", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#drawableHotspotChanged(float,%20float)>
pub fn TextView::drawable_hotspot_changed(
  self : TextView,
  x : Float,
  y : Float,
) -> Unit {
  m_text_view__drawable_hotspot_changed.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_text_view__drawable_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"drawableStateChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#drawableStateChanged()>
pub fn TextView::drawable_state_changed(self : TextView) -> Unit {
  m_text_view__drawable_state_changed.invoke_void_0(self.0)
}

///|
let m_text_view__editable_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getEditableText", b"()Landroid/text/Editable;", false,
)

///|
/// Return the text that TextView is displaying as an Editable object.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getEditableText()>
pub fn TextView::editable_text(self : TextView) -> @AndroidText.Editable? {
  let value = m_text_view__editable_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidText.Editable::from_jobject(obj))
  }
}

///|
let m_text_view__ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getEllipsize", b"()Landroid/text/TextUtils$TruncateAt;",
  false,
)

///|
/// Returns where, if anywhere, words that are longer than the view is wide should be ellipsized.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getEllipsize()>
pub fn TextView::ellipsize(
  self : TextView,
) -> @AndroidText.TextUtils_TruncateAt? {
  let value = m_text_view__ellipsize.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidText.TextUtils_TruncateAt::from_jobject(obj))
  }
}

///|
let m_text_view__end_batch_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"endBatchEdit", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#endBatchEdit()>
pub fn TextView::end_batch_edit(self : TextView) -> Unit {
  m_text_view__end_batch_edit.invoke_void_0(self.0)
}

///|
let m_text_view__error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getError", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the error message that was set to be displayed with `#setError`, or null if no error was set or if it the error was cleared by the widget after user input.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getError()>
pub fn TextView::error(self : TextView) -> @JavaLang.CharSequence? {
  let value = m_text_view__error.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_view__extended_padding_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getExtendedPaddingBottom", b"()I", false,
)

///|
/// Returns the extended bottom padding of the view, including both the bottom Drawable if any and any extra space to keep more than maxLines of text from showing.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getExtendedPaddingBottom()>
pub fn TextView::extended_padding_bottom(self : TextView) -> Int32 {
  let value = m_text_view__extended_padding_bottom.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__extended_padding_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getExtendedPaddingTop", b"()I", false,
)

///|
/// Returns the extended top padding of the view, including both the top Drawable if any and any extra space to keep more than maxLines of text from showing.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getExtendedPaddingTop()>
pub fn TextView::extended_padding_top(self : TextView) -> Int32 {
  let value = m_text_view__extended_padding_top.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__extract_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"extractText", b"(Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)Z",
  false,
)

///|
/// If this TextView contains editable content, extract a portion of it based on the information in request in to outText.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#extractText(android.view.inputmethod.ExtractedTextRequest,%20android.view.inputmethod.ExtractedText)>
pub fn[
  T0 : @AndroidViewInputmethod.IsExtractedTextRequest,
  T1 : @AndroidViewInputmethod.IsExtractedText,
] TextView::extract_text(
  self : TextView,
  request : T0,
  out_text : T1,
) -> Bool {
  let args = m_text_view__extract_text.borrow_args(2)
  let held0 = request.as_extracted_text_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = out_text.as_extracted_text().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view__extract_text.invoke_bool(self.0, args)
  m_text_view__extract_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_view__filters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getFilters", b"()[Landroid/text/InputFilter;", false,
)

///|
/// Returns the current list of input filters.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFilters()>
pub fn TextView::filters(
  self : TextView,
) -> @JniRuntime.JObjectArray[@AndroidText.InputFilter]? {
  let value = m_text_view__filters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_text_view__find_views_with_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"findViewsWithText", b"(Ljava/util/ArrayList;Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/widget/TextView#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] TextView::find_views_with_text(
  self : TextView,
  out_views : T0,
  searched : T1,
  flags : Int32,
) -> Unit {
  let args = m_text_view__find_views_with_text.borrow_args(3)
  let held0 = out_views.as_array_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = searched.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_text_view__find_views_with_text.invoke_void(self.0, args)
  m_text_view__find_views_with_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_view__first_baseline_to_top_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getFirstBaselineToTopHeight", b"()I", false,
)

///|
/// Returns the distance between the first text baseline and the top of this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFirstBaselineToTopHeight()>
pub fn TextView::first_baseline_to_top_height(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_text_view__first_baseline_to_top_height.invoke_i32_0(self.0)
  value
}

///|
pub fn TextView::first_baseline_to_top_height_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__focused_search_result_highlight_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getFocusedSearchResultHighlightColor", b"()I", false,
)

///|
/// Gets focused search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedSearchResultHighlightColor()>
pub fn TextView::focused_search_result_highlight_color(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_view__focused_search_result_highlight_color.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn TextView::focused_search_result_highlight_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__focused_search_result_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getFocusedSearchResultIndex", b"()I", false,
)

///|
/// Gets the focused search result index.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedSearchResultIndex()>
pub fn TextView::focused_search_result_index(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_view__focused_search_result_index.invoke_i32_0(self.0)
  value
}

///|
pub fn TextView::focused_search_result_index_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__font_feature_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getFontFeatureSettings", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the font feature settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFontFeatureSettings()>
pub fn TextView::font_feature_settings(self : TextView) -> String? {
  let value = m_text_view__font_feature_settings.invoke_string_0(self.0)
  value
}

///|
let m_text_view__font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getFontVariationSettings", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the font variation settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFontVariationSettings()>
pub fn TextView::font_variation_settings(self : TextView) -> String? {
  let value = m_text_view__font_variation_settings.invoke_string_0(self.0)
  value
}

///|
let m_text_view__freezes_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getFreezesText", b"()Z", false,
)

///|
/// Return whether this text view is including its entire text contents in frozen icicles.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFreezesText()>
pub fn TextView::freezes_text(self : TextView) -> Bool {
  let value = m_text_view__freezes_text.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__get_focused_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getFocusedRect", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::get_focused_rect(
  self : TextView,
  r : T,
) -> Unit {
  m_text_view__get_focused_rect.invoke_void_obj(
    self.0,
    r.as_rect().as_jobject(),
  )
}

///|
let m_text_view__get_input_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getInputExtras", b"(Z)Landroid/os/Bundle;", false,
)

///|
/// Retrieve the input extras currently associated with the text view, which can be viewed as well as modified.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getInputExtras(boolean)>
pub fn TextView::get_input_extras(
  self : TextView,
  create : Bool,
) -> @AndroidOs.Bundle? {
  let args = m_text_view__get_input_extras.borrow_args(1)
  args.set_bool(0, create)
  let value = m_text_view__get_input_extras.invoke_obj(self.0, args)
  m_text_view__get_input_extras.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_text_view__get_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLayout", b"()Landroid/text/Layout;", false,
)

///|
/// Gets the `android.text.Layout` that is currently being used to display the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLayout()>
pub fn TextView::get_layout(self : TextView) -> @AndroidText.Layout? {
  let value = m_text_view__get_layout.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidText.Layout::from_jobject(obj))
  }
}

///|
let m_text_view__get_line_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLineBounds", b"(ILandroid/graphics/Rect;)I", false,
)

///|
/// Return the baseline for the specified line (0...getLineCount() - 1) If bounds is not null, return the top, left, right, bottom extents of the specified line in it.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBounds(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::get_line_bounds(
  self : TextView,
  line : Int32,
  bounds : T,
) -> Int32 {
  let args = m_text_view__get_line_bounds.borrow_args(2)
  args.set_i32(0, line)
  let held1 = bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view__get_line_bounds.invoke_i32(self.0, args)
  m_text_view__get_line_bounds.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_view__get_offset_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getOffsetForPosition", b"(FF)I", false,
)

///|
/// Get the character offset closest to the specified absolute position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getOffsetForPosition(float,%20float)>
pub fn TextView::get_offset_for_position(
  self : TextView,
  x : Float,
  y : Float,
) -> Int32 {
  let args = m_text_view__get_offset_for_position.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_text_view__get_offset_for_position.invoke_i32(self.0, args)
  m_text_view__get_offset_for_position.release_args()
  value
}

///|
let m_text_view__gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getGravity", b"()I", false,
)

///|
/// Returns the horizontal and vertical alignment of this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getGravity()>
pub fn TextView::gravity(self : TextView) -> Int32 {
  let value = m_text_view__gravity.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__has_overlapping_rendering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"hasOverlappingRendering", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#hasOverlappingRendering()>
pub fn TextView::has_overlapping_rendering(self : TextView) -> Bool {
  let value = m_text_view__has_overlapping_rendering.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__has_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"hasSelection", b"()Z", false,
)

///|
/// Return true iff there is a selection of nonzero length inside this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#hasSelection()>
pub fn TextView::has_selection(self : TextView) -> Bool {
  let value = m_text_view__has_selection.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__highlight_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getHighlightColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHighlightColor()>
pub fn TextView::highlight_color(self : TextView) -> Int32 {
  let value = m_text_view__highlight_color.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__highlights : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getHighlights", b"()Landroid/text/Highlights;", false,
)

///|
/// Returns highlights
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHighlights()>
pub fn TextView::highlights(
  self : TextView,
) -> @AndroidText.Highlights? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_view__highlights.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidText.Highlights::from_jobject(obj))
  }
}

///|
pub fn TextView::highlights_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getHint", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the hint that is displayed when the text of the TextView is empty.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHint()>
pub fn TextView::hint(self : TextView) -> @JavaLang.CharSequence? {
  let value = m_text_view__hint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_view__hint_text_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getHintTextColors", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHintTextColors()>
pub fn TextView::hint_text_colors(
  self : TextView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_view__hint_text_colors.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_view__hyphenation_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getHyphenationFrequency", b"()I", false,
)

///|
/// Gets the current frequency of automatic hyphenation to be used when determining word breaks.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHyphenationFrequency()>
pub fn TextView::hyphenation_frequency(self : TextView) -> Int32 {
  let value = m_text_view__hyphenation_frequency.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__ime_action_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getImeActionId", b"()I", false,
)

///|
/// Get the IME action ID previous set with `#setImeActionLabel`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeActionId()>
pub fn TextView::ime_action_id(self : TextView) -> Int32 {
  let value = m_text_view__ime_action_id.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__ime_action_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getImeActionLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Get the IME action label previous set with `#setImeActionLabel`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeActionLabel()>
pub fn TextView::ime_action_label(self : TextView) -> @JavaLang.CharSequence? {
  let value = m_text_view__ime_action_label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_view__ime_hint_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getImeHintLocales", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeHintLocales()>
pub fn TextView::ime_hint_locales(self : TextView) -> @AndroidOs.LocaleList? {
  let value = m_text_view__ime_hint_locales.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.LocaleList::from_jobject(obj))
  }
}

///|
let m_text_view__ime_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getImeOptions", b"()I", false,
)

///|
/// Get the type of the Input Method Editor (IME).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeOptions()>
pub fn TextView::ime_options(self : TextView) -> Int32 {
  let value = m_text_view__ime_options.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__include_font_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getIncludeFontPadding", b"()Z", false,
)

///|
/// Gets whether the TextView includes extra top and bottom padding to make room for accents that go above the normal ascent and descent.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getIncludeFontPadding()>
pub fn TextView::include_font_padding(self : TextView) -> Bool {
  let value = m_text_view__include_font_padding.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getInputType", b"()I", false,
)

///|
/// Get the type of the editable content.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getInputType()>
pub fn TextView::input_type(self : TextView) -> Int32 {
  let value = m_text_view__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__invalidate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"invalidateDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::invalidate_drawable(
  self : TextView,
  drawable : T,
) -> Unit {
  m_text_view__invalidate_drawable.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_text_view__is_all_caps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isAllCaps", b"()Z", false,
)

///|
/// Checks whether the transformation method applied to this TextView is set to ALL CAPS.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isAllCaps()>
pub fn TextView::is_all_caps(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_text_view__is_all_caps.invoke_bool_0(self.0)
  value
}

///|
pub fn TextView::is_all_caps_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__is_auto_handwriting_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isAutoHandwritingEnabled", b"()Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isAutoHandwritingEnabled()>
pub fn TextView::is_auto_handwriting_enabled(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_view__is_auto_handwriting_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn TextView::is_auto_handwriting_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_view__is_cursor_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isCursorVisible", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isCursorVisible()>
pub fn TextView::is_cursor_visible(self : TextView) -> Bool {
  let value = m_text_view__is_cursor_visible.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__is_elegant_text_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isElegantTextHeight", b"()Z", false,
)

///|
/// Get the value of the TextView's elegant height metrics flag.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isElegantTextHeight()>
pub fn TextView::is_elegant_text_height(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_text_view__is_elegant_text_height.invoke_bool_0(self.0)
  value
}

///|
pub fn TextView::is_elegant_text_height_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__is_fallback_line_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isFallbackLineSpacing", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isFallbackLineSpacing()>
pub fn TextView::is_fallback_line_spacing(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_text_view__is_fallback_line_spacing.invoke_bool_0(self.0)
  value
}

///|
pub fn TextView::is_fallback_line_spacing_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__is_horizontally_scrollable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isHorizontallyScrollable", b"()Z", false,
)

///|
/// Returns whether the text is allowed to be wider than the View.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isHorizontallyScrollable()>
pub fn TextView::is_horizontally_scrollable(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_view__is_horizontally_scrollable.invoke_bool_0(self.0)
  value
}

///|
pub fn TextView::is_horizontally_scrollable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__is_input_method_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isInputMethodTarget", b"()Z", false,
)

///|
/// Returns whether this text view is a current input method target.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isInputMethodTarget()>
pub fn TextView::is_input_method_target(self : TextView) -> Bool {
  let value = m_text_view__is_input_method_target.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__is_locale_preferred_line_height_for_minimum_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isLocalePreferredLineHeightForMinimumUsed", b"()Z",
  false,
)

///|
/// Returns true if the locale preferred line height is used for the minimum line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isLocalePreferredLineHeightForMinimumUsed()>
pub fn TextView::is_locale_preferred_line_height_for_minimum_used(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_text_view__is_locale_preferred_line_height_for_minimum_used.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn TextView::is_locale_preferred_line_height_for_minimum_used_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_text_view__is_padding_offset_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isPaddingOffsetRequired", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isPaddingOffsetRequired()>
pub fn TextView::is_padding_offset_required(self : TextView) -> Bool {
  let value = m_text_view__is_padding_offset_required.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__is_single_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isSingleLine", b"()Z", false,
)

///|
/// Returns if the text is constrained to a single horizontally scrolling line ignoring new line characters instead of letting it wrap onto multiple lines.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isSingleLine()>
pub fn TextView::is_single_line(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_view__is_single_line.invoke_bool_0(self.0)
  value
}

///|
pub fn TextView::is_single_line_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__is_suggestions_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isSuggestionsEnabled", b"()Z", false,
)

///|
/// Return whether or not suggestions are enabled on this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isSuggestionsEnabled()>
pub fn TextView::is_suggestions_enabled(self : TextView) -> Bool {
  let value = m_text_view__is_suggestions_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__is_text_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"isTextSelectable", b"()Z", false,
)

///|
/// Returns the state of the `textIsSelectable` flag (See `#setTextIsSelectable setTextIsSelectable()`).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isTextSelectable()>
pub fn TextView::is_text_selectable(self : TextView) -> Bool {
  let value = m_text_view__is_text_selectable.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__jump_drawables_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"jumpDrawablesToCurrentState", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#jumpDrawablesToCurrentState()>
pub fn TextView::jump_drawables_to_current_state(self : TextView) -> Unit {
  m_text_view__jump_drawables_to_current_state.invoke_void_0(self.0)
}

///|
let m_text_view__justification_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getJustificationMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getJustificationMode()>
pub fn TextView::justification_mode(self : TextView) -> Int32 {
  let value = m_text_view__justification_mode.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__key_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getKeyListener", b"()Landroid/text/method/KeyListener;",
  false,
)

///|
/// Gets the current `KeyListener` for the TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getKeyListener()>
pub fn TextView::key_listener(self : TextView) -> @JniRuntime.JObject? {
  let value = m_text_view__key_listener.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_text_view__last_baseline_to_bottom_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLastBaselineToBottomHeight", b"()I", false,
)

///|
/// Returns the distance between the last text baseline and the bottom of this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLastBaselineToBottomHeight()>
pub fn TextView::last_baseline_to_bottom_height(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_text_view__last_baseline_to_bottom_height.invoke_i32_0(self.0)
  value
}

///|
pub fn TextView::last_baseline_to_bottom_height_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__left_fading_edge_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLeftFadingEdgeStrength", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLeftFadingEdgeStrength()>
pub fn TextView::left_fading_edge_strength(self : TextView) -> Float {
  let value = m_text_view__left_fading_edge_strength.invoke_f32_0(self.0)
  value
}

///|
let m_text_view__left_padding_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLeftPaddingOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLeftPaddingOffset()>
pub fn TextView::left_padding_offset(self : TextView) -> Int32 {
  let value = m_text_view__left_padding_offset.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"length", b"()I", false,
)

///|
/// Returns the length, in characters, of the text managed by this TextView
/// Docs: <https://developer.android.com/reference/android/widget/TextView#length()>
pub fn TextView::length(self : TextView) -> Int32 {
  let value = m_text_view__length.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__letter_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLetterSpacing", b"()F", false,
)

///|
/// Gets the text letter-space value, which determines the spacing between characters.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLetterSpacing()>
pub fn TextView::letter_spacing(self : TextView) -> Float {
  let value = m_text_view__letter_spacing.invoke_f32_0(self.0)
  value
}

///|
let m_text_view__line_break_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLineBreakStyle", b"()I", false,
)

///|
/// Gets the current line-break style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBreakStyle()>
pub fn TextView::line_break_style(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_view__line_break_style.invoke_i32_0(self.0)
  value
}

///|
pub fn TextView::line_break_style_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_view__line_break_word_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLineBreakWordStyle", b"()I", false,
)

///|
/// Gets the current line-break word style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBreakWordStyle()>
pub fn TextView::line_break_word_style(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_view__line_break_word_style.invoke_i32_0(self.0)
  value
}

///|
pub fn TextView::line_break_word_style_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_view__line_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLineCount", b"()I", false,
)

///|
/// Return the number of lines of text, or 0 if the internal Layout has not been built.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineCount()>
pub fn TextView::line_count(self : TextView) -> Int32 {
  let value = m_text_view__line_count.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__line_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLineHeight", b"()I", false,
)

///|
/// Gets the vertical distance between lines of text, in pixels.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineHeight()>
pub fn TextView::line_height(self : TextView) -> Int32 {
  let value = m_text_view__line_height.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__line_spacing_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLineSpacingExtra", b"()F", false,
)

///|
/// Gets the line spacing extra space
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineSpacingExtra()>
pub fn TextView::line_spacing_extra(self : TextView) -> Float {
  let value = m_text_view__line_spacing_extra.invoke_f32_0(self.0)
  value
}

///|
let m_text_view__line_spacing_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLineSpacingMultiplier", b"()F", false,
)

///|
/// Gets the line spacing multiplier
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineSpacingMultiplier()>
pub fn TextView::line_spacing_multiplier(self : TextView) -> Float {
  let value = m_text_view__line_spacing_multiplier.invoke_f32_0(self.0)
  value
}

///|
let m_text_view__link_text_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLinkTextColors", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLinkTextColors()>
pub fn TextView::link_text_colors(
  self : TextView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_view__link_text_colors.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_view__links_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getLinksClickable", b"()Z", false,
)

///|
/// Returns whether the movement method will automatically be set to `LinkMovementMethod` if `#setAutoLinkMask` has been set to nonzero and links are detected in `#setText`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLinksClickable()>
pub fn TextView::links_clickable(self : TextView) -> Bool {
  let value = m_text_view__links_clickable.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__marquee_repeat_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMarqueeRepeatLimit", b"()I", false,
)

///|
/// Gets the number of times the marquee animation is repeated.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMarqueeRepeatLimit()>
pub fn TextView::marquee_repeat_limit(self : TextView) -> Int32 {
  let value = m_text_view__marquee_repeat_limit.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__max_ems : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMaxEms", b"()I", false,
)

///|
/// Returns the maximum width of TextView in terms of ems or -1 if the maximum width was set using `#setMaxWidth(int)` or `#setWidth(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxEms()>
pub fn TextView::max_ems(self : TextView) -> Int32 {
  let value = m_text_view__max_ems.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__max_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMaxHeight", b"()I", false,
)

///|
/// Returns the maximum height of TextView in terms of pixels or -1 if the maximum height was set using `#setMaxLines(int)` or `#setLines(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxHeight()>
pub fn TextView::max_height(self : TextView) -> Int32 {
  let value = m_text_view__max_height.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMaxLines", b"()I", false,
)

///|
/// Returns the maximum height of TextView in terms of number of lines or -1 if the maximum height was set using `#setMaxHeight(int)` or `#setHeight(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxLines()>
pub fn TextView::max_lines(self : TextView) -> Int32 {
  let value = m_text_view__max_lines.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__max_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMaxWidth", b"()I", false,
)

///|
/// Returns the maximum width of TextView in terms of pixels or -1 if the maximum width was set using `#setMaxEms(int)` or `#setEms(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxWidth()>
pub fn TextView::max_width(self : TextView) -> Int32 {
  let value = m_text_view__max_width.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__min_ems : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMinEms", b"()I", false,
)

///|
/// Returns the minimum width of TextView in terms of ems or -1 if the minimum width was set using `#setMinWidth(int)` or `#setWidth(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinEms()>
pub fn TextView::min_ems(self : TextView) -> Int32 {
  let value = m_text_view__min_ems.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__min_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMinHeight", b"()I", false,
)

///|
/// Returns the minimum height of TextView in terms of pixels or -1 if the minimum height was set using `#setMinLines(int)` or `#setLines(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinHeight()>
pub fn TextView::min_height(self : TextView) -> Int32 {
  let value = m_text_view__min_height.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__min_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMinLines", b"()I", false,
)

///|
/// Returns the minimum height of TextView in terms of number of lines or -1 if the minimum height was set using `#setMinHeight(int)` or `#setHeight(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinLines()>
pub fn TextView::min_lines(self : TextView) -> Int32 {
  let value = m_text_view__min_lines.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__min_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMinWidth", b"()I", false,
)

///|
/// Returns the minimum width of TextView in terms of pixels or -1 if the minimum width was set using `#setMinEms(int)` or `#setEms(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinWidth()>
pub fn TextView::min_width(self : TextView) -> Int32 {
  let value = m_text_view__min_width.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__minimum_font_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMinimumFontMetrics", b"()Landroid/graphics/Paint$FontMetrics;",
  false,
)

///|
/// Get the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinimumFontMetrics()>
pub fn TextView::minimum_font_metrics(
  self : TextView,
) -> @AndroidGraphics.Paint_FontMetrics? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_text_view__minimum_font_metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Paint_FontMetrics::from_jobject(obj))
  }
}

///|
pub fn TextView::minimum_font_metrics_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_text_view__move_cursor_to_visible_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"moveCursorToVisibleOffset", b"()Z", false,
)

///|
/// Move the cursor, if needed, so that it is at an offset that is visible to the user.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#moveCursorToVisibleOffset()>
pub fn TextView::move_cursor_to_visible_offset(self : TextView) -> Bool {
  let value = m_text_view__move_cursor_to_visible_offset.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__movement_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getMovementMethod", b"()Landroid/text/method/MovementMethod;",
  false,
)

///|
/// Gets the `android.text.method.MovementMethod` being used for this TextView, which provides positioning, scrolling, and text selection functionality.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMovementMethod()>
pub fn TextView::movement_method(self : TextView) -> @JniRuntime.JObject? {
  let value = m_text_view__movement_method.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_text_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#TextView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] TextView::new(context : T) -> TextView {
  let made = m_text_view__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => TextView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_view__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#TextView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TextView::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> TextView {
  let args = m_text_view__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_text_view__new_attribute_set.invoke_new(args)
  m_text_view__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TextView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_view__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#TextView(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TextView::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> TextView {
  let args = m_text_view__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_text_view__new_attribute_set_int.invoke_new(args)
  m_text_view__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TextView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_view__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#TextView(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TextView::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> TextView {
  let args = m_text_view__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_text_view__new_attribute_set_int_int.invoke_new(args)
  m_text_view__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TextView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_view__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onAttachedToWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onAttachedToWindow()>
pub fn TextView::on_attached_to_window(self : TextView) -> Unit {
  m_text_view__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_text_view__on_begin_batch_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onBeginBatchEdit", b"()V", false,
)

///|
/// Called by the framework in response to a request to begin a batch of edit operations through a call to link `#beginBatchEdit()`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onBeginBatchEdit()>
pub fn TextView::on_begin_batch_edit(self : TextView) -> Unit {
  m_text_view__on_begin_batch_edit.invoke_void_0(self.0)
}

///|
let m_text_view__on_check_is_text_editor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onCheckIsTextEditor", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCheckIsTextEditor()>
pub fn TextView::on_check_is_text_editor(self : TextView) -> Bool {
  let value = m_text_view__on_check_is_text_editor.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__on_commit_completion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onCommitCompletion", b"(Landroid/view/inputmethod/CompletionInfo;)V",
  false,
)

///|
/// Called by the framework in response to a text completion from the current input method, provided by it calling `InputConnection#commitCompletion` InputConnection.commitCompletion()}.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCommitCompletion(android.view.inputmethod.CompletionInfo)>
pub fn[T : @AndroidViewInputmethod.IsCompletionInfo] TextView::on_commit_completion(
  self : TextView,
  text : T,
) -> Unit {
  m_text_view__on_commit_completion.invoke_void_obj(
    self.0,
    text.as_completion_info().as_jobject(),
  )
}

///|
let m_text_view__on_commit_correction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onCommitCorrection", b"(Landroid/view/inputmethod/CorrectionInfo;)V",
  false,
)

///|
/// Called by the framework in response to a text auto-correction (such as fixing a typo using a dictionary) from the current input method, provided by it calling `InputConnection#commitCorrection(CorrectionInfo) InputConnec`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCommitCorrection(android.view.inputmethod.CorrectionInfo)>
pub fn[T : @AndroidViewInputmethod.IsCorrectionInfo] TextView::on_commit_correction(
  self : TextView,
  info : T,
) -> Unit {
  m_text_view__on_commit_correction.invoke_void_obj(
    self.0,
    info.as_correction_info().as_jobject(),
  )
}

///|
let m_text_view__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] TextView::on_configuration_changed(
  self : TextView,
  new_config : T,
) -> Unit {
  m_text_view__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_text_view__on_create_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onCreateContextMenu", b"(Landroid/view/ContextMenu;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] TextView::on_create_context_menu(
  self : TextView,
  menu : T,
) -> Unit {
  m_text_view__on_create_context_menu.invoke_void_obj(
    self.0,
    menu.as_context_menu().as_jobject(),
  )
}

///|
let m_text_view__on_create_drawable_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onCreateDrawableState", b"(I)[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateDrawableState(int)>
pub fn TextView::on_create_drawable_state(
  self : TextView,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  let value = m_text_view__on_create_drawable_state.invoke_obj_i32(
    self.0,
    extra_space,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_text_view__on_create_input_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onCreateInputConnection", b"(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateInputConnection(android.view.inputmethod.EditorInfo)>
pub fn[T : @AndroidViewInputmethod.IsEditorInfo] TextView::on_create_input_connection(
  self : TextView,
  out_attrs : T,
) -> @AndroidViewInputmethod.InputConnection? {
  let value = m_text_view__on_create_input_connection.invoke_obj_obj(
    self.0,
    out_attrs.as_editor_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidViewInputmethod.InputConnection::from_jobject(obj))
  }
}

///|
let m_text_view__on_create_view_translation_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onCreateViewTranslationRequest", b"([ILjava/util/function/Consumer;)V",
  false,
)

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] TextView::on_create_view_translation_request(
  self : TextView,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_text_view__on_create_view_translation_request.invoke_void_obj_obj(
    self.0,
    supported_formats.as_jobject(),
    requests_collector.as_consumer().as_jobject(),
  )
}

///|
pub fn TextView::on_create_view_translation_request_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_text_view__on_drag_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onDragEvent", b"(Landroid/view/DragEvent;)Z", false,
)

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] TextView::on_drag_event(
  self : TextView,
  event : T,
) -> Bool {
  let value = m_text_view__on_drag_event.invoke_bool_obj(
    self.0,
    event.as_drag_event().as_jobject(),
  )
  value
}

///|
let m_text_view__on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onDraw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TextView::on_draw(
  self : TextView,
  canvas : T,
) -> Unit {
  m_text_view__on_draw.invoke_void_obj(self.0, canvas.as_canvas().as_jobject())
}

///|
let m_text_view__on_editor_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onEditorAction", b"(I)V", false,
)

///|
/// Called when an attached input method calls `InputConnection#performEditorAction(int)` InputConnection.performEditorAction()} for this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onEditorAction(int)>
pub fn TextView::on_editor_action(self : TextView, action_code : Int32) -> Unit {
  m_text_view__on_editor_action.invoke_void_i32(self.0, action_code)
}

///|
let m_text_view__on_end_batch_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onEndBatchEdit", b"()V", false,
)

///|
/// Called by the framework in response to a request to end a batch of edit operations through a call to link `#endBatchEdit`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onEndBatchEdit()>
pub fn TextView::on_end_batch_edit(self : TextView) -> Unit {
  m_text_view__on_end_batch_edit.invoke_void_0(self.0)
}

///|
let m_text_view__on_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onFocusChanged", b"(ZILandroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::on_focus_changed(
  self : TextView,
  focused : Bool,
  direction : Int32,
  previously_focused_rect : T,
) -> Unit {
  let args = m_text_view__on_focus_changed.borrow_args(3)
  args.set_bool(0, focused)
  args.set_i32(1, direction)
  let held2 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(2, held2)
  m_text_view__on_focus_changed.invoke_void(self.0, args)
  m_text_view__on_focus_changed.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_text_view__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::on_generic_motion_event(
  self : TextView,
  event : T,
) -> Bool {
  let value = m_text_view__on_generic_motion_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_text_view__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextView::on_key_down(
  self : TextView,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_text_view__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view__on_key_down.invoke_bool(self.0, args)
  m_text_view__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_view__on_key_multiple : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onKeyMultiple", b"(IILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextView::on_key_multiple(
  self : TextView,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  let args = m_text_view__on_key_multiple.borrow_args(3)
  args.set_i32(0, key_code)
  args.set_i32(1, repeat_count)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_text_view__on_key_multiple.invoke_bool(self.0, args)
  m_text_view__on_key_multiple.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_text_view__on_key_pre_ime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onKeyPreIme", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextView::on_key_pre_ime(
  self : TextView,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_text_view__on_key_pre_ime.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view__on_key_pre_ime.invoke_bool(self.0, args)
  m_text_view__on_key_pre_ime.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_view__on_key_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onKeyShortcut", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextView::on_key_shortcut(
  self : TextView,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_text_view__on_key_shortcut.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view__on_key_shortcut.invoke_bool(self.0, args)
  m_text_view__on_key_shortcut.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_view__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onKeyUp", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextView::on_key_up(
  self : TextView,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_text_view__on_key_up.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view__on_key_up.invoke_bool(self.0, args)
  m_text_view__on_key_up.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_view__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onLayout", b"(ZIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn TextView::on_layout(
  self : TextView,
  changed : Bool,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_text_view__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_text_view__on_layout.invoke_void(self.0, args)
  m_text_view__on_layout.release_args()
}

///|
let m_text_view__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onMeasure", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onMeasure(int,%20int)>
pub fn TextView::on_measure(
  self : TextView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_text_view__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_text_view__on_pre_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onPreDraw", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onPreDraw()>
pub fn TextView::on_pre_draw(self : TextView) -> Bool {
  let value = m_text_view__on_pre_draw.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__on_private_ime_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onPrivateIMECommand", b"(Ljava/lang/String;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Called by the framework in response to a private command from the current method, provided by it calling `InputConnection#performPrivateCommand` InputConnection.performPrivateCommand()}.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onPrivateIMECommand(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TextView::on_private_ime_command(
  self : TextView,
  action : String,
  data : T,
) -> Bool {
  let args = m_text_view__on_private_ime_command.borrow_args(2)
  args.set_string(0, action)
  let held1 = data.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view__on_private_ime_command.invoke_bool(self.0, args)
  args.drop_locals()
  m_text_view__on_private_ime_command.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_view__on_receive_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onReceiveContent", b"(Landroid/view/ContentInfo;)Landroid/view/ContentInfo;",
  false,
)

///|
/// Default `TextView` implementation for receiving content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] TextView::on_receive_content(
  self : TextView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_text_view__on_receive_content.invoke_obj_obj(
    self.0,
    payload.as_content_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ContentInfo::from_jobject(obj))
  }
}

///|
pub fn TextView::on_receive_content_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_text_view__on_resolve_pointer_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onResolvePointerIcon", b"(Landroid/view/MotionEvent;I)Landroid/view/PointerIcon;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::on_resolve_pointer_icon(
  self : TextView,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  let args = m_text_view__on_resolve_pointer_icon.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pointer_index)
  let value = m_text_view__on_resolve_pointer_icon.invoke_obj(self.0, args)
  m_text_view__on_resolve_pointer_icon.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.PointerIcon::from_jobject(obj))
  }
}

///|
let m_text_view__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onRestoreInstanceState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] TextView::on_restore_instance_state(
  self : TextView,
  state : T,
) -> Unit {
  m_text_view__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_parcelable().as_jobject(),
  )
}

///|
let m_text_view__on_rtl_properties_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onRtlPropertiesChanged", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onRtlPropertiesChanged(int)>
pub fn TextView::on_rtl_properties_changed(
  self : TextView,
  layout_direction : Int32,
) -> Unit {
  m_text_view__on_rtl_properties_changed.invoke_void_i32(
    self.0,
    layout_direction,
  )
}

///|
let m_text_view__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onSaveInstanceState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onSaveInstanceState()>
pub fn TextView::on_save_instance_state(
  self : TextView,
) -> @AndroidOs.Parcelable? {
  let value = m_text_view__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_text_view__on_screen_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onScreenStateChanged", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onScreenStateChanged(int)>
pub fn TextView::on_screen_state_changed(
  self : TextView,
  screen_state : Int32,
) -> Unit {
  m_text_view__on_screen_state_changed.invoke_void_i32(self.0, screen_state)
}

///|
let m_text_view__on_scroll_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onScrollChanged", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onScrollChanged(int,%20int,%20int,%20int)>
pub fn TextView::on_scroll_changed(
  self : TextView,
  horiz : Int32,
  vert : Int32,
  old_horiz : Int32,
  old_vert : Int32,
) -> Unit {
  m_text_view__on_scroll_changed.invoke_void_i32_i32_i32_i32(
    self.0,
    horiz,
    vert,
    old_horiz,
    old_vert,
  )
}

///|
let m_text_view__on_selection_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onSelectionChanged", b"(II)V", false,
)

///|
/// This method is called when the selection has changed, in case any subclasses would like to know.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onSelectionChanged(int,%20int)>
pub fn TextView::on_selection_changed(
  self : TextView,
  sel_start : Int32,
  sel_end : Int32,
) -> Unit {
  m_text_view__on_selection_changed.invoke_void_i32_i32(
    self.0,
    sel_start,
    sel_end,
  )
}

///|
let m_text_view__on_text_changed_hook : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onTextChanged", b"(Ljava/lang/CharSequence;III)V",
  false,
)

///|
/// This method is called when the text is changed, in case any subclasses would like to know.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextView::on_text_changed_hook(
  self : TextView,
  text : T,
  start : Int32,
  length_before : Int32,
  length_after : Int32,
) -> Unit {
  let args = m_text_view__on_text_changed_hook.borrow_args(4)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, length_before)
  args.set_i32(3, length_after)
  m_text_view__on_text_changed_hook.invoke_void(self.0, args)
  m_text_view__on_text_changed_hook.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_text_view__on_text_context_menu_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onTextContextMenuItem", b"(I)Z", false,
)

///|
/// Called when a context menu option for the text view is selected.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTextContextMenuItem(int)>
pub fn TextView::on_text_context_menu_item(self : TextView, id : Int32) -> Bool {
  let value = m_text_view__on_text_context_menu_item.invoke_bool_i32(self.0, id)
  value
}

///|
let m_text_view__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::on_touch_event(
  self : TextView,
  event : T,
) -> Bool {
  let value = m_text_view__on_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_text_view__on_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onTrackballEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::on_trackball_event(
  self : TextView,
  event : T,
) -> Bool {
  let value = m_text_view__on_trackball_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_text_view__on_visibility_aggregated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onVisibilityAggregated", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onVisibilityAggregated(boolean)>
pub fn TextView::on_visibility_aggregated(
  self : TextView,
  is_visible : Bool,
) -> Unit {
  m_text_view__on_visibility_aggregated.invoke_void_bool(self.0, is_visible)
}

///|
let m_text_view__on_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onVisibilityChanged", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] TextView::on_visibility_changed(
  self : TextView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  m_text_view__on_visibility_changed.invoke_void_obj_i32(
    self.0,
    changed_view.as_view().as_jobject(),
    visibility,
  )
}

///|
let m_text_view__on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"onWindowFocusChanged", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onWindowFocusChanged(boolean)>
pub fn TextView::on_window_focus_changed(
  self : TextView,
  has_window_focus : Bool,
) -> Unit {
  m_text_view__on_window_focus_changed.invoke_void_bool(
    self.0,
    has_window_focus,
  )
}

///|
let m_text_view__paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getPaint", b"()Landroid/text/TextPaint;", false,
)

///|
/// Gets the `TextPaint` used for the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPaint()>
pub fn TextView::paint(self : TextView) -> @AndroidText.TextPaint? {
  let value = m_text_view__paint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidText.TextPaint::from_jobject(obj))
  }
}

///|
let m_text_view__paint_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getPaintFlags", b"()I", false,
)

///|
/// Gets the flags on the Paint being used to display the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPaintFlags()>
pub fn TextView::paint_flags(self : TextView) -> Int32 {
  let value = m_text_view__paint_flags.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__perform_long_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"performLongClick", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#performLongClick()>
pub fn TextView::perform_long_click(self : TextView) -> Bool {
  let value = m_text_view__perform_long_click.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__private_ime_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getPrivateImeOptions", b"()Ljava/lang/String;", false,
)

///|
/// Get the private type of the content.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPrivateImeOptions()>
pub fn TextView::private_ime_options(self : TextView) -> String? {
  let value = m_text_view__private_ime_options.invoke_string_0(self.0)
  value
}

///|
let m_text_view__remove_text_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"removeTextChangedListener", b"(Landroid/text/TextWatcher;)V",
  false,
)

///|
/// Removes the specified TextWatcher from the list of those whose methods are called whenever this TextView's text changes.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#removeTextChangedListener(android.text.TextWatcher)>
pub fn[T : @AndroidText.IsTextWatcher] TextView::remove_text_changed_listener(
  self : TextView,
  watcher : T,
) -> Unit {
  m_text_view__remove_text_changed_listener.invoke_void_obj(
    self.0,
    watcher.as_text_watcher().as_jobject(),
  )
}

///|
let m_text_view__right_fading_edge_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getRightFadingEdgeStrength", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getRightFadingEdgeStrength()>
pub fn TextView::right_fading_edge_strength(self : TextView) -> Float {
  let value = m_text_view__right_fading_edge_strength.invoke_f32_0(self.0)
  value
}

///|
let m_text_view__right_padding_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getRightPaddingOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getRightPaddingOffset()>
pub fn TextView::right_padding_offset(self : TextView) -> Int32 {
  let value = m_text_view__right_padding_offset.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__search_result_highlight_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getSearchResultHighlightColor", b"()I", false,
)

///|
/// Gets the search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSearchResultHighlightColor()>
pub fn TextView::search_result_highlight_color(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_view__search_result_highlight_color.invoke_i32_0(self.0)
  value
}

///|
pub fn TextView::search_result_highlight_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__search_result_highlights : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getSearchResultHighlights", b"()[I", false,
)

///|
/// Gets the current search result ranges.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSearchResultHighlights()>
pub fn TextView::search_result_highlights(
  self : TextView,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_text_view__search_result_highlights.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn TextView::search_result_highlights_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__selection_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getSelectionEnd", b"()I", false,
)

///|
/// Convenience for `Selection#getSelectionEnd`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSelectionEnd()>
pub fn TextView::selection_end(self : TextView) -> Int32 {
  let value = m_text_view__selection_end.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__selection_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getSelectionStart", b"()I", false,
)

///|
/// Convenience for `Selection#getSelectionStart`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSelectionStart()>
pub fn TextView::selection_start(self : TextView) -> Int32 {
  let value = m_text_view__selection_start.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__send_accessibility_event_unchecked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"sendAccessibilityEventUnchecked", b"(Landroid/view/accessibility/AccessibilityEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#sendAccessibilityEventUnchecked(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] TextView::send_accessibility_event_unchecked(
  self : TextView,
  event : T,
) -> Unit {
  m_text_view__send_accessibility_event_unchecked.invoke_void_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
}

///|
let m_text_view__set_all_caps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setAllCaps", b"(Z)V", false,
)

///|
/// Sets the properties of this field to transform input to ALL CAPS display.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAllCaps(boolean)>
pub fn TextView::set_all_caps(self : TextView, all_caps : Bool) -> Unit {
  m_text_view__set_all_caps.invoke_void_bool(self.0, all_caps)
}

///|
let m_text_view__set_auto_link_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setAutoLinkMask", b"(I)V", false,
)

///|
/// Sets the autolink mask of the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoLinkMask(int)>
pub fn TextView::set_auto_link_mask(self : TextView, mask : Int32) -> Unit {
  m_text_view__set_auto_link_mask.invoke_void_i32(self.0, mask)
}

///|
let m_text_view__set_auto_size_text_type_uniform_with_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setAutoSizeTextTypeUniformWithConfiguration", b"(IIII)V",
  false,
)

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeUniformWithConfiguration(int,%20int,%20int,%20int)>
pub fn TextView::set_auto_size_text_type_uniform_with_configuration(
  self : TextView,
  auto_size_min_text_size : Int32,
  auto_size_max_text_size : Int32,
  auto_size_step_granularity : Int32,
  unit : Int32,
) -> Unit {
  m_text_view__set_auto_size_text_type_uniform_with_configuration.invoke_void_i32_i32_i32_i32(
    self.0,
    auto_size_min_text_size,
    auto_size_max_text_size,
    auto_size_step_granularity,
    unit,
  )
}

///|
let m_text_view__set_auto_size_text_type_uniform_with_preset_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setAutoSizeTextTypeUniformWithPresetSizes", b"([II)V",
  false,
)

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeUniformWithPresetSizes(int[],%20int)>
pub fn TextView::set_auto_size_text_type_uniform_with_preset_sizes(
  self : TextView,
  preset_sizes : @JniRuntime.JIntArray,
  unit : Int32,
) -> Unit {
  m_text_view__set_auto_size_text_type_uniform_with_preset_sizes.invoke_void_obj_i32(
    self.0,
    preset_sizes.as_jobject(),
    unit,
  )
}

///|
let m_text_view__set_auto_size_text_type_with_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setAutoSizeTextTypeWithDefaults", b"(I)V", false,
)

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds by using the default auto-size configuration.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeWithDefaults(int)>
pub fn TextView::set_auto_size_text_type_with_defaults(
  self : TextView,
  auto_size_text_type : Int32,
) -> Unit {
  m_text_view__set_auto_size_text_type_with_defaults.invoke_void_i32(
    self.0,
    auto_size_text_type,
  )
}

///|
let m_text_view__set_break_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setBreakStrategy", b"(I)V", false,
)

///|
/// Sets the break strategy for breaking paragraphs into lines.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setBreakStrategy(int)>
pub fn TextView::set_break_strategy(
  self : TextView,
  break_strategy : Int32,
) -> Unit {
  m_text_view__set_break_strategy.invoke_void_i32(self.0, break_strategy)
}

///|
let m_text_view__set_compound_drawable_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCompoundDrawablePadding", b"(I)V", false,
)

///|
/// Sets the size of the padding between the compound drawables and the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablePadding(int)>
pub fn TextView::set_compound_drawable_padding(
  self : TextView,
  pad : Int32,
) -> Unit {
  m_text_view__set_compound_drawable_padding.invoke_void_i32(self.0, pad)
}

///|
let m_text_view__set_compound_drawable_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCompoundDrawableTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setCompoundDrawableTintList(ColorStateList)` to the compound drawables.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] TextView::set_compound_drawable_tint_blend_mode(
  self : TextView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match blend_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  m_text_view__set_compound_drawable_tint_blend_mode.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn TextView::set_compound_drawable_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__set_compound_drawable_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCompoundDrawableTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Applies a tint to the compound drawables.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextView::set_compound_drawable_tint_list(
  self : TextView,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_text_view__set_compound_drawable_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_text_view__set_compound_drawable_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCompoundDrawableTintMode", b"(Landroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setCompoundDrawableTintList(ColorStateList)` to the compound drawables.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TextView::set_compound_drawable_tint_mode(
  self : TextView,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_text_view__set_compound_drawable_tint_mode.invoke_void_obj(self.0, held0)
}

///|
let m_text_view__set_compound_drawables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCompoundDrawables", b"(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the Drawables (if any) to appear to the left of, above, to the right of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawables(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] TextView::set_compound_drawables(
  self : TextView,
  left : T0?,
  top : T1?,
  right : T2?,
  bottom : T3?,
) -> Unit {
  let args = m_text_view__set_compound_drawables.borrow_args(4)
  let held0 = match left {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match top {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match right {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match bottom {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(3, held3)
  m_text_view__set_compound_drawables.invoke_void(self.0, args)
  m_text_view__set_compound_drawables.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_text_view__set_compound_drawables_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCompoundDrawablesRelative", b"(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesRelative(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] TextView::set_compound_drawables_relative(
  self : TextView,
  start : T0?,
  top : T1?,
  end : T2?,
  bottom : T3?,
) -> Unit {
  let args = m_text_view__set_compound_drawables_relative.borrow_args(4)
  let held0 = match start {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match top {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match end {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match bottom {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(3, held3)
  m_text_view__set_compound_drawables_relative.invoke_void(self.0, args)
  m_text_view__set_compound_drawables_relative.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_text_view__set_compound_drawables_relative_with_intrinsic_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCompoundDrawablesRelativeWithIntrinsicBounds",
  b"(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesRelativeWithIntrinsicBounds(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] TextView::set_compound_drawables_relative_with_intrinsic_bounds(
  self : TextView,
  start : T0?,
  top : T1?,
  end : T2?,
  bottom : T3?,
) -> Unit {
  let args = m_text_view__set_compound_drawables_relative_with_intrinsic_bounds.borrow_args(
    4,
  )
  let held0 = match start {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match top {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match end {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match bottom {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(3, held3)
  m_text_view__set_compound_drawables_relative_with_intrinsic_bounds.invoke_void(
    self.0,
    args,
  )
  m_text_view__set_compound_drawables_relative_with_intrinsic_bounds.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_text_view__set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCompoundDrawablesRelativeWithIntrinsicBounds",
  b"(IIII)V", false,
)

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesRelativeWithIntrinsicBounds(int,%20int,%20int,%20int)>
pub fn TextView::set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int(
  self : TextView,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  m_text_view__set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    start,
    top,
    end,
    bottom,
  )
}

///|
let m_text_view__set_compound_drawables_with_intrinsic_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCompoundDrawablesWithIntrinsicBounds", b"(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the Drawables (if any) to appear to the left of, above, to the right of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesWithIntrinsicBounds(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] TextView::set_compound_drawables_with_intrinsic_bounds(
  self : TextView,
  left : T0?,
  top : T1?,
  right : T2?,
  bottom : T3?,
) -> Unit {
  let args = m_text_view__set_compound_drawables_with_intrinsic_bounds.borrow_args(
    4,
  )
  let held0 = match left {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match top {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match right {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match bottom {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(3, held3)
  m_text_view__set_compound_drawables_with_intrinsic_bounds.invoke_void(
    self.0,
    args,
  )
  m_text_view__set_compound_drawables_with_intrinsic_bounds.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_text_view__set_compound_drawables_with_intrinsic_bounds_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCompoundDrawablesWithIntrinsicBounds", b"(IIII)V",
  false,
)

///|
/// Sets the Drawables (if any) to appear to the left of, above, to the right of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesWithIntrinsicBounds(int,%20int,%20int,%20int)>
pub fn TextView::set_compound_drawables_with_intrinsic_bounds_int_int_int_int(
  self : TextView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_text_view__set_compound_drawables_with_intrinsic_bounds_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_text_view__set_cursor_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCursorVisible", b"(Z)V", false,
)

///|
/// Set whether the cursor is visible.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCursorVisible(boolean)>
pub fn TextView::set_cursor_visible(self : TextView, visible : Bool) -> Unit {
  m_text_view__set_cursor_visible.invoke_void_bool(self.0, visible)
}

///|
let m_text_view__set_custom_insertion_action_mode_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCustomInsertionActionModeCallback", b"(Landroid/view/ActionMode$Callback;)V",
  false,
)

///|
/// If provided, this ActionMode.Callback will be used to create the ActionMode when text insertion is initiated in this View.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCustomInsertionActionModeCallback(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] TextView::set_custom_insertion_action_mode_callback(
  self : TextView,
  action_mode_callback : T,
) -> Unit {
  m_text_view__set_custom_insertion_action_mode_callback.invoke_void_obj(
    self.0,
    action_mode_callback.as_action_mode_callback().as_jobject(),
  )
}

///|
let m_text_view__set_custom_selection_action_mode_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setCustomSelectionActionModeCallback", b"(Landroid/view/ActionMode$Callback;)V",
  false,
)

///|
/// If provided, this ActionMode.Callback will be used to create the ActionMode when text selection is initiated in this View.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCustomSelectionActionModeCallback(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] TextView::set_custom_selection_action_mode_callback(
  self : TextView,
  action_mode_callback : T,
) -> Unit {
  m_text_view__set_custom_selection_action_mode_callback.invoke_void_obj(
    self.0,
    action_mode_callback.as_action_mode_callback().as_jobject(),
  )
}

///|
let m_text_view__set_editable_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setEditableFactory", b"(Landroid/text/Editable$Factory;)V",
  false,
)

///|
/// Sets the Factory used to create new `Editable Editables`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEditableFactory(android.text.Editable.Factory)>
pub fn[T : @AndroidText.IsEditable_Factory] TextView::set_editable_factory(
  self : TextView,
  factory : T,
) -> Unit {
  m_text_view__set_editable_factory.invoke_void_obj(
    self.0,
    factory.as_editable_factory().as_jobject(),
  )
}

///|
let m_text_view__set_elegant_text_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setElegantTextHeight", b"(Z)V", false,
)

///|
/// Set the TextView's elegant height metrics flag.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setElegantTextHeight(boolean)>
pub fn TextView::set_elegant_text_height(
  self : TextView,
  elegant : Bool,
) -> Unit {
  m_text_view__set_elegant_text_height.invoke_void_bool(self.0, elegant)
}

///|
let m_text_view__set_ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setEllipsize", b"(Landroid/text/TextUtils$TruncateAt;)V",
  false,
)

///|
/// Causes words in the text that are longer than the view's width to be ellipsized instead of broken in the middle.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEllipsize(android.text.TextUtils.TruncateAt)>
pub fn[T : @AndroidText.IsTextUtils_TruncateAt] TextView::set_ellipsize(
  self : TextView,
  where_ : T,
) -> Unit {
  m_text_view__set_ellipsize.invoke_void_obj(
    self.0,
    where_.as_text_utils_truncate_at().as_jobject(),
  )
}

///|
let m_text_view__set_ems : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setEms", b"(I)V", false,
)

///|
/// Sets the width of the TextView to be exactly `ems` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEms(int)>
pub fn TextView::set_ems(self : TextView, ems : Int32) -> Unit {
  m_text_view__set_ems.invoke_void_i32(self.0, ems)
}

///|
let m_text_view__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setEnabled", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEnabled(boolean)>
pub fn TextView::set_enabled(self : TextView, enabled : Bool) -> Unit {
  m_text_view__set_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_text_view__set_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setError", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Sets the right-hand compound drawable of the TextView to the "error" icon and sets an error message that will be displayed in a popup when the TextView has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setError(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextView::set_error(
  self : TextView,
  error : T,
) -> Unit {
  m_text_view__set_error.invoke_void_obj(self.0, error.to_char_sequence())
}

///|
let m_text_view__set_error_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setError", b"(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the right-hand compound drawable of the TextView to the specified icon and sets an error message that will be displayed in a popup when the TextView has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setError(java.lang.CharSequence,%20android.graphics.drawable.Drawable)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidGraphicsDrawable.IsDrawable] TextView::set_error_drawable(
  self : TextView,
  error : T0,
  icon : T1,
) -> Unit {
  m_text_view__set_error_drawable.invoke_void_obj_obj(
    self.0,
    error.to_char_sequence(),
    icon.as_drawable().as_jobject(),
  )
}

///|
let m_text_view__set_extracted_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setExtractedText", b"(Landroid/view/inputmethod/ExtractedText;)V",
  false,
)

///|
/// Apply to this text view the given extracted text, as previously returned by `#extractText(ExtractedTextRequest, ExtractedText)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setExtractedText(android.view.inputmethod.ExtractedText)>
pub fn[T : @AndroidViewInputmethod.IsExtractedText] TextView::set_extracted_text(
  self : TextView,
  text : T,
) -> Unit {
  m_text_view__set_extracted_text.invoke_void_obj(
    self.0,
    text.as_extracted_text().as_jobject(),
  )
}

///|
let m_text_view__set_fallback_line_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setFallbackLineSpacing", b"(Z)V", false,
)

///|
/// Set whether to respect the ascent and descent of the fallback fonts that are used in displaying the text (which is needed to avoid text from consecutive lines running into each other).
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFallbackLineSpacing(boolean)>
pub fn TextView::set_fallback_line_spacing(
  self : TextView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_text_view__set_fallback_line_spacing.invoke_void_bool(self.0, enabled)
}

///|
pub fn TextView::set_fallback_line_spacing_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__set_filters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setFilters", b"([Landroid/text/InputFilter;)V", false,
)

///|
/// Sets the list of input filters that will be used if the buffer is Editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFilters(android.text.InputFilter[])>
pub fn TextView::set_filters(
  self : TextView,
  filters : @JniRuntime.JObjectArray[@AndroidText.InputFilter],
) -> Unit {
  m_text_view__set_filters.invoke_void_obj(self.0, filters.as_jobject())
}

///|
let m_text_view__set_first_baseline_to_top_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setFirstBaselineToTopHeight", b"(I)V", false,
)

///|
/// Updates the top padding of the TextView so that `firstBaselineToTopHeight` is the distance between the top of the TextView and first line's baseline.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFirstBaselineToTopHeight(int)>
pub fn TextView::set_first_baseline_to_top_height(
  self : TextView,
  first_baseline_to_top_height : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_text_view__set_first_baseline_to_top_height.invoke_void_i32(
    self.0,
    first_baseline_to_top_height,
  )
}

///|
pub fn TextView::set_first_baseline_to_top_height_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__set_focused_search_result_highlight_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setFocusedSearchResultHighlightColor", b"(I)V", false,
)

///|
/// Sets focused search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFocusedSearchResultHighlightColor(int)>
pub fn TextView::set_focused_search_result_highlight_color(
  self : TextView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_text_view__set_focused_search_result_highlight_color.invoke_void_i32(
    self.0,
    color,
  )
}

///|
pub fn TextView::set_focused_search_result_highlight_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__set_focused_search_result_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setFocusedSearchResultIndex", b"(I)V", false,
)

///|
/// Sets the focused search result index.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFocusedSearchResultIndex(int)>
pub fn TextView::set_focused_search_result_index(
  self : TextView,
  index : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_text_view__set_focused_search_result_index.invoke_void_i32(self.0, index)
}

///|
pub fn TextView::set_focused_search_result_index_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__set_font_feature_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setFontFeatureSettings", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets font feature settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFontFeatureSettings(java.lang.String)>
pub fn TextView::set_font_feature_settings(
  self : TextView,
  font_feature_settings : String?,
) -> Unit {
  let args = m_text_view__set_font_feature_settings.borrow_args(1)
  args.set_string_opt(0, font_feature_settings)
  m_text_view__set_font_feature_settings.invoke_void(self.0, args)
  args.drop_locals()
  m_text_view__set_font_feature_settings.release_args()
}

///|
let m_text_view__set_font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setFontVariationSettings", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Sets TrueType or OpenType font variation settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFontVariationSettings(java.lang.String)>
pub fn TextView::set_font_variation_settings(
  self : TextView,
  font_variation_settings : String?,
) -> Bool {
  let args = m_text_view__set_font_variation_settings.borrow_args(1)
  args.set_string_opt(0, font_variation_settings)
  let value = m_text_view__set_font_variation_settings.invoke_bool(self.0, args)
  args.drop_locals()
  m_text_view__set_font_variation_settings.release_args()
  value
}

///|
let m_text_view__set_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setFrame", b"(IIII)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFrame(int,%20int,%20int,%20int)>
pub fn TextView::set_frame(
  self : TextView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Bool {
  let args = m_text_view__set_frame.borrow_args(4)
  args.set_i32(0, l)
  args.set_i32(1, t)
  args.set_i32(2, r)
  args.set_i32(3, b)
  let value = m_text_view__set_frame.invoke_bool(self.0, args)
  m_text_view__set_frame.release_args()
  value
}

///|
let m_text_view__set_freezes_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setFreezesText", b"(Z)V", false,
)

///|
/// Control whether this text view saves its entire text contents when freezing to an icicle, in addition to dynamic state such as cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFreezesText(boolean)>
pub fn TextView::set_freezes_text(self : TextView, freezes_text : Bool) -> Unit {
  m_text_view__set_freezes_text.invoke_void_bool(self.0, freezes_text)
}

///|
let m_text_view__set_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setGravity", b"(I)V", false,
)

///|
/// Sets the horizontal alignment of the text and the vertical gravity that will be used when there is extra space in the TextView beyond what is required for the text itself.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setGravity(int)>
pub fn TextView::set_gravity(self : TextView, gravity : Int32) -> Unit {
  m_text_view__set_gravity.invoke_void_i32(self.0, gravity)
}

///|
let m_text_view__set_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setHeight", b"(I)V", false,
)

///|
/// Sets the height of the TextView to be exactly pixels tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHeight(int)>
pub fn TextView::set_height(self : TextView, pixels : Int32) -> Unit {
  m_text_view__set_height.invoke_void_i32(self.0, pixels)
}

///|
let m_text_view__set_highlight_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setHighlightColor", b"(I)V", false,
)

///|
/// Sets the color used to display the selection highlight.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHighlightColor(int)>
pub fn TextView::set_highlight_color(self : TextView, color : Int32) -> Unit {
  m_text_view__set_highlight_color.invoke_void_i32(self.0, color)
}

///|
let m_text_view__set_highlights : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setHighlights", b"(Landroid/text/Highlights;)V",
  false,
)

///|
/// Set Highlights
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHighlights(android.text.Highlights)>
pub fn[T : @AndroidText.IsHighlights] TextView::set_highlights(
  self : TextView,
  highlights : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match highlights {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_highlights().as_jobject()
  }
  m_text_view__set_highlights.invoke_void_obj(self.0, held0)
}

///|
pub fn TextView::set_highlights_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__set_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setHint", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Sets the text to be displayed when the text of the TextView is empty.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHint(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextView::set_hint(
  self : TextView,
  hint : T,
) -> Unit {
  m_text_view__set_hint.invoke_void_obj(self.0, hint.to_char_sequence())
}

///|
let m_text_view__set_hint_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setHint", b"(I)V", false,
)

///|
/// Sets the text to be displayed when the text of the TextView is empty, from a resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHint(int)>
pub fn TextView::set_hint_int(self : TextView, resid : Int32) -> Unit {
  m_text_view__set_hint_int.invoke_void_i32(self.0, resid)
}

///|
let m_text_view__set_hint_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setHintTextColor", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Sets the color of the hint text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHintTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextView::set_hint_text_color(
  self : TextView,
  colors : T,
) -> Unit {
  m_text_view__set_hint_text_color.invoke_void_obj(
    self.0,
    colors.as_color_state_list().as_jobject(),
  )
}

///|
let m_text_view__set_hint_text_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setHintTextColor", b"(I)V", false,
)

///|
/// Sets the color of the hint text for all the states (disabled, focussed, selected...) of this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHintTextColor(int)>
pub fn TextView::set_hint_text_color_int(
  self : TextView,
  color : Int32,
) -> Unit {
  m_text_view__set_hint_text_color_int.invoke_void_i32(self.0, color)
}

///|
let m_text_view__set_horizontally_scrolling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setHorizontallyScrolling", b"(Z)V", false,
)

///|
/// Sets whether the text should be allowed to be wider than the View is.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHorizontallyScrolling(boolean)>
pub fn TextView::set_horizontally_scrolling(
  self : TextView,
  whether : Bool,
) -> Unit {
  m_text_view__set_horizontally_scrolling.invoke_void_bool(self.0, whether)
}

///|
let m_text_view__set_hyphenation_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setHyphenationFrequency", b"(I)V", false,
)

///|
/// Sets the frequency of automatic hyphenation to use when determining word breaks.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHyphenationFrequency(int)>
pub fn TextView::set_hyphenation_frequency(
  self : TextView,
  hyphenation_frequency : Int32,
) -> Unit {
  m_text_view__set_hyphenation_frequency.invoke_void_i32(
    self.0,
    hyphenation_frequency,
  )
}

///|
let m_text_view__set_ime_action_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setImeActionLabel", b"(Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Change the custom IME action associated with the text view, which will be reported to an IME with `EditorInfo#actionLabel` and `EditorInfo#actionId` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeActionLabel(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextView::set_ime_action_label(
  self : TextView,
  label : T,
  action_id : Int32,
) -> Unit {
  m_text_view__set_ime_action_label.invoke_void_obj_i32(
    self.0,
    label.to_char_sequence(),
    action_id,
  )
}

///|
let m_text_view__set_ime_hint_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setImeHintLocales", b"(Landroid/os/LocaleList;)V",
  false,
)

///|
/// Change "hint" locales associated with the text view, which will be reported to an IME with `EditorInfo#hintLocales` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeHintLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] TextView::set_ime_hint_locales(
  self : TextView,
  hint_locales : T?,
) -> Unit {
  let held0 = match hint_locales {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale_list().as_jobject()
  }
  m_text_view__set_ime_hint_locales.invoke_void_obj(self.0, held0)
}

///|
let m_text_view__set_ime_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setImeOptions", b"(I)V", false,
)

///|
/// Change the editor type integer associated with the text view, which is reported to an Input Method Editor (IME) with `EditorInfo#imeOptions` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeOptions(int)>
pub fn TextView::set_ime_options(self : TextView, ime_options : Int32) -> Unit {
  m_text_view__set_ime_options.invoke_void_i32(self.0, ime_options)
}

///|
let m_text_view__set_include_font_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setIncludeFontPadding", b"(Z)V", false,
)

///|
/// Set whether the TextView includes extra top and bottom padding to make room for accents that go above the normal ascent and descent.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setIncludeFontPadding(boolean)>
pub fn TextView::set_include_font_padding(
  self : TextView,
  includepad : Bool,
) -> Unit {
  m_text_view__set_include_font_padding.invoke_void_bool(self.0, includepad)
}

///|
let m_text_view__set_input_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setInputExtras", b"(I)V", false,
)

///|
/// Set the extra input data of the text, which is the `EditorInfo#extras TextBoxAttribute.extras` Bundle that will be filled in when creating an input connection.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setInputExtras(int)>
pub fn TextView::set_input_extras(
  self : TextView,
  xml_res_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_text_view__set_input_extras.invoke_void_i32(self.0, xml_res_id)
  @JniRuntime.check_jni()
}

///|
let m_text_view__set_input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setInputType", b"(I)V", false,
)

///|
/// Set the type of the content with a constant as defined for `EditorInfo#inputType`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setInputType(int)>
pub fn TextView::set_input_type(self : TextView, type_ : Int32) -> Unit {
  m_text_view__set_input_type.invoke_void_i32(self.0, type_)
}

///|
let m_text_view__set_justification_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setJustificationMode", b"(I)V", false,
)

///|
/// Set justification mode.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setJustificationMode(int)>
pub fn TextView::set_justification_mode(
  self : TextView,
  justification_mode : Int32,
) -> Unit {
  m_text_view__set_justification_mode.invoke_void_i32(
    self.0,
    justification_mode,
  )
}

///|
let m_text_view__set_key_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setKeyListener", b"(Landroid/text/method/KeyListener;)V",
  false,
)

///|
/// Sets the key listener to be used with this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setKeyListener(android.text.method.KeyListener)>
pub fn TextView::set_key_listener(
  self : TextView,
  input : @JniRuntime.JObject,
) -> Unit {
  m_text_view__set_key_listener.invoke_void_obj(self.0, input.as_jobject())
}

///|
let m_text_view__set_last_baseline_to_bottom_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLastBaselineToBottomHeight", b"(I)V", false,
)

///|
/// Updates the bottom padding of the TextView so that `lastBaselineToBottomHeight` is the distance between the bottom of the TextView and the last line's baseline.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLastBaselineToBottomHeight(int)>
pub fn TextView::set_last_baseline_to_bottom_height(
  self : TextView,
  last_baseline_to_bottom_height : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_text_view__set_last_baseline_to_bottom_height.invoke_void_i32(
    self.0,
    last_baseline_to_bottom_height,
  )
}

///|
pub fn TextView::set_last_baseline_to_bottom_height_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__set_letter_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLetterSpacing", b"(F)V", false,
)

///|
/// Sets text letter-spacing in em units.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLetterSpacing(float)>
pub fn TextView::set_letter_spacing(
  self : TextView,
  letter_spacing : Float,
) -> Unit {
  m_text_view__set_letter_spacing.invoke_void_f32(self.0, letter_spacing)
}

///|
let m_text_view__set_line_break_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLineBreakStyle", b"(I)V", false,
)

///|
/// Sets the line-break style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineBreakStyle(int)>
pub fn TextView::set_line_break_style(
  self : TextView,
  line_break_style : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_text_view__set_line_break_style.invoke_void_i32(self.0, line_break_style)
}

///|
pub fn TextView::set_line_break_style_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_view__set_line_break_word_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLineBreakWordStyle", b"(I)V", false,
)

///|
/// Sets the line-break word style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineBreakWordStyle(int)>
pub fn TextView::set_line_break_word_style(
  self : TextView,
  line_break_word_style : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_text_view__set_line_break_word_style.invoke_void_i32(
    self.0,
    line_break_word_style,
  )
}

///|
pub fn TextView::set_line_break_word_style_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_view__set_line_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLineHeight", b"(I)V", false,
)

///|
/// Sets an explicit line height for this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineHeight(int)>
pub fn TextView::set_line_height(
  self : TextView,
  line_height : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_text_view__set_line_height.invoke_void_i32(self.0, line_height)
}

///|
pub fn TextView::set_line_height_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__set_line_height_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLineHeight", b"(IF)V", false,
)

///|
/// Sets an explicit line height to a given unit and value for this TextView.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineHeight(int,%20float)>
pub fn TextView::set_line_height_float(
  self : TextView,
  unit : Int32,
  line_height : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_text_view__set_line_height_float.invoke_void_i32_f32(
    self.0,
    unit,
    line_height,
  )
}

///|
pub fn TextView::set_line_height_float_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__set_line_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLineSpacing", b"(FF)V", false,
)

///|
/// Sets line spacing for this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineSpacing(float,%20float)>
pub fn TextView::set_line_spacing(
  self : TextView,
  add : Float,
  mult : Float,
) -> Unit {
  m_text_view__set_line_spacing.invoke_void_f32_f32(self.0, add, mult)
}

///|
let m_text_view__set_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLines", b"(I)V", false,
)

///|
/// Sets the height of the TextView to be exactly `lines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLines(int)>
pub fn TextView::set_lines(self : TextView, lines : Int32) -> Unit {
  m_text_view__set_lines.invoke_void_i32(self.0, lines)
}

///|
let m_text_view__set_link_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLinkTextColor", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Sets the color of links in the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinkTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextView::set_link_text_color(
  self : TextView,
  colors : T,
) -> Unit {
  m_text_view__set_link_text_color.invoke_void_obj(
    self.0,
    colors.as_color_state_list().as_jobject(),
  )
}

///|
let m_text_view__set_link_text_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLinkTextColor", b"(I)V", false,
)

///|
/// Sets the color of links in the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinkTextColor(int)>
pub fn TextView::set_link_text_color_int(
  self : TextView,
  color : Int32,
) -> Unit {
  m_text_view__set_link_text_color_int.invoke_void_i32(self.0, color)
}

///|
let m_text_view__set_links_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLinksClickable", b"(Z)V", false,
)

///|
/// Sets whether the movement method will automatically be set to `LinkMovementMethod` if `#setAutoLinkMask` has been set to nonzero and links are detected in `#setText`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinksClickable(boolean)>
pub fn TextView::set_links_clickable(self : TextView, whether : Bool) -> Unit {
  m_text_view__set_links_clickable.invoke_void_bool(self.0, whether)
}

///|
let m_text_view__set_locale_preferred_line_height_for_minimum_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setLocalePreferredLineHeightForMinimumUsed", b"(Z)V",
  false,
)

///|
/// Set true if the locale preferred line height is used for the minimum line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLocalePreferredLineHeightForMinimumUsed(boolean)>
pub fn TextView::set_locale_preferred_line_height_for_minimum_used(
  self : TextView,
  flag : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_text_view__set_locale_preferred_line_height_for_minimum_used.invoke_void_bool(
    self.0,
    flag,
  )
}

///|
pub fn TextView::set_locale_preferred_line_height_for_minimum_used_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_text_view__set_marquee_repeat_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMarqueeRepeatLimit", b"(I)V", false,
)

///|
/// Sets how many times to repeat the marquee animation.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMarqueeRepeatLimit(int)>
pub fn TextView::set_marquee_repeat_limit(
  self : TextView,
  marquee_limit : Int32,
) -> Unit {
  m_text_view__set_marquee_repeat_limit.invoke_void_i32(self.0, marquee_limit)
}

///|
let m_text_view__set_max_ems : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMaxEms", b"(I)V", false,
)

///|
/// Sets the width of the TextView to be at most `maxEms` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxEms(int)>
pub fn TextView::set_max_ems(self : TextView, max_ems : Int32) -> Unit {
  m_text_view__set_max_ems.invoke_void_i32(self.0, max_ems)
}

///|
let m_text_view__set_max_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMaxHeight", b"(I)V", false,
)

///|
/// Sets the height of the TextView to be at most `maxPixels` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxHeight(int)>
pub fn TextView::set_max_height(self : TextView, max_pixels : Int32) -> Unit {
  m_text_view__set_max_height.invoke_void_i32(self.0, max_pixels)
}

///|
let m_text_view__set_max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMaxLines", b"(I)V", false,
)

///|
/// Sets the height of the TextView to be at most `maxLines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxLines(int)>
pub fn TextView::set_max_lines(self : TextView, max_lines : Int32) -> Unit {
  m_text_view__set_max_lines.invoke_void_i32(self.0, max_lines)
}

///|
let m_text_view__set_max_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMaxWidth", b"(I)V", false,
)

///|
/// Sets the width of the TextView to be at most `maxPixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxWidth(int)>
pub fn TextView::set_max_width(self : TextView, max_pixels : Int32) -> Unit {
  m_text_view__set_max_width.invoke_void_i32(self.0, max_pixels)
}

///|
let m_text_view__set_min_ems : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMinEms", b"(I)V", false,
)

///|
/// Sets the width of the TextView to be at least `minEms` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinEms(int)>
pub fn TextView::set_min_ems(self : TextView, min_ems : Int32) -> Unit {
  m_text_view__set_min_ems.invoke_void_i32(self.0, min_ems)
}

///|
let m_text_view__set_min_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMinHeight", b"(I)V", false,
)

///|
/// Sets the height of the TextView to be at least `minPixels` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinHeight(int)>
pub fn TextView::set_min_height(self : TextView, min_pixels : Int32) -> Unit {
  m_text_view__set_min_height.invoke_void_i32(self.0, min_pixels)
}

///|
let m_text_view__set_min_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMinLines", b"(I)V", false,
)

///|
/// Sets the height of the TextView to be at least `minLines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinLines(int)>
pub fn TextView::set_min_lines(self : TextView, min_lines : Int32) -> Unit {
  m_text_view__set_min_lines.invoke_void_i32(self.0, min_lines)
}

///|
let m_text_view__set_min_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMinWidth", b"(I)V", false,
)

///|
/// Sets the width of the TextView to be at least `minPixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinWidth(int)>
pub fn TextView::set_min_width(self : TextView, min_pixels : Int32) -> Unit {
  m_text_view__set_min_width.invoke_void_i32(self.0, min_pixels)
}

///|
let m_text_view__set_minimum_font_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMinimumFontMetrics", b"(Landroid/graphics/Paint$FontMetrics;)V",
  false,
)

///|
/// Set the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinimumFontMetrics(android.graphics.Paint.FontMetrics)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetrics] TextView::set_minimum_font_metrics(
  self : TextView,
  minimum_font_metrics : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match minimum_font_metrics {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint_font_metrics().as_jobject()
  }
  m_text_view__set_minimum_font_metrics.invoke_void_obj(self.0, held0)
}

///|
pub fn TextView::set_minimum_font_metrics_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_text_view__set_movement_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setMovementMethod", b"(Landroid/text/method/MovementMethod;)V",
  false,
)

///|
/// Sets the `android.text.method.MovementMethod` for handling arrow key movement for this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMovementMethod(android.text.method.MovementMethod)>
pub fn TextView::set_movement_method(
  self : TextView,
  movement : @JniRuntime.JObject,
) -> Unit {
  m_text_view__set_movement_method.invoke_void_obj(
    self.0,
    movement.as_jobject(),
  )
}

///|
let m_text_view__set_on_editor_action_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setOnEditorActionListener", b"(Landroid/widget/TextView$OnEditorActionListener;)V",
  false,
)

///|
/// Set a special listener to be called when an action is performed on the text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setOnEditorActionListener(android.widget.TextView.OnEditorActionListener)>
pub fn[T : IsTextView_OnEditorActionListener] TextView::set_on_editor_action_listener(
  self : TextView,
  l : T,
) -> Unit {
  m_text_view__set_on_editor_action_listener.invoke_void_obj(
    self.0,
    l.as_text_view_on_editor_action_listener().as_jobject(),
  )
}

///|
let m_text_view__set_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setPadding", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPadding(int,%20int,%20int,%20int)>
pub fn TextView::set_padding(
  self : TextView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_text_view__set_padding.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_text_view__set_padding_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setPaddingRelative", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn TextView::set_padding_relative(
  self : TextView,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  m_text_view__set_padding_relative.invoke_void_i32_i32_i32_i32(
    self.0,
    start,
    top,
    end,
    bottom,
  )
}

///|
let m_text_view__set_paint_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setPaintFlags", b"(I)V", false,
)

///|
/// Sets flags on the Paint being used to display the text and reflows the text if they are different from the old flags.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPaintFlags(int)>
pub fn TextView::set_paint_flags(self : TextView, flags : Int32) -> Unit {
  m_text_view__set_paint_flags.invoke_void_i32(self.0, flags)
}

///|
let m_text_view__set_private_ime_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setPrivateImeOptions", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Set the private content type of the text, which is the `EditorInfo#privateImeOptions EditorInfo.privateImeOptions` field that will be filled in when creating an input connection.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPrivateImeOptions(java.lang.String)>
pub fn TextView::set_private_ime_options(
  self : TextView,
  type_ : String,
) -> Unit {
  let args = m_text_view__set_private_ime_options.borrow_args(1)
  args.set_string(0, type_)
  m_text_view__set_private_ime_options.invoke_void(self.0, args)
  args.drop_locals()
  m_text_view__set_private_ime_options.release_args()
}

///|
let m_text_view__set_raw_input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setRawInputType", b"(I)V", false,
)

///|
/// Directly change the content type integer of the text view, without modifying any other state.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setRawInputType(int)>
pub fn TextView::set_raw_input_type(self : TextView, type_ : Int32) -> Unit {
  m_text_view__set_raw_input_type.invoke_void_i32(self.0, type_)
}

///|
let m_text_view__set_scroller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setScroller", b"(Landroid/widget/Scroller;)V", false,
)

///|
/// Sets the Scroller used for producing a scrolling animation
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setScroller(android.widget.Scroller)>
pub fn[T : IsScroller] TextView::set_scroller(self : TextView, s : T) -> Unit {
  m_text_view__set_scroller.invoke_void_obj(
    self.0,
    s.as_scroller().as_jobject(),
  )
}

///|
let m_text_view__set_search_result_highlight_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setSearchResultHighlightColor", b"(I)V", false,
)

///|
/// Sets the search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSearchResultHighlightColor(int)>
pub fn TextView::set_search_result_highlight_color(
  self : TextView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_text_view__set_search_result_highlight_color.invoke_void_i32(self.0, color)
}

///|
pub fn TextView::set_search_result_highlight_color_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__set_search_result_highlights : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setSearchResultHighlights", b"([I)V", false,
)

///|
/// Sets the search result ranges with flatten range representation.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSearchResultHighlights(int[])>
pub fn TextView::set_search_result_highlights(
  self : TextView,
  ranges : @JniRuntime.JIntArray?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match ranges {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_text_view__set_search_result_highlights.invoke_void_obj(self.0, held0)
}

///|
pub fn TextView::set_search_result_highlights_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_text_view__set_select_all_on_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setSelectAllOnFocus", b"(Z)V", false,
)

///|
/// Set the TextView so that when it takes focus, all the text is selected.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSelectAllOnFocus(boolean)>
pub fn TextView::set_select_all_on_focus(
  self : TextView,
  select_all_on_focus : Bool,
) -> Unit {
  m_text_view__set_select_all_on_focus.invoke_void_bool(
    self.0,
    select_all_on_focus,
  )
}

///|
let m_text_view__set_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setSelected", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSelected(boolean)>
pub fn TextView::set_selected(self : TextView, selected : Bool) -> Unit {
  m_text_view__set_selected.invoke_void_bool(self.0, selected)
}

///|
let m_text_view__set_shadow_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setShadowLayer", b"(FFFI)V", false,
)

///|
/// Gives the text a shadow of the specified blur radius and color, the specified distance from its drawn position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShadowLayer(float,%20float,%20float,%20int)>
pub fn TextView::set_shadow_layer(
  self : TextView,
  radius : Float,
  dx : Float,
  dy : Float,
  color : Int32,
) -> Unit {
  let args = m_text_view__set_shadow_layer.borrow_args(4)
  args.set_f32(0, radius)
  args.set_f32(1, dx)
  args.set_f32(2, dy)
  args.set_i32(3, color)
  m_text_view__set_shadow_layer.invoke_void(self.0, args)
  m_text_view__set_shadow_layer.release_args()
}

///|
let m_text_view__set_shift_drawing_offset_for_start_overhang : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setShiftDrawingOffsetForStartOverhang", b"(Z)V",
  false,
)

///|
/// Set true for shifting the drawing x offset for showing overhang at the start position.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShiftDrawingOffsetForStartOverhang(boolean)>
pub fn TextView::set_shift_drawing_offset_for_start_overhang(
  self : TextView,
  shift_drawing_offset_for_start_overhang : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_text_view__set_shift_drawing_offset_for_start_overhang.invoke_void_bool(
    self.0,
    shift_drawing_offset_for_start_overhang,
  )
}

///|
pub fn TextView::set_shift_drawing_offset_for_start_overhang_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_text_view__set_show_soft_input_on_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setShowSoftInputOnFocus", b"(Z)V", false,
)

///|
/// Sets whether the soft input method will be made visible when this TextView gets focused.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShowSoftInputOnFocus(boolean)>
pub fn TextView::set_show_soft_input_on_focus(
  self : TextView,
  show : Bool,
) -> Unit {
  m_text_view__set_show_soft_input_on_focus.invoke_void_bool(self.0, show)
}

///|
let m_text_view__set_single_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setSingleLine", b"()V", false,
)

///|
/// Sets the properties of this field (lines, horizontally scrolling, transformation method) to be for a single-line input.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSingleLine()>
pub fn TextView::set_single_line(self : TextView) -> Unit {
  m_text_view__set_single_line.invoke_void_0(self.0)
}

///|
let m_text_view__set_single_line_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setSingleLine", b"(Z)V", false,
)

///|
/// If true, sets the properties of this field (number of lines, horizontally scrolling, transformation method) to be for a single-line input; if false, restores these to the default conditions.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSingleLine(boolean)>
pub fn TextView::set_single_line_bool(
  self : TextView,
  single_line : Bool,
) -> Unit {
  m_text_view__set_single_line_bool.invoke_void_bool(self.0, single_line)
}

///|
let m_text_view__set_spannable_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setSpannableFactory", b"(Landroid/text/Spannable$Factory;)V",
  false,
)

///|
/// Sets the Factory used to create new `Spannable Spannables`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSpannableFactory(android.text.Spannable.Factory)>
pub fn[T : @AndroidText.IsSpannable_Factory] TextView::set_spannable_factory(
  self : TextView,
  factory : T,
) -> Unit {
  m_text_view__set_spannable_factory.invoke_void_obj(
    self.0,
    factory.as_spannable_factory().as_jobject(),
  )
}

///|
let m_text_view__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setText", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Sets the text to be displayed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextView::set_text(
  self : TextView,
  text : T,
) -> Unit {
  m_text_view__set_text.invoke_void_obj(self.0, text.to_char_sequence())
}

///|
let m_text_view__set_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextAppearance", b"(I)V", false,
)

///|
/// Sets the text appearance from the specified style resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextAppearance(int)>
pub fn TextView::set_text_appearance(self : TextView, res_id : Int32) -> Unit {
  m_text_view__set_text_appearance.invoke_void_i32(self.0, res_id)
}

///|
let m_text_view__set_text_appearance_context_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextAppearance", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Sets the text color, size, style, hint color, and highlight color from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextAppearance(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] TextView::set_text_appearance_context_int(
  self : TextView,
  context : T,
  res_id : Int32,
) -> Unit {
  m_text_view__set_text_appearance_context_int.invoke_void_obj_i32(
    self.0,
    context.as_context().as_jobject(),
    res_id,
  )
}

///|
let m_text_view__set_text_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setText", b"([CII)V", false,
)

///|
/// Sets the TextView to display the specified slice of the specified char array.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(char[],%20int,%20int)>
pub fn TextView::set_text_array_char_int_int(
  self : TextView,
  text : @JniRuntime.JCharArray,
  start : Int32,
  len : Int32,
) -> Unit {
  m_text_view__set_text_array_char_int_int.invoke_void_obj_i32_i32(
    self.0,
    text.as_jobject(),
    start,
    len,
  )
}

///|
let m_text_view__set_text_buffer_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setText", b"(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V",
  false,
)

///|
/// Sets the text to be displayed and the `android.widget.TextView.BufferType`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(java.lang.CharSequence,%20android.widget.TextView.BufferType)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextView_BufferType] TextView::set_text_buffer_type(
  self : TextView,
  text : T0,
  type_ : T1,
) -> Unit {
  m_text_view__set_text_buffer_type.invoke_void_obj_obj(
    self.0,
    text.to_char_sequence(),
    type_.as_text_view_buffer_type().as_jobject(),
  )
}

///|
let m_text_view__set_text_classifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextClassifier", b"(Landroid/view/textclassifier/TextClassifier;)V",
  false,
)

///|
/// Sets the `TextClassifier` for this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextClassifier(android.view.textclassifier.TextClassifier)>
pub fn[T : @AndroidViewTextclassifier.IsTextClassifier] TextView::set_text_classifier(
  self : TextView,
  text_classifier : T?,
) -> Unit {
  let held0 = match text_classifier {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_classifier().as_jobject()
  }
  m_text_view__set_text_classifier.invoke_void_obj(self.0, held0)
}

///|
let m_text_view__set_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextColor", b"(I)V", false,
)

///|
/// Sets the text color for all the states (normal, selected, focused) to be this color.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextColor(int)>
pub fn TextView::set_text_color(self : TextView, color : Int32) -> Unit {
  m_text_view__set_text_color.invoke_void_i32(self.0, color)
}

///|
let m_text_view__set_text_color_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextColor", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Sets the text color.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextView::set_text_color_color_state_list(
  self : TextView,
  colors : T,
) -> Unit {
  m_text_view__set_text_color_color_state_list.invoke_void_obj(
    self.0,
    colors.as_color_state_list().as_jobject(),
  )
}

///|
let m_text_view__set_text_cursor_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextCursorDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextCursorDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_text_cursor_drawable(
  self : TextView,
  text_cursor_drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match text_cursor_drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_text_view__set_text_cursor_drawable.invoke_void_obj(self.0, held0)
}

///|
pub fn TextView::set_text_cursor_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__set_text_cursor_drawable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextCursorDrawable", b"(I)V", false,
)

///|
/// Sets the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextCursorDrawable(int)>
pub fn TextView::set_text_cursor_drawable_int(
  self : TextView,
  text_cursor_drawable : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_text_view__set_text_cursor_drawable_int.invoke_void_i32(
    self.0,
    text_cursor_drawable,
  )
}

///|
pub fn TextView::set_text_cursor_drawable_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__set_text_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setText", b"(I)V", false,
)

///|
/// Sets the text to be displayed using a string resource identifier.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(int)>
pub fn TextView::set_text_int(self : TextView, resid : Int32) -> Unit {
  m_text_view__set_text_int.invoke_void_i32(self.0, resid)
}

///|
let m_text_view__set_text_int_buffer_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setText", b"(ILandroid/widget/TextView$BufferType;)V",
  false,
)

///|
/// Sets the text to be displayed using a string resource identifier and the `android.widget.TextView.BufferType`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(int,%20android.widget.TextView.BufferType)>
pub fn[T : IsTextView_BufferType] TextView::set_text_int_buffer_type(
  self : TextView,
  resid : Int32,
  type_ : T,
) -> Unit {
  m_text_view__set_text_int_buffer_type.invoke_void_i32_obj(
    self.0,
    resid,
    type_.as_text_view_buffer_type().as_jobject(),
  )
}

///|
let m_text_view__set_text_is_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextIsSelectable", b"(Z)V", false,
)

///|
/// Sets whether the content of this view is selectable by the user.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextIsSelectable(boolean)>
pub fn TextView::set_text_is_selectable(
  self : TextView,
  selectable : Bool,
) -> Unit {
  m_text_view__set_text_is_selectable.invoke_void_bool(self.0, selectable)
}

///|
let m_text_view__set_text_keep_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextKeepState", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the text to be displayed but retains the cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextKeepState(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextView::set_text_keep_state(
  self : TextView,
  text : T,
) -> Unit {
  m_text_view__set_text_keep_state.invoke_void_obj(
    self.0,
    text.to_char_sequence(),
  )
}

///|
let m_text_view__set_text_keep_state_buffer_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextKeepState", b"(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V",
  false,
)

///|
/// Sets the text to be displayed and the `android.widget.TextView.BufferType` but retains the cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextKeepState(java.lang.CharSequence,%20android.widget.TextView.BufferType)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextView_BufferType] TextView::set_text_keep_state_buffer_type(
  self : TextView,
  text : T0,
  type_ : T1,
) -> Unit {
  m_text_view__set_text_keep_state_buffer_type.invoke_void_obj_obj(
    self.0,
    text.to_char_sequence(),
    type_.as_text_view_buffer_type().as_jobject(),
  )
}

///|
let m_text_view__set_text_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextLocale", b"(Ljava/util/Locale;)V", false,
)

///|
/// Set the default `Locale` of the text in this TextView to a one-member `LocaleList` containing just the given Locale.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] TextView::set_text_locale(
  self : TextView,
  locale : T,
) -> Unit {
  m_text_view__set_text_locale.invoke_void_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
}

///|
let m_text_view__set_text_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextLocales", b"(Landroid/os/LocaleList;)V", false,
)

///|
/// Set the default `LocaleList` of the text in this TextView to the given value.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] TextView::set_text_locales(
  self : TextView,
  locales : T,
) -> Unit {
  m_text_view__set_text_locales.invoke_void_obj(
    self.0,
    locales.as_locale_list().as_jobject(),
  )
}

///|
let m_text_view__set_text_metrics_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextMetricsParams", b"(Landroid/text/PrecomputedText$Params;)V",
  false,
)

///|
/// Apply the text layout parameter.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextMetricsParams(android.text.PrecomputedText.Params)>
pub fn[T : @AndroidText.IsPrecomputedText_Params] TextView::set_text_metrics_params(
  self : TextView,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_text_view__set_text_metrics_params.invoke_void_obj(
    self.0,
    params.as_precomputed_text_params().as_jobject(),
  )
}

///|
pub fn TextView::set_text_metrics_params_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__set_text_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextScaleX", b"(F)V", false,
)

///|
/// Sets the horizontal scale factor for text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextScaleX(float)>
pub fn TextView::set_text_scale_x(self : TextView, size : Float) -> Unit {
  m_text_view__set_text_scale_x.invoke_void_f32(self.0, size)
}

///|
let m_text_view__set_text_select_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextSelectHandle", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandle(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_text_select_handle(
  self : TextView,
  text_select_handle : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_text_view__set_text_select_handle.invoke_void_obj(
    self.0,
    text_select_handle.as_drawable().as_jobject(),
  )
}

///|
pub fn TextView::set_text_select_handle_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__set_text_select_handle_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextSelectHandle", b"(I)V", false,
)

///|
/// Sets the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandle(int)>
pub fn TextView::set_text_select_handle_int(
  self : TextView,
  text_select_handle : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_text_view__set_text_select_handle_int.invoke_void_i32(
    self.0,
    text_select_handle,
  )
}

///|
pub fn TextView::set_text_select_handle_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__set_text_select_handle_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextSelectHandleLeft", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleLeft(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_text_select_handle_left(
  self : TextView,
  text_select_handle_left : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_text_view__set_text_select_handle_left.invoke_void_obj(
    self.0,
    text_select_handle_left.as_drawable().as_jobject(),
  )
}

///|
pub fn TextView::set_text_select_handle_left_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__set_text_select_handle_left_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextSelectHandleLeft", b"(I)V", false,
)

///|
/// Sets the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleLeft(int)>
pub fn TextView::set_text_select_handle_left_int(
  self : TextView,
  text_select_handle_left : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_text_view__set_text_select_handle_left_int.invoke_void_i32(
    self.0,
    text_select_handle_left,
  )
}

///|
pub fn TextView::set_text_select_handle_left_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__set_text_select_handle_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextSelectHandleRight", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleRight(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_text_select_handle_right(
  self : TextView,
  text_select_handle_right : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_text_view__set_text_select_handle_right.invoke_void_obj(
    self.0,
    text_select_handle_right.as_drawable().as_jobject(),
  )
}

///|
pub fn TextView::set_text_select_handle_right_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__set_text_select_handle_right_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextSelectHandleRight", b"(I)V", false,
)

///|
/// Sets the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleRight(int)>
pub fn TextView::set_text_select_handle_right_int(
  self : TextView,
  text_select_handle_right : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_text_view__set_text_select_handle_right_int.invoke_void_i32(
    self.0,
    text_select_handle_right,
  )
}

///|
pub fn TextView::set_text_select_handle_right_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__set_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextSize", b"(F)V", false,
)

///|
/// Set the default text size to the given value, interpreted as "scaled pixel" units.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSize(float)>
pub fn TextView::set_text_size(self : TextView, size : Float) -> Unit {
  m_text_view__set_text_size.invoke_void_f32(self.0, size)
}

///|
let m_text_view__set_text_size_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTextSize", b"(IF)V", false,
)

///|
/// Set the default text size to a given unit and value.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSize(int,%20float)>
pub fn TextView::set_text_size_int_float(
  self : TextView,
  unit : Int32,
  size : Float,
) -> Unit {
  m_text_view__set_text_size_int_float.invoke_void_i32_f32(self.0, unit, size)
}

///|
let m_text_view__set_transformation_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTransformationMethod", b"(Landroid/text/method/TransformationMethod;)V",
  false,
)

///|
/// Sets the transformation that is applied to the text that this TextView is displaying.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTransformationMethod(android.text.method.TransformationMethod)>
pub fn TextView::set_transformation_method(
  self : TextView,
  method_ : @JniRuntime.JObject,
) -> Unit {
  m_text_view__set_transformation_method.invoke_void_obj(
    self.0,
    method_.as_jobject(),
  )
}

///|
let m_text_view__set_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTypeface", b"(Landroid/graphics/Typeface;)V",
  false,
)

///|
/// Sets the typeface and style in which the text should be displayed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] TextView::set_typeface(
  self : TextView,
  tf : T?,
) -> Unit {
  let held0 = match tf {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  m_text_view__set_typeface.invoke_void_obj(self.0, held0)
}

///|
let m_text_view__set_typeface_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setTypeface", b"(Landroid/graphics/Typeface;I)V",
  false,
)

///|
/// Sets the typeface and style in which the text should be displayed, and turns on the fake bold and italic bits in the Paint if the Typeface that you provided does not have all the bits
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTypeface(android.graphics.Typeface,%20int)>
pub fn[T : @AndroidGraphics.IsTypeface] TextView::set_typeface_int(
  self : TextView,
  tf : T?,
  style : Int32,
) -> Unit {
  let held0 = match tf {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typeface().as_jobject()
  }
  m_text_view__set_typeface_int.invoke_void_obj_i32(self.0, held0, style)
}

///|
let m_text_view__set_use_bounds_for_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setUseBoundsForWidth", b"(Z)V", false,
)

///|
/// Set true for using width of bounding box as a source of automatic line breaking and drawing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setUseBoundsForWidth(boolean)>
pub fn TextView::set_use_bounds_for_width(
  self : TextView,
  use_bounds_for_width : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_text_view__set_use_bounds_for_width.invoke_void_bool(
    self.0,
    use_bounds_for_width,
  )
}

///|
pub fn TextView::set_use_bounds_for_width_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_text_view__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"setWidth", b"(I)V", false,
)

///|
/// Sets the width of the TextView to be exactly `pixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setWidth(int)>
pub fn TextView::set_width(self : TextView, pixels : Int32) -> Unit {
  m_text_view__set_width.invoke_void_i32(self.0, pixels)
}

///|
let m_text_view__shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getShadowColor", b"()I", false,
)

///|
/// Gets the color of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowColor()>
pub fn TextView::shadow_color(self : TextView) -> Int32 {
  let value = m_text_view__shadow_color.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__shadow_dx : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getShadowDx", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowDx()>
pub fn TextView::shadow_dx(self : TextView) -> Float {
  let value = m_text_view__shadow_dx.invoke_f32_0(self.0)
  value
}

///|
let m_text_view__shadow_dy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getShadowDy", b"()F", false,
)

///|
/// Gets the vertical offset of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowDy()>
pub fn TextView::shadow_dy(self : TextView) -> Float {
  let value = m_text_view__shadow_dy.invoke_f32_0(self.0)
  value
}

///|
let m_text_view__shadow_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getShadowRadius", b"()F", false,
)

///|
/// Gets the radius of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowRadius()>
pub fn TextView::shadow_radius(self : TextView) -> Float {
  let value = m_text_view__shadow_radius.invoke_f32_0(self.0)
  value
}

///|
let m_text_view__shift_drawing_offset_for_start_overhang : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getShiftDrawingOffsetForStartOverhang", b"()Z", false,
)

///|
/// Returns true if shifting the drawing x offset for start overhang.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShiftDrawingOffsetForStartOverhang()>
pub fn TextView::shift_drawing_offset_for_start_overhang(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_text_view__shift_drawing_offset_for_start_overhang.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn TextView::shift_drawing_offset_for_start_overhang_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_text_view__show_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"showContextMenu", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#showContextMenu()>
pub fn TextView::show_context_menu(self : TextView) -> Bool {
  let value = m_text_view__show_context_menu.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__show_context_menu_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"showContextMenu", b"(FF)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#showContextMenu(float,%20float)>
pub fn TextView::show_context_menu_float_float(
  self : TextView,
  x : Float,
  y : Float,
) -> Bool {
  let args = m_text_view__show_context_menu_float_float.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_text_view__show_context_menu_float_float.invoke_bool(
    self.0,
    args,
  )
  m_text_view__show_context_menu_float_float.release_args()
  value
}

///|
let m_text_view__show_soft_input_on_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getShowSoftInputOnFocus", b"()Z", false,
)

///|
/// Returns whether the soft input method will be made visible when this TextView gets focused.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShowSoftInputOnFocus()>
pub fn TextView::show_soft_input_on_focus(self : TextView) -> Bool {
  let value = m_text_view__show_soft_input_on_focus.invoke_bool_0(self.0)
  value
}

///|
let m_text_view__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getText", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Return the text that TextView is displaying.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getText()>
pub fn TextView::text(self : TextView) -> @JavaLang.CharSequence? {
  let value = m_text_view__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_view__text_classifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextClassifier", b"()Landroid/view/textclassifier/TextClassifier;",
  false,
)

///|
/// Returns the `TextClassifier` used by this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextClassifier()>
pub fn TextView::text_classifier(
  self : TextView,
) -> @AndroidViewTextclassifier.TextClassifier {
  let value = m_text_view__text_classifier.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidViewTextclassifier.TextClassifier::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidViewTextclassifier.TextClassifier::from_jobject(obj)
  }
}

///|
let m_text_view__text_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextColors", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Gets the text colors for the different states (normal, selected, focused) of the TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextColors()>
pub fn TextView::text_colors(
  self : TextView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_view__text_colors.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_view__text_cursor_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextCursorDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextCursorDrawable()>
pub fn TextView::text_cursor_drawable(
  self : TextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_view__text_cursor_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn TextView::text_cursor_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__text_direction_heuristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextDirectionHeuristic", b"()Landroid/text/TextDirectionHeuristic;",
  false,
)

///|
/// Returns resolved `TextDirectionHeuristic` that will be used for text layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextDirectionHeuristic()>
pub fn TextView::text_direction_heuristic(
  self : TextView,
) -> @AndroidText.TextDirectionHeuristic raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_view__text_direction_heuristic.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.TextDirectionHeuristic::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidText.TextDirectionHeuristic::from_jobject(obj)
  }
}

///|
pub fn TextView::text_direction_heuristic_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__text_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextLocale", b"()Ljava/util/Locale;", false,
)

///|
/// Get the default primary `Locale` of the text in this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextLocale()>
pub fn TextView::text_locale(self : TextView) -> @JavaUtil.Locale {
  let value = m_text_view__text_locale.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Locale::from_jobject(obj)
  }
}

///|
let m_text_view__text_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextLocales", b"()Landroid/os/LocaleList;", false,
)

///|
/// Get the default `LocaleList` of the text in this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextLocales()>
pub fn TextView::text_locales(self : TextView) -> @AndroidOs.LocaleList {
  let value = m_text_view__text_locales.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
let m_text_view__text_metrics_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextMetricsParams", b"()Landroid/text/PrecomputedText$Params;",
  false,
)

///|
/// Gets the parameters for text layout precomputation, for use with `PrecomputedText`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextMetricsParams()>
pub fn TextView::text_metrics_params(
  self : TextView,
) -> @AndroidText.PrecomputedText_Params raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_text_view__text_metrics_params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.PrecomputedText_Params::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidText.PrecomputedText_Params::from_jobject(obj)
  }
}

///|
pub fn TextView::text_metrics_params_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_text_view__text_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextScaleX", b"()F", false,
)

///|
/// Gets the extent by which text should be stretched horizontally.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextScaleX()>
pub fn TextView::text_scale_x(self : TextView) -> Float {
  let value = m_text_view__text_scale_x.invoke_f32_0(self.0)
  value
}

///|
let m_text_view__text_select_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextSelectHandle", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandle()>
pub fn TextView::text_select_handle(
  self : TextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_view__text_select_handle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn TextView::text_select_handle_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__text_select_handle_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextSelectHandleLeft", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandleLeft()>
pub fn TextView::text_select_handle_left(
  self : TextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_view__text_select_handle_left.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn TextView::text_select_handle_left_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__text_select_handle_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextSelectHandleRight", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandleRight()>
pub fn TextView::text_select_handle_right(
  self : TextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_view__text_select_handle_right.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn TextView::text_select_handle_right_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_view__text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextSize", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSize()>
pub fn TextView::text_size(self : TextView) -> Float {
  let value = m_text_view__text_size.invoke_f32_0(self.0)
  value
}

///|
let m_text_view__text_size_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTextSizeUnit", b"()I", false,
)

///|
/// Gets the text size unit defined by the developer.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSizeUnit()>
pub fn TextView::text_size_unit(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_text_view__text_size_unit.invoke_i32_0(self.0)
  value
}

///|
pub fn TextView::text_size_unit_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_text_view__top_padding_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTopPaddingOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTopPaddingOffset()>
pub fn TextView::top_padding_offset(self : TextView) -> Int32 {
  let value = m_text_view__top_padding_offset.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__total_padding_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTotalPaddingBottom", b"()I", false,
)

///|
/// Returns the total bottom padding of the view, including the bottom Drawable if any, the extra space to keep more than maxLines from showing, and the vertical offset for gravity, if
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingBottom()>
pub fn TextView::total_padding_bottom(self : TextView) -> Int32 {
  let value = m_text_view__total_padding_bottom.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__total_padding_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTotalPaddingEnd", b"()I", false,
)

///|
/// Returns the total end padding of the view, including the end Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingEnd()>
pub fn TextView::total_padding_end(self : TextView) -> Int32 {
  let value = m_text_view__total_padding_end.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__total_padding_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTotalPaddingLeft", b"()I", false,
)

///|
/// Returns the total left padding of the view, including the left Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingLeft()>
pub fn TextView::total_padding_left(self : TextView) -> Int32 {
  let value = m_text_view__total_padding_left.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__total_padding_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTotalPaddingRight", b"()I", false,
)

///|
/// Returns the total right padding of the view, including the right Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingRight()>
pub fn TextView::total_padding_right(self : TextView) -> Int32 {
  let value = m_text_view__total_padding_right.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__total_padding_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTotalPaddingStart", b"()I", false,
)

///|
/// Returns the total start padding of the view, including the start Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingStart()>
pub fn TextView::total_padding_start(self : TextView) -> Int32 {
  let value = m_text_view__total_padding_start.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__total_padding_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTotalPaddingTop", b"()I", false,
)

///|
/// Returns the total top padding of the view, including the top Drawable if any, the extra space to keep more than maxLines from showing, and the vertical offset for gravity, if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingTop()>
pub fn TextView::total_padding_top(self : TextView) -> Int32 {
  let value = m_text_view__total_padding_top.invoke_i32_0(self.0)
  value
}

///|
let m_text_view__transformation_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTransformationMethod", b"()Landroid/text/method/TransformationMethod;",
  false,
)

///|
/// Gets the current `android.text.method.TransformationMethod` for the TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTransformationMethod()>
pub fn TextView::transformation_method(self : TextView) -> @JniRuntime.JObject? {
  let value = m_text_view__transformation_method.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_text_view__typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getTypeface", b"()Landroid/graphics/Typeface;", false,
)

///|
/// Gets the current `Typeface` that is used to style the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTypeface()>
pub fn TextView::typeface(self : TextView) -> @AndroidGraphics.Typeface? {
  let value = m_text_view__typeface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Typeface::from_jobject(obj))
  }
}

///|
let m_text_view__urls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getUrls", b"()[Landroid/text/style/URLSpan;", false,
)

///|
/// Returns the list of `android.text.style.URLSpan URLSpans` attached to the text (by `Linkify` or otherwise) if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getUrls()>
pub fn TextView::urls(
  self : TextView,
) -> @JniRuntime.JObjectArray[@AndroidTextStyle.URLSpan]? {
  let value = m_text_view__urls.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_text_view__use_bounds_for_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"getUseBoundsForWidth", b"()Z", false,
)

///|
/// Returns true if using bounding box as a width, false for using advance as a width.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getUseBoundsForWidth()>
pub fn TextView::use_bounds_for_width(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_text_view__use_bounds_for_width.invoke_bool_0(self.0)
  value
}

///|
pub fn TextView::use_bounds_for_width_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_text_view__verify_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView", b"verifyDrawable", b"(Landroid/graphics/drawable/Drawable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::verify_drawable(
  self : TextView,
  who : T,
) -> Bool {
  let value = m_text_view__verify_drawable.invoke_bool_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TextView::cast(obj : T) -> TextView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn TextView::get_attribute_resolution_stack(
  self : TextView,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn TextView::attribute_source_resource_map(
  self : TextView,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn TextView::explicit_style(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn TextView::is_showing_layout_bounds(
  self : TextView,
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
] TextView::save_attribute_data_for_styleable(
  self : TextView,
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
pub fn TextView::to_string_(self : TextView) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn TextView::vertical_fading_edge_length(self : TextView) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn TextView::set_fading_edge_length(
  self : TextView,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn TextView::clear_pending_credential_request(
  self : TextView,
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
] TextView::set_pending_credential_request(
  self : TextView,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn TextView::horizontal_fading_edge_length(self : TextView) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn TextView::vertical_scrollbar_width(self : TextView) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn TextView::horizontal_scrollbar_height(self : TextView) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_vertical_scrollbar_thumb_drawable(
  self : TextView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_vertical_scrollbar_track_drawable(
  self : TextView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_horizontal_scrollbar_thumb_drawable(
  self : TextView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_horizontal_scrollbar_track_drawable(
  self : TextView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn TextView::vertical_scrollbar_thumb_drawable(
  self : TextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn TextView::vertical_scrollbar_track_drawable(
  self : TextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn TextView::horizontal_scrollbar_thumb_drawable(
  self : TextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn TextView::horizontal_scrollbar_track_drawable(
  self : TextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn TextView::set_vertical_scrollbar_position(
  self : TextView,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn TextView::vertical_scrollbar_position(self : TextView) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn TextView::set_scroll_indicators(
  self : TextView,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn TextView::set_scroll_indicators_int(
  self : TextView,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn TextView::scroll_indicators(self : TextView) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] TextView::set_on_scroll_change_listener(
  self : TextView,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] TextView::set_on_focus_change_listener(
  self : TextView,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] TextView::add_on_layout_change_listener(
  self : TextView,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] TextView::remove_on_layout_change_listener(
  self : TextView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] TextView::add_on_attach_state_change_listener(
  self : TextView,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] TextView::remove_on_attach_state_change_listener(
  self : TextView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn TextView::on_focus_change_listener(
  self : TextView,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] TextView::set_on_click_listener(
  self : TextView,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn TextView::has_on_click_listeners(self : TextView) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] TextView::set_on_long_click_listener(
  self : TextView,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn TextView::has_on_long_click_listeners(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] TextView::set_on_context_click_listener(
  self : TextView,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] TextView::set_on_create_context_menu_listener(
  self : TextView,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn TextView::perform_click(self : TextView) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn TextView::call_on_click(self : TextView) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn TextView::perform_long_click_float_float(
  self : TextView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn TextView::perform_context_click_float_float(
  self : TextView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn TextView::perform_context_click(self : TextView) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] TextView::start_action_mode(
  self : TextView,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] TextView::start_action_mode_int(
  self : TextView,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] TextView::set_on_key_listener(
  self : TextView,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] TextView::set_on_touch_listener(
  self : TextView,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] TextView::set_on_generic_motion_listener(
  self : TextView,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] TextView::set_on_hover_listener(
  self : TextView,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] TextView::set_on_drag_listener(
  self : TextView,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn TextView::set_reveal_on_focus_hint(
  self : TextView,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn TextView::reveal_on_focus_hint(self : TextView) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::request_rectangle_on_screen(
  self : TextView,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] TextView::request_rectangle_on_screen_bool(
  self : TextView,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Called when this view wants to give up focus.
/// Docs: <https://developer.android.com/reference/android/view/View#clearFocus()>
pub fn TextView::clear_focus(self : TextView) -> Unit {
  self.as_view().clear_focus()
}

///|
/// Returns true if this view has focus itself, or is the ancestor of the view that has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocus()>
pub fn TextView::has_focus(self : TextView) -> Bool {
  self.as_view().has_focus()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn TextView::has_focusable(self : TextView) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn TextView::has_explicit_focusable(self : TextView) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextView::set_accessibility_pane_title(
  self : TextView,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn TextView::accessibility_pane_title(
  self : TextView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn TextView::send_accessibility_event(
  self : TextView,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextView::announce_for_accessibility(
  self : TextView,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] TextView::on_provide_structure(
  self : TextView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] TextView::on_provide_autofill_structure(
  self : TextView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] TextView::on_provide_content_capture_structure(
  self : TextView,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] TextView::on_provide_virtual_structure(
  self : TextView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] TextView::on_provide_autofill_virtual_structure(
  self : TextView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] TextView::set_on_receive_content_listener(
  self : TextView,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] TextView::perform_receive_content(
  self : TextView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn TextView::receive_content_mime_types(
  self : TextView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextView::autofill(
  self : TextView,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn TextView::autofill_id(
  self : TextView,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn TextView::pending_credential_request(
  self : TextView,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn TextView::pending_credential_callback(
  self : TextView,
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
pub fn[T : @AndroidViewAutofill.IsAutofillId] TextView::set_autofill_id(
  self : TextView,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn TextView::important_for_autofill(self : TextView) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn TextView::set_important_for_autofill(
  self : TextView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn TextView::is_important_for_autofill(self : TextView) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn TextView::set_content_sensitivity(
  self : TextView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn TextView::content_sensitivity(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn TextView::is_content_sensitive(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn TextView::important_for_content_capture(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn TextView::set_important_for_content_capture(
  self : TextView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn TextView::is_important_for_content_capture(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] TextView::set_content_capture_session(
  self : TextView,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn TextView::content_capture_session(
  self : TextView,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] TextView::dispatch_provide_structure(
  self : TextView,
  structure : T,
) -> Unit {
  self.as_view().dispatch_provide_structure(structure)
}

///|
/// Dispatches creation of a `ViewStructure`s for autofill purposes down the hierarchy, when an Assist structure is being created as part of an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] TextView::dispatch_provide_autofill_structure(
  self : TextView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn TextView::is_visible_to_user_for_autofill(
  self : TextView,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn TextView::accessibility_delegate(
  self : TextView,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] TextView::set_accessibility_delegate(
  self : TextView,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn TextView::state_description(
  self : TextView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn TextView::content_description(
  self : TextView,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextView::set_state_description(
  self : TextView,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextView::set_content_description(
  self : TextView,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn TextView::set_accessibility_traversal_before(
  self : TextView,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn TextView::accessibility_traversal_before(self : TextView) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn TextView::set_accessibility_traversal_after(
  self : TextView,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn TextView::accessibility_traversal_after(self : TextView) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn TextView::label_for(self : TextView) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn TextView::set_label_for(self : TextView, id : Int32) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn TextView::is_focused(self : TextView) -> Bool {
  self.as_view().is_focused()
}

///|
/// Find the view in the hierarchy rooted at this view that currently has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#findFocus()>
pub fn TextView::find_focus(self : TextView) -> @AndroidView.View? {
  self.as_view().find_focus()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn TextView::is_scroll_container(self : TextView) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn TextView::set_scroll_container(
  self : TextView,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn TextView::drawing_cache_quality(self : TextView) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn TextView::set_drawing_cache_quality(
  self : TextView,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn TextView::keep_screen_on(self : TextView) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn TextView::set_keep_screen_on(
  self : TextView,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn TextView::next_focus_left_id(self : TextView) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn TextView::set_next_focus_left_id(
  self : TextView,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn TextView::next_focus_right_id(self : TextView) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn TextView::set_next_focus_right_id(
  self : TextView,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn TextView::next_focus_up_id(self : TextView) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn TextView::set_next_focus_up_id(
  self : TextView,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn TextView::next_focus_down_id(self : TextView) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn TextView::set_next_focus_down_id(
  self : TextView,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn TextView::next_focus_forward_id(self : TextView) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn TextView::set_next_focus_forward_id(
  self : TextView,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn TextView::next_cluster_forward_id(self : TextView) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn TextView::set_next_cluster_forward_id(
  self : TextView,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn TextView::is_shown(self : TextView) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::fit_system_windows(
  self : TextView,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] TextView::on_apply_window_insets(
  self : TextView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] TextView::set_on_apply_window_insets_listener(
  self : TextView,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Request to apply the given window insets to this view or another view in its subtree.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] TextView::dispatch_apply_window_insets(
  self : TextView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().dispatch_apply_window_insets(insets)
}

///|
/// Sets a `WindowInsetsAnimation.Callback` to be notified about animations of windows that cause insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] TextView::set_window_insets_animation_callback(
  self : TextView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_window_insets_animation_callback(callback)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onPrepare(WindowInsetsAnimation)` when Window Insets animation is being prepared.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] TextView::dispatch_window_insets_animation_prepare(
  self : TextView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_prepare(animation)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onStart(WindowInsetsAnimation, Bounds)` when Window Insets animation is started.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[
  T0 : @AndroidView.IsWindowInsetsAnimation,
  T1 : @AndroidView.IsWindowInsetsAnimation_Bounds,
] TextView::dispatch_window_insets_animation_start(
  self : TextView,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onProgress(WindowInsets, List)` when Window Insets animation makes progress.
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] TextView::dispatch_window_insets_animation_progress(
  self : TextView,
  insets : T0,
  running_animations : T1,
) -> @AndroidView.WindowInsets raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_window_insets_animation_progress(insets, running_animations)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onEnd(WindowInsetsAnimation)` when Window Insets animation ends.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationEnd(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] TextView::dispatch_window_insets_animation_end(
  self : TextView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_end(animation)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] TextView::set_system_gesture_exclusion_rects(
  self : TextView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn TextView::system_gesture_exclusion_rects(
  self : TextView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn TextView::set_prefer_keep_clear(
  self : TextView,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn TextView::is_prefer_keep_clear(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] TextView::set_prefer_keep_clear_rects(
  self : TextView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn TextView::prefer_keep_clear_rects(
  self : TextView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn TextView::set_handwriting_bounds_offsets(
  self : TextView,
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
pub fn TextView::handwriting_bounds_offset_left(
  self : TextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn TextView::handwriting_bounds_offset_top(
  self : TextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn TextView::handwriting_bounds_offset_right(
  self : TextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn TextView::handwriting_bounds_offset_bottom(
  self : TextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] TextView::set_handwriting_delegator_callback(
  self : TextView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn TextView::handwriting_delegator_callback(
  self : TextView,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn TextView::set_allowed_handwriting_delegate_package(
  self : TextView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn TextView::allowed_handwriting_delegate_package_name(
  self : TextView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn TextView::set_is_handwriting_delegate(
  self : TextView,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn TextView::is_handwriting_delegate(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn TextView::set_allowed_handwriting_delegator_package(
  self : TextView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn TextView::allowed_handwriting_delegator_package_name(
  self : TextView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn TextView::set_handwriting_delegate_flags(
  self : TextView,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn TextView::handwriting_delegate_flags(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn TextView::get_location_in_surface(
  self : TextView,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn TextView::root_window_insets(
  self : TextView,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn TextView::window_insets_controller(
  self : TextView,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn TextView::find_on_back_invoked_dispatcher(
  self : TextView,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] TextView::compute_system_window_insets(
  self : TextView,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn TextView::set_fits_system_windows(
  self : TextView,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn TextView::fits_system_windows(self : TextView) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#fitSystemWindows(Rect)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFitSystemWindows()>
pub fn TextView::request_fit_system_windows(self : TextView) -> Unit {
  self.as_view().request_fit_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn TextView::request_apply_insets(self : TextView) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn TextView::visibility(self : TextView) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn TextView::set_visibility(self : TextView, visibility : Int32) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn TextView::is_enabled(self : TextView) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn TextView::set_focusable(self : TextView, focusable : Bool) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn TextView::set_focusable_int(self : TextView, focusable : Int32) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn TextView::set_focusable_in_touch_mode(
  self : TextView,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn TextView::set_autofill_hints(
  self : TextView,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn TextView::set_sound_effects_enabled(
  self : TextView,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn TextView::is_sound_effects_enabled(self : TextView) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn TextView::set_haptic_feedback_enabled(
  self : TextView,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn TextView::is_haptic_feedback_enabled(self : TextView) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn TextView::set_layout_direction(
  self : TextView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Returns the resolved layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutDirection()>
pub fn TextView::layout_direction(self : TextView) -> Int32 {
  self.as_view().layout_direction()
}

///|
/// Indicates whether the view is currently tracking transient state that the app should not need to concern itself with saving and restoring, but that the framework should take special
/// Docs: <https://developer.android.com/reference/android/view/View#hasTransientState()>
pub fn TextView::has_transient_state(self : TextView) -> Bool {
  self.as_view().has_transient_state()
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn TextView::set_has_transient_state(
  self : TextView,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn TextView::is_attached_to_window(self : TextView) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn TextView::is_laid_out(self : TextView) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn TextView::set_will_not_draw(
  self : TextView,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn TextView::will_not_draw(self : TextView) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn TextView::set_will_not_cache_drawing(
  self : TextView,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn TextView::will_not_cache_drawing(self : TextView) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn TextView::is_clickable(self : TextView) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn TextView::set_clickable(self : TextView, clickable : Bool) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn TextView::set_allow_click_when_disabled(
  self : TextView,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn TextView::is_long_clickable(self : TextView) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn TextView::set_long_clickable(
  self : TextView,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn TextView::is_context_clickable(self : TextView) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn TextView::set_context_clickable(
  self : TextView,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn TextView::set_pressed(self : TextView, pressed : Bool) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Dispatch setPressed to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetPressed(boolean)>
pub fn TextView::dispatch_set_pressed(self : TextView, pressed : Bool) -> Unit {
  self.as_view().dispatch_set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn TextView::is_pressed(self : TextView) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn TextView::is_save_enabled(self : TextView) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn TextView::set_save_enabled(self : TextView, enabled : Bool) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn TextView::filter_touches_when_obscured(self : TextView) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn TextView::set_filter_touches_when_obscured(
  self : TextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn TextView::is_save_from_parent_enabled(self : TextView) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn TextView::set_save_from_parent_enabled(
  self : TextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn TextView::is_focusable(self : TextView) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn TextView::focusable(self : TextView) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn TextView::is_focusable_in_touch_mode(self : TextView) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn TextView::is_screen_reader_focusable(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn TextView::set_screen_reader_focusable(
  self : TextView,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn TextView::is_accessibility_heading(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn TextView::set_accessibility_heading(
  self : TextView,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn TextView::focus_search(
  self : TextView,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn TextView::is_keyboard_navigation_cluster(self : TextView) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn TextView::set_keyboard_navigation_cluster(
  self : TextView,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn TextView::is_focused_by_default(self : TextView) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn TextView::set_focused_by_default(
  self : TextView,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/View#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] TextView::keyboard_navigation_cluster_search(
  self : TextView,
  current_cluster : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// This method is the last chance for the focused view and its ancestors to respond to an arrow key.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] TextView::dispatch_unhandled_move(
  self : TextView,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view().dispatch_unhandled_move(focused, direction)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn TextView::set_default_focus_highlight_enabled(
  self : TextView,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn TextView::default_focus_highlight_enabled(self : TextView) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn TextView::get_focusables(
  self : TextView,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] TextView::add_focusables(
  self : TextView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Adds any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] TextView::add_focusables_int(
  self : TextView,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view().add_focusables_int(views, direction, focusable_mode)
}

///|
/// Adds any keyboard navigation cluster roots that are descendants of this view (possibly including this view if it is a cluster root itself) to views.
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] TextView::add_keyboard_navigation_clusters(
  self : TextView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn TextView::touchables(
  self : TextView,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Add any touchable views that are descendants of this view (possibly including this view if it is touchable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] TextView::add_touchables(
  self : TextView,
  views : T,
) -> Unit {
  self.as_view().add_touchables(views)
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn TextView::is_accessibility_focused(self : TextView) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn TextView::request_focus(self : TextView) -> Bool {
  self.as_view().request_focus()
}

///|
/// Gives focus to the default-focus view in the view hierarchy that has this view as a root.
/// Docs: <https://developer.android.com/reference/android/view/View#restoreDefaultFocus()>
pub fn TextView::restore_default_focus(self : TextView) -> Bool {
  self.as_view().restore_default_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn TextView::request_focus_int(self : TextView, direction : Int32) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it hints about the direction and a specific rectangle that the focus is coming from.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::request_focus_int_rect(
  self : TextView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self.as_view().request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn TextView::request_focus_from_touch(self : TextView) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn TextView::important_for_accessibility(self : TextView) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn TextView::set_accessibility_live_region(
  self : TextView,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn TextView::accessibility_live_region(self : TextView) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn TextView::set_important_for_accessibility(
  self : TextView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn TextView::is_important_for_accessibility(self : TextView) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Gets the parent for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getParentForAccessibility()>
pub fn TextView::parent_for_accessibility(
  self : TextView,
) -> @AndroidView.ViewParent? {
  self.as_view().parent_for_accessibility()
}

///|
/// Adds the children of this View relevant for accessibility to the given list as output.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] TextView::add_children_for_accessibility(
  self : TextView,
  out_children : T,
) -> Unit {
  self.as_view().add_children_for_accessibility(out_children)
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn TextView::is_accessibility_data_sensitive(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn TextView::set_accessibility_data_sensitive(
  self : TextView,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn TextView::set_transition_visibility(
  self : TextView,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TextView::dispatch_nested_pre_perform_accessibility_action(
  self : TextView,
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
pub fn[T : @AndroidOs.IsBundle] TextView::perform_accessibility_action(
  self : TextView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn TextView::is_temporarily_detached(self : TextView) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// Dispatch `#onStartTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchStartTemporaryDetach()>
pub fn TextView::dispatch_start_temporary_detach(self : TextView) -> Unit {
  self.as_view().dispatch_start_temporary_detach()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn TextView::on_start_temporary_detach(self : TextView) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Dispatch `#onFinishTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchFinishTemporaryDetach()>
pub fn TextView::dispatch_finish_temporary_detach(self : TextView) -> Unit {
  self.as_view().dispatch_finish_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn TextView::on_finish_temporary_detach(self : TextView) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn TextView::key_dispatcher_state(
  self : TextView,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Dispatch a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextView::dispatch_key_event_pre_ime(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event_pre_ime(event)
}

///|
/// Dispatch a key event to the next view on the focus path.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextView::dispatch_key_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event(event)
}

///|
/// Dispatches a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextView::dispatch_key_shortcut_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_shortcut_event(event)
}

///|
/// Pass the touch screen motion event down to the target view, or this view if it is the target.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::dispatch_touch_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_touch_event(event)
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::on_filter_touch_event_for_security(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Pass a trackball motion event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::dispatch_trackball_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_trackball_event(event)
}

///|
/// Pass a captured pointer event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::dispatch_captured_pointer_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_captured_pointer_event(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::dispatch_generic_motion_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Dispatch a hover event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::dispatch_hover_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_hover_event(event)
}

///|
/// Dispatch a generic motion event to the view under the first pointer.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::dispatch_generic_pointer_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_pointer_event(event)
}

///|
/// Dispatch a generic motion event to the currently focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::dispatch_generic_focused_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_focused_event(event)
}

///|
/// Called when the window containing this view gains or loses window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowFocusChanged(boolean)>
pub fn TextView::dispatch_window_focus_changed(
  self : TextView,
  has_focus : Bool,
) -> Unit {
  self.as_view().dispatch_window_focus_changed(has_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn TextView::has_window_focus(self : TextView) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Dispatch a view visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] TextView::dispatch_visibility_changed(
  self : TextView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Dispatch a hint about whether this view is displayed.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDisplayHint(int)>
pub fn TextView::dispatch_display_hint(self : TextView, hint : Int32) -> Unit {
  self.as_view().dispatch_display_hint(hint)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn TextView::on_display_hint(self : TextView, hint : Int32) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Dispatch a window visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowVisibilityChanged(int)>
pub fn TextView::dispatch_window_visibility_changed(
  self : TextView,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_window_visibility_changed(visibility)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn TextView::on_window_visibility_changed(
  self : TextView,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn TextView::window_visibility(self : TextView) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::get_window_visible_display_frame(
  self : TextView,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Dispatch a notification about a resource configuration change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] TextView::dispatch_configuration_changed(
  self : TextView,
  new_config : T,
) -> Unit {
  self.as_view().dispatch_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn TextView::is_in_touch_mode(self : TextView) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn TextView::context(self : TextView) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TextView::on_key_long_press(
  self : TextView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] TextView::check_input_connection_proxy(
  self : TextView,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Show the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#createContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] TextView::create_context_menu(
  self : TextView,
  menu : T,
) -> Unit {
  self.as_view().create_context_menu(menu)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn TextView::context_menu_info(
  self : TextView,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::on_hover_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn TextView::is_hovered(self : TextView) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn TextView::set_hovered(self : TextView, hovered : Bool) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn TextView::on_hover_changed(self : TextView, hovered : Bool) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] TextView::set_touch_delegate(
  self : TextView,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn TextView::touch_delegate(self : TextView) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::request_unbuffered_dispatch(
  self : TextView,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn TextView::request_unbuffered_dispatch_int(
  self : TextView,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn TextView::bring_to_front(self : TextView) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called during layout when the size of this view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onSizeChanged(int,%20int,%20int,%20int)>
pub fn TextView::on_size_changed(
  self : TextView,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  self.as_view().on_size_changed(w, h, oldw, oldh)
}

///|
/// Called by draw to draw the child views.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TextView::dispatch_draw(
  self : TextView,
  canvas : T,
) -> Unit {
  self.as_view().dispatch_draw(canvas)
}

///|
/// Gets the parent of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getParent()>
pub fn TextView::parent(self : TextView) -> @AndroidView.ViewParent? {
  self.as_view().parent()
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn TextView::set_scroll_x(self : TextView, value : Int32) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn TextView::set_scroll_y(self : TextView, value : Int32) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn TextView::scroll_x(self : TextView) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn TextView::scroll_y(self : TextView) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn TextView::width(self : TextView) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn TextView::height(self : TextView) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::get_drawing_rect(
  self : TextView,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn TextView::measured_width(self : TextView) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn TextView::measured_width_and_state(self : TextView) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn TextView::measured_height(self : TextView) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn TextView::measured_height_and_state(self : TextView) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn TextView::measured_state(self : TextView) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn TextView::matrix(self : TextView) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn TextView::camera_distance(self : TextView) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn TextView::set_camera_distance(self : TextView, distance : Float) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn TextView::rotation(self : TextView) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn TextView::set_rotation(self : TextView, rotation : Float) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn TextView::rotation_y(self : TextView) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn TextView::set_rotation_y(self : TextView, rotation_y : Float) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn TextView::rotation_x(self : TextView) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn TextView::set_rotation_x(self : TextView, rotation_x : Float) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn TextView::scale_x(self : TextView) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn TextView::set_scale_x(self : TextView, scale_x : Float) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn TextView::scale_y(self : TextView) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn TextView::set_scale_y(self : TextView, scale_y : Float) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn TextView::pivot_x(self : TextView) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn TextView::set_pivot_x(self : TextView, pivot_x : Float) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn TextView::pivot_y(self : TextView) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn TextView::set_pivot_y(self : TextView, pivot_y : Float) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn TextView::is_pivot_set(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn TextView::reset_pivot(
  self : TextView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn TextView::alpha(self : TextView) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn TextView::force_has_overlapping_rendering(
  self : TextView,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn TextView::get_has_overlapping_rendering(self : TextView) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn TextView::set_alpha(self : TextView, alpha : Float) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn TextView::set_transition_alpha(
  self : TextView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn TextView::transition_alpha(
  self : TextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn TextView::set_force_dark_allowed(
  self : TextView,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn TextView::is_force_dark_allowed(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn TextView::top(self : TextView) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn TextView::set_top(self : TextView, top : Int32) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn TextView::bottom(self : TextView) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn TextView::is_dirty(self : TextView) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn TextView::set_bottom(self : TextView, bottom : Int32) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn TextView::left(self : TextView) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn TextView::set_left(self : TextView, left : Int32) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn TextView::right(self : TextView) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn TextView::set_right(self : TextView, right : Int32) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn TextView::x(self : TextView) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn TextView::set_x(self : TextView, x : Float) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn TextView::y(self : TextView) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn TextView::set_y(self : TextView, y : Float) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn TextView::z(self : TextView) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn TextView::set_z(self : TextView, z : Float) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn TextView::elevation(self : TextView) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn TextView::set_elevation(self : TextView, elevation : Float) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn TextView::translation_x(self : TextView) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn TextView::set_translation_x(
  self : TextView,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn TextView::translation_y(self : TextView) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn TextView::set_translation_y(
  self : TextView,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn TextView::translation_z(self : TextView) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn TextView::set_translation_z(
  self : TextView,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] TextView::set_animation_matrix(
  self : TextView,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn TextView::animation_matrix(
  self : TextView,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn TextView::clip_to_outline(self : TextView) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn TextView::set_clip_to_outline(
  self : TextView,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] TextView::set_outline_provider(
  self : TextView,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn TextView::outline_provider(
  self : TextView,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn TextView::invalidate_outline(self : TextView) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn TextView::set_outline_spot_shadow_color(
  self : TextView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn TextView::outline_spot_shadow_color(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn TextView::set_outline_ambient_shadow_color(
  self : TextView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn TextView::outline_ambient_shadow_color(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::get_hit_rect(
  self : TextView,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] TextView::get_global_visible_rect_point(
  self : TextView,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::get_global_visible_rect(
  self : TextView,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::get_local_visible_rect(
  self : TextView,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn TextView::offset_top_and_bottom(self : TextView, offset : Int32) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn TextView::offset_left_and_right(self : TextView, offset : Int32) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn TextView::layout_params(
  self : TextView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] TextView::set_layout_params(
  self : TextView,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn TextView::scroll_to(self : TextView, x : Int32, y : Int32) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn TextView::scroll_by(self : TextView, x : Int32, y : Int32) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn TextView::awaken_scroll_bars(self : TextView) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn TextView::awaken_scroll_bars_int(
  self : TextView,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn TextView::awaken_scroll_bars_int_bool(
  self : TextView,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::invalidate_rect(
  self : TextView,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn TextView::invalidate_int_int_int_int(
  self : TextView,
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
pub fn TextView::invalidate(self : TextView) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn TextView::is_opaque(self : TextView) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn TextView::handler(self : TextView) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] TextView::post(
  self : TextView,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] TextView::post_delayed(
  self : TextView,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] TextView::post_on_animation(
  self : TextView,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] TextView::post_on_animation_delayed(
  self : TextView,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] TextView::remove_callbacks(
  self : TextView,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn TextView::post_invalidate(self : TextView) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn TextView::post_invalidate_int_int_int_int(
  self : TextView,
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
pub fn TextView::post_invalidate_delayed(
  self : TextView,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn TextView::post_invalidate_delayed_int_int_int_int(
  self : TextView,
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
pub fn TextView::post_invalidate_on_animation(self : TextView) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn TextView::post_invalidate_on_animation_int_int_int_int(
  self : TextView,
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
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn TextView::is_horizontal_fading_edge_enabled(self : TextView) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn TextView::set_horizontal_fading_edge_enabled(
  self : TextView,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn TextView::is_vertical_fading_edge_enabled(self : TextView) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn TextView::set_vertical_fading_edge_enabled(
  self : TextView,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn TextView::top_fading_edge_strength(self : TextView) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn TextView::bottom_fading_edge_strength(self : TextView) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn TextView::is_horizontal_scroll_bar_enabled(self : TextView) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn TextView::set_horizontal_scroll_bar_enabled(
  self : TextView,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn TextView::is_vertical_scroll_bar_enabled(self : TextView) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn TextView::set_vertical_scroll_bar_enabled(
  self : TextView,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn TextView::set_scrollbar_fading_enabled(
  self : TextView,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn TextView::is_scrollbar_fading_enabled(self : TextView) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn TextView::scroll_bar_default_delay_before_fade(self : TextView) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn TextView::set_scroll_bar_default_delay_before_fade(
  self : TextView,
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
pub fn TextView::scroll_bar_fade_duration(self : TextView) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn TextView::set_scroll_bar_fade_duration(
  self : TextView,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn TextView::scroll_bar_size(self : TextView) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn TextView::set_scroll_bar_size(
  self : TextView,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn TextView::set_scroll_bar_style(self : TextView, style : Int32) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn TextView::scroll_bar_style(self : TextView) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn TextView::compute_horizontal_scroll_offset(self : TextView) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn TextView::compute_horizontal_scroll_extent(self : TextView) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn TextView::compute_vertical_scroll_offset(self : TextView) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn TextView::can_scroll_horizontally(
  self : TextView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn TextView::can_scroll_vertically(
  self : TextView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TextView::on_draw_scroll_bars(
  self : TextView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Check if layout direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveLayoutDirection()>
pub fn TextView::can_resolve_layout_direction(self : TextView) -> Bool {
  self.as_view().can_resolve_layout_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutDirectionResolved()>
pub fn TextView::is_layout_direction_resolved(self : TextView) -> Bool {
  self.as_view().is_layout_direction_resolved()
}

///|
/// This is called when the view is detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#onDetachedFromWindow()>
pub fn TextView::on_detached_from_window(self : TextView) -> Unit {
  self.as_view().on_detached_from_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn TextView::window_attach_count(self : TextView) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn TextView::window_token(self : TextView) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn TextView::window_id(self : TextView) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn TextView::application_window_token(
  self : TextView,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn TextView::display(self : TextView) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn TextView::cancel_pending_input_events(self : TextView) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn TextView::on_cancel_pending_input_events(self : TextView) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextView::save_hierarchy_state(
  self : TextView,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Called by `#saveHierarchyState(android.util.SparseArray)` to store the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextView::dispatch_save_instance_state(
  self : TextView,
  container : T,
) -> Unit {
  self.as_view().dispatch_save_instance_state(container)
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextView::restore_hierarchy_state(
  self : TextView,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Called by `#restoreHierarchyState(android.util.SparseArray)` to retrieve the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] TextView::dispatch_restore_instance_state(
  self : TextView,
  container : T,
) -> Unit {
  self.as_view().dispatch_restore_instance_state(container)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn TextView::drawing_time(self : TextView) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn TextView::set_duplicate_parent_state_enabled(
  self : TextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn TextView::is_duplicate_parent_state_enabled(self : TextView) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] TextView::set_layer_type(
  self : TextView,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] TextView::set_render_effect(
  self : TextView,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] TextView::set_layer_paint(
  self : TextView,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn TextView::layer_type(self : TextView) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn TextView::build_layer(self : TextView) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn TextView::set_drawing_cache_enabled(
  self : TextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn TextView::is_drawing_cache_enabled(self : TextView) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn TextView::drawing_cache(self : TextView) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn TextView::get_drawing_cache(
  self : TextView,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn TextView::destroy_drawing_cache(self : TextView) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn TextView::set_drawing_cache_background_color(
  self : TextView,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn TextView::drawing_cache_background_color(self : TextView) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn TextView::build_drawing_cache(self : TextView) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn TextView::build_drawing_cache_bool(
  self : TextView,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn TextView::is_in_edit_mode(self : TextView) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn TextView::is_hardware_accelerated(self : TextView) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::set_clip_bounds(
  self : TextView,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn TextView::clip_bounds(self : TextView) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextView::get_clip_bounds(
  self : TextView,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Manually render this view (and all of its children) to the given Canvas.
/// Docs: <https://developer.android.com/reference/android/view/View#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TextView::draw(
  self : TextView,
  canvas : T,
) -> Unit {
  self.as_view().draw(canvas)
}

///|
/// Returns the overlay for this view, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverlay()>
pub fn TextView::overlay(self : TextView) -> @AndroidView.ViewOverlay? {
  self.as_view().overlay()
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn TextView::solid_color(self : TextView) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Indicates whether or not this view's layout will be requested during the next hierarchy layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutRequested()>
pub fn TextView::is_layout_requested(self : TextView) -> Bool {
  self.as_view().is_layout_requested()
}

///|
/// Assign a size and position to a view and all of its descendants
/// Docs: <https://developer.android.com/reference/android/view/View#layout(int,%20int,%20int,%20int)>
pub fn TextView::layout(
  self : TextView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().layout(l, t, r, b)
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn TextView::set_left_top_right_bottom(
  self : TextView,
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
pub fn TextView::on_finish_inflate(self : TextView) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn TextView::resources(self : TextView) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] TextView::schedule_drawable(
  self : TextView,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] TextView::unschedule_drawable_runnable(
  self : TextView,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::unschedule_drawable(
  self : TextView,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// Dispatches drawableHotspotChanged to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDrawableHotspotChanged(float,%20float)>
pub fn TextView::dispatch_drawable_hotspot_changed(
  self : TextView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn TextView::refresh_drawable_state(self : TextView) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn TextView::drawable_state(self : TextView) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn TextView::set_background_color(self : TextView, color : Int32) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn TextView::set_background_resource(
  self : TextView,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_background(
  self : TextView,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_background_drawable(
  self : TextView,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn TextView::background(
  self : TextView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextView::set_background_tint_list(
  self : TextView,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn TextView::background_tint_list(
  self : TextView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TextView::set_background_tint_mode(
  self : TextView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] TextView::set_background_tint_blend_mode(
  self : TextView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn TextView::background_tint_mode(
  self : TextView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn TextView::background_tint_blend_mode(
  self : TextView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn TextView::foreground(
  self : TextView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TextView::set_foreground(
  self : TextView,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn TextView::foreground_gravity(self : TextView) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn TextView::set_foreground_gravity(
  self : TextView,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TextView::set_foreground_tint_list(
  self : TextView,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn TextView::foreground_tint_list(
  self : TextView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TextView::set_foreground_tint_mode(
  self : TextView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] TextView::set_foreground_tint_blend_mode(
  self : TextView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn TextView::foreground_tint_mode(
  self : TextView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn TextView::foreground_tint_blend_mode(
  self : TextView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] TextView::on_draw_foreground(
  self : TextView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn TextView::source_layout_res_id(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn TextView::padding_top(self : TextView) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn TextView::padding_bottom(self : TextView) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn TextView::padding_left(self : TextView) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn TextView::padding_start(self : TextView) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn TextView::padding_right(self : TextView) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn TextView::padding_end(self : TextView) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn TextView::is_padding_relative(self : TextView) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Dispatch setSelected to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetSelected(boolean)>
pub fn TextView::dispatch_set_selected(
  self : TextView,
  selected : Bool,
) -> Unit {
  self.as_view().dispatch_set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn TextView::is_selected(self : TextView) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn TextView::set_activated(self : TextView, activated : Bool) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Dispatch setActivated to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetActivated(boolean)>
pub fn TextView::dispatch_set_activated(
  self : TextView,
  activated : Bool,
) -> Unit {
  self.as_view().dispatch_set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn TextView::is_activated(self : TextView) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn TextView::view_tree_observer(
  self : TextView,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn TextView::root_view(self : TextView) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] TextView::transform_matrix_to_global(
  self : TextView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] TextView::transform_matrix_to_local(
  self : TextView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn TextView::get_location_on_screen(
  self : TextView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn TextView::get_location_in_window(
  self : TextView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn TextView::find_view_by_id(
  self : TextView,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn TextView::require_view_by_id(
  self : TextView,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] TextView::find_view_with_tag(
  self : TextView,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn TextView::set_id(self : TextView, id : Int32) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn TextView::id(self : TextView) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn TextView::unique_drawing_id(
  self : TextView,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn TextView::tag(self : TextView) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TextView::set_tag(
  self : TextView,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn TextView::get_tag(self : TextView, key : Int32) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TextView::set_tag_int_object(
  self : TextView,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn TextView::is_in_layout(self : TextView) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Call this when something has changed which has invalidated the layout of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#requestLayout()>
pub fn TextView::request_layout(self : TextView) -> Unit {
  self.as_view().request_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn TextView::force_layout(self : TextView) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn TextView::measure(
  self : TextView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn TextView::set_measured_dimension(
  self : TextView,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn TextView::suggested_minimum_height(self : TextView) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn TextView::suggested_minimum_width(self : TextView) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn TextView::minimum_height(self : TextView) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn TextView::set_minimum_height(
  self : TextView,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn TextView::minimum_width(self : TextView) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn TextView::set_minimum_width(self : TextView, min_width : Int32) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn TextView::clear_animation(self : TextView) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn TextView::on_animation_start(self : TextView) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn TextView::on_animation_end(self : TextView) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn TextView::on_set_alpha(self : TextView, alpha : Int32) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// This is used by the ViewRoot to perform an optimization when the view hierarchy contains one or several SurfaceView.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] TextView::gather_transparent_region(
  self : TextView,
  region : T?,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().gather_transparent_region(region)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn TextView::play_sound_effect(
  self : TextView,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn TextView::perform_haptic_feedback(
  self : TextView,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn TextView::perform_haptic_feedback_int(
  self : TextView,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn TextView::set_system_ui_visibility(
  self : TextView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn TextView::system_ui_visibility(self : TextView) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn TextView::window_system_ui_visibility(self : TextView) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn TextView::on_window_system_ui_visibility_changed(
  self : TextView,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Dispatch callbacks to `#onWindowSystemUiVisibilityChanged(int)` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn TextView::dispatch_window_system_ui_visiblity_changed(
  self : TextView,
  visible : Int32,
) -> Unit {
  self.as_view().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] TextView::set_on_system_ui_visibility_change_listener(
  self : TextView,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Dispatch callbacks to `#setOnSystemUiVisibilityChangeListener` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSystemUiVisibilityChanged(int)>
pub fn TextView::dispatch_system_ui_visibility_changed(
  self : TextView,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_system_ui_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#startDrag(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] TextView::start_drag(
  self : TextView,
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
] TextView::start_drag_and_drop(
  self : TextView,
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
pub fn TextView::cancel_drag_and_drop(self : TextView) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] TextView::update_drag_shadow(
  self : TextView,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Detects if this View is enabled and has a drag event listener.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] TextView::dispatch_drag_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn TextView::over_scroll_by(
  self : TextView,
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
pub fn TextView::on_over_scrolled(
  self : TextView,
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
pub fn TextView::over_scroll_mode(self : TextView) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn TextView::set_over_scroll_mode(
  self : TextView,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn TextView::set_nested_scrolling_enabled(
  self : TextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn TextView::is_nested_scrolling_enabled(self : TextView) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn TextView::start_nested_scroll(self : TextView, axes : Int32) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn TextView::stop_nested_scroll(self : TextView) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn TextView::has_nested_scrolling_parent(self : TextView) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn TextView::dispatch_nested_scroll(
  self : TextView,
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
pub fn TextView::dispatch_nested_pre_scroll(
  self : TextView,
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
pub fn TextView::dispatch_nested_fling(
  self : TextView,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn TextView::dispatch_nested_pre_fling(
  self : TextView,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn TextView::set_text_direction(
  self : TextView,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Return the resolved text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextDirection()>
pub fn TextView::text_direction(self : TextView) -> Int32 {
  self.as_view().text_direction()
}

///|
/// Check if text direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextDirection()>
pub fn TextView::can_resolve_text_direction(self : TextView) -> Bool {
  self.as_view().can_resolve_text_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextDirectionResolved()>
pub fn TextView::is_text_direction_resolved(self : TextView) -> Bool {
  self.as_view().is_text_direction_resolved()
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn TextView::set_text_alignment(
  self : TextView,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Return the resolved text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextAlignment()>
pub fn TextView::text_alignment(self : TextView) -> Int32 {
  self.as_view().text_alignment()
}

///|
/// Check if text alignment resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextAlignment()>
pub fn TextView::can_resolve_text_alignment(self : TextView) -> Bool {
  self.as_view().can_resolve_text_alignment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextAlignmentResolved()>
pub fn TextView::is_text_alignment_resolved(self : TextView) -> Bool {
  self.as_view().is_text_alignment_resolved()
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] TextView::set_pointer_icon(
  self : TextView,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn TextView::pointer_icon(self : TextView) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn TextView::has_pointer_capture(self : TextView) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn TextView::request_pointer_capture(self : TextView) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn TextView::release_pointer_capture(self : TextView) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn TextView::on_pointer_capture_change(
  self : TextView,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchPointerCaptureChanged(boolean)>
pub fn TextView::dispatch_pointer_capture_changed(
  self : TextView,
  has_capture : Bool,
) -> Unit {
  self.as_view().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TextView::on_captured_pointer_event(
  self : TextView,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] TextView::set_on_captured_pointer_listener(
  self : TextView,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn TextView::animate(self : TextView) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn TextView::set_transition_name(
  self : TextView,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn TextView::transition_name(self : TextView) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn TextView::scroll_capture_hint(
  self : TextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn TextView::set_scroll_capture_hint(
  self : TextView,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] TextView::set_scroll_capture_callback(
  self : TextView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_callback(callback)
}

///|
/// Dispatch a scroll capture search request down the view hierarchy.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] TextView::dispatch_scroll_capture_search(
  self : TextView,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_scroll_capture_search(local_visible_rect, window_offset, targets)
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
] TextView::on_scroll_capture_search(
  self : TextView,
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
pub fn[T : @JavaLang.ToCharSequence] TextView::set_tooltip_text(
  self : TextView,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn TextView::tooltip_text(self : TextView) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] TextView::add_on_unhandled_key_event_listener(
  self : TextView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] TextView::remove_on_unhandled_key_event_listener(
  self : TextView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn TextView::set_is_credential(
  self : TextView,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn TextView::is_credential(
  self : TextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn TextView::set_auto_handwriting_enabled(
  self : TextView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] TextView::on_create_virtual_view_translation_requests(
  self : TextView,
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
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] TextView::set_view_translation_callback(
  self : TextView,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn TextView::clear_view_translation_callback(
  self : TextView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn TextView::view_translation_response(
  self : TextView,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] TextView::on_view_translation_response(
  self : TextView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] TextView::on_virtual_view_translation_responses(
  self : TextView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_virtual_view_translation_responses(response)
}

///|
/// Dispatch to collect the `ViewTranslationRequest`s for translation purpose by traversing the hierarchy when the app requests ui translation.
/// signature: (Ljava/util/Map<Landroid/view/autofill/AutofillId;[J>;[ILandroid/view/translation/TranslationCapability;Ljava/util/List<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCreateViewTranslationRequest(java.util.Map,%20int[],%20android.view.translation.TranslationCapability,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T2 : @AndroidViewTranslation.IsTranslationCapability,
  T3 : @JavaUtil.IsList,
] TextView::dispatch_create_view_translation_request(
  self : TextView,
  view_ids : T0,
  supported_formats : @JniRuntime.JIntArray,
  capability : T2,
  requests : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_create_view_translation_request(
    view_ids, supported_formats, capability, requests,
  )
}

///|
/// Called to generate a `DisplayHash` for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#generateDisplayHash(java.lang.String,%20android.graphics.Rect,%20java.util.concurrent.Executor,%20android.view.displayhash.DisplayHashResultCallback)>
pub fn[
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidViewDisplayhash.IsDisplayHashResultCallback,
] TextView::generate_display_hash(
  self : TextView,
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
pub fn TextView::root_surface_control(
  self : TextView,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn TextView::set_frame_content_velocity(
  self : TextView,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn TextView::frame_content_velocity(
  self : TextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn TextView::set_requested_frame_rate(
  self : TextView,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn TextView::requested_frame_rate(
  self : TextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
