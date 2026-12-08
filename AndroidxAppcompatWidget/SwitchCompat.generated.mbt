///|
/// SwitchCompat is a complete backport of the core `Switch` widget that brings the visuals and functionality of the toggle widget to older versions of the Android platform.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat>
/// java: androidx.appcompat.widget.SwitchCompat
pub struct SwitchCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SwitchCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SwitchCompat with fn from_jobject(obj) {
  SwitchCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for SwitchCompat with fn static_class_name() {
  Some(b"androidx/appcompat/widget/SwitchCompat")
}

///|
pub impl Eq for SwitchCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SwitchCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SwitchCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SwitchCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SwitchCompat with Eq::{equal, not_equal}

///|
pub extend SwitchCompat with Hash::{hash_combine, hash}

///|
pub extend SwitchCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for SwitchCompat with fn to_repr(self) {
  @debug.Repr::opaque_("SwitchCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SwitchCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsSwitchCompat {
  fn as_switch_compat(Self) -> SwitchCompat
}

///|
pub impl IsSwitchCompat for SwitchCompat with fn as_switch_compat(self) {
  self
}

///|
pub extend SwitchCompat with IsSwitchCompat::{as_switch_compat}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for SwitchCompat with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend SwitchCompat with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for SwitchCompat with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend SwitchCompat with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for SwitchCompat with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend SwitchCompat with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewTreeObserver_OnPreDrawListener for SwitchCompat with fn as_view_tree_observer_on_pre_draw_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnPreDrawListener::from_jobject(self.0)
}

///|
pub extend SwitchCompat with @AndroidView.IsViewTreeObserver_OnPreDrawListener::{
  as_view_tree_observer_on_pre_draw_listener,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for SwitchCompat with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend SwitchCompat with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @AndroidWidget.IsButton for SwitchCompat with fn as_button(self) {
  @AndroidWidget.Button::from_jobject(self.0)
}

///|
pub extend SwitchCompat with @AndroidWidget.IsButton::{as_button}

///|
pub impl @AndroidWidget.IsCheckable for SwitchCompat with fn as_checkable(self) {
  @AndroidWidget.Checkable::from_jobject(self.0)
}

///|
pub extend SwitchCompat with @AndroidWidget.IsCheckable::{as_checkable}

///|
pub impl @AndroidWidget.IsCompoundButton for SwitchCompat with fn as_compound_button(
  self,
) {
  @AndroidWidget.CompoundButton::from_jobject(self.0)
}

///|
pub extend SwitchCompat with @AndroidWidget.IsCompoundButton::{
  as_compound_button,
}

///|
pub impl @AndroidWidget.IsTextView for SwitchCompat with fn as_text_view(self) {
  @AndroidWidget.TextView::from_jobject(self.0)
}

///|
pub extend SwitchCompat with @AndroidWidget.IsTextView::{as_text_view}

///|
pub impl IsEmojiCompatConfigurationView for SwitchCompat with fn as_emoji_compat_configuration_view(
  self,
) {
  EmojiCompatConfigurationView::from_jobject(self.0)
}

///|
pub extend SwitchCompat with IsEmojiCompatConfigurationView::{
  as_emoji_compat_configuration_view,
}

///|
pub impl @JavaLang.IsObject for SwitchCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SwitchCompat with @JavaLang.IsObject::{as_object}

///|
let m_switch_compat__compound_padding_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getCompoundPaddingLeft", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getCompoundPaddingLeft()>
pub fn SwitchCompat::compound_padding_left(self : SwitchCompat) -> Int32 {
  let value = m_switch_compat__compound_padding_left.invoke_i32_0(self.0)
  value
}

///|
let m_switch_compat__compound_padding_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getCompoundPaddingRight", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getCompoundPaddingRight()>
pub fn SwitchCompat::compound_padding_right(self : SwitchCompat) -> Int32 {
  let value = m_switch_compat__compound_padding_right.invoke_i32_0(self.0)
  value
}

///|
let m_switch_compat__custom_selection_action_mode_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getCustomSelectionActionModeCallback",
  b"()Landroid/view/ActionMode$Callback;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getCustomSelectionActionModeCallback()>
pub fn SwitchCompat::custom_selection_action_mode_callback(
  self : SwitchCompat,
) -> @AndroidView.ActionMode_Callback? {
  let value = m_switch_compat__custom_selection_action_mode_callback.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode_Callback::from_jobject(obj))
  }
}

///|
let m_switch_compat__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] SwitchCompat::draw(
  self : SwitchCompat,
  c : T,
) -> Unit {
  m_switch_compat__draw.invoke_void_obj(self.0, c.as_canvas().as_jobject())
}

///|
let m_switch_compat__drawable_hotspot_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"drawableHotspotChanged", b"(FF)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#drawableHotspotChanged(float,%20float)>
pub fn SwitchCompat::drawable_hotspot_changed(
  self : SwitchCompat,
  x : Float,
  y : Float,
) -> Unit {
  m_switch_compat__drawable_hotspot_changed.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_switch_compat__drawable_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"drawableStateChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#drawableStateChanged()>
pub fn SwitchCompat::drawable_state_changed(self : SwitchCompat) -> Unit {
  m_switch_compat__drawable_state_changed.invoke_void_0(self.0)
}

///|
let m_switch_compat__is_emoji_compat_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"isEmojiCompatEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#isEmojiCompatEnabled()>
pub fn SwitchCompat::is_emoji_compat_enabled(self : SwitchCompat) -> Bool {
  let value = m_switch_compat__is_emoji_compat_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_switch_compat__jump_drawables_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"jumpDrawablesToCurrentState", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#jumpDrawablesToCurrentState()>
pub fn SwitchCompat::jump_drawables_to_current_state(
  self : SwitchCompat,
) -> Unit {
  m_switch_compat__jump_drawables_to_current_state.invoke_void_0(self.0)
}

///|
let m_switch_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Construct a new Switch with default styling.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#SwitchCompat(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] SwitchCompat::new(
  context : T,
) -> SwitchCompat {
  let made = m_switch_compat__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => SwitchCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SwitchCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_switch_compat__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Construct a new Switch with default styling, overriding specific style attributes as requested.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#SwitchCompat(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] SwitchCompat::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> SwitchCompat {
  let args = m_switch_compat__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_switch_compat__new_attribute_set.invoke_new(args)
  m_switch_compat__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SwitchCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SwitchCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_switch_compat__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Construct a new Switch with a default style determined by the given theme attribute, overriding specific style attributes as requested.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#SwitchCompat(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] SwitchCompat::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> SwitchCompat {
  let args = m_switch_compat__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_switch_compat__new_attribute_set_int.invoke_new(args)
  m_switch_compat__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SwitchCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SwitchCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_switch_compat__on_create_drawable_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"onCreateDrawableState", b"(I)[I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#onCreateDrawableState(int)>
pub fn SwitchCompat::on_create_drawable_state(
  self : SwitchCompat,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  let value = m_switch_compat__on_create_drawable_state.invoke_obj_i32(
    self.0,
    extra_space,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_switch_compat__on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"onDraw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] SwitchCompat::on_draw(
  self : SwitchCompat,
  canvas : T,
) -> Unit {
  m_switch_compat__on_draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_switch_compat__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"onInitializeAccessibilityEvent", b"(Landroid/view/accessibility/AccessibilityEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] SwitchCompat::on_initialize_accessibility_event(
  self : SwitchCompat,
  event : T,
) -> Unit {
  m_switch_compat__on_initialize_accessibility_event.invoke_void_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
}

///|
let m_switch_compat__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"onInitializeAccessibilityNodeInfo",
  b"(Landroid/view/accessibility/AccessibilityNodeInfo;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityNodeInfo] SwitchCompat::on_initialize_accessibility_node_info(
  self : SwitchCompat,
  info : T,
) -> Unit {
  m_switch_compat__on_initialize_accessibility_node_info.invoke_void_obj(
    self.0,
    info.as_accessibility_node_info().as_jobject(),
  )
}

///|
let m_switch_compat__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"onLayout", b"(ZIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn SwitchCompat::on_layout(
  self : SwitchCompat,
  changed : Bool,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_switch_compat__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_switch_compat__on_layout.invoke_void(self.0, args)
  m_switch_compat__on_layout.release_args()
}

///|
let m_switch_compat__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"onMeasure", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#onMeasure(int,%20int)>
pub fn SwitchCompat::on_measure(
  self : SwitchCompat,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_switch_compat__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_switch_compat__on_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"onPopulateAccessibilityEvent", b"(Landroid/view/accessibility/AccessibilityEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#onPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] SwitchCompat::on_populate_accessibility_event(
  self : SwitchCompat,
  event : T,
) -> Unit {
  m_switch_compat__on_populate_accessibility_event.invoke_void_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
}

///|
let m_switch_compat__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::on_touch_event(
  self : SwitchCompat,
  ev : T,
) -> Bool {
  let value = m_switch_compat__on_touch_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_switch_compat__set_all_caps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setAllCaps", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setAllCaps(boolean)>
pub fn SwitchCompat::set_all_caps(self : SwitchCompat, all_caps : Bool) -> Unit {
  m_switch_compat__set_all_caps.invoke_void_bool(self.0, all_caps)
}

///|
let m_switch_compat__set_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setChecked", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setChecked(boolean)>
pub fn SwitchCompat::set_checked(self : SwitchCompat, checked : Bool) -> Unit {
  m_switch_compat__set_checked.invoke_void_bool(self.0, checked)
}

///|
let m_switch_compat__set_custom_selection_action_mode_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setCustomSelectionActionModeCallback",
  b"(Landroid/view/ActionMode$Callback;)V", false,
)

///|
/// See `TextViewCompat#setCustomSelectionActionModeCallback(TextView, ActionMode.Callback)`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setCustomSelectionActionModeCallback(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] SwitchCompat::set_custom_selection_action_mode_callback(
  self : SwitchCompat,
  action_mode_callback : T?,
) -> Unit {
  let held0 = match action_mode_callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_action_mode_callback().as_jobject()
  }
  m_switch_compat__set_custom_selection_action_mode_callback.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_switch_compat__set_emoji_compat_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setEmojiCompatEnabled", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setEmojiCompatEnabled(boolean)>
pub fn SwitchCompat::set_emoji_compat_enabled(
  self : SwitchCompat,
  enabled : Bool,
) -> Unit {
  m_switch_compat__set_emoji_compat_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_switch_compat__set_enforce_switch_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setEnforceSwitchWidth", b"(Z)V", false,
)

///|
/// Sets `true` to enforce the switch width being at least twice of the thumb width.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setEnforceSwitchWidth(boolean)>
pub fn SwitchCompat::set_enforce_switch_width(
  self : SwitchCompat,
  enforce_switch_width : Bool,
) -> Unit {
  m_switch_compat__set_enforce_switch_width.invoke_void_bool(
    self.0,
    enforce_switch_width,
  )
}

///|
let m_switch_compat__set_filters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setFilters", b"([Landroid/text/InputFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setFilters(android.text.InputFilter[])>
pub fn SwitchCompat::set_filters(
  self : SwitchCompat,
  filters : @JniRuntime.JObjectArray[@AndroidText.InputFilter],
) -> Unit {
  m_switch_compat__set_filters.invoke_void_obj(self.0, filters.as_jobject())
}

///|
let m_switch_compat__set_show_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setShowText", b"(Z)V", false,
)

///|
/// Sets whether the on/off text should be displayed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setShowText(boolean)>
pub fn SwitchCompat::set_show_text(
  self : SwitchCompat,
  show_text : Bool,
) -> Unit {
  m_switch_compat__set_show_text.invoke_void_bool(self.0, show_text)
}

///|
let m_switch_compat__set_split_track : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setSplitTrack", b"(Z)V", false,
)

///|
/// Specifies whether the track should be split by the thumb.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setSplitTrack(boolean)>
pub fn SwitchCompat::set_split_track(
  self : SwitchCompat,
  split_track : Bool,
) -> Unit {
  m_switch_compat__set_split_track.invoke_void_bool(self.0, split_track)
}

///|
let m_switch_compat__set_switch_min_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setSwitchMinWidth", b"(I)V", false,
)

///|
/// Set the minimum width of the switch in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setSwitchMinWidth(int)>
pub fn SwitchCompat::set_switch_min_width(
  self : SwitchCompat,
  pixels : Int32,
) -> Unit {
  m_switch_compat__set_switch_min_width.invoke_void_i32(self.0, pixels)
}

///|
let m_switch_compat__set_switch_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setSwitchPadding", b"(I)V", false,
)

///|
/// Set the amount of horizontal padding between the switch and the associated text.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setSwitchPadding(int)>
pub fn SwitchCompat::set_switch_padding(
  self : SwitchCompat,
  pixels : Int32,
) -> Unit {
  m_switch_compat__set_switch_padding.invoke_void_i32(self.0, pixels)
}

///|
let m_switch_compat__set_switch_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setSwitchTextAppearance", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Sets the switch text color, size, style, hint color, and highlight color from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setSwitchTextAppearance(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] SwitchCompat::set_switch_text_appearance(
  self : SwitchCompat,
  context : T,
  resid : Int32,
) -> Unit {
  m_switch_compat__set_switch_text_appearance.invoke_void_obj_i32(
    self.0,
    context.as_context().as_jobject(),
    resid,
  )
}

///|
let m_switch_compat__set_switch_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setSwitchTypeface", b"(Landroid/graphics/Typeface;)V",
  false,
)

///|
/// Sets the typeface in which the text should be displayed on the switch.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setSwitchTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] SwitchCompat::set_switch_typeface(
  self : SwitchCompat,
  typeface : T,
) -> Unit {
  m_switch_compat__set_switch_typeface.invoke_void_obj(
    self.0,
    typeface.as_typeface().as_jobject(),
  )
}

///|
let m_switch_compat__set_switch_typeface_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setSwitchTypeface", b"(Landroid/graphics/Typeface;I)V",
  false,
)

///|
/// Sets the typeface and style in which the text should be displayed on the switch, and turns on the fake bold and italic bits in the Paint if the Typeface that you provided does not have
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setSwitchTypeface(android.graphics.Typeface,%20int)>
pub fn[T : @AndroidGraphics.IsTypeface] SwitchCompat::set_switch_typeface_int(
  self : SwitchCompat,
  tf : T,
  style : Int32,
) -> Unit {
  m_switch_compat__set_switch_typeface_int.invoke_void_obj_i32(
    self.0,
    tf.as_typeface().as_jobject(),
    style,
  )
}

///|
let m_switch_compat__set_text_off : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setTextOff", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the text displayed when the button is not in the checked state.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setTextOff(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_text_off(
  self : SwitchCompat,
  text_off : T,
) -> Unit {
  m_switch_compat__set_text_off.invoke_void_obj(
    self.0,
    text_off.to_char_sequence(),
  )
}

///|
let m_switch_compat__set_text_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setTextOn", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the text displayed when the button is in the checked state.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setTextOn(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_text_on(
  self : SwitchCompat,
  text_on : T,
) -> Unit {
  m_switch_compat__set_text_on.invoke_void_obj(
    self.0,
    text_on.to_char_sequence(),
  )
}

///|
let m_switch_compat__set_thumb_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setThumbDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the drawable used for the switch "thumb" - the piece that the user can physically touch and drag along the track.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_thumb_drawable(
  self : SwitchCompat,
  thumb : T,
) -> Unit {
  m_switch_compat__set_thumb_drawable.invoke_void_obj(
    self.0,
    thumb.as_drawable().as_jobject(),
  )
}

///|
let m_switch_compat__set_thumb_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setThumbResource", b"(I)V", false,
)

///|
/// Set the drawable used for the switch "thumb" - the piece that the user can physically touch and drag along the track.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setThumbResource(int)>
pub fn SwitchCompat::set_thumb_resource(
  self : SwitchCompat,
  res_id : Int32,
) -> Unit {
  m_switch_compat__set_thumb_resource.invoke_void_i32(self.0, res_id)
}

///|
let m_switch_compat__set_thumb_text_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setThumbTextPadding", b"(I)V", false,
)

///|
/// Set the horizontal padding around the text drawn on the switch itself.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setThumbTextPadding(int)>
pub fn SwitchCompat::set_thumb_text_padding(
  self : SwitchCompat,
  pixels : Int32,
) -> Unit {
  m_switch_compat__set_thumb_text_padding.invoke_void_i32(self.0, pixels)
}

///|
let m_switch_compat__set_thumb_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setThumbTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Applies a tint to the thumb drawable.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setThumbTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SwitchCompat::set_thumb_tint_list(
  self : SwitchCompat,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_switch_compat__set_thumb_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_switch_compat__set_thumb_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setThumbTintMode", b"(Landroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setThumbTintList(ColorStateList)`} to the thumb drawable.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setThumbTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SwitchCompat::set_thumb_tint_mode(
  self : SwitchCompat,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_switch_compat__set_thumb_tint_mode.invoke_void_obj(self.0, held0)
}

///|
let m_switch_compat__set_track_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setTrackDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the drawable used for the track that the switch slides within.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_track_drawable(
  self : SwitchCompat,
  track : T,
) -> Unit {
  m_switch_compat__set_track_drawable.invoke_void_obj(
    self.0,
    track.as_drawable().as_jobject(),
  )
}

///|
let m_switch_compat__set_track_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setTrackResource", b"(I)V", false,
)

///|
/// Set the drawable used for the track that the switch slides within.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setTrackResource(int)>
pub fn SwitchCompat::set_track_resource(
  self : SwitchCompat,
  res_id : Int32,
) -> Unit {
  m_switch_compat__set_track_resource.invoke_void_i32(self.0, res_id)
}

///|
let m_switch_compat__set_track_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setTrackTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Applies a tint to the track drawable.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setTrackTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SwitchCompat::set_track_tint_list(
  self : SwitchCompat,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_switch_compat__set_track_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_switch_compat__set_track_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"setTrackTintMode", b"(Landroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setTrackTintList(ColorStateList)` to the track drawable.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#setTrackTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SwitchCompat::set_track_tint_mode(
  self : SwitchCompat,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_switch_compat__set_track_tint_mode.invoke_void_obj(self.0, held0)
}

///|
let m_switch_compat__show_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getShowText", b"()Z", false,
)

///|
/// Indicates whether the on/off text should be displayed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getShowText()>
pub fn SwitchCompat::show_text(self : SwitchCompat) -> Bool {
  let value = m_switch_compat__show_text.invoke_bool_0(self.0)
  value
}

///|
let m_switch_compat__split_track : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getSplitTrack", b"()Z", false,
)

///|
/// Returns whether the track should be split by the thumb.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getSplitTrack()>
pub fn SwitchCompat::split_track(self : SwitchCompat) -> Bool {
  let value = m_switch_compat__split_track.invoke_bool_0(self.0)
  value
}

///|
let m_switch_compat__switch_min_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getSwitchMinWidth", b"()I", false,
)

///|
/// Get the minimum width of the switch in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getSwitchMinWidth()>
pub fn SwitchCompat::switch_min_width(self : SwitchCompat) -> Int32 {
  let value = m_switch_compat__switch_min_width.invoke_i32_0(self.0)
  value
}

///|
let m_switch_compat__switch_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getSwitchPadding", b"()I", false,
)

///|
/// Get the amount of horizontal padding between the switch and the associated text.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getSwitchPadding()>
pub fn SwitchCompat::switch_padding(self : SwitchCompat) -> Int32 {
  let value = m_switch_compat__switch_padding.invoke_i32_0(self.0)
  value
}

///|
let m_switch_compat__text_off : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getTextOff", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the text displayed when the button is not in the checked state.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getTextOff()>
pub fn SwitchCompat::text_off(self : SwitchCompat) -> @JavaLang.CharSequence? {
  let value = m_switch_compat__text_off.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_switch_compat__text_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getTextOn", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the text displayed when the button is in the checked state.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getTextOn()>
pub fn SwitchCompat::text_on(self : SwitchCompat) -> @JavaLang.CharSequence? {
  let value = m_switch_compat__text_on.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_switch_compat__thumb_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getThumbDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Get the drawable used for the switch "thumb" - the piece that the user can physically touch and drag along the track.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getThumbDrawable()>
pub fn SwitchCompat::thumb_drawable(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_switch_compat__thumb_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_switch_compat__thumb_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getThumbPosition", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getThumbPosition()>
pub fn SwitchCompat::thumb_position(self : SwitchCompat) -> Float {
  let value = m_switch_compat__thumb_position.invoke_f32_0(self.0)
  value
}

///|
let m_switch_compat__thumb_text_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getThumbTextPadding", b"()I", false,
)

///|
/// Get the horizontal padding around the text drawn on the switch itself.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getThumbTextPadding()>
pub fn SwitchCompat::thumb_text_padding(self : SwitchCompat) -> Int32 {
  let value = m_switch_compat__thumb_text_padding.invoke_i32_0(self.0)
  value
}

///|
let m_switch_compat__thumb_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getThumbTintList", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getThumbTintList()>
pub fn SwitchCompat::thumb_tint_list(
  self : SwitchCompat,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_switch_compat__thumb_tint_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_switch_compat__thumb_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getThumbTintMode", b"()Landroid/graphics/PorterDuff$Mode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getThumbTintMode()>
pub fn SwitchCompat::thumb_tint_mode(
  self : SwitchCompat,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_switch_compat__thumb_tint_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_switch_compat__toggle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"toggle", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#toggle()>
pub fn SwitchCompat::toggle(self : SwitchCompat) -> Unit {
  m_switch_compat__toggle.invoke_void_0(self.0)
}

///|
let m_switch_compat__track_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getTrackDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Get the drawable used for the track that the switch slides within.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getTrackDrawable()>
pub fn SwitchCompat::track_drawable(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_switch_compat__track_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_switch_compat__track_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getTrackTintList", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getTrackTintList()>
pub fn SwitchCompat::track_tint_list(
  self : SwitchCompat,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_switch_compat__track_tint_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_switch_compat__track_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"getTrackTintMode", b"()Landroid/graphics/PorterDuff$Mode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#getTrackTintMode()>
pub fn SwitchCompat::track_tint_mode(
  self : SwitchCompat,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_switch_compat__track_tint_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_switch_compat__verify_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SwitchCompat", b"verifyDrawable", b"(Landroid/graphics/drawable/Drawable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SwitchCompat#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::verify_drawable(
  self : SwitchCompat,
  who : T,
) -> Bool {
  let value = m_switch_compat__verify_drawable.invoke_bool_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SwitchCompat::cast(obj : T) -> SwitchCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#performClick()>
pub fn SwitchCompat::perform_click(self : SwitchCompat) -> Bool {
  self.as_compound_button().perform_click()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#isChecked()>
pub fn SwitchCompat::is_checked(self : SwitchCompat) -> Bool {
  self.as_compound_button().is_checked()
}

///|
/// This function is called when an instance or subclass sets the state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_state_description(
  self : SwitchCompat,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_compound_button().set_state_description(state_description)
}

///|
/// Register a callback to be invoked when the checked state of this button changes.
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#setOnCheckedChangeListener(android.widget.CompoundButton.OnCheckedChangeListener)>
pub fn[T : @AndroidWidget.IsCompoundButton_OnCheckedChangeListener] SwitchCompat::set_on_checked_change_listener(
  self : SwitchCompat,
  listener : T?,
) -> Unit {
  self.as_compound_button().set_on_checked_change_listener(listener)
}

///|
/// Sets a drawable as the compound button image given its resource identifier.
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#setButtonDrawable(int)>
pub fn SwitchCompat::set_button_drawable_int(
  self : SwitchCompat,
  res_id : Int32,
) -> Unit {
  self.as_compound_button().set_button_drawable_int(res_id)
}

///|
/// Sets a drawable as the compound button image.
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#setButtonDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_button_drawable(
  self : SwitchCompat,
  drawable : T?,
) -> Unit {
  self.as_compound_button().set_button_drawable(drawable)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#getButtonDrawable()>
pub fn SwitchCompat::button_drawable(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_compound_button().button_drawable()
}

///|
/// Sets the button of this CompoundButton to the specified Icon.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#setButtonIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] SwitchCompat::set_button_icon(
  self : SwitchCompat,
  icon : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_compound_button().set_button_icon(icon)
}

///|
/// Applies a tint to the button drawable.
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#setButtonTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SwitchCompat::set_button_tint_list(
  self : SwitchCompat,
  tint : T?,
) -> Unit {
  self.as_compound_button().set_button_tint_list(tint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#getButtonTintList()>
pub fn SwitchCompat::button_tint_list(
  self : SwitchCompat,
) -> @AndroidContentRes.ColorStateList? {
  self.as_compound_button().button_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setButtonTintList(ColorStateList)`} to the button drawable.
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#setButtonTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SwitchCompat::set_button_tint_mode(
  self : SwitchCompat,
  tint_mode : T?,
) -> Unit {
  self.as_compound_button().set_button_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setButtonTintList(ColorStateList)`} to the button drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#setButtonTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] SwitchCompat::set_button_tint_blend_mode(
  self : SwitchCompat,
  tint_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_compound_button().set_button_tint_blend_mode(tint_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#getButtonTintMode()>
pub fn SwitchCompat::button_tint_mode(
  self : SwitchCompat,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_compound_button().button_tint_mode()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#getButtonTintBlendMode()>
pub fn SwitchCompat::button_tint_blend_mode(
  self : SwitchCompat,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_compound_button().button_tint_blend_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#getAccessibilityClassName()>
pub fn SwitchCompat::accessibility_class_name(
  self : SwitchCompat,
) -> @JavaLang.CharSequence? {
  self.as_compound_button().accessibility_class_name()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#onSaveInstanceState()>
pub fn SwitchCompat::on_save_instance_state(
  self : SwitchCompat,
) -> @AndroidOs.Parcelable? {
  self.as_compound_button().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] SwitchCompat::on_restore_instance_state(
  self : SwitchCompat,
  state : T,
) -> Unit {
  self.as_compound_button().on_restore_instance_state(state)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] SwitchCompat::autofill_autofill_value(
  self : SwitchCompat,
  value : T,
) -> Unit {
  self.as_compound_button().autofill_autofill_value(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#getAutofillType()>
pub fn SwitchCompat::autofill_type(self : SwitchCompat) -> Int32 {
  self.as_compound_button().autofill_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CompoundButton#getAutofillValue()>
pub fn SwitchCompat::autofill_value(
  self : SwitchCompat,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_compound_button().autofill_value()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/Button#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::on_resolve_pointer_icon(
  self : SwitchCompat,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_button().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds by using the default auto-size configuration.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeWithDefaults(int)>
pub fn SwitchCompat::set_auto_size_text_type_with_defaults(
  self : SwitchCompat,
  auto_size_text_type : Int32,
) -> Unit {
  self.as_text_view().set_auto_size_text_type_with_defaults(auto_size_text_type)
}

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeUniformWithConfiguration(int,%20int,%20int,%20int)>
pub fn SwitchCompat::set_auto_size_text_type_uniform_with_configuration(
  self : SwitchCompat,
  auto_size_min_text_size : Int32,
  auto_size_max_text_size : Int32,
  auto_size_step_granularity : Int32,
  unit : Int32,
) -> Unit {
  self
  .as_text_view()
  .set_auto_size_text_type_uniform_with_configuration(
    auto_size_min_text_size, auto_size_max_text_size, auto_size_step_granularity,
    unit,
  )
}

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeUniformWithPresetSizes(int[],%20int)>
pub fn SwitchCompat::set_auto_size_text_type_uniform_with_preset_sizes(
  self : SwitchCompat,
  preset_sizes : @JniRuntime.JIntArray,
  unit : Int32,
) -> Unit {
  self
  .as_text_view()
  .set_auto_size_text_type_uniform_with_preset_sizes(preset_sizes, unit)
}

///|
/// Returns the type of auto-size set for this widget.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeTextType()>
pub fn SwitchCompat::auto_size_text_type(self : SwitchCompat) -> Int32 {
  self.as_text_view().auto_size_text_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeStepGranularity()>
pub fn SwitchCompat::auto_size_step_granularity(self : SwitchCompat) -> Int32 {
  self.as_text_view().auto_size_step_granularity()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeMinTextSize()>
pub fn SwitchCompat::auto_size_min_text_size(self : SwitchCompat) -> Int32 {
  self.as_text_view().auto_size_min_text_size()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeMaxTextSize()>
pub fn SwitchCompat::auto_size_max_text_size(self : SwitchCompat) -> Int32 {
  self.as_text_view().auto_size_max_text_size()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeTextAvailableSizes()>
pub fn SwitchCompat::auto_size_text_available_sizes(
  self : SwitchCompat,
) -> @JniRuntime.JIntArray? {
  self.as_text_view().auto_size_text_available_sizes()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEnabled(boolean)>
pub fn SwitchCompat::set_enabled(self : SwitchCompat, enabled : Bool) -> Unit {
  self.as_text_view().set_enabled(enabled)
}

///|
/// Sets the typeface and style in which the text should be displayed, and turns on the fake bold and italic bits in the Paint if the Typeface that you provided does not have all the bits
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTypeface(android.graphics.Typeface,%20int)>
pub fn[T : @AndroidGraphics.IsTypeface] SwitchCompat::set_typeface_int(
  self : SwitchCompat,
  tf : T?,
  style : Int32,
) -> Unit {
  self.as_text_view().set_typeface_int(tf, style)
}

///|
/// Subclasses override this to specify that they have a KeyListener by default even if not specifically called for in the XML options.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getDefaultEditable()>
pub fn SwitchCompat::default_editable(self : SwitchCompat) -> Bool {
  self.as_text_view().default_editable()
}

///|
/// Return the text that TextView is displaying.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getText()>
pub fn SwitchCompat::text(self : SwitchCompat) -> @JavaLang.CharSequence? {
  self.as_text_view().text()
}

///|
/// Returns the length, in characters, of the text managed by this TextView
/// Docs: <https://developer.android.com/reference/android/widget/TextView#length()>
pub fn SwitchCompat::length(self : SwitchCompat) -> Int32 {
  self.as_text_view().length()
}

///|
/// Return the text that TextView is displaying as an Editable object.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getEditableText()>
pub fn SwitchCompat::editable_text(
  self : SwitchCompat,
) -> @AndroidText.Editable? {
  self.as_text_view().editable_text()
}

///|
/// Gets the vertical distance between lines of text, in pixels.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineHeight()>
pub fn SwitchCompat::line_height(self : SwitchCompat) -> Int32 {
  self.as_text_view().line_height()
}

///|
/// Gets the `android.text.Layout` that is currently being used to display the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLayout()>
pub fn SwitchCompat::get_layout(self : SwitchCompat) -> @AndroidText.Layout? {
  self.as_text_view().get_layout()
}

///|
/// Returns the top padding of the view, plus space for the top Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingTop()>
pub fn SwitchCompat::compound_padding_top(self : SwitchCompat) -> Int32 {
  self.as_text_view().compound_padding_top()
}

///|
/// Returns the bottom padding of the view, plus space for the bottom Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingBottom()>
pub fn SwitchCompat::compound_padding_bottom(self : SwitchCompat) -> Int32 {
  self.as_text_view().compound_padding_bottom()
}

///|
/// Returns the start padding of the view, plus space for the start Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingStart()>
pub fn SwitchCompat::compound_padding_start(self : SwitchCompat) -> Int32 {
  self.as_text_view().compound_padding_start()
}

///|
/// Returns the end padding of the view, plus space for the end Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingEnd()>
pub fn SwitchCompat::compound_padding_end(self : SwitchCompat) -> Int32 {
  self.as_text_view().compound_padding_end()
}

///|
/// Returns the extended top padding of the view, including both the top Drawable if any and any extra space to keep more than maxLines of text from showing.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getExtendedPaddingTop()>
pub fn SwitchCompat::extended_padding_top(self : SwitchCompat) -> Int32 {
  self.as_text_view().extended_padding_top()
}

///|
/// Returns the extended bottom padding of the view, including both the bottom Drawable if any and any extra space to keep more than maxLines of text from showing.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getExtendedPaddingBottom()>
pub fn SwitchCompat::extended_padding_bottom(self : SwitchCompat) -> Int32 {
  self.as_text_view().extended_padding_bottom()
}

///|
/// Returns the total left padding of the view, including the left Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingLeft()>
pub fn SwitchCompat::total_padding_left(self : SwitchCompat) -> Int32 {
  self.as_text_view().total_padding_left()
}

///|
/// Returns the total right padding of the view, including the right Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingRight()>
pub fn SwitchCompat::total_padding_right(self : SwitchCompat) -> Int32 {
  self.as_text_view().total_padding_right()
}

///|
/// Returns the total start padding of the view, including the start Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingStart()>
pub fn SwitchCompat::total_padding_start(self : SwitchCompat) -> Int32 {
  self.as_text_view().total_padding_start()
}

///|
/// Returns the total end padding of the view, including the end Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingEnd()>
pub fn SwitchCompat::total_padding_end(self : SwitchCompat) -> Int32 {
  self.as_text_view().total_padding_end()
}

///|
/// Returns the total top padding of the view, including the top Drawable if any, the extra space to keep more than maxLines from showing, and the vertical offset for gravity, if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingTop()>
pub fn SwitchCompat::total_padding_top(self : SwitchCompat) -> Int32 {
  self.as_text_view().total_padding_top()
}

///|
/// Returns the total bottom padding of the view, including the bottom Drawable if any, the extra space to keep more than maxLines from showing, and the vertical offset for gravity, if
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingBottom()>
pub fn SwitchCompat::total_padding_bottom(self : SwitchCompat) -> Int32 {
  self.as_text_view().total_padding_bottom()
}

///|
/// Sets the Drawables (if any) to appear to the left of, above, to the right of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawables(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] SwitchCompat::set_compound_drawables(
  self : SwitchCompat,
  left : T0?,
  top : T1?,
  right : T2?,
  bottom : T3?,
) -> Unit {
  self.as_text_view().set_compound_drawables(left, top, right, bottom)
}

///|
/// Sets the Drawables (if any) to appear to the left of, above, to the right of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesWithIntrinsicBounds(int,%20int,%20int,%20int)>
pub fn SwitchCompat::set_compound_drawables_with_intrinsic_bounds_int_int_int_int(
  self : SwitchCompat,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_text_view()
  .set_compound_drawables_with_intrinsic_bounds_int_int_int_int(
    left, top, right, bottom,
  )
}

///|
/// Sets the Drawables (if any) to appear to the left of, above, to the right of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesWithIntrinsicBounds(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] SwitchCompat::set_compound_drawables_with_intrinsic_bounds(
  self : SwitchCompat,
  left : T0?,
  top : T1?,
  right : T2?,
  bottom : T3?,
) -> Unit {
  self
  .as_text_view()
  .set_compound_drawables_with_intrinsic_bounds(left, top, right, bottom)
}

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesRelative(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] SwitchCompat::set_compound_drawables_relative(
  self : SwitchCompat,
  start : T0?,
  top : T1?,
  end : T2?,
  bottom : T3?,
) -> Unit {
  self.as_text_view().set_compound_drawables_relative(start, top, end, bottom)
}

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesRelativeWithIntrinsicBounds(int,%20int,%20int,%20int)>
pub fn SwitchCompat::set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int(
  self : SwitchCompat,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_text_view()
  .set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int(
    start, top, end, bottom,
  )
}

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesRelativeWithIntrinsicBounds(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] SwitchCompat::set_compound_drawables_relative_with_intrinsic_bounds(
  self : SwitchCompat,
  start : T0?,
  top : T1?,
  end : T2?,
  bottom : T3?,
) -> Unit {
  self
  .as_text_view()
  .set_compound_drawables_relative_with_intrinsic_bounds(
    start, top, end, bottom,
  )
}

///|
/// Returns drawables for the left, top, right, and bottom borders.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawables()>
pub fn SwitchCompat::compound_drawables(
  self : SwitchCompat,
) -> @JniRuntime.JObjectArray[@AndroidGraphicsDrawable.Drawable] {
  self.as_text_view().compound_drawables()
}

///|
/// Returns drawables for the start, top, end, and bottom borders.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawablesRelative()>
pub fn SwitchCompat::compound_drawables_relative(
  self : SwitchCompat,
) -> @JniRuntime.JObjectArray[@AndroidGraphicsDrawable.Drawable] {
  self.as_text_view().compound_drawables_relative()
}

///|
/// Sets the size of the padding between the compound drawables and the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablePadding(int)>
pub fn SwitchCompat::set_compound_drawable_padding(
  self : SwitchCompat,
  pad : Int32,
) -> Unit {
  self.as_text_view().set_compound_drawable_padding(pad)
}

///|
/// Returns the padding between the compound drawables and the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawablePadding()>
pub fn SwitchCompat::compound_drawable_padding(self : SwitchCompat) -> Int32 {
  self.as_text_view().compound_drawable_padding()
}

///|
/// Applies a tint to the compound drawables.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SwitchCompat::set_compound_drawable_tint_list(
  self : SwitchCompat,
  tint : T?,
) -> Unit {
  self.as_text_view().set_compound_drawable_tint_list(tint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintList()>
pub fn SwitchCompat::compound_drawable_tint_list(
  self : SwitchCompat,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().compound_drawable_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setCompoundDrawableTintList(ColorStateList)` to the compound drawables.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SwitchCompat::set_compound_drawable_tint_mode(
  self : SwitchCompat,
  tint_mode : T?,
) -> Unit {
  self.as_text_view().set_compound_drawable_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setCompoundDrawableTintList(ColorStateList)` to the compound drawables.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] SwitchCompat::set_compound_drawable_tint_blend_mode(
  self : SwitchCompat,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_compound_drawable_tint_blend_mode(blend_mode)
}

///|
/// Returns the blending mode used to apply the tint to the compound drawables, if specified.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintMode()>
pub fn SwitchCompat::compound_drawable_tint_mode(
  self : SwitchCompat,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_text_view().compound_drawable_tint_mode()
}

///|
/// Returns the blending mode used to apply the tint to the compound drawables, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintBlendMode()>
pub fn SwitchCompat::compound_drawable_tint_blend_mode(
  self : SwitchCompat,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_text_view().compound_drawable_tint_blend_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPadding(int,%20int,%20int,%20int)>
pub fn SwitchCompat::set_padding(
  self : SwitchCompat,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_text_view().set_padding(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn SwitchCompat::set_padding_relative(
  self : SwitchCompat,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self.as_text_view().set_padding_relative(start, top, end, bottom)
}

///|
/// Updates the top padding of the TextView so that `firstBaselineToTopHeight` is the distance between the top of the TextView and first line's baseline.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFirstBaselineToTopHeight(int)>
pub fn SwitchCompat::set_first_baseline_to_top_height(
  self : SwitchCompat,
  first_baseline_to_top_height : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_text_view()
  .set_first_baseline_to_top_height(first_baseline_to_top_height)
}

///|
/// Updates the bottom padding of the TextView so that `lastBaselineToBottomHeight` is the distance between the bottom of the TextView and the last line's baseline.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLastBaselineToBottomHeight(int)>
pub fn SwitchCompat::set_last_baseline_to_bottom_height(
  self : SwitchCompat,
  last_baseline_to_bottom_height : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_text_view()
  .set_last_baseline_to_bottom_height(last_baseline_to_bottom_height)
}

///|
/// Returns the distance between the first text baseline and the top of this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFirstBaselineToTopHeight()>
pub fn SwitchCompat::first_baseline_to_top_height(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().first_baseline_to_top_height()
}

///|
/// Returns the distance between the last text baseline and the bottom of this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLastBaselineToBottomHeight()>
pub fn SwitchCompat::last_baseline_to_bottom_height(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().last_baseline_to_bottom_height()
}

///|
/// Gets the autolink mask of the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoLinkMask()>
pub fn SwitchCompat::auto_link_mask(self : SwitchCompat) -> Int32 {
  self.as_text_view().auto_link_mask()
}

///|
/// Sets the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandle(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_text_select_handle(
  self : SwitchCompat,
  text_select_handle : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle(text_select_handle)
}

///|
/// Sets the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandle(int)>
pub fn SwitchCompat::set_text_select_handle_int(
  self : SwitchCompat,
  text_select_handle : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_int(text_select_handle)
}

///|
/// Returns the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandle()>
pub fn SwitchCompat::text_select_handle(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_select_handle()
}

///|
/// Sets the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleLeft(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_text_select_handle_left(
  self : SwitchCompat,
  text_select_handle_left : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_left(text_select_handle_left)
}

///|
/// Sets the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleLeft(int)>
pub fn SwitchCompat::set_text_select_handle_left_int(
  self : SwitchCompat,
  text_select_handle_left : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_left_int(text_select_handle_left)
}

///|
/// Returns the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandleLeft()>
pub fn SwitchCompat::text_select_handle_left(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_select_handle_left()
}

///|
/// Sets the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleRight(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_text_select_handle_right(
  self : SwitchCompat,
  text_select_handle_right : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_right(text_select_handle_right)
}

///|
/// Sets the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleRight(int)>
pub fn SwitchCompat::set_text_select_handle_right_int(
  self : SwitchCompat,
  text_select_handle_right : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_right_int(text_select_handle_right)
}

///|
/// Returns the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandleRight()>
pub fn SwitchCompat::text_select_handle_right(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_select_handle_right()
}

///|
/// Sets the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextCursorDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_text_cursor_drawable(
  self : SwitchCompat,
  text_cursor_drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_cursor_drawable(text_cursor_drawable)
}

///|
/// Sets the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextCursorDrawable(int)>
pub fn SwitchCompat::set_text_cursor_drawable_int(
  self : SwitchCompat,
  text_cursor_drawable : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_cursor_drawable_int(text_cursor_drawable)
}

///|
/// Returns the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextCursorDrawable()>
pub fn SwitchCompat::text_cursor_drawable(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_cursor_drawable()
}

///|
/// Sets the text appearance from the specified style resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextAppearance(int)>
pub fn SwitchCompat::set_text_appearance(
  self : SwitchCompat,
  res_id : Int32,
) -> Unit {
  self.as_text_view().set_text_appearance(res_id)
}

///|
/// Sets the text color, size, style, hint color, and highlight color from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextAppearance(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] SwitchCompat::set_text_appearance_context_int(
  self : SwitchCompat,
  context : T,
  res_id : Int32,
) -> Unit {
  self.as_text_view().set_text_appearance_context_int(context, res_id)
}

///|
/// Get the default primary `Locale` of the text in this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextLocale()>
pub fn SwitchCompat::text_locale(self : SwitchCompat) -> @JavaUtil.Locale {
  self.as_text_view().text_locale()
}

///|
/// Get the default `LocaleList` of the text in this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextLocales()>
pub fn SwitchCompat::text_locales(self : SwitchCompat) -> @AndroidOs.LocaleList {
  self.as_text_view().text_locales()
}

///|
/// Set the default `Locale` of the text in this TextView to a one-member `LocaleList` containing just the given Locale.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] SwitchCompat::set_text_locale(
  self : SwitchCompat,
  locale : T,
) -> Unit {
  self.as_text_view().set_text_locale(locale)
}

///|
/// Set the default `LocaleList` of the text in this TextView to the given value.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] SwitchCompat::set_text_locales(
  self : SwitchCompat,
  locales : T,
) -> Unit {
  self.as_text_view().set_text_locales(locales)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] SwitchCompat::on_configuration_changed(
  self : SwitchCompat,
  new_config : T,
) -> Unit {
  self.as_text_view().on_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSize()>
pub fn SwitchCompat::text_size(self : SwitchCompat) -> Float {
  self.as_text_view().text_size()
}

///|
/// Set the default text size to the given value, interpreted as "scaled pixel" units.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSize(float)>
pub fn SwitchCompat::set_text_size(self : SwitchCompat, size : Float) -> Unit {
  self.as_text_view().set_text_size(size)
}

///|
/// Set the default text size to a given unit and value.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSize(int,%20float)>
pub fn SwitchCompat::set_text_size_int_float(
  self : SwitchCompat,
  unit : Int32,
  size : Float,
) -> Unit {
  self.as_text_view().set_text_size_int_float(unit, size)
}

///|
/// Gets the text size unit defined by the developer.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSizeUnit()>
pub fn SwitchCompat::text_size_unit(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().text_size_unit()
}

///|
/// Gets the extent by which text should be stretched horizontally.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextScaleX()>
pub fn SwitchCompat::text_scale_x(self : SwitchCompat) -> Float {
  self.as_text_view().text_scale_x()
}

///|
/// Sets the horizontal scale factor for text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextScaleX(float)>
pub fn SwitchCompat::set_text_scale_x(
  self : SwitchCompat,
  size : Float,
) -> Unit {
  self.as_text_view().set_text_scale_x(size)
}

///|
/// Sets the typeface and style in which the text should be displayed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] SwitchCompat::set_typeface(
  self : SwitchCompat,
  tf : T?,
) -> Unit {
  self.as_text_view().set_typeface(tf)
}

///|
/// Gets the current `Typeface` that is used to style the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTypeface()>
pub fn SwitchCompat::typeface(
  self : SwitchCompat,
) -> @AndroidGraphics.Typeface? {
  self.as_text_view().typeface()
}

///|
/// Set the TextView's elegant height metrics flag.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setElegantTextHeight(boolean)>
pub fn SwitchCompat::set_elegant_text_height(
  self : SwitchCompat,
  elegant : Bool,
) -> Unit {
  self.as_text_view().set_elegant_text_height(elegant)
}

///|
/// Set whether to respect the ascent and descent of the fallback fonts that are used in displaying the text (which is needed to avoid text from consecutive lines running into each other).
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFallbackLineSpacing(boolean)>
pub fn SwitchCompat::set_fallback_line_spacing(
  self : SwitchCompat,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_fallback_line_spacing(enabled)
}

///|
/// Set true for using width of bounding box as a source of automatic line breaking and drawing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setUseBoundsForWidth(boolean)>
pub fn SwitchCompat::set_use_bounds_for_width(
  self : SwitchCompat,
  use_bounds_for_width : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_use_bounds_for_width(use_bounds_for_width)
}

///|
/// Returns true if using bounding box as a width, false for using advance as a width.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getUseBoundsForWidth()>
pub fn SwitchCompat::use_bounds_for_width(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().use_bounds_for_width()
}

///|
/// Set true for shifting the drawing x offset for showing overhang at the start position.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShiftDrawingOffsetForStartOverhang(boolean)>
pub fn SwitchCompat::set_shift_drawing_offset_for_start_overhang(
  self : SwitchCompat,
  shift_drawing_offset_for_start_overhang : Bool,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_text_view()
  .set_shift_drawing_offset_for_start_overhang(
    shift_drawing_offset_for_start_overhang,
  )
}

///|
/// Returns true if shifting the drawing x offset for start overhang.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShiftDrawingOffsetForStartOverhang()>
pub fn SwitchCompat::shift_drawing_offset_for_start_overhang(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().shift_drawing_offset_for_start_overhang()
}

///|
/// Set the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinimumFontMetrics(android.graphics.Paint.FontMetrics)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetrics] SwitchCompat::set_minimum_font_metrics(
  self : SwitchCompat,
  minimum_font_metrics : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_minimum_font_metrics(minimum_font_metrics)
}

///|
/// Get the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinimumFontMetrics()>
pub fn SwitchCompat::minimum_font_metrics(
  self : SwitchCompat,
) -> @AndroidGraphics.Paint_FontMetrics? raise @JniRuntime.JniError {
  self.as_text_view().minimum_font_metrics()
}

///|
/// Returns true if the locale preferred line height is used for the minimum line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isLocalePreferredLineHeightForMinimumUsed()>
pub fn SwitchCompat::is_locale_preferred_line_height_for_minimum_used(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_locale_preferred_line_height_for_minimum_used()
}

///|
/// Set true if the locale preferred line height is used for the minimum line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLocalePreferredLineHeightForMinimumUsed(boolean)>
pub fn SwitchCompat::set_locale_preferred_line_height_for_minimum_used(
  self : SwitchCompat,
  flag : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_locale_preferred_line_height_for_minimum_used(flag)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isFallbackLineSpacing()>
pub fn SwitchCompat::is_fallback_line_spacing(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_fallback_line_spacing()
}

///|
/// Get the value of the TextView's elegant height metrics flag.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isElegantTextHeight()>
pub fn SwitchCompat::is_elegant_text_height(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_elegant_text_height()
}

///|
/// Gets the text letter-space value, which determines the spacing between characters.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLetterSpacing()>
pub fn SwitchCompat::letter_spacing(self : SwitchCompat) -> Float {
  self.as_text_view().letter_spacing()
}

///|
/// Sets text letter-spacing in em units.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLetterSpacing(float)>
pub fn SwitchCompat::set_letter_spacing(
  self : SwitchCompat,
  letter_spacing : Float,
) -> Unit {
  self.as_text_view().set_letter_spacing(letter_spacing)
}

///|
/// Returns the font feature settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFontFeatureSettings()>
pub fn SwitchCompat::font_feature_settings(self : SwitchCompat) -> String? {
  self.as_text_view().font_feature_settings()
}

///|
/// Returns the font variation settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFontVariationSettings()>
pub fn SwitchCompat::font_variation_settings(self : SwitchCompat) -> String? {
  self.as_text_view().font_variation_settings()
}

///|
/// Sets the break strategy for breaking paragraphs into lines.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setBreakStrategy(int)>
pub fn SwitchCompat::set_break_strategy(
  self : SwitchCompat,
  break_strategy : Int32,
) -> Unit {
  self.as_text_view().set_break_strategy(break_strategy)
}

///|
/// Gets the current strategy for breaking paragraphs into lines.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBreakStrategy()>
pub fn SwitchCompat::break_strategy(self : SwitchCompat) -> Int32 {
  self.as_text_view().break_strategy()
}

///|
/// Sets the frequency of automatic hyphenation to use when determining word breaks.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHyphenationFrequency(int)>
pub fn SwitchCompat::set_hyphenation_frequency(
  self : SwitchCompat,
  hyphenation_frequency : Int32,
) -> Unit {
  self.as_text_view().set_hyphenation_frequency(hyphenation_frequency)
}

///|
/// Gets the current frequency of automatic hyphenation to be used when determining word breaks.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHyphenationFrequency()>
pub fn SwitchCompat::hyphenation_frequency(self : SwitchCompat) -> Int32 {
  self.as_text_view().hyphenation_frequency()
}

///|
/// Sets the line-break style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineBreakStyle(int)>
pub fn SwitchCompat::set_line_break_style(
  self : SwitchCompat,
  line_break_style : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_break_style(line_break_style)
}

///|
/// Sets the line-break word style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineBreakWordStyle(int)>
pub fn SwitchCompat::set_line_break_word_style(
  self : SwitchCompat,
  line_break_word_style : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_break_word_style(line_break_word_style)
}

///|
/// Gets the current line-break style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBreakStyle()>
pub fn SwitchCompat::line_break_style(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().line_break_style()
}

///|
/// Gets the current line-break word style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBreakWordStyle()>
pub fn SwitchCompat::line_break_word_style(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().line_break_word_style()
}

///|
/// Gets the parameters for text layout precomputation, for use with `PrecomputedText`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextMetricsParams()>
pub fn SwitchCompat::text_metrics_params(
  self : SwitchCompat,
) -> @AndroidText.PrecomputedText_Params raise @JniRuntime.JniError {
  self.as_text_view().text_metrics_params()
}

///|
/// Apply the text layout parameter.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextMetricsParams(android.text.PrecomputedText.Params)>
pub fn[T : @AndroidText.IsPrecomputedText_Params] SwitchCompat::set_text_metrics_params(
  self : SwitchCompat,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_metrics_params(params)
}

///|
/// Set justification mode.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setJustificationMode(int)>
pub fn SwitchCompat::set_justification_mode(
  self : SwitchCompat,
  justification_mode : Int32,
) -> Unit {
  self.as_text_view().set_justification_mode(justification_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getJustificationMode()>
pub fn SwitchCompat::justification_mode(self : SwitchCompat) -> Int32 {
  self.as_text_view().justification_mode()
}

///|
/// Sets font feature settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFontFeatureSettings(java.lang.String)>
pub fn SwitchCompat::set_font_feature_settings(
  self : SwitchCompat,
  font_feature_settings : String?,
) -> Unit {
  self.as_text_view().set_font_feature_settings(font_feature_settings)
}

///|
/// Sets TrueType or OpenType font variation settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFontVariationSettings(java.lang.String)>
pub fn SwitchCompat::set_font_variation_settings(
  self : SwitchCompat,
  font_variation_settings : String?,
) -> Bool {
  self.as_text_view().set_font_variation_settings(font_variation_settings)
}

///|
/// Sets the text color for all the states (normal, selected, focused) to be this color.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextColor(int)>
pub fn SwitchCompat::set_text_color(self : SwitchCompat, color : Int32) -> Unit {
  self.as_text_view().set_text_color(color)
}

///|
/// Sets the text color.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SwitchCompat::set_text_color_color_state_list(
  self : SwitchCompat,
  colors : T,
) -> Unit {
  self.as_text_view().set_text_color_color_state_list(colors)
}

///|
/// Gets the text colors for the different states (normal, selected, focused) of the TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextColors()>
pub fn SwitchCompat::text_colors(
  self : SwitchCompat,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().text_colors()
}

///|
/// Return the current color selected for normal text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCurrentTextColor()>
pub fn SwitchCompat::current_text_color(self : SwitchCompat) -> Int32 {
  self.as_text_view().current_text_color()
}

///|
/// Sets the color used to display the selection highlight.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHighlightColor(int)>
pub fn SwitchCompat::set_highlight_color(
  self : SwitchCompat,
  color : Int32,
) -> Unit {
  self.as_text_view().set_highlight_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHighlightColor()>
pub fn SwitchCompat::highlight_color(self : SwitchCompat) -> Int32 {
  self.as_text_view().highlight_color()
}

///|
/// Sets whether the soft input method will be made visible when this TextView gets focused.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShowSoftInputOnFocus(boolean)>
pub fn SwitchCompat::set_show_soft_input_on_focus(
  self : SwitchCompat,
  show : Bool,
) -> Unit {
  self.as_text_view().set_show_soft_input_on_focus(show)
}

///|
/// Returns whether the soft input method will be made visible when this TextView gets focused.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShowSoftInputOnFocus()>
pub fn SwitchCompat::show_soft_input_on_focus(self : SwitchCompat) -> Bool {
  self.as_text_view().show_soft_input_on_focus()
}

///|
/// Gives the text a shadow of the specified blur radius and color, the specified distance from its drawn position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShadowLayer(float,%20float,%20float,%20int)>
pub fn SwitchCompat::set_shadow_layer(
  self : SwitchCompat,
  radius : Float,
  dx : Float,
  dy : Float,
  color : Int32,
) -> Unit {
  self.as_text_view().set_shadow_layer(radius, dx, dy, color)
}

///|
/// Gets the radius of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowRadius()>
pub fn SwitchCompat::shadow_radius(self : SwitchCompat) -> Float {
  self.as_text_view().shadow_radius()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowDx()>
pub fn SwitchCompat::shadow_dx(self : SwitchCompat) -> Float {
  self.as_text_view().shadow_dx()
}

///|
/// Gets the vertical offset of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowDy()>
pub fn SwitchCompat::shadow_dy(self : SwitchCompat) -> Float {
  self.as_text_view().shadow_dy()
}

///|
/// Gets the color of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowColor()>
pub fn SwitchCompat::shadow_color(self : SwitchCompat) -> Int32 {
  self.as_text_view().shadow_color()
}

///|
/// Gets the `TextPaint` used for the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPaint()>
pub fn SwitchCompat::paint(self : SwitchCompat) -> @AndroidText.TextPaint? {
  self.as_text_view().paint()
}

///|
/// Sets the autolink mask of the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoLinkMask(int)>
pub fn SwitchCompat::set_auto_link_mask(
  self : SwitchCompat,
  mask : Int32,
) -> Unit {
  self.as_text_view().set_auto_link_mask(mask)
}

///|
/// Sets whether the movement method will automatically be set to `LinkMovementMethod` if `#setAutoLinkMask` has been set to nonzero and links are detected in `#setText`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinksClickable(boolean)>
pub fn SwitchCompat::set_links_clickable(
  self : SwitchCompat,
  whether : Bool,
) -> Unit {
  self.as_text_view().set_links_clickable(whether)
}

///|
/// Returns whether the movement method will automatically be set to `LinkMovementMethod` if `#setAutoLinkMask` has been set to nonzero and links are detected in `#setText`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLinksClickable()>
pub fn SwitchCompat::links_clickable(self : SwitchCompat) -> Bool {
  self.as_text_view().links_clickable()
}

///|
/// Returns the list of `android.text.style.URLSpan URLSpans` attached to the text (by `Linkify` or otherwise) if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getUrls()>
pub fn SwitchCompat::urls(
  self : SwitchCompat,
) -> @JniRuntime.JObjectArray[@AndroidTextStyle.URLSpan]? {
  self.as_text_view().urls()
}

///|
/// Sets the color of the hint text for all the states (disabled, focussed, selected...) of this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHintTextColor(int)>
pub fn SwitchCompat::set_hint_text_color_int(
  self : SwitchCompat,
  color : Int32,
) -> Unit {
  self.as_text_view().set_hint_text_color_int(color)
}

///|
/// Sets the color of the hint text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHintTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SwitchCompat::set_hint_text_color(
  self : SwitchCompat,
  colors : T,
) -> Unit {
  self.as_text_view().set_hint_text_color(colors)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHintTextColors()>
pub fn SwitchCompat::hint_text_colors(
  self : SwitchCompat,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().hint_text_colors()
}

///|
/// Return the current color selected to paint the hint text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCurrentHintTextColor()>
pub fn SwitchCompat::current_hint_text_color(self : SwitchCompat) -> Int32 {
  self.as_text_view().current_hint_text_color()
}

///|
/// Sets the color of links in the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinkTextColor(int)>
pub fn SwitchCompat::set_link_text_color_int(
  self : SwitchCompat,
  color : Int32,
) -> Unit {
  self.as_text_view().set_link_text_color_int(color)
}

///|
/// Sets the color of links in the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinkTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SwitchCompat::set_link_text_color(
  self : SwitchCompat,
  colors : T,
) -> Unit {
  self.as_text_view().set_link_text_color(colors)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLinkTextColors()>
pub fn SwitchCompat::link_text_colors(
  self : SwitchCompat,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().link_text_colors()
}

///|
/// Sets the horizontal alignment of the text and the vertical gravity that will be used when there is extra space in the TextView beyond what is required for the text itself.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setGravity(int)>
pub fn SwitchCompat::set_gravity(self : SwitchCompat, gravity : Int32) -> Unit {
  self.as_text_view().set_gravity(gravity)
}

///|
/// Returns the horizontal and vertical alignment of this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getGravity()>
pub fn SwitchCompat::gravity(self : SwitchCompat) -> Int32 {
  self.as_text_view().gravity()
}

///|
/// Gets the flags on the Paint being used to display the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPaintFlags()>
pub fn SwitchCompat::paint_flags(self : SwitchCompat) -> Int32 {
  self.as_text_view().paint_flags()
}

///|
/// Sets flags on the Paint being used to display the text and reflows the text if they are different from the old flags.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPaintFlags(int)>
pub fn SwitchCompat::set_paint_flags(
  self : SwitchCompat,
  flags : Int32,
) -> Unit {
  self.as_text_view().set_paint_flags(flags)
}

///|
/// Sets whether the text should be allowed to be wider than the View is.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHorizontallyScrolling(boolean)>
pub fn SwitchCompat::set_horizontally_scrolling(
  self : SwitchCompat,
  whether : Bool,
) -> Unit {
  self.as_text_view().set_horizontally_scrolling(whether)
}

///|
/// Returns whether the text is allowed to be wider than the View.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isHorizontallyScrollable()>
pub fn SwitchCompat::is_horizontally_scrollable(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_horizontally_scrollable()
}

///|
/// Sets the height of the TextView to be at least `minLines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinLines(int)>
pub fn SwitchCompat::set_min_lines(
  self : SwitchCompat,
  min_lines : Int32,
) -> Unit {
  self.as_text_view().set_min_lines(min_lines)
}

///|
/// Returns the minimum height of TextView in terms of number of lines or -1 if the minimum height was set using `#setMinHeight(int)` or `#setHeight(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinLines()>
pub fn SwitchCompat::min_lines(self : SwitchCompat) -> Int32 {
  self.as_text_view().min_lines()
}

///|
/// Sets the height of the TextView to be at least `minPixels` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinHeight(int)>
pub fn SwitchCompat::set_min_height(
  self : SwitchCompat,
  min_pixels : Int32,
) -> Unit {
  self.as_text_view().set_min_height(min_pixels)
}

///|
/// Returns the minimum height of TextView in terms of pixels or -1 if the minimum height was set using `#setMinLines(int)` or `#setLines(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinHeight()>
pub fn SwitchCompat::min_height(self : SwitchCompat) -> Int32 {
  self.as_text_view().min_height()
}

///|
/// Sets the height of the TextView to be at most `maxLines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxLines(int)>
pub fn SwitchCompat::set_max_lines(
  self : SwitchCompat,
  max_lines : Int32,
) -> Unit {
  self.as_text_view().set_max_lines(max_lines)
}

///|
/// Returns the maximum height of TextView in terms of number of lines or -1 if the maximum height was set using `#setMaxHeight(int)` or `#setHeight(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxLines()>
pub fn SwitchCompat::max_lines(self : SwitchCompat) -> Int32 {
  self.as_text_view().max_lines()
}

///|
/// Sets the height of the TextView to be at most `maxPixels` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxHeight(int)>
pub fn SwitchCompat::set_max_height(
  self : SwitchCompat,
  max_pixels : Int32,
) -> Unit {
  self.as_text_view().set_max_height(max_pixels)
}

///|
/// Returns the maximum height of TextView in terms of pixels or -1 if the maximum height was set using `#setMaxLines(int)` or `#setLines(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxHeight()>
pub fn SwitchCompat::max_height(self : SwitchCompat) -> Int32 {
  self.as_text_view().max_height()
}

///|
/// Sets the height of the TextView to be exactly `lines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLines(int)>
pub fn SwitchCompat::set_lines(self : SwitchCompat, lines : Int32) -> Unit {
  self.as_text_view().set_lines(lines)
}

///|
/// Sets the height of the TextView to be exactly pixels tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHeight(int)>
pub fn SwitchCompat::set_height(self : SwitchCompat, pixels : Int32) -> Unit {
  self.as_text_view().set_height(pixels)
}

///|
/// Sets the width of the TextView to be at least `minEms` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinEms(int)>
pub fn SwitchCompat::set_min_ems(self : SwitchCompat, min_ems : Int32) -> Unit {
  self.as_text_view().set_min_ems(min_ems)
}

///|
/// Returns the minimum width of TextView in terms of ems or -1 if the minimum width was set using `#setMinWidth(int)` or `#setWidth(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinEms()>
pub fn SwitchCompat::min_ems(self : SwitchCompat) -> Int32 {
  self.as_text_view().min_ems()
}

///|
/// Sets the width of the TextView to be at least `minPixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinWidth(int)>
pub fn SwitchCompat::set_min_width(
  self : SwitchCompat,
  min_pixels : Int32,
) -> Unit {
  self.as_text_view().set_min_width(min_pixels)
}

///|
/// Returns the minimum width of TextView in terms of pixels or -1 if the minimum width was set using `#setMinEms(int)` or `#setEms(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinWidth()>
pub fn SwitchCompat::min_width(self : SwitchCompat) -> Int32 {
  self.as_text_view().min_width()
}

///|
/// Sets the width of the TextView to be at most `maxEms` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxEms(int)>
pub fn SwitchCompat::set_max_ems(self : SwitchCompat, max_ems : Int32) -> Unit {
  self.as_text_view().set_max_ems(max_ems)
}

///|
/// Returns the maximum width of TextView in terms of ems or -1 if the maximum width was set using `#setMaxWidth(int)` or `#setWidth(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxEms()>
pub fn SwitchCompat::max_ems(self : SwitchCompat) -> Int32 {
  self.as_text_view().max_ems()
}

///|
/// Sets the width of the TextView to be at most `maxPixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxWidth(int)>
pub fn SwitchCompat::set_max_width(
  self : SwitchCompat,
  max_pixels : Int32,
) -> Unit {
  self.as_text_view().set_max_width(max_pixels)
}

///|
/// Returns the maximum width of TextView in terms of pixels or -1 if the maximum width was set using `#setMaxEms(int)` or `#setEms(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxWidth()>
pub fn SwitchCompat::max_width(self : SwitchCompat) -> Int32 {
  self.as_text_view().max_width()
}

///|
/// Sets the width of the TextView to be exactly `ems` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEms(int)>
pub fn SwitchCompat::set_ems(self : SwitchCompat, ems : Int32) -> Unit {
  self.as_text_view().set_ems(ems)
}

///|
/// Sets the width of the TextView to be exactly `pixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setWidth(int)>
pub fn SwitchCompat::set_width(self : SwitchCompat, pixels : Int32) -> Unit {
  self.as_text_view().set_width(pixels)
}

///|
/// Sets line spacing for this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineSpacing(float,%20float)>
pub fn SwitchCompat::set_line_spacing(
  self : SwitchCompat,
  add : Float,
  mult : Float,
) -> Unit {
  self.as_text_view().set_line_spacing(add, mult)
}

///|
/// Gets the line spacing multiplier
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineSpacingMultiplier()>
pub fn SwitchCompat::line_spacing_multiplier(self : SwitchCompat) -> Float {
  self.as_text_view().line_spacing_multiplier()
}

///|
/// Gets the line spacing extra space
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineSpacingExtra()>
pub fn SwitchCompat::line_spacing_extra(self : SwitchCompat) -> Float {
  self.as_text_view().line_spacing_extra()
}

///|
/// Sets an explicit line height for this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineHeight(int)>
pub fn SwitchCompat::set_line_height(
  self : SwitchCompat,
  line_height : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_height(line_height)
}

///|
/// Sets an explicit line height to a given unit and value for this TextView.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineHeight(int,%20float)>
pub fn SwitchCompat::set_line_height_float(
  self : SwitchCompat,
  unit : Int32,
  line_height : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_height_float(unit, line_height)
}

///|
/// Set Highlights
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHighlights(android.text.Highlights)>
pub fn[T : @AndroidText.IsHighlights] SwitchCompat::set_highlights(
  self : SwitchCompat,
  highlights : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_highlights(highlights)
}

///|
/// Returns highlights
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHighlights()>
pub fn SwitchCompat::highlights(
  self : SwitchCompat,
) -> @AndroidText.Highlights? raise @JniRuntime.JniError {
  self.as_text_view().highlights()
}

///|
/// Sets the search result ranges with flatten range representation.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSearchResultHighlights(int[])>
pub fn SwitchCompat::set_search_result_highlights(
  self : SwitchCompat,
  ranges : @JniRuntime.JIntArray?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_search_result_highlights(ranges)
}

///|
/// Gets the current search result ranges.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSearchResultHighlights()>
pub fn SwitchCompat::search_result_highlights(
  self : SwitchCompat,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  self.as_text_view().search_result_highlights()
}

///|
/// Sets the focused search result index.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFocusedSearchResultIndex(int)>
pub fn SwitchCompat::set_focused_search_result_index(
  self : SwitchCompat,
  index : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_focused_search_result_index(index)
}

///|
/// Gets the focused search result index.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedSearchResultIndex()>
pub fn SwitchCompat::focused_search_result_index(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().focused_search_result_index()
}

///|
/// Sets the search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSearchResultHighlightColor(int)>
pub fn SwitchCompat::set_search_result_highlight_color(
  self : SwitchCompat,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_search_result_highlight_color(color)
}

///|
/// Gets the search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSearchResultHighlightColor()>
pub fn SwitchCompat::search_result_highlight_color(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().search_result_highlight_color()
}

///|
/// Sets focused search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFocusedSearchResultHighlightColor(int)>
pub fn SwitchCompat::set_focused_search_result_highlight_color(
  self : SwitchCompat,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_focused_search_result_highlight_color(color)
}

///|
/// Gets focused search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedSearchResultHighlightColor()>
pub fn SwitchCompat::focused_search_result_highlight_color(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().focused_search_result_highlight_color()
}

///|
/// Convenience method to append the specified text to the TextView's display buffer, upgrading it to `android.widget.TextView.BufferType#EDITABLE` if it was not already editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::append(
  self : SwitchCompat,
  text : T,
) -> Unit {
  self.as_text_view().append(text)
}

///|
/// Convenience method to append the specified text slice to the TextView's display buffer, upgrading it to `android.widget.TextView.BufferType#EDITABLE` if it was not already editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::append_int_int(
  self : SwitchCompat,
  text : T,
  start : Int32,
  end : Int32,
) -> Unit {
  self.as_text_view().append_int_int(text, start, end)
}

///|
/// Control whether this text view saves its entire text contents when freezing to an icicle, in addition to dynamic state such as cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFreezesText(boolean)>
pub fn SwitchCompat::set_freezes_text(
  self : SwitchCompat,
  freezes_text : Bool,
) -> Unit {
  self.as_text_view().set_freezes_text(freezes_text)
}

///|
/// Return whether this text view is including its entire text contents in frozen icicles.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFreezesText()>
pub fn SwitchCompat::freezes_text(self : SwitchCompat) -> Bool {
  self.as_text_view().freezes_text()
}

///|
/// Sets the Factory used to create new `Editable Editables`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEditableFactory(android.text.Editable.Factory)>
pub fn[T : @AndroidText.IsEditable_Factory] SwitchCompat::set_editable_factory(
  self : SwitchCompat,
  factory : T,
) -> Unit {
  self.as_text_view().set_editable_factory(factory)
}

///|
/// Sets the Factory used to create new `Spannable Spannables`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSpannableFactory(android.text.Spannable.Factory)>
pub fn[T : @AndroidText.IsSpannable_Factory] SwitchCompat::set_spannable_factory(
  self : SwitchCompat,
  factory : T,
) -> Unit {
  self.as_text_view().set_spannable_factory(factory)
}

///|
/// Sets the text to be displayed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_text(
  self : SwitchCompat,
  text : T,
) -> Unit {
  self.as_text_view().set_text(text)
}

///|
/// Sets the text to be displayed but retains the cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextKeepState(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_text_keep_state(
  self : SwitchCompat,
  text : T,
) -> Unit {
  self.as_text_view().set_text_keep_state(text)
}

///|
/// Sets the text to be displayed and the `android.widget.TextView.BufferType`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(java.lang.CharSequence,%20android.widget.TextView.BufferType)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidWidget.IsTextView_BufferType] SwitchCompat::set_text_buffer_type(
  self : SwitchCompat,
  text : T0,
  type_ : T1,
) -> Unit {
  self.as_text_view().set_text_buffer_type(text, type_)
}

///|
/// Sets the TextView to display the specified slice of the specified char array.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(char[],%20int,%20int)>
pub fn SwitchCompat::set_text_array_char_int_int(
  self : SwitchCompat,
  text : @JniRuntime.JCharArray,
  start : Int32,
  len : Int32,
) -> Unit {
  self.as_text_view().set_text_array_char_int_int(text, start, len)
}

///|
/// Sets the text to be displayed and the `android.widget.TextView.BufferType` but retains the cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextKeepState(java.lang.CharSequence,%20android.widget.TextView.BufferType)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidWidget.IsTextView_BufferType] SwitchCompat::set_text_keep_state_buffer_type(
  self : SwitchCompat,
  text : T0,
  type_ : T1,
) -> Unit {
  self.as_text_view().set_text_keep_state_buffer_type(text, type_)
}

///|
/// Sets the text to be displayed using a string resource identifier.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(int)>
pub fn SwitchCompat::set_text_int(self : SwitchCompat, resid : Int32) -> Unit {
  self.as_text_view().set_text_int(resid)
}

///|
/// Sets the text to be displayed using a string resource identifier and the `android.widget.TextView.BufferType`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(int,%20android.widget.TextView.BufferType)>
pub fn[T : @AndroidWidget.IsTextView_BufferType] SwitchCompat::set_text_int_buffer_type(
  self : SwitchCompat,
  resid : Int32,
  type_ : T,
) -> Unit {
  self.as_text_view().set_text_int_buffer_type(resid, type_)
}

///|
/// Sets the text to be displayed when the text of the TextView is empty.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHint(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_hint(
  self : SwitchCompat,
  hint : T,
) -> Unit {
  self.as_text_view().set_hint(hint)
}

///|
/// Sets the text to be displayed when the text of the TextView is empty, from a resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHint(int)>
pub fn SwitchCompat::set_hint_int(self : SwitchCompat, resid : Int32) -> Unit {
  self.as_text_view().set_hint_int(resid)
}

///|
/// Returns the hint that is displayed when the text of the TextView is empty.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHint()>
pub fn SwitchCompat::hint(self : SwitchCompat) -> @JavaLang.CharSequence? {
  self.as_text_view().hint()
}

///|
/// Returns if the text is constrained to a single horizontally scrolling line ignoring new line characters instead of letting it wrap onto multiple lines.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isSingleLine()>
pub fn SwitchCompat::is_single_line(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_single_line()
}

///|
/// Set the type of the content with a constant as defined for `EditorInfo#inputType`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setInputType(int)>
pub fn SwitchCompat::set_input_type(self : SwitchCompat, type_ : Int32) -> Unit {
  self.as_text_view().set_input_type(type_)
}

///|
/// Directly change the content type integer of the text view, without modifying any other state.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setRawInputType(int)>
pub fn SwitchCompat::set_raw_input_type(
  self : SwitchCompat,
  type_ : Int32,
) -> Unit {
  self.as_text_view().set_raw_input_type(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutofillHints()>
pub fn SwitchCompat::autofill_hints(
  self : SwitchCompat,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_text_view().autofill_hints()
}

///|
/// Get the type of the editable content.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getInputType()>
pub fn SwitchCompat::input_type(self : SwitchCompat) -> Int32 {
  self.as_text_view().input_type()
}

///|
/// Change the editor type integer associated with the text view, which is reported to an Input Method Editor (IME) with `EditorInfo#imeOptions` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeOptions(int)>
pub fn SwitchCompat::set_ime_options(
  self : SwitchCompat,
  ime_options : Int32,
) -> Unit {
  self.as_text_view().set_ime_options(ime_options)
}

///|
/// Get the type of the Input Method Editor (IME).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeOptions()>
pub fn SwitchCompat::ime_options(self : SwitchCompat) -> Int32 {
  self.as_text_view().ime_options()
}

///|
/// Change the custom IME action associated with the text view, which will be reported to an IME with `EditorInfo#actionLabel` and `EditorInfo#actionId` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeActionLabel(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_ime_action_label(
  self : SwitchCompat,
  label : T,
  action_id : Int32,
) -> Unit {
  self.as_text_view().set_ime_action_label(label, action_id)
}

///|
/// Get the IME action label previous set with `#setImeActionLabel`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeActionLabel()>
pub fn SwitchCompat::ime_action_label(
  self : SwitchCompat,
) -> @JavaLang.CharSequence? {
  self.as_text_view().ime_action_label()
}

///|
/// Get the IME action ID previous set with `#setImeActionLabel`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeActionId()>
pub fn SwitchCompat::ime_action_id(self : SwitchCompat) -> Int32 {
  self.as_text_view().ime_action_id()
}

///|
/// Set a special listener to be called when an action is performed on the text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setOnEditorActionListener(android.widget.TextView.OnEditorActionListener)>
pub fn[T : @AndroidWidget.IsTextView_OnEditorActionListener] SwitchCompat::set_on_editor_action_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_text_view().set_on_editor_action_listener(l)
}

///|
/// Called when an attached input method calls `InputConnection#performEditorAction(int)` InputConnection.performEditorAction()} for this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onEditorAction(int)>
pub fn SwitchCompat::on_editor_action(
  self : SwitchCompat,
  action_code : Int32,
) -> Unit {
  self.as_text_view().on_editor_action(action_code)
}

///|
/// Set the private content type of the text, which is the `EditorInfo#privateImeOptions EditorInfo.privateImeOptions` field that will be filled in when creating an input connection.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPrivateImeOptions(java.lang.String)>
pub fn SwitchCompat::set_private_ime_options(
  self : SwitchCompat,
  type_ : String,
) -> Unit {
  self.as_text_view().set_private_ime_options(type_)
}

///|
/// Get the private type of the content.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPrivateImeOptions()>
pub fn SwitchCompat::private_ime_options(self : SwitchCompat) -> String? {
  self.as_text_view().private_ime_options()
}

///|
/// Set the extra input data of the text, which is the `EditorInfo#extras TextBoxAttribute.extras` Bundle that will be filled in when creating an input connection.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setInputExtras(int)>
pub fn SwitchCompat::set_input_extras(
  self : SwitchCompat,
  xml_res_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_input_extras(xml_res_id)
}

///|
/// Retrieve the input extras currently associated with the text view, which can be viewed as well as modified.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getInputExtras(boolean)>
pub fn SwitchCompat::get_input_extras(
  self : SwitchCompat,
  create : Bool,
) -> @AndroidOs.Bundle? {
  self.as_text_view().get_input_extras(create)
}

///|
/// Change "hint" locales associated with the text view, which will be reported to an IME with `EditorInfo#hintLocales` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeHintLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] SwitchCompat::set_ime_hint_locales(
  self : SwitchCompat,
  hint_locales : T?,
) -> Unit {
  self.as_text_view().set_ime_hint_locales(hint_locales)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeHintLocales()>
pub fn SwitchCompat::ime_hint_locales(
  self : SwitchCompat,
) -> @AndroidOs.LocaleList? {
  self.as_text_view().ime_hint_locales()
}

///|
/// Returns the error message that was set to be displayed with `#setError`, or null if no error was set or if it the error was cleared by the widget after user input.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getError()>
pub fn SwitchCompat::error(self : SwitchCompat) -> @JavaLang.CharSequence? {
  self.as_text_view().error()
}

///|
/// Sets the right-hand compound drawable of the TextView to the "error" icon and sets an error message that will be displayed in a popup when the TextView has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setError(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_error(
  self : SwitchCompat,
  error : T,
) -> Unit {
  self.as_text_view().set_error(error)
}

///|
/// Sets the right-hand compound drawable of the TextView to the specified icon and sets an error message that will be displayed in a popup when the TextView has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setError(java.lang.CharSequence,%20android.graphics.drawable.Drawable)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_error_drawable(
  self : SwitchCompat,
  error : T0,
  icon : T1,
) -> Unit {
  self.as_text_view().set_error_drawable(error, icon)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFrame(int,%20int,%20int,%20int)>
pub fn SwitchCompat::set_frame(
  self : SwitchCompat,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Bool {
  self.as_text_view().set_frame(l, t, r, b)
}

///|
/// Returns the current list of input filters.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFilters()>
pub fn SwitchCompat::filters(
  self : SwitchCompat,
) -> @JniRuntime.JObjectArray[@AndroidText.InputFilter]? {
  self.as_text_view().filters()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onPreDraw()>
pub fn SwitchCompat::on_pre_draw(self : SwitchCompat) -> Bool {
  self.as_text_view().on_pre_draw()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onAttachedToWindow()>
pub fn SwitchCompat::on_attached_to_window(self : SwitchCompat) -> Unit {
  self.as_text_view().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onScreenStateChanged(int)>
pub fn SwitchCompat::on_screen_state_changed(
  self : SwitchCompat,
  screen_state : Int32,
) -> Unit {
  self.as_text_view().on_screen_state_changed(screen_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isPaddingOffsetRequired()>
pub fn SwitchCompat::is_padding_offset_required(self : SwitchCompat) -> Bool {
  self.as_text_view().is_padding_offset_required()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLeftPaddingOffset()>
pub fn SwitchCompat::left_padding_offset(self : SwitchCompat) -> Int32 {
  self.as_text_view().left_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTopPaddingOffset()>
pub fn SwitchCompat::top_padding_offset(self : SwitchCompat) -> Int32 {
  self.as_text_view().top_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBottomPaddingOffset()>
pub fn SwitchCompat::bottom_padding_offset(self : SwitchCompat) -> Int32 {
  self.as_text_view().bottom_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getRightPaddingOffset()>
pub fn SwitchCompat::right_padding_offset(self : SwitchCompat) -> Int32 {
  self.as_text_view().right_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::invalidate_drawable(
  self : SwitchCompat,
  drawable : T,
) -> Unit {
  self.as_text_view().invalidate_drawable(drawable)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#hasOverlappingRendering()>
pub fn SwitchCompat::has_overlapping_rendering(self : SwitchCompat) -> Bool {
  self.as_text_view().has_overlapping_rendering()
}

///|
/// Returns the state of the `textIsSelectable` flag (See `#setTextIsSelectable setTextIsSelectable()`).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isTextSelectable()>
pub fn SwitchCompat::is_text_selectable(self : SwitchCompat) -> Bool {
  self.as_text_view().is_text_selectable()
}

///|
/// Sets whether the content of this view is selectable by the user.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextIsSelectable(boolean)>
pub fn SwitchCompat::set_text_is_selectable(
  self : SwitchCompat,
  selectable : Bool,
) -> Unit {
  self.as_text_view().set_text_is_selectable(selectable)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::get_focused_rect(
  self : SwitchCompat,
  r : T,
) -> Unit {
  self.as_text_view().get_focused_rect(r)
}

///|
/// Return the number of lines of text, or 0 if the internal Layout has not been built.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineCount()>
pub fn SwitchCompat::line_count(self : SwitchCompat) -> Int32 {
  self.as_text_view().line_count()
}

///|
/// Return the baseline for the specified line (0...getLineCount() - 1) If bounds is not null, return the top, left, right, bottom extents of the specified line in it.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBounds(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::get_line_bounds(
  self : SwitchCompat,
  line : Int32,
  bounds : T,
) -> Int32 {
  self.as_text_view().get_line_bounds(line, bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBaseline()>
pub fn SwitchCompat::baseline(self : SwitchCompat) -> Int32 {
  self.as_text_view().baseline()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SwitchCompat::on_key_pre_ime(
  self : SwitchCompat,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_text_view().on_key_pre_ime(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SwitchCompat::on_key_down(
  self : SwitchCompat,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_text_view().on_key_down(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SwitchCompat::on_key_multiple(
  self : SwitchCompat,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_text_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SwitchCompat::on_key_up(
  self : SwitchCompat,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_text_view().on_key_up(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCheckIsTextEditor()>
pub fn SwitchCompat::on_check_is_text_editor(self : SwitchCompat) -> Bool {
  self.as_text_view().on_check_is_text_editor()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateInputConnection(android.view.inputmethod.EditorInfo)>
pub fn[T : @AndroidViewInputmethod.IsEditorInfo] SwitchCompat::on_create_input_connection(
  self : SwitchCompat,
  out_attrs : T,
) -> @AndroidViewInputmethod.InputConnection? {
  self.as_text_view().on_create_input_connection(out_attrs)
}

///|
/// If this TextView contains editable content, extract a portion of it based on the information in request in to outText.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#extractText(android.view.inputmethod.ExtractedTextRequest,%20android.view.inputmethod.ExtractedText)>
pub fn[
  T0 : @AndroidViewInputmethod.IsExtractedTextRequest,
  T1 : @AndroidViewInputmethod.IsExtractedText,
] SwitchCompat::extract_text(
  self : SwitchCompat,
  request : T0,
  out_text : T1,
) -> Bool {
  self.as_text_view().extract_text(request, out_text)
}

///|
/// Apply to this text view the given extracted text, as previously returned by `#extractText(ExtractedTextRequest, ExtractedText)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setExtractedText(android.view.inputmethod.ExtractedText)>
pub fn[T : @AndroidViewInputmethod.IsExtractedText] SwitchCompat::set_extracted_text(
  self : SwitchCompat,
  text : T,
) -> Unit {
  self.as_text_view().set_extracted_text(text)
}

///|
/// Called by the framework in response to a text completion from the current input method, provided by it calling `InputConnection#commitCompletion` InputConnection.commitCompletion()}.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCommitCompletion(android.view.inputmethod.CompletionInfo)>
pub fn[T : @AndroidViewInputmethod.IsCompletionInfo] SwitchCompat::on_commit_completion(
  self : SwitchCompat,
  text : T,
) -> Unit {
  self.as_text_view().on_commit_completion(text)
}

///|
/// Called by the framework in response to a text auto-correction (such as fixing a typo using a dictionary) from the current input method, provided by it calling `InputConnection#commitCorrection(CorrectionInfo) InputConnec`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCommitCorrection(android.view.inputmethod.CorrectionInfo)>
pub fn[T : @AndroidViewInputmethod.IsCorrectionInfo] SwitchCompat::on_commit_correction(
  self : SwitchCompat,
  info : T,
) -> Unit {
  self.as_text_view().on_commit_correction(info)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#beginBatchEdit()>
pub fn SwitchCompat::begin_batch_edit(self : SwitchCompat) -> Unit {
  self.as_text_view().begin_batch_edit()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#endBatchEdit()>
pub fn SwitchCompat::end_batch_edit(self : SwitchCompat) -> Unit {
  self.as_text_view().end_batch_edit()
}

///|
/// Called by the framework in response to a request to begin a batch of edit operations through a call to link `#beginBatchEdit()`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onBeginBatchEdit()>
pub fn SwitchCompat::on_begin_batch_edit(self : SwitchCompat) -> Unit {
  self.as_text_view().on_begin_batch_edit()
}

///|
/// Called by the framework in response to a request to end a batch of edit operations through a call to link `#endBatchEdit`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onEndBatchEdit()>
pub fn SwitchCompat::on_end_batch_edit(self : SwitchCompat) -> Unit {
  self.as_text_view().on_end_batch_edit()
}

///|
/// Called by the framework in response to a private command from the current method, provided by it calling `InputConnection#performPrivateCommand` InputConnection.performPrivateCommand()}.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onPrivateIMECommand(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SwitchCompat::on_private_ime_command(
  self : SwitchCompat,
  action : String,
  data : T,
) -> Bool {
  self.as_text_view().on_private_ime_command(action, data)
}

///|
/// Set whether the TextView includes extra top and bottom padding to make room for accents that go above the normal ascent and descent.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setIncludeFontPadding(boolean)>
pub fn SwitchCompat::set_include_font_padding(
  self : SwitchCompat,
  includepad : Bool,
) -> Unit {
  self.as_text_view().set_include_font_padding(includepad)
}

///|
/// Gets whether the TextView includes extra top and bottom padding to make room for accents that go above the normal ascent and descent.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getIncludeFontPadding()>
pub fn SwitchCompat::include_font_padding(self : SwitchCompat) -> Bool {
  self.as_text_view().include_font_padding()
}

///|
/// Move the point, specified by the offset, into the view if it is needed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#bringPointIntoView(int)>
pub fn SwitchCompat::bring_point_into_view(
  self : SwitchCompat,
  offset : Int32,
) -> Bool {
  self.as_text_view().bring_point_into_view(offset)
}

///|
/// Move the insertion position of the given offset into visible area of the View.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#bringPointIntoView(int,%20boolean)>
pub fn SwitchCompat::bring_point_into_view_bool(
  self : SwitchCompat,
  offset : Int32,
  request_rect_without_focus : Bool,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_text_view()
  .bring_point_into_view_bool(offset, request_rect_without_focus)
}

///|
/// Move the cursor, if needed, so that it is at an offset that is visible to the user.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#moveCursorToVisibleOffset()>
pub fn SwitchCompat::move_cursor_to_visible_offset(self : SwitchCompat) -> Bool {
  self.as_text_view().move_cursor_to_visible_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeScroll()>
pub fn SwitchCompat::compute_scroll(self : SwitchCompat) -> Unit {
  self.as_text_view().compute_scroll()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#debug(int)>
pub fn SwitchCompat::debug(self : SwitchCompat, depth : Int32) -> Unit {
  self.as_text_view().debug(depth)
}

///|
/// Convenience for `Selection#getSelectionStart`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSelectionStart()>
pub fn SwitchCompat::selection_start(self : SwitchCompat) -> Int32 {
  self.as_text_view().selection_start()
}

///|
/// Convenience for `Selection#getSelectionEnd`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSelectionEnd()>
pub fn SwitchCompat::selection_end(self : SwitchCompat) -> Int32 {
  self.as_text_view().selection_end()
}

///|
/// Return true iff there is a selection of nonzero length inside this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#hasSelection()>
pub fn SwitchCompat::has_selection(self : SwitchCompat) -> Bool {
  self.as_text_view().has_selection()
}

///|
/// Sets the properties of this field (lines, horizontally scrolling, transformation method) to be for a single-line input.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSingleLine()>
pub fn SwitchCompat::set_single_line(self : SwitchCompat) -> Unit {
  self.as_text_view().set_single_line()
}

///|
/// Checks whether the transformation method applied to this TextView is set to ALL CAPS.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isAllCaps()>
pub fn SwitchCompat::is_all_caps(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_all_caps()
}

///|
/// If true, sets the properties of this field (number of lines, horizontally scrolling, transformation method) to be for a single-line input; if false, restores these to the default conditions.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSingleLine(boolean)>
pub fn SwitchCompat::set_single_line_bool(
  self : SwitchCompat,
  single_line : Bool,
) -> Unit {
  self.as_text_view().set_single_line_bool(single_line)
}

///|
/// Causes words in the text that are longer than the view's width to be ellipsized instead of broken in the middle.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEllipsize(android.text.TextUtils.TruncateAt)>
pub fn[T : @AndroidText.IsTextUtils_TruncateAt] SwitchCompat::set_ellipsize(
  self : SwitchCompat,
  where_ : T,
) -> Unit {
  self.as_text_view().set_ellipsize(where_)
}

///|
/// Sets how many times to repeat the marquee animation.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMarqueeRepeatLimit(int)>
pub fn SwitchCompat::set_marquee_repeat_limit(
  self : SwitchCompat,
  marquee_limit : Int32,
) -> Unit {
  self.as_text_view().set_marquee_repeat_limit(marquee_limit)
}

///|
/// Gets the number of times the marquee animation is repeated.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMarqueeRepeatLimit()>
pub fn SwitchCompat::marquee_repeat_limit(self : SwitchCompat) -> Int32 {
  self.as_text_view().marquee_repeat_limit()
}

///|
/// Returns where, if anywhere, words that are longer than the view is wide should be ellipsized.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getEllipsize()>
pub fn SwitchCompat::ellipsize(
  self : SwitchCompat,
) -> @AndroidText.TextUtils_TruncateAt? {
  self.as_text_view().ellipsize()
}

///|
/// Set the TextView so that when it takes focus, all the text is selected.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSelectAllOnFocus(boolean)>
pub fn SwitchCompat::set_select_all_on_focus(
  self : SwitchCompat,
  select_all_on_focus : Bool,
) -> Unit {
  self.as_text_view().set_select_all_on_focus(select_all_on_focus)
}

///|
/// Set whether the cursor is visible.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCursorVisible(boolean)>
pub fn SwitchCompat::set_cursor_visible(
  self : SwitchCompat,
  visible : Bool,
) -> Unit {
  self.as_text_view().set_cursor_visible(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isCursorVisible()>
pub fn SwitchCompat::is_cursor_visible(self : SwitchCompat) -> Bool {
  self.as_text_view().is_cursor_visible()
}

///|
/// This method is called when the text is changed, in case any subclasses would like to know.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::on_text_changed_hook(
  self : SwitchCompat,
  text : T,
  start : Int32,
  length_before : Int32,
  length_after : Int32,
) -> Unit {
  self
  .as_text_view()
  .on_text_changed_hook(text, start, length_before, length_after)
}

///|
/// This method is called when the selection has changed, in case any subclasses would like to know.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onSelectionChanged(int,%20int)>
pub fn SwitchCompat::on_selection_changed(
  self : SwitchCompat,
  sel_start : Int32,
  sel_end : Int32,
) -> Unit {
  self.as_text_view().on_selection_changed(sel_start, sel_end)
}

///|
/// Adds a TextWatcher to the list of those whose methods are called whenever this TextView's text changes.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#addTextChangedListener(android.text.TextWatcher)>
pub fn[T : @AndroidText.IsTextWatcher] SwitchCompat::add_text_changed_listener(
  self : SwitchCompat,
  watcher : T,
) -> Unit {
  self.as_text_view().add_text_changed_listener(watcher)
}

///|
/// Removes the specified TextWatcher from the list of those whose methods are called whenever this TextView's text changes.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#removeTextChangedListener(android.text.TextWatcher)>
pub fn[T : @AndroidText.IsTextWatcher] SwitchCompat::remove_text_changed_listener(
  self : SwitchCompat,
  watcher : T,
) -> Unit {
  self.as_text_view().remove_text_changed_listener(watcher)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::on_focus_changed(
  self : SwitchCompat,
  focused : Bool,
  direction : Int32,
  previously_focused_rect : T,
) -> Unit {
  self
  .as_text_view()
  .on_focus_changed(focused, direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onWindowFocusChanged(boolean)>
pub fn SwitchCompat::on_window_focus_changed(
  self : SwitchCompat,
  has_window_focus : Bool,
) -> Unit {
  self.as_text_view().on_window_focus_changed(has_window_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] SwitchCompat::on_visibility_changed(
  self : SwitchCompat,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_text_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onVisibilityAggregated(boolean)>
pub fn SwitchCompat::on_visibility_aggregated(
  self : SwitchCompat,
  is_visible : Bool,
) -> Unit {
  self.as_text_view().on_visibility_aggregated(is_visible)
}

///|
/// Use `BaseInputConnection#removeComposingSpans` BaseInputConnection.removeComposingSpans()} to remove any IME composing state from this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#clearComposingText()>
pub fn SwitchCompat::clear_composing_text(self : SwitchCompat) -> Unit {
  self.as_text_view().clear_composing_text()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSelected(boolean)>
pub fn SwitchCompat::set_selected(self : SwitchCompat, selected : Bool) -> Unit {
  self.as_text_view().set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::on_generic_motion_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_text_view().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] SwitchCompat::on_create_context_menu(
  self : SwitchCompat,
  menu : T,
) -> Unit {
  self.as_text_view().on_create_context_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#showContextMenu()>
pub fn SwitchCompat::show_context_menu(self : SwitchCompat) -> Bool {
  self.as_text_view().show_context_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#showContextMenu(float,%20float)>
pub fn SwitchCompat::show_context_menu_float_float(
  self : SwitchCompat,
  x : Float,
  y : Float,
) -> Bool {
  self.as_text_view().show_context_menu_float_float(x, y)
}

///|
/// Returns true, only while processing a touch gesture, if the initial touch down event caused focus to move to the text view and as a result its selection changed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#didTouchFocusSelect()>
pub fn SwitchCompat::did_touch_focus_select(self : SwitchCompat) -> Bool {
  self.as_text_view().did_touch_focus_select()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#cancelLongPress()>
pub fn SwitchCompat::cancel_long_press(self : SwitchCompat) -> Unit {
  self.as_text_view().cancel_long_press()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::on_trackball_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_text_view().on_trackball_event(event)
}

///|
/// Sets the Scroller used for producing a scrolling animation
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setScroller(android.widget.Scroller)>
pub fn[T : @AndroidWidget.IsScroller] SwitchCompat::set_scroller(
  self : SwitchCompat,
  s : T,
) -> Unit {
  self.as_text_view().set_scroller(s)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLeftFadingEdgeStrength()>
pub fn SwitchCompat::left_fading_edge_strength(self : SwitchCompat) -> Float {
  self.as_text_view().left_fading_edge_strength()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getRightFadingEdgeStrength()>
pub fn SwitchCompat::right_fading_edge_strength(self : SwitchCompat) -> Float {
  self.as_text_view().right_fading_edge_strength()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeHorizontalScrollRange()>
pub fn SwitchCompat::compute_horizontal_scroll_range(
  self : SwitchCompat,
) -> Int32 {
  self.as_text_view().compute_horizontal_scroll_range()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeVerticalScrollRange()>
pub fn SwitchCompat::compute_vertical_scroll_range(
  self : SwitchCompat,
) -> Int32 {
  self.as_text_view().compute_vertical_scroll_range()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeVerticalScrollExtent()>
pub fn SwitchCompat::compute_vertical_scroll_extent(
  self : SwitchCompat,
) -> Int32 {
  self.as_text_view().compute_vertical_scroll_extent()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/widget/TextView#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] SwitchCompat::find_views_with_text(
  self : SwitchCompat,
  out_views : T0,
  searched : T1,
  flags : Int32,
) -> Unit {
  self.as_text_view().find_views_with_text(out_views, searched, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SwitchCompat::on_key_shortcut(
  self : SwitchCompat,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_text_view().on_key_shortcut(key_code, event)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isAutoHandwritingEnabled()>
pub fn SwitchCompat::is_auto_handwriting_enabled(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_auto_handwriting_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#addExtraDataToAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidViewAccessibility.IsAccessibilityNodeInfo,
  T2 : @AndroidOs.IsBundle,
] SwitchCompat::add_extra_data_to_accessibility_node_info(
  self : SwitchCompat,
  info : T0,
  extra_data_key : String,
  arguments : T2,
) -> Unit {
  self
  .as_text_view()
  .add_extra_data_to_accessibility_node_info(info, extra_data_key, arguments)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#sendAccessibilityEventUnchecked(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] SwitchCompat::send_accessibility_event_unchecked(
  self : SwitchCompat,
  event : T,
) -> Unit {
  self.as_text_view().send_accessibility_event_unchecked(event)
}

///|
/// Returns whether this text view is a current input method target.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isInputMethodTarget()>
pub fn SwitchCompat::is_input_method_target(self : SwitchCompat) -> Bool {
  self.as_text_view().is_input_method_target()
}

///|
/// Called when a context menu option for the text view is selected.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTextContextMenuItem(int)>
pub fn SwitchCompat::on_text_context_menu_item(
  self : SwitchCompat,
  id : Int32,
) -> Bool {
  self.as_text_view().on_text_context_menu_item(id)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#performLongClick()>
pub fn SwitchCompat::perform_long_click(self : SwitchCompat) -> Bool {
  self.as_text_view().perform_long_click()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onScrollChanged(int,%20int,%20int,%20int)>
pub fn SwitchCompat::on_scroll_changed(
  self : SwitchCompat,
  horiz : Int32,
  vert : Int32,
  old_horiz : Int32,
  old_vert : Int32,
) -> Unit {
  self.as_text_view().on_scroll_changed(horiz, vert, old_horiz, old_vert)
}

///|
/// Return whether or not suggestions are enabled on this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isSuggestionsEnabled()>
pub fn SwitchCompat::is_suggestions_enabled(self : SwitchCompat) -> Bool {
  self.as_text_view().is_suggestions_enabled()
}

///|
/// If provided, this ActionMode.Callback will be used to create the ActionMode when text insertion is initiated in this View.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCustomInsertionActionModeCallback(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] SwitchCompat::set_custom_insertion_action_mode_callback(
  self : SwitchCompat,
  action_mode_callback : T,
) -> Unit {
  self
  .as_text_view()
  .set_custom_insertion_action_mode_callback(action_mode_callback)
}

///|
/// Retrieves the value set in `#setCustomInsertionActionModeCallback`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCustomInsertionActionModeCallback()>
pub fn SwitchCompat::custom_insertion_action_mode_callback(
  self : SwitchCompat,
) -> @AndroidView.ActionMode_Callback? {
  self.as_text_view().custom_insertion_action_mode_callback()
}

///|
/// Sets the `TextClassifier` for this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextClassifier(android.view.textclassifier.TextClassifier)>
pub fn[T : @AndroidViewTextclassifier.IsTextClassifier] SwitchCompat::set_text_classifier(
  self : SwitchCompat,
  text_classifier : T?,
) -> Unit {
  self.as_text_view().set_text_classifier(text_classifier)
}

///|
/// Returns the `TextClassifier` used by this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextClassifier()>
pub fn SwitchCompat::text_classifier(
  self : SwitchCompat,
) -> @AndroidViewTextclassifier.TextClassifier {
  self.as_text_view().text_classifier()
}

///|
/// Get the character offset closest to the specified absolute position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getOffsetForPosition(float,%20float)>
pub fn SwitchCompat::get_offset_for_position(
  self : SwitchCompat,
  x : Float,
  y : Float,
) -> Int32 {
  self.as_text_view().get_offset_for_position(x, y)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] SwitchCompat::on_drag_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_text_view().on_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onRtlPropertiesChanged(int)>
pub fn SwitchCompat::on_rtl_properties_changed(
  self : SwitchCompat,
  layout_direction : Int32,
) -> Unit {
  self.as_text_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Returns resolved `TextDirectionHeuristic` that will be used for text layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextDirectionHeuristic()>
pub fn SwitchCompat::text_direction_heuristic(
  self : SwitchCompat,
) -> @AndroidText.TextDirectionHeuristic raise @JniRuntime.JniError {
  self.as_text_view().text_direction_heuristic()
}

///|
/// Default `TextView` implementation for receiving content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] SwitchCompat::on_receive_content(
  self : SwitchCompat,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_text_view().on_receive_content(payload)
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] SwitchCompat::on_create_view_translation_request(
  self : SwitchCompat,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_text_view()
  .on_create_view_translation_request(supported_formats, requests_collector)
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn SwitchCompat::get_attribute_resolution_stack(
  self : SwitchCompat,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn SwitchCompat::attribute_source_resource_map(
  self : SwitchCompat,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn SwitchCompat::explicit_style(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn SwitchCompat::is_showing_layout_bounds(
  self : SwitchCompat,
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
] SwitchCompat::save_attribute_data_for_styleable(
  self : SwitchCompat,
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
pub fn SwitchCompat::to_string_(self : SwitchCompat) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn SwitchCompat::vertical_fading_edge_length(self : SwitchCompat) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn SwitchCompat::set_fading_edge_length(
  self : SwitchCompat,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn SwitchCompat::clear_pending_credential_request(
  self : SwitchCompat,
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
] SwitchCompat::set_pending_credential_request(
  self : SwitchCompat,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn SwitchCompat::horizontal_fading_edge_length(
  self : SwitchCompat,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn SwitchCompat::vertical_scrollbar_width(self : SwitchCompat) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn SwitchCompat::horizontal_scrollbar_height(self : SwitchCompat) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_vertical_scrollbar_thumb_drawable(
  self : SwitchCompat,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_vertical_scrollbar_track_drawable(
  self : SwitchCompat,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_horizontal_scrollbar_thumb_drawable(
  self : SwitchCompat,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_horizontal_scrollbar_track_drawable(
  self : SwitchCompat,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn SwitchCompat::vertical_scrollbar_thumb_drawable(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn SwitchCompat::vertical_scrollbar_track_drawable(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn SwitchCompat::horizontal_scrollbar_thumb_drawable(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn SwitchCompat::horizontal_scrollbar_track_drawable(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn SwitchCompat::set_vertical_scrollbar_position(
  self : SwitchCompat,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn SwitchCompat::vertical_scrollbar_position(self : SwitchCompat) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn SwitchCompat::set_scroll_indicators(
  self : SwitchCompat,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn SwitchCompat::set_scroll_indicators_int(
  self : SwitchCompat,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn SwitchCompat::scroll_indicators(self : SwitchCompat) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] SwitchCompat::set_on_scroll_change_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] SwitchCompat::set_on_focus_change_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] SwitchCompat::add_on_layout_change_listener(
  self : SwitchCompat,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] SwitchCompat::remove_on_layout_change_listener(
  self : SwitchCompat,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] SwitchCompat::add_on_attach_state_change_listener(
  self : SwitchCompat,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] SwitchCompat::remove_on_attach_state_change_listener(
  self : SwitchCompat,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn SwitchCompat::on_focus_change_listener(
  self : SwitchCompat,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] SwitchCompat::set_on_click_listener(
  self : SwitchCompat,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn SwitchCompat::has_on_click_listeners(self : SwitchCompat) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] SwitchCompat::set_on_long_click_listener(
  self : SwitchCompat,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn SwitchCompat::has_on_long_click_listeners(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] SwitchCompat::set_on_context_click_listener(
  self : SwitchCompat,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] SwitchCompat::set_on_create_context_menu_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn SwitchCompat::call_on_click(self : SwitchCompat) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn SwitchCompat::perform_long_click_float_float(
  self : SwitchCompat,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn SwitchCompat::perform_context_click_float_float(
  self : SwitchCompat,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn SwitchCompat::perform_context_click(self : SwitchCompat) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] SwitchCompat::start_action_mode(
  self : SwitchCompat,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] SwitchCompat::start_action_mode_int(
  self : SwitchCompat,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] SwitchCompat::set_on_key_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] SwitchCompat::set_on_touch_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] SwitchCompat::set_on_generic_motion_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] SwitchCompat::set_on_hover_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] SwitchCompat::set_on_drag_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn SwitchCompat::set_reveal_on_focus_hint(
  self : SwitchCompat,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn SwitchCompat::reveal_on_focus_hint(self : SwitchCompat) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::request_rectangle_on_screen(
  self : SwitchCompat,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::request_rectangle_on_screen_bool(
  self : SwitchCompat,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Called when this view wants to give up focus.
/// Docs: <https://developer.android.com/reference/android/view/View#clearFocus()>
pub fn SwitchCompat::clear_focus(self : SwitchCompat) -> Unit {
  self.as_view().clear_focus()
}

///|
/// Returns true if this view has focus itself, or is the ancestor of the view that has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocus()>
pub fn SwitchCompat::has_focus(self : SwitchCompat) -> Bool {
  self.as_view().has_focus()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn SwitchCompat::has_focusable(self : SwitchCompat) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn SwitchCompat::has_explicit_focusable(self : SwitchCompat) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_accessibility_pane_title(
  self : SwitchCompat,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn SwitchCompat::accessibility_pane_title(
  self : SwitchCompat,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn SwitchCompat::send_accessibility_event(
  self : SwitchCompat,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::announce_for_accessibility(
  self : SwitchCompat,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] SwitchCompat::on_provide_structure(
  self : SwitchCompat,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] SwitchCompat::on_provide_autofill_structure(
  self : SwitchCompat,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] SwitchCompat::on_provide_content_capture_structure(
  self : SwitchCompat,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] SwitchCompat::on_provide_virtual_structure(
  self : SwitchCompat,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] SwitchCompat::on_provide_autofill_virtual_structure(
  self : SwitchCompat,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] SwitchCompat::set_on_receive_content_listener(
  self : SwitchCompat,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] SwitchCompat::perform_receive_content(
  self : SwitchCompat,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn SwitchCompat::receive_content_mime_types(
  self : SwitchCompat,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] SwitchCompat::autofill(
  self : SwitchCompat,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn SwitchCompat::autofill_id(
  self : SwitchCompat,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn SwitchCompat::pending_credential_request(
  self : SwitchCompat,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn SwitchCompat::pending_credential_callback(
  self : SwitchCompat,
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
pub fn[T : @AndroidViewAutofill.IsAutofillId] SwitchCompat::set_autofill_id(
  self : SwitchCompat,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn SwitchCompat::important_for_autofill(self : SwitchCompat) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn SwitchCompat::set_important_for_autofill(
  self : SwitchCompat,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn SwitchCompat::is_important_for_autofill(self : SwitchCompat) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn SwitchCompat::set_content_sensitivity(
  self : SwitchCompat,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn SwitchCompat::content_sensitivity(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn SwitchCompat::is_content_sensitive(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn SwitchCompat::important_for_content_capture(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn SwitchCompat::set_important_for_content_capture(
  self : SwitchCompat,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn SwitchCompat::is_important_for_content_capture(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] SwitchCompat::set_content_capture_session(
  self : SwitchCompat,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn SwitchCompat::content_capture_session(
  self : SwitchCompat,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] SwitchCompat::dispatch_provide_structure(
  self : SwitchCompat,
  structure : T,
) -> Unit {
  self.as_view().dispatch_provide_structure(structure)
}

///|
/// Dispatches creation of a `ViewStructure`s for autofill purposes down the hierarchy, when an Assist structure is being created as part of an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] SwitchCompat::dispatch_provide_autofill_structure(
  self : SwitchCompat,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn SwitchCompat::is_visible_to_user_for_autofill(
  self : SwitchCompat,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn SwitchCompat::accessibility_delegate(
  self : SwitchCompat,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] SwitchCompat::set_accessibility_delegate(
  self : SwitchCompat,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn SwitchCompat::state_description(
  self : SwitchCompat,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn SwitchCompat::content_description(
  self : SwitchCompat,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_content_description(
  self : SwitchCompat,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn SwitchCompat::set_accessibility_traversal_before(
  self : SwitchCompat,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn SwitchCompat::accessibility_traversal_before(
  self : SwitchCompat,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn SwitchCompat::set_accessibility_traversal_after(
  self : SwitchCompat,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn SwitchCompat::accessibility_traversal_after(
  self : SwitchCompat,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn SwitchCompat::label_for(self : SwitchCompat) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn SwitchCompat::set_label_for(self : SwitchCompat, id : Int32) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn SwitchCompat::is_focused(self : SwitchCompat) -> Bool {
  self.as_view().is_focused()
}

///|
/// Find the view in the hierarchy rooted at this view that currently has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#findFocus()>
pub fn SwitchCompat::find_focus(self : SwitchCompat) -> @AndroidView.View? {
  self.as_view().find_focus()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn SwitchCompat::is_scroll_container(self : SwitchCompat) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn SwitchCompat::set_scroll_container(
  self : SwitchCompat,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn SwitchCompat::drawing_cache_quality(self : SwitchCompat) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn SwitchCompat::set_drawing_cache_quality(
  self : SwitchCompat,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn SwitchCompat::keep_screen_on(self : SwitchCompat) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn SwitchCompat::set_keep_screen_on(
  self : SwitchCompat,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn SwitchCompat::next_focus_left_id(self : SwitchCompat) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn SwitchCompat::set_next_focus_left_id(
  self : SwitchCompat,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn SwitchCompat::next_focus_right_id(self : SwitchCompat) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn SwitchCompat::set_next_focus_right_id(
  self : SwitchCompat,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn SwitchCompat::next_focus_up_id(self : SwitchCompat) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn SwitchCompat::set_next_focus_up_id(
  self : SwitchCompat,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn SwitchCompat::next_focus_down_id(self : SwitchCompat) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn SwitchCompat::set_next_focus_down_id(
  self : SwitchCompat,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn SwitchCompat::next_focus_forward_id(self : SwitchCompat) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn SwitchCompat::set_next_focus_forward_id(
  self : SwitchCompat,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn SwitchCompat::next_cluster_forward_id(self : SwitchCompat) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn SwitchCompat::set_next_cluster_forward_id(
  self : SwitchCompat,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn SwitchCompat::is_shown(self : SwitchCompat) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::fit_system_windows(
  self : SwitchCompat,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] SwitchCompat::on_apply_window_insets(
  self : SwitchCompat,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] SwitchCompat::set_on_apply_window_insets_listener(
  self : SwitchCompat,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Request to apply the given window insets to this view or another view in its subtree.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] SwitchCompat::dispatch_apply_window_insets(
  self : SwitchCompat,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().dispatch_apply_window_insets(insets)
}

///|
/// Sets a `WindowInsetsAnimation.Callback` to be notified about animations of windows that cause insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] SwitchCompat::set_window_insets_animation_callback(
  self : SwitchCompat,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_window_insets_animation_callback(callback)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onPrepare(WindowInsetsAnimation)` when Window Insets animation is being prepared.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] SwitchCompat::dispatch_window_insets_animation_prepare(
  self : SwitchCompat,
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
] SwitchCompat::dispatch_window_insets_animation_start(
  self : SwitchCompat,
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
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] SwitchCompat::dispatch_window_insets_animation_progress(
  self : SwitchCompat,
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
pub fn[T : @AndroidView.IsWindowInsetsAnimation] SwitchCompat::dispatch_window_insets_animation_end(
  self : SwitchCompat,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_end(animation)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] SwitchCompat::set_system_gesture_exclusion_rects(
  self : SwitchCompat,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn SwitchCompat::system_gesture_exclusion_rects(
  self : SwitchCompat,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn SwitchCompat::set_prefer_keep_clear(
  self : SwitchCompat,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn SwitchCompat::is_prefer_keep_clear(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] SwitchCompat::set_prefer_keep_clear_rects(
  self : SwitchCompat,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn SwitchCompat::prefer_keep_clear_rects(
  self : SwitchCompat,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn SwitchCompat::set_handwriting_bounds_offsets(
  self : SwitchCompat,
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
pub fn SwitchCompat::handwriting_bounds_offset_left(
  self : SwitchCompat,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn SwitchCompat::handwriting_bounds_offset_top(
  self : SwitchCompat,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn SwitchCompat::handwriting_bounds_offset_right(
  self : SwitchCompat,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn SwitchCompat::handwriting_bounds_offset_bottom(
  self : SwitchCompat,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SwitchCompat::set_handwriting_delegator_callback(
  self : SwitchCompat,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn SwitchCompat::handwriting_delegator_callback(
  self : SwitchCompat,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn SwitchCompat::set_allowed_handwriting_delegate_package(
  self : SwitchCompat,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn SwitchCompat::allowed_handwriting_delegate_package_name(
  self : SwitchCompat,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn SwitchCompat::set_is_handwriting_delegate(
  self : SwitchCompat,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn SwitchCompat::is_handwriting_delegate(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn SwitchCompat::set_allowed_handwriting_delegator_package(
  self : SwitchCompat,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn SwitchCompat::allowed_handwriting_delegator_package_name(
  self : SwitchCompat,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn SwitchCompat::set_handwriting_delegate_flags(
  self : SwitchCompat,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn SwitchCompat::handwriting_delegate_flags(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn SwitchCompat::get_location_in_surface(
  self : SwitchCompat,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn SwitchCompat::root_window_insets(
  self : SwitchCompat,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn SwitchCompat::window_insets_controller(
  self : SwitchCompat,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn SwitchCompat::find_on_back_invoked_dispatcher(
  self : SwitchCompat,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] SwitchCompat::compute_system_window_insets(
  self : SwitchCompat,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn SwitchCompat::set_fits_system_windows(
  self : SwitchCompat,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn SwitchCompat::fits_system_windows(self : SwitchCompat) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#fitSystemWindows(Rect)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFitSystemWindows()>
pub fn SwitchCompat::request_fit_system_windows(self : SwitchCompat) -> Unit {
  self.as_view().request_fit_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn SwitchCompat::request_apply_insets(self : SwitchCompat) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn SwitchCompat::visibility(self : SwitchCompat) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn SwitchCompat::set_visibility(
  self : SwitchCompat,
  visibility : Int32,
) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn SwitchCompat::is_enabled(self : SwitchCompat) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn SwitchCompat::set_focusable(
  self : SwitchCompat,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn SwitchCompat::set_focusable_int(
  self : SwitchCompat,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn SwitchCompat::set_focusable_in_touch_mode(
  self : SwitchCompat,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn SwitchCompat::set_autofill_hints(
  self : SwitchCompat,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn SwitchCompat::set_sound_effects_enabled(
  self : SwitchCompat,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn SwitchCompat::is_sound_effects_enabled(self : SwitchCompat) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn SwitchCompat::set_haptic_feedback_enabled(
  self : SwitchCompat,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn SwitchCompat::is_haptic_feedback_enabled(self : SwitchCompat) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn SwitchCompat::set_layout_direction(
  self : SwitchCompat,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Returns the resolved layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutDirection()>
pub fn SwitchCompat::layout_direction(self : SwitchCompat) -> Int32 {
  self.as_view().layout_direction()
}

///|
/// Indicates whether the view is currently tracking transient state that the app should not need to concern itself with saving and restoring, but that the framework should take special
/// Docs: <https://developer.android.com/reference/android/view/View#hasTransientState()>
pub fn SwitchCompat::has_transient_state(self : SwitchCompat) -> Bool {
  self.as_view().has_transient_state()
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn SwitchCompat::set_has_transient_state(
  self : SwitchCompat,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn SwitchCompat::is_attached_to_window(self : SwitchCompat) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn SwitchCompat::is_laid_out(self : SwitchCompat) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn SwitchCompat::set_will_not_draw(
  self : SwitchCompat,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn SwitchCompat::will_not_draw(self : SwitchCompat) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn SwitchCompat::set_will_not_cache_drawing(
  self : SwitchCompat,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn SwitchCompat::will_not_cache_drawing(self : SwitchCompat) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn SwitchCompat::is_clickable(self : SwitchCompat) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn SwitchCompat::set_clickable(
  self : SwitchCompat,
  clickable : Bool,
) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn SwitchCompat::set_allow_click_when_disabled(
  self : SwitchCompat,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn SwitchCompat::is_long_clickable(self : SwitchCompat) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn SwitchCompat::set_long_clickable(
  self : SwitchCompat,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn SwitchCompat::is_context_clickable(self : SwitchCompat) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn SwitchCompat::set_context_clickable(
  self : SwitchCompat,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn SwitchCompat::set_pressed(self : SwitchCompat, pressed : Bool) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Dispatch setPressed to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetPressed(boolean)>
pub fn SwitchCompat::dispatch_set_pressed(
  self : SwitchCompat,
  pressed : Bool,
) -> Unit {
  self.as_view().dispatch_set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn SwitchCompat::is_pressed(self : SwitchCompat) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn SwitchCompat::is_save_enabled(self : SwitchCompat) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn SwitchCompat::set_save_enabled(
  self : SwitchCompat,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn SwitchCompat::filter_touches_when_obscured(self : SwitchCompat) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn SwitchCompat::set_filter_touches_when_obscured(
  self : SwitchCompat,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn SwitchCompat::is_save_from_parent_enabled(self : SwitchCompat) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn SwitchCompat::set_save_from_parent_enabled(
  self : SwitchCompat,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn SwitchCompat::is_focusable(self : SwitchCompat) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn SwitchCompat::focusable(self : SwitchCompat) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn SwitchCompat::is_focusable_in_touch_mode(self : SwitchCompat) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn SwitchCompat::is_screen_reader_focusable(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn SwitchCompat::set_screen_reader_focusable(
  self : SwitchCompat,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn SwitchCompat::is_accessibility_heading(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn SwitchCompat::set_accessibility_heading(
  self : SwitchCompat,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn SwitchCompat::focus_search(
  self : SwitchCompat,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn SwitchCompat::is_keyboard_navigation_cluster(
  self : SwitchCompat,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn SwitchCompat::set_keyboard_navigation_cluster(
  self : SwitchCompat,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn SwitchCompat::is_focused_by_default(self : SwitchCompat) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn SwitchCompat::set_focused_by_default(
  self : SwitchCompat,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/View#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] SwitchCompat::keyboard_navigation_cluster_search(
  self : SwitchCompat,
  current_cluster : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// This method is the last chance for the focused view and its ancestors to respond to an arrow key.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] SwitchCompat::dispatch_unhandled_move(
  self : SwitchCompat,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view().dispatch_unhandled_move(focused, direction)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn SwitchCompat::set_default_focus_highlight_enabled(
  self : SwitchCompat,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn SwitchCompat::default_focus_highlight_enabled(
  self : SwitchCompat,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn SwitchCompat::get_focusables(
  self : SwitchCompat,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] SwitchCompat::add_focusables(
  self : SwitchCompat,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Adds any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] SwitchCompat::add_focusables_int(
  self : SwitchCompat,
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
pub fn[T : @JavaUtil.IsCollection] SwitchCompat::add_keyboard_navigation_clusters(
  self : SwitchCompat,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn SwitchCompat::touchables(
  self : SwitchCompat,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Add any touchable views that are descendants of this view (possibly including this view if it is touchable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] SwitchCompat::add_touchables(
  self : SwitchCompat,
  views : T,
) -> Unit {
  self.as_view().add_touchables(views)
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn SwitchCompat::is_accessibility_focused(self : SwitchCompat) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn SwitchCompat::request_focus(self : SwitchCompat) -> Bool {
  self.as_view().request_focus()
}

///|
/// Gives focus to the default-focus view in the view hierarchy that has this view as a root.
/// Docs: <https://developer.android.com/reference/android/view/View#restoreDefaultFocus()>
pub fn SwitchCompat::restore_default_focus(self : SwitchCompat) -> Bool {
  self.as_view().restore_default_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn SwitchCompat::request_focus_int(
  self : SwitchCompat,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it hints about the direction and a specific rectangle that the focus is coming from.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::request_focus_int_rect(
  self : SwitchCompat,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self.as_view().request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn SwitchCompat::request_focus_from_touch(self : SwitchCompat) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn SwitchCompat::important_for_accessibility(self : SwitchCompat) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn SwitchCompat::set_accessibility_live_region(
  self : SwitchCompat,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn SwitchCompat::accessibility_live_region(self : SwitchCompat) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn SwitchCompat::set_important_for_accessibility(
  self : SwitchCompat,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn SwitchCompat::is_important_for_accessibility(
  self : SwitchCompat,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Gets the parent for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getParentForAccessibility()>
pub fn SwitchCompat::parent_for_accessibility(
  self : SwitchCompat,
) -> @AndroidView.ViewParent? {
  self.as_view().parent_for_accessibility()
}

///|
/// Adds the children of this View relevant for accessibility to the given list as output.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] SwitchCompat::add_children_for_accessibility(
  self : SwitchCompat,
  out_children : T,
) -> Unit {
  self.as_view().add_children_for_accessibility(out_children)
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn SwitchCompat::is_accessibility_data_sensitive(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn SwitchCompat::set_accessibility_data_sensitive(
  self : SwitchCompat,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn SwitchCompat::set_transition_visibility(
  self : SwitchCompat,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SwitchCompat::dispatch_nested_pre_perform_accessibility_action(
  self : SwitchCompat,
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
pub fn[T : @AndroidOs.IsBundle] SwitchCompat::perform_accessibility_action(
  self : SwitchCompat,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn SwitchCompat::is_temporarily_detached(self : SwitchCompat) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// Dispatch `#onStartTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchStartTemporaryDetach()>
pub fn SwitchCompat::dispatch_start_temporary_detach(
  self : SwitchCompat,
) -> Unit {
  self.as_view().dispatch_start_temporary_detach()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn SwitchCompat::on_start_temporary_detach(self : SwitchCompat) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Dispatch `#onFinishTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchFinishTemporaryDetach()>
pub fn SwitchCompat::dispatch_finish_temporary_detach(
  self : SwitchCompat,
) -> Unit {
  self.as_view().dispatch_finish_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn SwitchCompat::on_finish_temporary_detach(self : SwitchCompat) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn SwitchCompat::key_dispatcher_state(
  self : SwitchCompat,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Dispatch a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SwitchCompat::dispatch_key_event_pre_ime(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event_pre_ime(event)
}

///|
/// Dispatch a key event to the next view on the focus path.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SwitchCompat::dispatch_key_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event(event)
}

///|
/// Dispatches a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SwitchCompat::dispatch_key_shortcut_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_shortcut_event(event)
}

///|
/// Pass the touch screen motion event down to the target view, or this view if it is the target.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::dispatch_touch_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_touch_event(event)
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::on_filter_touch_event_for_security(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Pass a trackball motion event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::dispatch_trackball_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_trackball_event(event)
}

///|
/// Pass a captured pointer event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::dispatch_captured_pointer_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_captured_pointer_event(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::dispatch_generic_motion_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Dispatch a hover event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::dispatch_hover_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_hover_event(event)
}

///|
/// Dispatch a generic motion event to the view under the first pointer.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::dispatch_generic_pointer_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_pointer_event(event)
}

///|
/// Dispatch a generic motion event to the currently focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::dispatch_generic_focused_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_focused_event(event)
}

///|
/// Called when the window containing this view gains or loses window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowFocusChanged(boolean)>
pub fn SwitchCompat::dispatch_window_focus_changed(
  self : SwitchCompat,
  has_focus : Bool,
) -> Unit {
  self.as_view().dispatch_window_focus_changed(has_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn SwitchCompat::has_window_focus(self : SwitchCompat) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Dispatch a view visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] SwitchCompat::dispatch_visibility_changed(
  self : SwitchCompat,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Dispatch a hint about whether this view is displayed.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDisplayHint(int)>
pub fn SwitchCompat::dispatch_display_hint(
  self : SwitchCompat,
  hint : Int32,
) -> Unit {
  self.as_view().dispatch_display_hint(hint)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn SwitchCompat::on_display_hint(self : SwitchCompat, hint : Int32) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Dispatch a window visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowVisibilityChanged(int)>
pub fn SwitchCompat::dispatch_window_visibility_changed(
  self : SwitchCompat,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_window_visibility_changed(visibility)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn SwitchCompat::on_window_visibility_changed(
  self : SwitchCompat,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn SwitchCompat::window_visibility(self : SwitchCompat) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::get_window_visible_display_frame(
  self : SwitchCompat,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Dispatch a notification about a resource configuration change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] SwitchCompat::dispatch_configuration_changed(
  self : SwitchCompat,
  new_config : T,
) -> Unit {
  self.as_view().dispatch_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn SwitchCompat::is_in_touch_mode(self : SwitchCompat) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn SwitchCompat::context(self : SwitchCompat) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SwitchCompat::on_key_long_press(
  self : SwitchCompat,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] SwitchCompat::check_input_connection_proxy(
  self : SwitchCompat,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Show the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#createContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] SwitchCompat::create_context_menu(
  self : SwitchCompat,
  menu : T,
) -> Unit {
  self.as_view().create_context_menu(menu)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn SwitchCompat::context_menu_info(
  self : SwitchCompat,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::on_hover_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn SwitchCompat::is_hovered(self : SwitchCompat) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn SwitchCompat::set_hovered(self : SwitchCompat, hovered : Bool) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn SwitchCompat::on_hover_changed(
  self : SwitchCompat,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] SwitchCompat::set_touch_delegate(
  self : SwitchCompat,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn SwitchCompat::touch_delegate(
  self : SwitchCompat,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::request_unbuffered_dispatch(
  self : SwitchCompat,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn SwitchCompat::request_unbuffered_dispatch_int(
  self : SwitchCompat,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn SwitchCompat::bring_to_front(self : SwitchCompat) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called during layout when the size of this view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onSizeChanged(int,%20int,%20int,%20int)>
pub fn SwitchCompat::on_size_changed(
  self : SwitchCompat,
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
pub fn[T : @AndroidGraphics.IsCanvas] SwitchCompat::dispatch_draw(
  self : SwitchCompat,
  canvas : T,
) -> Unit {
  self.as_view().dispatch_draw(canvas)
}

///|
/// Gets the parent of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getParent()>
pub fn SwitchCompat::parent(self : SwitchCompat) -> @AndroidView.ViewParent? {
  self.as_view().parent()
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn SwitchCompat::set_scroll_x(self : SwitchCompat, value : Int32) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn SwitchCompat::set_scroll_y(self : SwitchCompat, value : Int32) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn SwitchCompat::scroll_x(self : SwitchCompat) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn SwitchCompat::scroll_y(self : SwitchCompat) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn SwitchCompat::width(self : SwitchCompat) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn SwitchCompat::height(self : SwitchCompat) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::get_drawing_rect(
  self : SwitchCompat,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn SwitchCompat::measured_width(self : SwitchCompat) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn SwitchCompat::measured_width_and_state(self : SwitchCompat) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn SwitchCompat::measured_height(self : SwitchCompat) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn SwitchCompat::measured_height_and_state(self : SwitchCompat) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn SwitchCompat::measured_state(self : SwitchCompat) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn SwitchCompat::matrix(self : SwitchCompat) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn SwitchCompat::camera_distance(self : SwitchCompat) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn SwitchCompat::set_camera_distance(
  self : SwitchCompat,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn SwitchCompat::rotation(self : SwitchCompat) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn SwitchCompat::set_rotation(
  self : SwitchCompat,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn SwitchCompat::rotation_y(self : SwitchCompat) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn SwitchCompat::set_rotation_y(
  self : SwitchCompat,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn SwitchCompat::rotation_x(self : SwitchCompat) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn SwitchCompat::set_rotation_x(
  self : SwitchCompat,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn SwitchCompat::scale_x(self : SwitchCompat) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn SwitchCompat::set_scale_x(self : SwitchCompat, scale_x : Float) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn SwitchCompat::scale_y(self : SwitchCompat) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn SwitchCompat::set_scale_y(self : SwitchCompat, scale_y : Float) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn SwitchCompat::pivot_x(self : SwitchCompat) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn SwitchCompat::set_pivot_x(self : SwitchCompat, pivot_x : Float) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn SwitchCompat::pivot_y(self : SwitchCompat) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn SwitchCompat::set_pivot_y(self : SwitchCompat, pivot_y : Float) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn SwitchCompat::is_pivot_set(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn SwitchCompat::reset_pivot(
  self : SwitchCompat,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn SwitchCompat::alpha(self : SwitchCompat) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn SwitchCompat::force_has_overlapping_rendering(
  self : SwitchCompat,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn SwitchCompat::get_has_overlapping_rendering(self : SwitchCompat) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn SwitchCompat::set_alpha(self : SwitchCompat, alpha : Float) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn SwitchCompat::set_transition_alpha(
  self : SwitchCompat,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn SwitchCompat::transition_alpha(
  self : SwitchCompat,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn SwitchCompat::set_force_dark_allowed(
  self : SwitchCompat,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn SwitchCompat::is_force_dark_allowed(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn SwitchCompat::top(self : SwitchCompat) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn SwitchCompat::set_top(self : SwitchCompat, top : Int32) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn SwitchCompat::bottom(self : SwitchCompat) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn SwitchCompat::is_dirty(self : SwitchCompat) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn SwitchCompat::set_bottom(self : SwitchCompat, bottom : Int32) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn SwitchCompat::left(self : SwitchCompat) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn SwitchCompat::set_left(self : SwitchCompat, left : Int32) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn SwitchCompat::right(self : SwitchCompat) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn SwitchCompat::set_right(self : SwitchCompat, right : Int32) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn SwitchCompat::x(self : SwitchCompat) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn SwitchCompat::set_x(self : SwitchCompat, x : Float) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn SwitchCompat::y(self : SwitchCompat) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn SwitchCompat::set_y(self : SwitchCompat, y : Float) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn SwitchCompat::z(self : SwitchCompat) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn SwitchCompat::set_z(self : SwitchCompat, z : Float) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn SwitchCompat::elevation(self : SwitchCompat) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn SwitchCompat::set_elevation(
  self : SwitchCompat,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn SwitchCompat::translation_x(self : SwitchCompat) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn SwitchCompat::set_translation_x(
  self : SwitchCompat,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn SwitchCompat::translation_y(self : SwitchCompat) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn SwitchCompat::set_translation_y(
  self : SwitchCompat,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn SwitchCompat::translation_z(self : SwitchCompat) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn SwitchCompat::set_translation_z(
  self : SwitchCompat,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] SwitchCompat::set_animation_matrix(
  self : SwitchCompat,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn SwitchCompat::animation_matrix(
  self : SwitchCompat,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn SwitchCompat::clip_to_outline(self : SwitchCompat) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn SwitchCompat::set_clip_to_outline(
  self : SwitchCompat,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] SwitchCompat::set_outline_provider(
  self : SwitchCompat,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn SwitchCompat::outline_provider(
  self : SwitchCompat,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn SwitchCompat::invalidate_outline(self : SwitchCompat) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn SwitchCompat::set_outline_spot_shadow_color(
  self : SwitchCompat,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn SwitchCompat::outline_spot_shadow_color(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn SwitchCompat::set_outline_ambient_shadow_color(
  self : SwitchCompat,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn SwitchCompat::outline_ambient_shadow_color(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::get_hit_rect(
  self : SwitchCompat,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] SwitchCompat::get_global_visible_rect_point(
  self : SwitchCompat,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::get_global_visible_rect(
  self : SwitchCompat,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::get_local_visible_rect(
  self : SwitchCompat,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn SwitchCompat::offset_top_and_bottom(
  self : SwitchCompat,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn SwitchCompat::offset_left_and_right(
  self : SwitchCompat,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn SwitchCompat::layout_params(
  self : SwitchCompat,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] SwitchCompat::set_layout_params(
  self : SwitchCompat,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn SwitchCompat::scroll_to(
  self : SwitchCompat,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn SwitchCompat::scroll_by(
  self : SwitchCompat,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn SwitchCompat::awaken_scroll_bars(self : SwitchCompat) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn SwitchCompat::awaken_scroll_bars_int(
  self : SwitchCompat,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn SwitchCompat::awaken_scroll_bars_int_bool(
  self : SwitchCompat,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::invalidate_rect(
  self : SwitchCompat,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn SwitchCompat::invalidate_int_int_int_int(
  self : SwitchCompat,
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
pub fn SwitchCompat::invalidate(self : SwitchCompat) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn SwitchCompat::is_opaque(self : SwitchCompat) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn SwitchCompat::handler(self : SwitchCompat) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SwitchCompat::post(
  self : SwitchCompat,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] SwitchCompat::post_delayed(
  self : SwitchCompat,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SwitchCompat::post_on_animation(
  self : SwitchCompat,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] SwitchCompat::post_on_animation_delayed(
  self : SwitchCompat,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SwitchCompat::remove_callbacks(
  self : SwitchCompat,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn SwitchCompat::post_invalidate(self : SwitchCompat) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn SwitchCompat::post_invalidate_int_int_int_int(
  self : SwitchCompat,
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
pub fn SwitchCompat::post_invalidate_delayed(
  self : SwitchCompat,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn SwitchCompat::post_invalidate_delayed_int_int_int_int(
  self : SwitchCompat,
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
pub fn SwitchCompat::post_invalidate_on_animation(self : SwitchCompat) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn SwitchCompat::post_invalidate_on_animation_int_int_int_int(
  self : SwitchCompat,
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
pub fn SwitchCompat::is_horizontal_fading_edge_enabled(
  self : SwitchCompat,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn SwitchCompat::set_horizontal_fading_edge_enabled(
  self : SwitchCompat,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn SwitchCompat::is_vertical_fading_edge_enabled(
  self : SwitchCompat,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn SwitchCompat::set_vertical_fading_edge_enabled(
  self : SwitchCompat,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn SwitchCompat::top_fading_edge_strength(self : SwitchCompat) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn SwitchCompat::bottom_fading_edge_strength(self : SwitchCompat) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn SwitchCompat::is_horizontal_scroll_bar_enabled(
  self : SwitchCompat,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn SwitchCompat::set_horizontal_scroll_bar_enabled(
  self : SwitchCompat,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn SwitchCompat::is_vertical_scroll_bar_enabled(
  self : SwitchCompat,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn SwitchCompat::set_vertical_scroll_bar_enabled(
  self : SwitchCompat,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn SwitchCompat::set_scrollbar_fading_enabled(
  self : SwitchCompat,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn SwitchCompat::is_scrollbar_fading_enabled(self : SwitchCompat) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn SwitchCompat::scroll_bar_default_delay_before_fade(
  self : SwitchCompat,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn SwitchCompat::set_scroll_bar_default_delay_before_fade(
  self : SwitchCompat,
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
pub fn SwitchCompat::scroll_bar_fade_duration(self : SwitchCompat) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn SwitchCompat::set_scroll_bar_fade_duration(
  self : SwitchCompat,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn SwitchCompat::scroll_bar_size(self : SwitchCompat) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn SwitchCompat::set_scroll_bar_size(
  self : SwitchCompat,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn SwitchCompat::set_scroll_bar_style(
  self : SwitchCompat,
  style : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn SwitchCompat::scroll_bar_style(self : SwitchCompat) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn SwitchCompat::compute_horizontal_scroll_offset(
  self : SwitchCompat,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn SwitchCompat::compute_horizontal_scroll_extent(
  self : SwitchCompat,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn SwitchCompat::compute_vertical_scroll_offset(
  self : SwitchCompat,
) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn SwitchCompat::can_scroll_horizontally(
  self : SwitchCompat,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn SwitchCompat::can_scroll_vertically(
  self : SwitchCompat,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] SwitchCompat::on_draw_scroll_bars(
  self : SwitchCompat,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Check if layout direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveLayoutDirection()>
pub fn SwitchCompat::can_resolve_layout_direction(self : SwitchCompat) -> Bool {
  self.as_view().can_resolve_layout_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutDirectionResolved()>
pub fn SwitchCompat::is_layout_direction_resolved(self : SwitchCompat) -> Bool {
  self.as_view().is_layout_direction_resolved()
}

///|
/// This is called when the view is detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#onDetachedFromWindow()>
pub fn SwitchCompat::on_detached_from_window(self : SwitchCompat) -> Unit {
  self.as_view().on_detached_from_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn SwitchCompat::window_attach_count(self : SwitchCompat) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn SwitchCompat::window_token(self : SwitchCompat) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn SwitchCompat::window_id(self : SwitchCompat) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn SwitchCompat::application_window_token(
  self : SwitchCompat,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn SwitchCompat::display(self : SwitchCompat) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn SwitchCompat::cancel_pending_input_events(self : SwitchCompat) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn SwitchCompat::on_cancel_pending_input_events(
  self : SwitchCompat,
) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] SwitchCompat::save_hierarchy_state(
  self : SwitchCompat,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Called by `#saveHierarchyState(android.util.SparseArray)` to store the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] SwitchCompat::dispatch_save_instance_state(
  self : SwitchCompat,
  container : T,
) -> Unit {
  self.as_view().dispatch_save_instance_state(container)
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] SwitchCompat::restore_hierarchy_state(
  self : SwitchCompat,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Called by `#restoreHierarchyState(android.util.SparseArray)` to retrieve the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] SwitchCompat::dispatch_restore_instance_state(
  self : SwitchCompat,
  container : T,
) -> Unit {
  self.as_view().dispatch_restore_instance_state(container)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn SwitchCompat::drawing_time(self : SwitchCompat) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn SwitchCompat::set_duplicate_parent_state_enabled(
  self : SwitchCompat,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn SwitchCompat::is_duplicate_parent_state_enabled(
  self : SwitchCompat,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] SwitchCompat::set_layer_type(
  self : SwitchCompat,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] SwitchCompat::set_render_effect(
  self : SwitchCompat,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] SwitchCompat::set_layer_paint(
  self : SwitchCompat,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn SwitchCompat::layer_type(self : SwitchCompat) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn SwitchCompat::build_layer(self : SwitchCompat) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn SwitchCompat::set_drawing_cache_enabled(
  self : SwitchCompat,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn SwitchCompat::is_drawing_cache_enabled(self : SwitchCompat) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn SwitchCompat::drawing_cache(
  self : SwitchCompat,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn SwitchCompat::get_drawing_cache(
  self : SwitchCompat,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn SwitchCompat::destroy_drawing_cache(self : SwitchCompat) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn SwitchCompat::set_drawing_cache_background_color(
  self : SwitchCompat,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn SwitchCompat::drawing_cache_background_color(
  self : SwitchCompat,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn SwitchCompat::build_drawing_cache(self : SwitchCompat) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn SwitchCompat::build_drawing_cache_bool(
  self : SwitchCompat,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn SwitchCompat::is_in_edit_mode(self : SwitchCompat) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn SwitchCompat::is_hardware_accelerated(self : SwitchCompat) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::set_clip_bounds(
  self : SwitchCompat,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn SwitchCompat::clip_bounds(self : SwitchCompat) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SwitchCompat::get_clip_bounds(
  self : SwitchCompat,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Returns the overlay for this view, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverlay()>
pub fn SwitchCompat::overlay(self : SwitchCompat) -> @AndroidView.ViewOverlay? {
  self.as_view().overlay()
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn SwitchCompat::solid_color(self : SwitchCompat) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Indicates whether or not this view's layout will be requested during the next hierarchy layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutRequested()>
pub fn SwitchCompat::is_layout_requested(self : SwitchCompat) -> Bool {
  self.as_view().is_layout_requested()
}

///|
/// Assign a size and position to a view and all of its descendants
/// Docs: <https://developer.android.com/reference/android/view/View#layout(int,%20int,%20int,%20int)>
pub fn SwitchCompat::layout(
  self : SwitchCompat,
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
pub fn SwitchCompat::set_left_top_right_bottom(
  self : SwitchCompat,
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
pub fn SwitchCompat::on_finish_inflate(self : SwitchCompat) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn SwitchCompat::resources(
  self : SwitchCompat,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] SwitchCompat::schedule_drawable(
  self : SwitchCompat,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] SwitchCompat::unschedule_drawable_runnable(
  self : SwitchCompat,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::unschedule_drawable(
  self : SwitchCompat,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// Dispatches drawableHotspotChanged to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDrawableHotspotChanged(float,%20float)>
pub fn SwitchCompat::dispatch_drawable_hotspot_changed(
  self : SwitchCompat,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn SwitchCompat::refresh_drawable_state(self : SwitchCompat) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn SwitchCompat::drawable_state(
  self : SwitchCompat,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn SwitchCompat::set_background_color(
  self : SwitchCompat,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn SwitchCompat::set_background_resource(
  self : SwitchCompat,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_background(
  self : SwitchCompat,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_background_drawable(
  self : SwitchCompat,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn SwitchCompat::background(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SwitchCompat::set_background_tint_list(
  self : SwitchCompat,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn SwitchCompat::background_tint_list(
  self : SwitchCompat,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SwitchCompat::set_background_tint_mode(
  self : SwitchCompat,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] SwitchCompat::set_background_tint_blend_mode(
  self : SwitchCompat,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn SwitchCompat::background_tint_mode(
  self : SwitchCompat,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn SwitchCompat::background_tint_blend_mode(
  self : SwitchCompat,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn SwitchCompat::foreground(
  self : SwitchCompat,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchCompat::set_foreground(
  self : SwitchCompat,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn SwitchCompat::foreground_gravity(self : SwitchCompat) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn SwitchCompat::set_foreground_gravity(
  self : SwitchCompat,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SwitchCompat::set_foreground_tint_list(
  self : SwitchCompat,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn SwitchCompat::foreground_tint_list(
  self : SwitchCompat,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SwitchCompat::set_foreground_tint_mode(
  self : SwitchCompat,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] SwitchCompat::set_foreground_tint_blend_mode(
  self : SwitchCompat,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn SwitchCompat::foreground_tint_mode(
  self : SwitchCompat,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn SwitchCompat::foreground_tint_blend_mode(
  self : SwitchCompat,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] SwitchCompat::on_draw_foreground(
  self : SwitchCompat,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn SwitchCompat::source_layout_res_id(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn SwitchCompat::padding_top(self : SwitchCompat) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn SwitchCompat::padding_bottom(self : SwitchCompat) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn SwitchCompat::padding_left(self : SwitchCompat) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn SwitchCompat::padding_start(self : SwitchCompat) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn SwitchCompat::padding_right(self : SwitchCompat) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn SwitchCompat::padding_end(self : SwitchCompat) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn SwitchCompat::is_padding_relative(self : SwitchCompat) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Dispatch setSelected to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetSelected(boolean)>
pub fn SwitchCompat::dispatch_set_selected(
  self : SwitchCompat,
  selected : Bool,
) -> Unit {
  self.as_view().dispatch_set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn SwitchCompat::is_selected(self : SwitchCompat) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn SwitchCompat::set_activated(
  self : SwitchCompat,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Dispatch setActivated to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetActivated(boolean)>
pub fn SwitchCompat::dispatch_set_activated(
  self : SwitchCompat,
  activated : Bool,
) -> Unit {
  self.as_view().dispatch_set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn SwitchCompat::is_activated(self : SwitchCompat) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn SwitchCompat::view_tree_observer(
  self : SwitchCompat,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn SwitchCompat::root_view(self : SwitchCompat) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] SwitchCompat::transform_matrix_to_global(
  self : SwitchCompat,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] SwitchCompat::transform_matrix_to_local(
  self : SwitchCompat,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn SwitchCompat::get_location_on_screen(
  self : SwitchCompat,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn SwitchCompat::get_location_in_window(
  self : SwitchCompat,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn SwitchCompat::find_view_by_id(
  self : SwitchCompat,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn SwitchCompat::require_view_by_id(
  self : SwitchCompat,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] SwitchCompat::find_view_with_tag(
  self : SwitchCompat,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn SwitchCompat::set_id(self : SwitchCompat, id : Int32) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn SwitchCompat::id(self : SwitchCompat) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn SwitchCompat::unique_drawing_id(
  self : SwitchCompat,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn SwitchCompat::tag(self : SwitchCompat) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SwitchCompat::set_tag(
  self : SwitchCompat,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn SwitchCompat::get_tag(
  self : SwitchCompat,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SwitchCompat::set_tag_int_object(
  self : SwitchCompat,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn SwitchCompat::is_in_layout(self : SwitchCompat) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Call this when something has changed which has invalidated the layout of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#requestLayout()>
pub fn SwitchCompat::request_layout(self : SwitchCompat) -> Unit {
  self.as_view().request_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn SwitchCompat::force_layout(self : SwitchCompat) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn SwitchCompat::measure(
  self : SwitchCompat,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn SwitchCompat::set_measured_dimension(
  self : SwitchCompat,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn SwitchCompat::suggested_minimum_height(self : SwitchCompat) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn SwitchCompat::suggested_minimum_width(self : SwitchCompat) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn SwitchCompat::minimum_height(self : SwitchCompat) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn SwitchCompat::set_minimum_height(
  self : SwitchCompat,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn SwitchCompat::minimum_width(self : SwitchCompat) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn SwitchCompat::set_minimum_width(
  self : SwitchCompat,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn SwitchCompat::clear_animation(self : SwitchCompat) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn SwitchCompat::on_animation_start(self : SwitchCompat) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn SwitchCompat::on_animation_end(self : SwitchCompat) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn SwitchCompat::on_set_alpha(self : SwitchCompat, alpha : Int32) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// This is used by the ViewRoot to perform an optimization when the view hierarchy contains one or several SurfaceView.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] SwitchCompat::gather_transparent_region(
  self : SwitchCompat,
  region : T?,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().gather_transparent_region(region)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn SwitchCompat::play_sound_effect(
  self : SwitchCompat,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn SwitchCompat::perform_haptic_feedback(
  self : SwitchCompat,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn SwitchCompat::perform_haptic_feedback_int(
  self : SwitchCompat,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn SwitchCompat::set_system_ui_visibility(
  self : SwitchCompat,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn SwitchCompat::system_ui_visibility(self : SwitchCompat) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn SwitchCompat::window_system_ui_visibility(self : SwitchCompat) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn SwitchCompat::on_window_system_ui_visibility_changed(
  self : SwitchCompat,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Dispatch callbacks to `#onWindowSystemUiVisibilityChanged(int)` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn SwitchCompat::dispatch_window_system_ui_visiblity_changed(
  self : SwitchCompat,
  visible : Int32,
) -> Unit {
  self.as_view().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] SwitchCompat::set_on_system_ui_visibility_change_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Dispatch callbacks to `#setOnSystemUiVisibilityChangeListener` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSystemUiVisibilityChanged(int)>
pub fn SwitchCompat::dispatch_system_ui_visibility_changed(
  self : SwitchCompat,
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
] SwitchCompat::start_drag(
  self : SwitchCompat,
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
] SwitchCompat::start_drag_and_drop(
  self : SwitchCompat,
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
pub fn SwitchCompat::cancel_drag_and_drop(self : SwitchCompat) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] SwitchCompat::update_drag_shadow(
  self : SwitchCompat,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Detects if this View is enabled and has a drag event listener.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] SwitchCompat::dispatch_drag_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().dispatch_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn SwitchCompat::over_scroll_by(
  self : SwitchCompat,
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
pub fn SwitchCompat::on_over_scrolled(
  self : SwitchCompat,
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
pub fn SwitchCompat::over_scroll_mode(self : SwitchCompat) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn SwitchCompat::set_over_scroll_mode(
  self : SwitchCompat,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn SwitchCompat::set_nested_scrolling_enabled(
  self : SwitchCompat,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn SwitchCompat::is_nested_scrolling_enabled(self : SwitchCompat) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn SwitchCompat::start_nested_scroll(
  self : SwitchCompat,
  axes : Int32,
) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn SwitchCompat::stop_nested_scroll(self : SwitchCompat) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn SwitchCompat::has_nested_scrolling_parent(self : SwitchCompat) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn SwitchCompat::dispatch_nested_scroll(
  self : SwitchCompat,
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
pub fn SwitchCompat::dispatch_nested_pre_scroll(
  self : SwitchCompat,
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
pub fn SwitchCompat::dispatch_nested_fling(
  self : SwitchCompat,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn SwitchCompat::dispatch_nested_pre_fling(
  self : SwitchCompat,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn SwitchCompat::set_text_direction(
  self : SwitchCompat,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Return the resolved text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextDirection()>
pub fn SwitchCompat::text_direction(self : SwitchCompat) -> Int32 {
  self.as_view().text_direction()
}

///|
/// Check if text direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextDirection()>
pub fn SwitchCompat::can_resolve_text_direction(self : SwitchCompat) -> Bool {
  self.as_view().can_resolve_text_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextDirectionResolved()>
pub fn SwitchCompat::is_text_direction_resolved(self : SwitchCompat) -> Bool {
  self.as_view().is_text_direction_resolved()
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn SwitchCompat::set_text_alignment(
  self : SwitchCompat,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Return the resolved text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextAlignment()>
pub fn SwitchCompat::text_alignment(self : SwitchCompat) -> Int32 {
  self.as_view().text_alignment()
}

///|
/// Check if text alignment resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextAlignment()>
pub fn SwitchCompat::can_resolve_text_alignment(self : SwitchCompat) -> Bool {
  self.as_view().can_resolve_text_alignment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextAlignmentResolved()>
pub fn SwitchCompat::is_text_alignment_resolved(self : SwitchCompat) -> Bool {
  self.as_view().is_text_alignment_resolved()
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] SwitchCompat::set_pointer_icon(
  self : SwitchCompat,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn SwitchCompat::pointer_icon(
  self : SwitchCompat,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn SwitchCompat::has_pointer_capture(self : SwitchCompat) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn SwitchCompat::request_pointer_capture(self : SwitchCompat) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn SwitchCompat::release_pointer_capture(self : SwitchCompat) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn SwitchCompat::on_pointer_capture_change(
  self : SwitchCompat,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchPointerCaptureChanged(boolean)>
pub fn SwitchCompat::dispatch_pointer_capture_changed(
  self : SwitchCompat,
  has_capture : Bool,
) -> Unit {
  self.as_view().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SwitchCompat::on_captured_pointer_event(
  self : SwitchCompat,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] SwitchCompat::set_on_captured_pointer_listener(
  self : SwitchCompat,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn SwitchCompat::animate(
  self : SwitchCompat,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn SwitchCompat::set_transition_name(
  self : SwitchCompat,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn SwitchCompat::transition_name(self : SwitchCompat) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn SwitchCompat::scroll_capture_hint(
  self : SwitchCompat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn SwitchCompat::set_scroll_capture_hint(
  self : SwitchCompat,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] SwitchCompat::set_scroll_capture_callback(
  self : SwitchCompat,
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
] SwitchCompat::dispatch_scroll_capture_search(
  self : SwitchCompat,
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
] SwitchCompat::on_scroll_capture_search(
  self : SwitchCompat,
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
pub fn[T : @JavaLang.ToCharSequence] SwitchCompat::set_tooltip_text(
  self : SwitchCompat,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn SwitchCompat::tooltip_text(
  self : SwitchCompat,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] SwitchCompat::add_on_unhandled_key_event_listener(
  self : SwitchCompat,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] SwitchCompat::remove_on_unhandled_key_event_listener(
  self : SwitchCompat,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn SwitchCompat::set_is_credential(
  self : SwitchCompat,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn SwitchCompat::is_credential(
  self : SwitchCompat,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn SwitchCompat::set_auto_handwriting_enabled(
  self : SwitchCompat,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] SwitchCompat::on_create_virtual_view_translation_requests(
  self : SwitchCompat,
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
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] SwitchCompat::set_view_translation_callback(
  self : SwitchCompat,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn SwitchCompat::clear_view_translation_callback(
  self : SwitchCompat,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn SwitchCompat::view_translation_response(
  self : SwitchCompat,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] SwitchCompat::on_view_translation_response(
  self : SwitchCompat,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] SwitchCompat::on_virtual_view_translation_responses(
  self : SwitchCompat,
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
] SwitchCompat::dispatch_create_view_translation_request(
  self : SwitchCompat,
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
] SwitchCompat::generate_display_hash(
  self : SwitchCompat,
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
pub fn SwitchCompat::root_surface_control(
  self : SwitchCompat,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn SwitchCompat::set_frame_content_velocity(
  self : SwitchCompat,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn SwitchCompat::frame_content_velocity(
  self : SwitchCompat,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn SwitchCompat::set_requested_frame_rate(
  self : SwitchCompat,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn SwitchCompat::requested_frame_rate(
  self : SwitchCompat,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
