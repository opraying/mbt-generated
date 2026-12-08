///|
/// Static library support version of the framework's `android.widget.ListPopupWindow`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow>
/// java: androidx.appcompat.widget.ListPopupWindow
pub struct ListPopupWindow(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListPopupWindow with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListPopupWindow with fn from_jobject(obj) {
  ListPopupWindow(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListPopupWindow with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ListPopupWindow")
}

///|
pub impl Eq for ListPopupWindow with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListPopupWindow with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListPopupWindow with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListPopupWindow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListPopupWindow with Eq::{equal, not_equal}

///|
pub extend ListPopupWindow with Hash::{hash_combine, hash}

///|
pub extend ListPopupWindow with Show::{output, to_string}

///|
pub impl @debug.Debug for ListPopupWindow with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListPopupWindow",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListPopupWindow with @debug.Debug::{to_repr}

///|
pub(open) trait IsListPopupWindow {
  fn as_list_popup_window(Self) -> ListPopupWindow
}

///|
pub impl IsListPopupWindow for ListPopupWindow with fn as_list_popup_window(
  self,
) {
  self
}

///|
pub extend ListPopupWindow with IsListPopupWindow::{as_list_popup_window}

///|
pub impl @AndroidxAppcompatViewMenu.IsShowableListMenu for ListPopupWindow with fn as_showable_list_menu(
  self,
) {
  @AndroidxAppcompatViewMenu.ShowableListMenu::from_jobject(self.0)
}

///|
pub extend ListPopupWindow with @AndroidxAppcompatViewMenu.IsShowableListMenu::{
  as_showable_list_menu,
}

///|
pub impl @JavaLang.IsObject for ListPopupWindow with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListPopupWindow with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#INPUT_METHOD_FROM_FOCUSABLE>
pub const ListPopupWindow_INPUT_METHOD_FROM_FOCUSABLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#INPUT_METHOD_NEEDED>
pub const ListPopupWindow_INPUT_METHOD_NEEDED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#INPUT_METHOD_NOT_NEEDED>
pub const ListPopupWindow_INPUT_METHOD_NOT_NEEDED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#MATCH_PARENT>
pub const ListPopupWindow_MATCH_PARENT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#POSITION_PROMPT_ABOVE>
pub const ListPopupWindow_POSITION_PROMPT_ABOVE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#POSITION_PROMPT_BELOW>
pub const ListPopupWindow_POSITION_PROMPT_BELOW : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#WRAP_CONTENT>
pub const ListPopupWindow_WRAP_CONTENT : Int32 = -2

///|
let m_list_popup_window__anchor_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getAnchorView", b"()Landroid/view/View;",
  false,
)

///|
/// Returns the view that will be used to anchor this popup.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getAnchorView()>
pub fn ListPopupWindow::anchor_view(
  self : ListPopupWindow,
) -> @AndroidView.View? {
  let value = m_list_popup_window__anchor_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_list_popup_window__animation_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getAnimationStyle", b"()I", false,
)

///|
/// Returns the animation style that will be used when the popup window is shown or dismissed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getAnimationStyle()>
pub fn ListPopupWindow::animation_style(self : ListPopupWindow) -> Int32 {
  let value = m_list_popup_window__animation_style.invoke_i32_0(self.0)
  value
}

///|
let m_list_popup_window__background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getBackground", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getBackground()>
pub fn ListPopupWindow::background(
  self : ListPopupWindow,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_list_popup_window__background.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_list_popup_window__clear_list_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"clearListSelection", b"()V", false,
)

///|
/// Clear any current list selection.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#clearListSelection()>
pub fn ListPopupWindow::clear_list_selection(self : ListPopupWindow) -> Unit {
  m_list_popup_window__clear_list_selection.invoke_void_0(self.0)
}

///|
let m_list_popup_window__create_drag_to_open_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"createDragToOpenListener", b"(Landroid/view/View;)Landroid/view/View$OnTouchListener;",
  false,
)

///|
/// Returns an `OnTouchListener` that can be added to the source view to implement drag-to-open behavior.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#createDragToOpenListener(android.view.View)>
pub fn[T : @AndroidView.IsView] ListPopupWindow::create_drag_to_open_listener(
  self : ListPopupWindow,
  src : T,
) -> @AndroidView.View_OnTouchListener? {
  let value = m_list_popup_window__create_drag_to_open_listener.invoke_obj_obj(
    self.0,
    src.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View_OnTouchListener::from_jobject(obj))
  }
}

///|
let m_list_popup_window__dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"dismiss", b"()V", false,
)

///|
/// Dismiss the popup window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#dismiss()>
pub fn ListPopupWindow::dismiss(self : ListPopupWindow) -> Unit {
  m_list_popup_window__dismiss.invoke_void_0(self.0)
}

///|
let m_list_popup_window__epicenter_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getEpicenterBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Return custom anchor-relative bounds of the popup's transition epicenter
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getEpicenterBounds()>
pub fn ListPopupWindow::epicenter_bounds(
  self : ListPopupWindow,
) -> @AndroidGraphics.Rect? {
  let value = m_list_popup_window__epicenter_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_list_popup_window__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getHeight()>
pub fn ListPopupWindow::height(self : ListPopupWindow) -> Int32 {
  let value = m_list_popup_window__height.invoke_i32_0(self.0)
  value
}

///|
let m_list_popup_window__horizontal_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getHorizontalOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getHorizontalOffset()>
pub fn ListPopupWindow::horizontal_offset(self : ListPopupWindow) -> Int32 {
  let value = m_list_popup_window__horizontal_offset.invoke_i32_0(self.0)
  value
}

///|
let m_list_popup_window__input_method_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getInputMethodMode", b"()I", false,
)

///|
/// Return the current value in `#setInputMethodMode(int)`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getInputMethodMode()>
pub fn ListPopupWindow::input_method_mode(self : ListPopupWindow) -> Int32 {
  let value = m_list_popup_window__input_method_mode.invoke_i32_0(self.0)
  value
}

///|
let m_list_popup_window__is_drop_down_always_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"isDropDownAlwaysVisible", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#isDropDownAlwaysVisible()>
pub fn ListPopupWindow::is_drop_down_always_visible(
  self : ListPopupWindow,
) -> Bool {
  let value = m_list_popup_window__is_drop_down_always_visible.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_list_popup_window__is_input_method_not_needed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"isInputMethodNotNeeded", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#isInputMethodNotNeeded()>
pub fn ListPopupWindow::is_input_method_not_needed(
  self : ListPopupWindow,
) -> Bool {
  let value = m_list_popup_window__is_input_method_not_needed.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_list_popup_window__is_modal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"isModal", b"()Z", false,
)

///|
/// Returns whether the popup window will be modal when shown.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#isModal()>
pub fn ListPopupWindow::is_modal(self : ListPopupWindow) -> Bool {
  let value = m_list_popup_window__is_modal.invoke_bool_0(self.0)
  value
}

///|
let m_list_popup_window__is_showing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"isShowing", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#isShowing()>
pub fn ListPopupWindow::is_showing(self : ListPopupWindow) -> Bool {
  let value = m_list_popup_window__is_showing.invoke_bool_0(self.0)
  value
}

///|
let m_list_popup_window__list_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getListView", b"()Landroid/widget/ListView;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getListView()>
pub fn ListPopupWindow::list_view(
  self : ListPopupWindow,
) -> @AndroidWidget.ListView? {
  let value = m_list_popup_window__list_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.ListView::from_jobject(obj))
  }
}

///|
let m_list_popup_window__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Create a new, empty popup window capable of displaying items from a ListAdapter.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#ListPopupWindow(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ListPopupWindow::new(
  context : T,
) -> ListPopupWindow {
  let made = m_list_popup_window__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => ListPopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListPopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_list_popup_window__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Create a new, empty popup window capable of displaying items from a ListAdapter.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#ListPopupWindow(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ListPopupWindow::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> ListPopupWindow {
  let args = m_list_popup_window__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_list_popup_window__new_attribute_set.invoke_new(args)
  m_list_popup_window__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ListPopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListPopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_list_popup_window__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Create a new, empty popup window capable of displaying items from a ListAdapter.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#ListPopupWindow(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ListPopupWindow::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> ListPopupWindow {
  let args = m_list_popup_window__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_list_popup_window__new_attribute_set_int.invoke_new(args)
  m_list_popup_window__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ListPopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListPopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_list_popup_window__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Create a new, empty popup window capable of displaying items from a ListAdapter.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#ListPopupWindow(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ListPopupWindow::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> ListPopupWindow {
  let args = m_list_popup_window__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_list_popup_window__new_attribute_set_int_int.invoke_new(args)
  m_list_popup_window__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ListPopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListPopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_list_popup_window__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Filter key down events.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ListPopupWindow::on_key_down(
  self : ListPopupWindow,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_list_popup_window__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_list_popup_window__on_key_down.invoke_bool(self.0, args)
  m_list_popup_window__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_list_popup_window__on_key_pre_ime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"onKeyPreIme", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Filter pre-IME key events.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ListPopupWindow::on_key_pre_ime(
  self : ListPopupWindow,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_list_popup_window__on_key_pre_ime.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_list_popup_window__on_key_pre_ime.invoke_bool(self.0, args)
  m_list_popup_window__on_key_pre_ime.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_list_popup_window__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"onKeyUp", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Filter key up events.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ListPopupWindow::on_key_up(
  self : ListPopupWindow,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_list_popup_window__on_key_up.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_list_popup_window__on_key_up.invoke_bool(self.0, args)
  m_list_popup_window__on_key_up.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_list_popup_window__perform_item_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"performItemClick", b"(I)Z", false,
)

///|
/// Perform an item click operation on the specified list adapter position.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#performItemClick(int)>
pub fn ListPopupWindow::perform_item_click(
  self : ListPopupWindow,
  position : Int32,
) -> Bool {
  let value = m_list_popup_window__perform_item_click.invoke_bool_i32(
    self.0,
    position,
  )
  value
}

///|
let m_list_popup_window__post_show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"postShow", b"()V", false,
)

///|
/// Post a `#show()` call to the UI thread.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#postShow()>
pub fn ListPopupWindow::post_show(self : ListPopupWindow) -> Unit {
  m_list_popup_window__post_show.invoke_void_0(self.0)
}

///|
let m_list_popup_window__prompt_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getPromptPosition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getPromptPosition()>
pub fn ListPopupWindow::prompt_position(self : ListPopupWindow) -> Int32 {
  let value = m_list_popup_window__prompt_position.invoke_i32_0(self.0)
  value
}

///|
let m_list_popup_window__selected_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getSelectedItem", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getSelectedItem()>
pub fn ListPopupWindow::selected_item(
  self : ListPopupWindow,
) -> @JavaLang.Object? {
  let value = m_list_popup_window__selected_item.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_list_popup_window__selected_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getSelectedItemId", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getSelectedItemId()>
pub fn ListPopupWindow::selected_item_id(self : ListPopupWindow) -> Int64 {
  let value = m_list_popup_window__selected_item_id.invoke_i64_0(self.0)
  value
}

///|
let m_list_popup_window__selected_item_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getSelectedItemPosition", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getSelectedItemPosition()>
pub fn ListPopupWindow::selected_item_position(self : ListPopupWindow) -> Int32 {
  let value = m_list_popup_window__selected_item_position.invoke_i32_0(self.0)
  value
}

///|
let m_list_popup_window__selected_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getSelectedView", b"()Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getSelectedView()>
pub fn ListPopupWindow::selected_view(
  self : ListPopupWindow,
) -> @AndroidView.View? {
  let value = m_list_popup_window__selected_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_list_popup_window__set_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setAdapter", b"(Landroid/widget/ListAdapter;)V",
  false,
)

///|
/// Sets the adapter that provides the data and the views to represent the data in this popup window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setAdapter(android.widget.ListAdapter)>
pub fn[T : @AndroidWidget.IsListAdapter] ListPopupWindow::set_adapter(
  self : ListPopupWindow,
  adapter : T?,
) -> Unit {
  let held0 = match adapter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list_adapter().as_jobject()
  }
  m_list_popup_window__set_adapter.invoke_void_obj(self.0, held0)
}

///|
let m_list_popup_window__set_anchor_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setAnchorView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Sets the popup's anchor view.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setAnchorView(android.view.View)>
pub fn[T : @AndroidView.IsView] ListPopupWindow::set_anchor_view(
  self : ListPopupWindow,
  anchor : T?,
) -> Unit {
  let held0 = match anchor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  m_list_popup_window__set_anchor_view.invoke_void_obj(self.0, held0)
}

///|
let m_list_popup_window__set_animation_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setAnimationStyle", b"(I)V", false,
)

///|
/// Set an animation style to use when the popup window is shown or dismissed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setAnimationStyle(int)>
pub fn ListPopupWindow::set_animation_style(
  self : ListPopupWindow,
  animation_style : Int32,
) -> Unit {
  m_list_popup_window__set_animation_style.invoke_void_i32(
    self.0,
    animation_style,
  )
}

///|
let m_list_popup_window__set_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets a drawable to be the background for the popup window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ListPopupWindow::set_background_drawable(
  self : ListPopupWindow,
  d : T?,
) -> Unit {
  let held0 = match d {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_list_popup_window__set_background_drawable.invoke_void_obj(self.0, held0)
}

///|
let m_list_popup_window__set_content_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setContentWidth", b"(I)V", false,
)

///|
/// Sets the width of the popup window by the size of its content.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setContentWidth(int)>
pub fn ListPopupWindow::set_content_width(
  self : ListPopupWindow,
  width : Int32,
) -> Unit {
  m_list_popup_window__set_content_width.invoke_void_i32(self.0, width)
}

///|
let m_list_popup_window__set_drop_down_always_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setDropDownAlwaysVisible", b"(Z)V",
  false,
)

///|
/// Sets whether the drop-down should remain visible under certain conditions.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setDropDownAlwaysVisible(boolean)>
pub fn ListPopupWindow::set_drop_down_always_visible(
  self : ListPopupWindow,
  drop_down_always_visible : Bool,
) -> Unit {
  m_list_popup_window__set_drop_down_always_visible.invoke_void_bool(
    self.0,
    drop_down_always_visible,
  )
}

///|
let m_list_popup_window__set_drop_down_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setDropDownGravity", b"(I)V", false,
)

///|
/// Set the gravity of the dropdown list.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setDropDownGravity(int)>
pub fn ListPopupWindow::set_drop_down_gravity(
  self : ListPopupWindow,
  gravity : Int32,
) -> Unit {
  m_list_popup_window__set_drop_down_gravity.invoke_void_i32(self.0, gravity)
}

///|
let m_list_popup_window__set_epicenter_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setEpicenterBounds", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Specifies the custom anchor-relative bounds of the popup's transition epicenter.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setEpicenterBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ListPopupWindow::set_epicenter_bounds(
  self : ListPopupWindow,
  bounds : T?,
) -> Unit {
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  m_list_popup_window__set_epicenter_bounds.invoke_void_obj(self.0, held0)
}

///|
let m_list_popup_window__set_force_ignore_outside_touch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setForceIgnoreOutsideTouch", b"(Z)V",
  false,
)

///|
/// Forces outside touches to be ignored.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setForceIgnoreOutsideTouch(boolean)>
pub fn ListPopupWindow::set_force_ignore_outside_touch(
  self : ListPopupWindow,
  force_ignore_outside_touch : Bool,
) -> Unit {
  m_list_popup_window__set_force_ignore_outside_touch.invoke_void_bool(
    self.0,
    force_ignore_outside_touch,
  )
}

///|
let m_list_popup_window__set_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setHeight", b"(I)V", false,
)

///|
/// Sets the height of the popup window in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setHeight(int)>
pub fn ListPopupWindow::set_height(
  self : ListPopupWindow,
  height : Int32,
) -> Unit {
  m_list_popup_window__set_height.invoke_void_i32(self.0, height)
}

///|
let m_list_popup_window__set_horizontal_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setHorizontalOffset", b"(I)V",
  false,
)

///|
/// Set the horizontal offset of this popup from its anchor view in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setHorizontalOffset(int)>
pub fn ListPopupWindow::set_horizontal_offset(
  self : ListPopupWindow,
  offset : Int32,
) -> Unit {
  m_list_popup_window__set_horizontal_offset.invoke_void_i32(self.0, offset)
}

///|
let m_list_popup_window__set_input_method_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setInputMethodMode", b"(I)V", false,
)

///|
/// Control how the popup operates with an input method: one of `#INPUT_METHOD_FROM_FOCUSABLE`, `#INPUT_METHOD_NEEDED`, or `#INPUT_METHOD_NOT_NEEDED`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setInputMethodMode(int)>
pub fn ListPopupWindow::set_input_method_mode(
  self : ListPopupWindow,
  mode : Int32,
) -> Unit {
  m_list_popup_window__set_input_method_mode.invoke_void_i32(self.0, mode)
}

///|
let m_list_popup_window__set_list_selector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setListSelector", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets a drawable to use as the list item selector.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setListSelector(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ListPopupWindow::set_list_selector(
  self : ListPopupWindow,
  selector : T,
) -> Unit {
  m_list_popup_window__set_list_selector.invoke_void_obj(
    self.0,
    selector.as_drawable().as_jobject(),
  )
}

///|
let m_list_popup_window__set_modal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setModal", b"(Z)V", false,
)

///|
/// Set whether this window should be modal when shown.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setModal(boolean)>
pub fn ListPopupWindow::set_modal(self : ListPopupWindow, modal : Bool) -> Unit {
  m_list_popup_window__set_modal.invoke_void_bool(self.0, modal)
}

///|
let m_list_popup_window__set_on_dismiss_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setOnDismissListener", b"(Landroid/widget/PopupWindow$OnDismissListener;)V",
  false,
)

///|
/// Set a listener to receive a callback when the popup is dismissed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setOnDismissListener(android.widget.PopupWindow.OnDismissListener)>
pub fn[T : @AndroidWidget.IsPopupWindow_OnDismissListener] ListPopupWindow::set_on_dismiss_listener(
  self : ListPopupWindow,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_popup_window_on_dismiss_listener().as_jobject()
  }
  m_list_popup_window__set_on_dismiss_listener.invoke_void_obj(self.0, held0)
}

///|
let m_list_popup_window__set_on_item_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setOnItemClickListener", b"(Landroid/widget/AdapterView$OnItemClickListener;)V",
  false,
)

///|
/// Sets a listener to receive events when a list item is clicked.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setOnItemClickListener(android.widget.AdapterView.OnItemClickListener)>
pub fn[T : @AndroidWidget.IsAdapterView_OnItemClickListener] ListPopupWindow::set_on_item_click_listener(
  self : ListPopupWindow,
  click_listener : T?,
) -> Unit {
  let held0 = match click_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_adapter_view_on_item_click_listener().as_jobject()
  }
  m_list_popup_window__set_on_item_click_listener.invoke_void_obj(self.0, held0)
}

///|
let m_list_popup_window__set_on_item_selected_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setOnItemSelectedListener", b"(Landroid/widget/AdapterView$OnItemSelectedListener;)V",
  false,
)

///|
/// Sets a listener to receive events when a list item is selected.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setOnItemSelectedListener(android.widget.AdapterView.OnItemSelectedListener)>
pub fn[T : @AndroidWidget.IsAdapterView_OnItemSelectedListener] ListPopupWindow::set_on_item_selected_listener(
  self : ListPopupWindow,
  selected_listener : T?,
) -> Unit {
  let held0 = match selected_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_adapter_view_on_item_selected_listener().as_jobject()
  }
  m_list_popup_window__set_on_item_selected_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_list_popup_window__set_overlap_anchor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setOverlapAnchor", b"(Z)V", false,
)

///|
/// a submenu correctly.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setOverlapAnchor(boolean)>
pub fn ListPopupWindow::set_overlap_anchor(
  self : ListPopupWindow,
  overlap_anchor : Bool,
) -> Unit {
  m_list_popup_window__set_overlap_anchor.invoke_void_bool(
    self.0,
    overlap_anchor,
  )
}

///|
let m_list_popup_window__set_prompt_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setPromptPosition", b"(I)V", false,
)

///|
/// Set where the optional prompt view should appear.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setPromptPosition(int)>
pub fn ListPopupWindow::set_prompt_position(
  self : ListPopupWindow,
  position : Int32,
) -> Unit {
  m_list_popup_window__set_prompt_position.invoke_void_i32(self.0, position)
}

///|
let m_list_popup_window__set_prompt_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setPromptView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Set a view to act as a user prompt for this popup window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setPromptView(android.view.View)>
pub fn[T : @AndroidView.IsView] ListPopupWindow::set_prompt_view(
  self : ListPopupWindow,
  prompt : T?,
) -> Unit {
  let held0 = match prompt {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  m_list_popup_window__set_prompt_view.invoke_void_obj(self.0, held0)
}

///|
let m_list_popup_window__set_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setSelection", b"(I)V", false,
)

///|
/// Set the selected position of the list.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setSelection(int)>
pub fn ListPopupWindow::set_selection(
  self : ListPopupWindow,
  position : Int32,
) -> Unit {
  m_list_popup_window__set_selection.invoke_void_i32(self.0, position)
}

///|
let m_list_popup_window__set_soft_input_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setSoftInputMode", b"(I)V", false,
)

///|
/// Sets the operating mode for the soft input area.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setSoftInputMode(int)>
pub fn ListPopupWindow::set_soft_input_mode(
  self : ListPopupWindow,
  mode : Int32,
) -> Unit {
  m_list_popup_window__set_soft_input_mode.invoke_void_i32(self.0, mode)
}

///|
let m_list_popup_window__set_vertical_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setVerticalOffset", b"(I)V", false,
)

///|
/// Set the vertical offset of this popup from its anchor view in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setVerticalOffset(int)>
pub fn ListPopupWindow::set_vertical_offset(
  self : ListPopupWindow,
  offset : Int32,
) -> Unit {
  m_list_popup_window__set_vertical_offset.invoke_void_i32(self.0, offset)
}

///|
let m_list_popup_window__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setWidth", b"(I)V", false,
)

///|
/// Sets the width of the popup window in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setWidth(int)>
pub fn ListPopupWindow::set_width(
  self : ListPopupWindow,
  width : Int32,
) -> Unit {
  m_list_popup_window__set_width.invoke_void_i32(self.0, width)
}

///|
let m_list_popup_window__set_window_layout_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"setWindowLayoutType", b"(I)V",
  false,
)

///|
/// Set the layout type for this popup window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setWindowLayoutType(int)>
pub fn ListPopupWindow::set_window_layout_type(
  self : ListPopupWindow,
  layout_type : Int32,
) -> Unit {
  m_list_popup_window__set_window_layout_type.invoke_void_i32(
    self.0,
    layout_type,
  )
}

///|
let m_list_popup_window__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"show", b"()V", false,
)

///|
/// Show the popup list.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#show()>
pub fn ListPopupWindow::show(self : ListPopupWindow) -> Unit {
  m_list_popup_window__show.invoke_void_0(self.0)
}

///|
let m_list_popup_window__soft_input_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getSoftInputMode", b"()I", false,
)

///|
/// Returns the current value in `#setSoftInputMode(int)`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getSoftInputMode()>
pub fn ListPopupWindow::soft_input_mode(self : ListPopupWindow) -> Int32 {
  let value = m_list_popup_window__soft_input_mode.invoke_i32_0(self.0)
  value
}

///|
let m_list_popup_window__vertical_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getVerticalOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getVerticalOffset()>
pub fn ListPopupWindow::vertical_offset(self : ListPopupWindow) -> Int32 {
  let value = m_list_popup_window__vertical_offset.invoke_i32_0(self.0)
  value
}

///|
let m_list_popup_window__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ListPopupWindow", b"getWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getWidth()>
pub fn ListPopupWindow::width(self : ListPopupWindow) -> Int32 {
  let value = m_list_popup_window__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ListPopupWindow::cast(
  obj : T,
) -> ListPopupWindow? {
  @JniRuntime.cast(obj.as_jobject())
}
