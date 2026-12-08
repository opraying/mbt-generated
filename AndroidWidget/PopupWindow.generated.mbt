///|
/// This class represents a popup window that can be used to display an arbitrary view.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow>
/// java: android.widget.PopupWindow
pub struct PopupWindow(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PopupWindow with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PopupWindow with fn from_jobject(obj) {
  PopupWindow(obj)
}

///|
pub impl @JniRuntime.JavaObject for PopupWindow with fn static_class_name() {
  Some(b"android/widget/PopupWindow")
}

///|
pub impl Eq for PopupWindow with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PopupWindow with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PopupWindow with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PopupWindow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PopupWindow with Eq::{equal, not_equal}

///|
pub extend PopupWindow with Hash::{hash_combine, hash}

///|
pub extend PopupWindow with Show::{output, to_string}

///|
pub impl @debug.Debug for PopupWindow with fn to_repr(self) {
  @debug.Repr::opaque_("PopupWindow", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PopupWindow with @debug.Debug::{to_repr}

///|
pub(open) trait IsPopupWindow {
  fn as_popup_window(Self) -> PopupWindow
}

///|
pub impl IsPopupWindow for PopupWindow with fn as_popup_window(self) {
  self
}

///|
pub extend PopupWindow with IsPopupWindow::{as_popup_window}

///|
pub impl @JavaLang.IsObject for PopupWindow with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PopupWindow with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#INPUT_METHOD_FROM_FOCUSABLE>
pub const PopupWindow_INPUT_METHOD_FROM_FOCUSABLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#INPUT_METHOD_NEEDED>
pub const PopupWindow_INPUT_METHOD_NEEDED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#INPUT_METHOD_NOT_NEEDED>
pub const PopupWindow_INPUT_METHOD_NOT_NEEDED : Int32 = 2

///|
let m_popup_window__animation_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getAnimationStyle", b"()I", false,
)

///|
/// Return the animation style to use the popup appears and disappears
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getAnimationStyle()>
pub fn PopupWindow::animation_style(self : PopupWindow) -> Int32 {
  let value = m_popup_window__animation_style.invoke_i32_0(self.0)
  value
}

///|
let m_popup_window__background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getBackground", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Return the drawable used as the popup window's background.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getBackground()>
pub fn PopupWindow::background(
  self : PopupWindow,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_popup_window__background.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_popup_window__content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getContentView", b"()Landroid/view/View;", false,
)

///|
/// Return the view used as the content of the popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getContentView()>
pub fn PopupWindow::content_view(self : PopupWindow) -> @AndroidView.View? {
  let value = m_popup_window__content_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_popup_window__dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"dismiss", b"()V", false,
)

///|
/// Disposes of the popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#dismiss()>
pub fn PopupWindow::dismiss(self : PopupWindow) -> Unit {
  m_popup_window__dismiss.invoke_void_0(self.0)
}

///|
let m_popup_window__elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getElevation", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getElevation()>
pub fn PopupWindow::elevation(self : PopupWindow) -> Float {
  let value = m_popup_window__elevation.invoke_f32_0(self.0)
  value
}

///|
let m_popup_window__enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getEnterTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the enter transition to be used when the popup window is shown.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getEnterTransition()>
pub fn PopupWindow::enter_transition(
  self : PopupWindow,
) -> @AndroidTransition.Transition? {
  let value = m_popup_window__enter_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_popup_window__epicenter_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getEpicenterBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns bounds which are used as a center of the enter and exit transitions.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getEpicenterBounds()>
pub fn PopupWindow::epicenter_bounds(
  self : PopupWindow,
) -> @AndroidGraphics.Rect? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_popup_window__epicenter_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
pub fn PopupWindow::epicenter_bounds_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_popup_window__exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getExitTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the exit transition to be used when the popup window is dismissed.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getExitTransition()>
pub fn PopupWindow::exit_transition(
  self : PopupWindow,
) -> @AndroidTransition.Transition? {
  let value = m_popup_window__exit_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_popup_window__get_max_available_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getMaxAvailableHeight", b"(Landroid/view/View;)I",
  false,
)

///|
/// Returns the maximum height that is available for the popup to be completely shown.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getMaxAvailableHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] PopupWindow::get_max_available_height(
  self : PopupWindow,
  anchor : T,
) -> Int32 {
  let value = m_popup_window__get_max_available_height.invoke_i32_obj(
    self.0,
    anchor.as_view().as_jobject(),
  )
  value
}

///|
let m_popup_window__get_max_available_height_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getMaxAvailableHeight", b"(Landroid/view/View;I)I",
  false,
)

///|
/// Returns the maximum height that is available for the popup to be completely shown.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getMaxAvailableHeight(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] PopupWindow::get_max_available_height_int(
  self : PopupWindow,
  anchor : T,
  y_offset : Int32,
) -> Int32 {
  let value = m_popup_window__get_max_available_height_int.invoke_i32_obj_i32(
    self.0,
    anchor.as_view().as_jobject(),
    y_offset,
  )
  value
}

///|
let m_popup_window__get_max_available_height_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getMaxAvailableHeight", b"(Landroid/view/View;IZ)I",
  false,
)

///|
/// Returns the maximum height that is available for the popup to be completely shown, optionally ignoring any bottom decorations such as the input method.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getMaxAvailableHeight(android.view.View,%20int,%20boolean)>
pub fn[T : @AndroidView.IsView] PopupWindow::get_max_available_height_int_bool(
  self : PopupWindow,
  anchor : T,
  y_offset : Int32,
  ignore_bottom_decorations : Bool,
) -> Int32 {
  let args = m_popup_window__get_max_available_height_int_bool.borrow_args(3)
  let held0 = anchor.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, y_offset)
  args.set_bool(2, ignore_bottom_decorations)
  let value = m_popup_window__get_max_available_height_int_bool.invoke_i32(
    self.0,
    args,
  )
  m_popup_window__get_max_available_height_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_popup_window__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getHeight", b"()I", false,
)

///|
/// Returns the popup's requested height.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getHeight()>
pub fn PopupWindow::height(self : PopupWindow) -> Int32 {
  let value = m_popup_window__height.invoke_i32_0(self.0)
  value
}

///|
let m_popup_window__input_method_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getInputMethodMode", b"()I", false,
)

///|
/// Return the current value in `#setInputMethodMode(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getInputMethodMode()>
pub fn PopupWindow::input_method_mode(self : PopupWindow) -> Int32 {
  let value = m_popup_window__input_method_mode.invoke_i32_0(self.0)
  value
}

///|
let m_popup_window__is_above_anchor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isAboveAnchor", b"()Z", false,
)

///|
/// Indicates whether the popup is showing above (the y coordinate of the popup's bottom is less than the y coordinate of the anchor) or below the anchor view (the y coordinate of the popup
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isAboveAnchor()>
pub fn PopupWindow::is_above_anchor(self : PopupWindow) -> Bool {
  let value = m_popup_window__is_above_anchor.invoke_bool_0(self.0)
  value
}

///|
let m_popup_window__is_attached_in_decor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isAttachedInDecor", b"()Z", false,
)

///|
/// Indicates whether the popup window will be attached in the decor frame of its parent window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isAttachedInDecor()>
pub fn PopupWindow::is_attached_in_decor(self : PopupWindow) -> Bool {
  let value = m_popup_window__is_attached_in_decor.invoke_bool_0(self.0)
  value
}

///|
let m_popup_window__is_clipped_to_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isClippedToScreen", b"()Z", false,
)

///|
/// Indicates whether this popup will be clipped to the screen and not to the containing window
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isClippedToScreen()>
pub fn PopupWindow::is_clipped_to_screen(
  self : PopupWindow,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_popup_window__is_clipped_to_screen.invoke_bool_0(self.0)
  value
}

///|
pub fn PopupWindow::is_clipped_to_screen_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_popup_window__is_clipping_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isClippingEnabled", b"()Z", false,
)

///|
/// Indicates whether clipping of the popup window is enabled.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isClippingEnabled()>
pub fn PopupWindow::is_clipping_enabled(self : PopupWindow) -> Bool {
  let value = m_popup_window__is_clipping_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_popup_window__is_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isFocusable", b"()Z", false,
)

///|
/// Indicate whether the popup window can grab the focus.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isFocusable()>
pub fn PopupWindow::is_focusable(self : PopupWindow) -> Bool {
  let value = m_popup_window__is_focusable.invoke_bool_0(self.0)
  value
}

///|
let m_popup_window__is_laid_out_in_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isLaidOutInScreen", b"()Z", false,
)

///|
/// Indicates whether the popup window will be forced into using absolute screen coordinates for positioning.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isLaidOutInScreen()>
pub fn PopupWindow::is_laid_out_in_screen(
  self : PopupWindow,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_popup_window__is_laid_out_in_screen.invoke_bool_0(self.0)
  value
}

///|
pub fn PopupWindow::is_laid_out_in_screen_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_popup_window__is_outside_touchable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isOutsideTouchable", b"()Z", false,
)

///|
/// Indicates whether the popup window will be informed of touch events outside of its window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isOutsideTouchable()>
pub fn PopupWindow::is_outside_touchable(self : PopupWindow) -> Bool {
  let value = m_popup_window__is_outside_touchable.invoke_bool_0(self.0)
  value
}

///|
let m_popup_window__is_showing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isShowing", b"()Z", false,
)

///|
/// Indicate whether this popup window is showing on screen.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isShowing()>
pub fn PopupWindow::is_showing(self : PopupWindow) -> Bool {
  let value = m_popup_window__is_showing.invoke_bool_0(self.0)
  value
}

///|
let m_popup_window__is_split_touch_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isSplitTouchEnabled", b"()Z", false,
)

///|
/// Indicates whether the popup window supports splitting touches.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isSplitTouchEnabled()>
pub fn PopupWindow::is_split_touch_enabled(self : PopupWindow) -> Bool {
  let value = m_popup_window__is_split_touch_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_popup_window__is_touch_modal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isTouchModal", b"()Z", false,
)

///|
/// Indicates whether outside touches will be sent to this window or other windows behind it
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isTouchModal()>
pub fn PopupWindow::is_touch_modal(
  self : PopupWindow,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_popup_window__is_touch_modal.invoke_bool_0(self.0)
  value
}

///|
pub fn PopupWindow::is_touch_modal_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_popup_window__is_touchable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"isTouchable", b"()Z", false,
)

///|
/// Indicates whether the popup window receives touch events.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#isTouchable()>
pub fn PopupWindow::is_touchable(self : PopupWindow) -> Bool {
  let value = m_popup_window__is_touchable.invoke_bool_0(self.0)
  value
}

///|
let m_popup_window__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"<init>", b"()V", false,
)

///|
/// Create a new empty, non focusable popup window of dimension (0,0).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#PopupWindow()>
pub fn PopupWindow::new() -> PopupWindow {
  let made = m_popup_window__new.invoke_new_0()
  match made {
    Some(obj) => PopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_window__new_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Create a new empty, non focusable popup window of dimension (0,0).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#PopupWindow(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PopupWindow::new_context(
  context : T,
) -> PopupWindow {
  let made = m_popup_window__new_context.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => PopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_window__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Create a new empty, non focusable popup window of dimension (0,0).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#PopupWindow(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PopupWindow::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> PopupWindow {
  let args = m_popup_window__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_popup_window__new_context_attribute_set.invoke_new(args)
  m_popup_window__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_window__new_context_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Create a new empty, non focusable popup window of dimension (0,0).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#PopupWindow(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PopupWindow::new_context_attribute_set_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
) -> PopupWindow {
  let args = m_popup_window__new_context_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_popup_window__new_context_attribute_set_int.invoke_new(args)
  m_popup_window__new_context_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_window__new_context_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Create a new, empty, non focusable popup window of dimension (0,0).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#PopupWindow(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PopupWindow::new_context_attribute_set_int_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> PopupWindow {
  let args = m_popup_window__new_context_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_popup_window__new_context_attribute_set_int_int.invoke_new(args)
  m_popup_window__new_context_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_window__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"<init>", b"(II)V", false,
)

///|
/// Create a new empty, non focusable popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#PopupWindow(int,%20int)>
pub fn PopupWindow::new_int_int(width : Int32, height : Int32) -> PopupWindow {
  let args = m_popup_window__new_int_int.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_popup_window__new_int_int.invoke_new(args)
  m_popup_window__new_int_int.release_args()
  match made {
    Some(obj) => PopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_window__new_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"<init>", b"(Landroid/view/View;)V", false,
)

///|
/// Create a new non focusable popup window which can display the contentView.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#PopupWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] PopupWindow::new_view(
  content_view : T,
) -> PopupWindow {
  let made = m_popup_window__new_view.invoke_new_obj(
    content_view.as_view().as_jobject(),
  )
  match made {
    Some(obj) => PopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_window__new_view_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"<init>", b"(Landroid/view/View;II)V", false,
)

///|
/// Create a new non focusable popup window which can display the contentView.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#PopupWindow(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] PopupWindow::new_view_int_int(
  content_view : T,
  width : Int32,
  height : Int32,
) -> PopupWindow {
  let args = m_popup_window__new_view_int_int.borrow_args(3)
  let held0 = content_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let made = m_popup_window__new_view_int_int.invoke_new(args)
  m_popup_window__new_view_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_window__new_view_int_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"<init>", b"(Landroid/view/View;IIZ)V", false,
)

///|
/// Create a new popup window which can display the contentView.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#PopupWindow(android.view.View,%20int,%20int,%20boolean)>
pub fn[T : @AndroidView.IsView] PopupWindow::new_view_int_int_bool(
  content_view : T,
  width : Int32,
  height : Int32,
  focusable : Bool,
) -> PopupWindow {
  let args = m_popup_window__new_view_int_int_bool.borrow_args(4)
  let held0 = content_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  args.set_bool(3, focusable)
  let made = m_popup_window__new_view_int_int_bool.invoke_new(args)
  m_popup_window__new_view_int_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_popup_window__overlap_anchor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getOverlapAnchor", b"()Z", false,
)

///|
/// Returns whether the popup window should overlap its anchor view when displayed as a drop-down.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getOverlapAnchor()>
pub fn PopupWindow::overlap_anchor(self : PopupWindow) -> Bool {
  let value = m_popup_window__overlap_anchor.invoke_bool_0(self.0)
  value
}

///|
let m_popup_window__set_animation_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setAnimationStyle", b"(I)V", false,
)

///|
/// Change the animation style resource for this popup.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setAnimationStyle(int)>
pub fn PopupWindow::set_animation_style(
  self : PopupWindow,
  animation_style : Int32,
) -> Unit {
  m_popup_window__set_animation_style.invoke_void_i32(self.0, animation_style)
}

///|
let m_popup_window__set_attached_in_decor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setAttachedInDecor", b"(Z)V", false,
)

///|
/// This will attach the popup window to the decor frame of the parent window to avoid overlaping with screen decorations like the navigation bar.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setAttachedInDecor(boolean)>
pub fn PopupWindow::set_attached_in_decor(
  self : PopupWindow,
  enabled : Bool,
) -> Unit {
  m_popup_window__set_attached_in_decor.invoke_void_bool(self.0, enabled)
}

///|
let m_popup_window__set_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Specifies the background drawable for this popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] PopupWindow::set_background_drawable(
  self : PopupWindow,
  background : T,
) -> Unit {
  m_popup_window__set_background_drawable.invoke_void_obj(
    self.0,
    background.as_drawable().as_jobject(),
  )
}

///|
let m_popup_window__set_clipping_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setClippingEnabled", b"(Z)V", false,
)

///|
/// Allows the popup window to extend beyond the bounds of the screen.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setClippingEnabled(boolean)>
pub fn PopupWindow::set_clipping_enabled(
  self : PopupWindow,
  enabled : Bool,
) -> Unit {
  m_popup_window__set_clipping_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_popup_window__set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setContentView", b"(Landroid/view/View;)V", false,
)

///|
/// Change the popup's content.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] PopupWindow::set_content_view(
  self : PopupWindow,
  content_view : T,
) -> Unit {
  m_popup_window__set_content_view.invoke_void_obj(
    self.0,
    content_view.as_view().as_jobject(),
  )
}

///|
let m_popup_window__set_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setElevation", b"(F)V", false,
)

///|
/// Specifies the elevation for this popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setElevation(float)>
pub fn PopupWindow::set_elevation(
  self : PopupWindow,
  elevation : Float,
) -> Unit {
  m_popup_window__set_elevation.invoke_void_f32(self.0, elevation)
}

///|
let m_popup_window__set_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setEnterTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the enter transition to be used when the popup window is shown.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] PopupWindow::set_enter_transition(
  self : PopupWindow,
  enter_transition : T?,
) -> Unit {
  let held0 = match enter_transition {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_transition().as_jobject()
  }
  m_popup_window__set_enter_transition.invoke_void_obj(self.0, held0)
}

///|
let m_popup_window__set_epicenter_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setEpicenterBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Sets the bounds used as the epicenter of the enter and exit transitions.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setEpicenterBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PopupWindow::set_epicenter_bounds(
  self : PopupWindow,
  bounds : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  m_popup_window__set_epicenter_bounds.invoke_void_obj(self.0, held0)
}

///|
pub fn PopupWindow::set_epicenter_bounds_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_popup_window__set_exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setExitTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the exit transition to be used when the popup window is dismissed.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setExitTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] PopupWindow::set_exit_transition(
  self : PopupWindow,
  exit_transition : T?,
) -> Unit {
  let held0 = match exit_transition {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_transition().as_jobject()
  }
  m_popup_window__set_exit_transition.invoke_void_obj(self.0, held0)
}

///|
let m_popup_window__set_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setFocusable", b"(Z)V", false,
)

///|
/// Changes the focusability of the popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setFocusable(boolean)>
pub fn PopupWindow::set_focusable(self : PopupWindow, focusable : Bool) -> Unit {
  m_popup_window__set_focusable.invoke_void_bool(self.0, focusable)
}

///|
let m_popup_window__set_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setHeight", b"(I)V", false,
)

///|
/// Sets the popup's requested height.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setHeight(int)>
pub fn PopupWindow::set_height(self : PopupWindow, height : Int32) -> Unit {
  m_popup_window__set_height.invoke_void_i32(self.0, height)
}

///|
let m_popup_window__set_ignore_cheek_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setIgnoreCheekPress", b"()V", false,
)

///|
/// Set the flag on popup to ignore cheek press events; by default this flag is set to false which means the popup will not ignore cheek press dispatch events.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setIgnoreCheekPress()>
pub fn PopupWindow::set_ignore_cheek_press(self : PopupWindow) -> Unit {
  m_popup_window__set_ignore_cheek_press.invoke_void_0(self.0)
}

///|
let m_popup_window__set_input_method_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setInputMethodMode", b"(I)V", false,
)

///|
/// Control how the popup operates with an input method: one of `#INPUT_METHOD_FROM_FOCUSABLE`, `#INPUT_METHOD_NEEDED`, or `#INPUT_METHOD_NOT_NEEDED`.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setInputMethodMode(int)>
pub fn PopupWindow::set_input_method_mode(
  self : PopupWindow,
  mode : Int32,
) -> Unit {
  m_popup_window__set_input_method_mode.invoke_void_i32(self.0, mode)
}

///|
let m_popup_window__set_is_clipped_to_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setIsClippedToScreen", b"(Z)V", false,
)

///|
/// Clip this popup window to the screen, but not to the containing window.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setIsClippedToScreen(boolean)>
pub fn PopupWindow::set_is_clipped_to_screen(
  self : PopupWindow,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_popup_window__set_is_clipped_to_screen.invoke_void_bool(self.0, enabled)
}

///|
pub fn PopupWindow::set_is_clipped_to_screen_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_popup_window__set_is_laid_out_in_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setIsLaidOutInScreen", b"(Z)V", false,
)

///|
/// Allows the popup window to force the flag `WindowManager.LayoutParams#FLAG_LAYOUT_IN_SCREEN`, overriding default behavior.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setIsLaidOutInScreen(boolean)>
pub fn PopupWindow::set_is_laid_out_in_screen(
  self : PopupWindow,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_popup_window__set_is_laid_out_in_screen.invoke_void_bool(self.0, enabled)
}

///|
pub fn PopupWindow::set_is_laid_out_in_screen_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_popup_window__set_on_dismiss_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setOnDismissListener", b"(Landroid/widget/PopupWindow$OnDismissListener;)V",
  false,
)

///|
/// Sets the listener to be called when the window is dismissed.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setOnDismissListener(android.widget.PopupWindow.OnDismissListener)>
pub fn[T : IsPopupWindow_OnDismissListener] PopupWindow::set_on_dismiss_listener(
  self : PopupWindow,
  on_dismiss_listener : T,
) -> Unit {
  m_popup_window__set_on_dismiss_listener.invoke_void_obj(
    self.0,
    on_dismiss_listener.as_popup_window_on_dismiss_listener().as_jobject(),
  )
}

///|
let m_popup_window__set_outside_touchable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setOutsideTouchable", b"(Z)V", false,
)

///|
/// Controls whether the pop-up will be informed of touch events outside of its window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setOutsideTouchable(boolean)>
pub fn PopupWindow::set_outside_touchable(
  self : PopupWindow,
  touchable : Bool,
) -> Unit {
  m_popup_window__set_outside_touchable.invoke_void_bool(self.0, touchable)
}

///|
let m_popup_window__set_overlap_anchor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setOverlapAnchor", b"(Z)V", false,
)

///|
/// Sets whether the popup window should overlap its anchor view when displayed as a drop-down.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setOverlapAnchor(boolean)>
pub fn PopupWindow::set_overlap_anchor(
  self : PopupWindow,
  overlap_anchor : Bool,
) -> Unit {
  m_popup_window__set_overlap_anchor.invoke_void_bool(self.0, overlap_anchor)
}

///|
let m_popup_window__set_soft_input_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setSoftInputMode", b"(I)V", false,
)

///|
/// Sets the operating mode for the soft input area.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setSoftInputMode(int)>
pub fn PopupWindow::set_soft_input_mode(
  self : PopupWindow,
  mode : Int32,
) -> Unit {
  m_popup_window__set_soft_input_mode.invoke_void_i32(self.0, mode)
}

///|
let m_popup_window__set_split_touch_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setSplitTouchEnabled", b"(Z)V", false,
)

///|
/// Allows the popup window to split touches across other windows that also support split touch.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setSplitTouchEnabled(boolean)>
pub fn PopupWindow::set_split_touch_enabled(
  self : PopupWindow,
  enabled : Bool,
) -> Unit {
  m_popup_window__set_split_touch_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_popup_window__set_touch_interceptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setTouchInterceptor", b"(Landroid/view/View$OnTouchListener;)V",
  false,
)

///|
/// Set a callback for all touch events being dispatched to the popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setTouchInterceptor(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] PopupWindow::set_touch_interceptor(
  self : PopupWindow,
  l : T,
) -> Unit {
  m_popup_window__set_touch_interceptor.invoke_void_obj(
    self.0,
    l.as_view_on_touch_listener().as_jobject(),
  )
}

///|
let m_popup_window__set_touch_modal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setTouchModal", b"(Z)V", false,
)

///|
/// Set whether this window is touch modal or if outside touches will be sent to other windows behind it.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setTouchModal(boolean)>
pub fn PopupWindow::set_touch_modal(
  self : PopupWindow,
  touch_modal : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_popup_window__set_touch_modal.invoke_void_bool(self.0, touch_modal)
}

///|
pub fn PopupWindow::set_touch_modal_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_popup_window__set_touchable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setTouchable", b"(Z)V", false,
)

///|
/// Changes the touchability of the popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setTouchable(boolean)>
pub fn PopupWindow::set_touchable(self : PopupWindow, touchable : Bool) -> Unit {
  m_popup_window__set_touchable.invoke_void_bool(self.0, touchable)
}

///|
let m_popup_window__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setWidth", b"(I)V", false,
)

///|
/// Sets the popup's requested width.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setWidth(int)>
pub fn PopupWindow::set_width(self : PopupWindow, width : Int32) -> Unit {
  m_popup_window__set_width.invoke_void_i32(self.0, width)
}

///|
let m_popup_window__set_window_layout_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setWindowLayoutMode", b"(II)V", false,
)

///|
/// Change the width and height measure specs that are given to the window manager by the popup.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setWindowLayoutMode(int,%20int)>
pub fn PopupWindow::set_window_layout_mode(
  self : PopupWindow,
  width_spec : Int32,
  height_spec : Int32,
) -> Unit {
  m_popup_window__set_window_layout_mode.invoke_void_i32_i32(
    self.0,
    width_spec,
    height_spec,
  )
}

///|
let m_popup_window__set_window_layout_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"setWindowLayoutType", b"(I)V", false,
)

///|
/// Set the layout type for this window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#setWindowLayoutType(int)>
pub fn PopupWindow::set_window_layout_type(
  self : PopupWindow,
  layout_type : Int32,
) -> Unit {
  m_popup_window__set_window_layout_type.invoke_void_i32(self.0, layout_type)
}

///|
let m_popup_window__show_as_drop_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"showAsDropDown", b"(Landroid/view/View;)V", false,
)

///|
/// Display the content view in a popup window anchored to the bottom-left corner of the anchor view.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#showAsDropDown(android.view.View)>
pub fn[T : @AndroidView.IsView] PopupWindow::show_as_drop_down(
  self : PopupWindow,
  anchor : T,
) -> Unit {
  m_popup_window__show_as_drop_down.invoke_void_obj(
    self.0,
    anchor.as_view().as_jobject(),
  )
}

///|
let m_popup_window__show_as_drop_down_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"showAsDropDown", b"(Landroid/view/View;II)V",
  false,
)

///|
/// Display the content view in a popup window anchored to the bottom-left corner of the anchor view offset by the specified x and y coordinates.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#showAsDropDown(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] PopupWindow::show_as_drop_down_int_int(
  self : PopupWindow,
  anchor : T,
  xoff : Int32,
  yoff : Int32,
) -> Unit {
  m_popup_window__show_as_drop_down_int_int.invoke_void_obj_i32_i32(
    self.0,
    anchor.as_view().as_jobject(),
    xoff,
    yoff,
  )
}

///|
let m_popup_window__show_as_drop_down_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"showAsDropDown", b"(Landroid/view/View;III)V",
  false,
)

///|
/// Displays the content view in a popup window anchored to the corner of another view.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#showAsDropDown(android.view.View,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] PopupWindow::show_as_drop_down_int_int_int(
  self : PopupWindow,
  anchor : T,
  xoff : Int32,
  yoff : Int32,
  gravity : Int32,
) -> Unit {
  let args = m_popup_window__show_as_drop_down_int_int_int.borrow_args(4)
  let held0 = anchor.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, xoff)
  args.set_i32(2, yoff)
  args.set_i32(3, gravity)
  m_popup_window__show_as_drop_down_int_int_int.invoke_void(self.0, args)
  m_popup_window__show_as_drop_down_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_popup_window__show_at_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"showAtLocation", b"(Landroid/view/View;III)V",
  false,
)

///|
/// Display the content view in a popup window at the specified location.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#showAtLocation(android.view.View,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] PopupWindow::show_at_location(
  self : PopupWindow,
  parent : T,
  gravity : Int32,
  x : Int32,
  y : Int32,
) -> Unit {
  let args = m_popup_window__show_at_location.borrow_args(4)
  let held0 = parent.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, gravity)
  args.set_i32(2, x)
  args.set_i32(3, y)
  m_popup_window__show_at_location.invoke_void(self.0, args)
  m_popup_window__show_at_location.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_popup_window__soft_input_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getSoftInputMode", b"()I", false,
)

///|
/// Returns the current value in `#setSoftInputMode(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getSoftInputMode()>
pub fn PopupWindow::soft_input_mode(self : PopupWindow) -> Int32 {
  let value = m_popup_window__soft_input_mode.invoke_i32_0(self.0)
  value
}

///|
let m_popup_window__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"update", b"(Landroid/view/View;II)V", false,
)

///|
/// Updates the position and the dimension of the popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#update(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] PopupWindow::update(
  self : PopupWindow,
  anchor : T,
  width : Int32,
  height : Int32,
) -> Unit {
  m_popup_window__update.invoke_void_obj_i32_i32(
    self.0,
    anchor.as_view().as_jobject(),
    width,
    height,
  )
}

///|
let m_popup_window__update_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"update", b"(II)V", false,
)

///|
/// Updates the dimension of the popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#update(int,%20int)>
pub fn PopupWindow::update_int_int(
  self : PopupWindow,
  width : Int32,
  height : Int32,
) -> Unit {
  m_popup_window__update_int_int.invoke_void_i32_i32(self.0, width, height)
}

///|
let m_popup_window__update_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"update", b"(IIII)V", false,
)

///|
/// Updates the position and the dimension of the popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#update(int,%20int,%20int,%20int)>
pub fn PopupWindow::update_int_int_int_int(
  self : PopupWindow,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
) -> Unit {
  m_popup_window__update_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    x,
    y,
    width,
    height,
  )
}

///|
let m_popup_window__update_int_int_int_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"update", b"(IIIIZ)V", false,
)

///|
/// Updates the position and the dimension of the popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#update(int,%20int,%20int,%20int,%20boolean)>
pub fn PopupWindow::update_int_int_int_int_bool(
  self : PopupWindow,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
  force : Bool,
) -> Unit {
  let args = m_popup_window__update_int_int_int_int_bool.borrow_args(5)
  args.set_i32(0, x)
  args.set_i32(1, y)
  args.set_i32(2, width)
  args.set_i32(3, height)
  args.set_bool(4, force)
  m_popup_window__update_int_int_int_int_bool.invoke_void(self.0, args)
  m_popup_window__update_int_int_int_int_bool.release_args()
}

///|
let m_popup_window__update_int_int_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"update", b"(Landroid/view/View;IIII)V", false,
)

///|
/// Updates the position and the dimension of the popup window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#update(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] PopupWindow::update_int_int_void(
  self : PopupWindow,
  anchor : T,
  xoff : Int32,
  yoff : Int32,
  width : Int32,
  height : Int32,
) -> Unit {
  let args = m_popup_window__update_int_int_void.borrow_args(5)
  let held0 = anchor.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, xoff)
  args.set_i32(2, yoff)
  args.set_i32(3, width)
  args.set_i32(4, height)
  m_popup_window__update_int_int_void.invoke_void(self.0, args)
  m_popup_window__update_int_int_void.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_popup_window__update_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"update", b"()V", false,
)

///|
/// Updates the state of the popup window, if it is currently being displayed, from the currently set state.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#update()>
pub fn PopupWindow::update_noargs(self : PopupWindow) -> Unit {
  m_popup_window__update_noargs.invoke_void_0(self.0)
}

///|
let m_popup_window__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getWidth", b"()I", false,
)

///|
/// Returns the popup's requested width.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getWidth()>
pub fn PopupWindow::width(self : PopupWindow) -> Int32 {
  let value = m_popup_window__width.invoke_i32_0(self.0)
  value
}

///|
let m_popup_window__window_layout_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/PopupWindow", b"getWindowLayoutType", b"()I", false,
)

///|
/// Returns the layout type for this window.
/// Docs: <https://developer.android.com/reference/android/widget/PopupWindow#getWindowLayoutType()>
pub fn PopupWindow::window_layout_type(self : PopupWindow) -> Int32 {
  let value = m_popup_window__window_layout_type.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PopupWindow::cast(obj : T) -> PopupWindow? {
  @JniRuntime.cast(obj.as_jobject())
}
