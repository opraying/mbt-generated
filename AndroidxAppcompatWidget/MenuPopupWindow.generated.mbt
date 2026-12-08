///|
/// A MenuPopupWindow represents the popup window for menu.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuPopupWindow>
/// java: androidx.appcompat.widget.MenuPopupWindow
pub struct MenuPopupWindow(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuPopupWindow with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuPopupWindow with fn from_jobject(obj) {
  MenuPopupWindow(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuPopupWindow with fn static_class_name() {
  Some(b"androidx/appcompat/widget/MenuPopupWindow")
}

///|
pub impl Eq for MenuPopupWindow with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuPopupWindow with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuPopupWindow with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuPopupWindow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuPopupWindow with Eq::{equal, not_equal}

///|
pub extend MenuPopupWindow with Hash::{hash_combine, hash}

///|
pub extend MenuPopupWindow with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuPopupWindow with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MenuPopupWindow",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MenuPopupWindow with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuPopupWindow {
  fn as_menu_popup_window(Self) -> MenuPopupWindow
}

///|
pub impl IsMenuPopupWindow for MenuPopupWindow with fn as_menu_popup_window(
  self,
) {
  self
}

///|
pub extend MenuPopupWindow with IsMenuPopupWindow::{as_menu_popup_window}

///|
pub impl @AndroidxAppcompatViewMenu.IsShowableListMenu for MenuPopupWindow with fn as_showable_list_menu(
  self,
) {
  @AndroidxAppcompatViewMenu.ShowableListMenu::from_jobject(self.0)
}

///|
pub extend MenuPopupWindow with @AndroidxAppcompatViewMenu.IsShowableListMenu::{
  as_showable_list_menu,
}

///|
pub impl IsListPopupWindow for MenuPopupWindow with fn as_list_popup_window(
  self,
) {
  ListPopupWindow::from_jobject(self.0)
}

///|
pub extend MenuPopupWindow with IsListPopupWindow::{as_list_popup_window}

///|
pub impl IsMenuItemHoverListener for MenuPopupWindow with fn as_menu_item_hover_listener(
  self,
) {
  MenuItemHoverListener::from_jobject(self.0)
}

///|
pub extend MenuPopupWindow with IsMenuItemHoverListener::{
  as_menu_item_hover_listener,
}

///|
pub impl @JavaLang.IsObject for MenuPopupWindow with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuPopupWindow with @JavaLang.IsObject::{as_object}

///|
let m_menu_popup_window__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/MenuPopupWindow", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuPopupWindow#MenuPopupWindow(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] MenuPopupWindow::new(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> MenuPopupWindow {
  let args = m_menu_popup_window__new.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_menu_popup_window__new.invoke_new(args)
  m_menu_popup_window__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MenuPopupWindow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MenuPopupWindow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_menu_popup_window__on_item_hover_enter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/MenuPopupWindow", b"onItemHoverEnter", b"(Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/MenuItem;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuPopupWindow#onItemHoverEnter(androidx.appcompat.view.menu.MenuBuilder,%20android.view.MenuItem)>
pub fn[
  T0 : @AndroidxAppcompatViewMenu.IsMenuBuilder,
  T1 : @AndroidView.IsMenuItem,
] MenuPopupWindow::on_item_hover_enter(
  self : MenuPopupWindow,
  menu : T0,
  item : T1,
) -> Unit {
  m_menu_popup_window__on_item_hover_enter.invoke_void_obj_obj(
    self.0,
    menu.as_menu_builder().as_jobject(),
    item.as_menu_item().as_jobject(),
  )
}

///|
let m_menu_popup_window__on_item_hover_exit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/MenuPopupWindow", b"onItemHoverExit", b"(Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/MenuItem;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuPopupWindow#onItemHoverExit(androidx.appcompat.view.menu.MenuBuilder,%20android.view.MenuItem)>
pub fn[
  T0 : @AndroidxAppcompatViewMenu.IsMenuBuilder,
  T1 : @AndroidView.IsMenuItem,
] MenuPopupWindow::on_item_hover_exit(
  self : MenuPopupWindow,
  menu : T0,
  item : T1,
) -> Unit {
  m_menu_popup_window__on_item_hover_exit.invoke_void_obj_obj(
    self.0,
    menu.as_menu_builder().as_jobject(),
    item.as_menu_item().as_jobject(),
  )
}

///|
let m_menu_popup_window__set_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/MenuPopupWindow", b"setEnterTransition", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuPopupWindow#setEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MenuPopupWindow::set_enter_transition(
  self : MenuPopupWindow,
  enter_transition : T,
) -> Unit {
  m_menu_popup_window__set_enter_transition.invoke_void_obj(
    self.0,
    enter_transition.as_object().as_jobject(),
  )
}

///|
let m_menu_popup_window__set_exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/MenuPopupWindow", b"setExitTransition", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuPopupWindow#setExitTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MenuPopupWindow::set_exit_transition(
  self : MenuPopupWindow,
  exit_transition : T,
) -> Unit {
  m_menu_popup_window__set_exit_transition.invoke_void_obj(
    self.0,
    exit_transition.as_object().as_jobject(),
  )
}

///|
let m_menu_popup_window__set_hover_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/MenuPopupWindow", b"setHoverListener", b"(Landroidx/appcompat/widget/MenuItemHoverListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuPopupWindow#setHoverListener(androidx.appcompat.widget.MenuItemHoverListener)>
pub fn[T : IsMenuItemHoverListener] MenuPopupWindow::set_hover_listener(
  self : MenuPopupWindow,
  hover_listener : T,
) -> Unit {
  m_menu_popup_window__set_hover_listener.invoke_void_obj(
    self.0,
    hover_listener.as_menu_item_hover_listener().as_jobject(),
  )
}

///|
let m_menu_popup_window__set_touch_modal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/MenuPopupWindow", b"setTouchModal", b"(Z)V", false,
)

///|
/// Set whether this window is touch modal or if outside touches will be sent to other windows behind it.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/MenuPopupWindow#setTouchModal(boolean)>
pub fn MenuPopupWindow::set_touch_modal(
  self : MenuPopupWindow,
  touch_modal : Bool,
) -> Unit {
  m_menu_popup_window__set_touch_modal.invoke_void_bool(self.0, touch_modal)
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuPopupWindow::cast(
  obj : T,
) -> MenuPopupWindow? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the adapter that provides the data and the views to represent the data in this popup window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setAdapter(android.widget.ListAdapter)>
pub fn[T : @AndroidWidget.IsListAdapter] MenuPopupWindow::set_adapter(
  self : MenuPopupWindow,
  adapter : T?,
) -> Unit {
  self.as_list_popup_window().set_adapter(adapter)
}

///|
/// Set where the optional prompt view should appear.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setPromptPosition(int)>
pub fn MenuPopupWindow::set_prompt_position(
  self : MenuPopupWindow,
  position : Int32,
) -> Unit {
  self.as_list_popup_window().set_prompt_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getPromptPosition()>
pub fn MenuPopupWindow::prompt_position(self : MenuPopupWindow) -> Int32 {
  self.as_list_popup_window().prompt_position()
}

///|
/// Set whether this window should be modal when shown.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setModal(boolean)>
pub fn MenuPopupWindow::set_modal(self : MenuPopupWindow, modal : Bool) -> Unit {
  self.as_list_popup_window().set_modal(modal)
}

///|
/// Returns whether the popup window will be modal when shown.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#isModal()>
pub fn MenuPopupWindow::is_modal(self : MenuPopupWindow) -> Bool {
  self.as_list_popup_window().is_modal()
}

///|
/// Forces outside touches to be ignored.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setForceIgnoreOutsideTouch(boolean)>
pub fn MenuPopupWindow::set_force_ignore_outside_touch(
  self : MenuPopupWindow,
  force_ignore_outside_touch : Bool,
) -> Unit {
  self
  .as_list_popup_window()
  .set_force_ignore_outside_touch(force_ignore_outside_touch)
}

///|
/// Sets whether the drop-down should remain visible under certain conditions.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setDropDownAlwaysVisible(boolean)>
pub fn MenuPopupWindow::set_drop_down_always_visible(
  self : MenuPopupWindow,
  drop_down_always_visible : Bool,
) -> Unit {
  self
  .as_list_popup_window()
  .set_drop_down_always_visible(drop_down_always_visible)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#isDropDownAlwaysVisible()>
pub fn MenuPopupWindow::is_drop_down_always_visible(
  self : MenuPopupWindow,
) -> Bool {
  self.as_list_popup_window().is_drop_down_always_visible()
}

///|
/// Sets the operating mode for the soft input area.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setSoftInputMode(int)>
pub fn MenuPopupWindow::set_soft_input_mode(
  self : MenuPopupWindow,
  mode : Int32,
) -> Unit {
  self.as_list_popup_window().set_soft_input_mode(mode)
}

///|
/// Returns the current value in `#setSoftInputMode(int)`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getSoftInputMode()>
pub fn MenuPopupWindow::soft_input_mode(self : MenuPopupWindow) -> Int32 {
  self.as_list_popup_window().soft_input_mode()
}

///|
/// Sets a drawable to use as the list item selector.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setListSelector(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MenuPopupWindow::set_list_selector(
  self : MenuPopupWindow,
  selector : T,
) -> Unit {
  self.as_list_popup_window().set_list_selector(selector)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getBackground()>
pub fn MenuPopupWindow::background(
  self : MenuPopupWindow,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_list_popup_window().background()
}

///|
/// Sets a drawable to be the background for the popup window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MenuPopupWindow::set_background_drawable(
  self : MenuPopupWindow,
  d : T?,
) -> Unit {
  self.as_list_popup_window().set_background_drawable(d)
}

///|
/// Set an animation style to use when the popup window is shown or dismissed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setAnimationStyle(int)>
pub fn MenuPopupWindow::set_animation_style(
  self : MenuPopupWindow,
  animation_style : Int32,
) -> Unit {
  self.as_list_popup_window().set_animation_style(animation_style)
}

///|
/// Returns the animation style that will be used when the popup window is shown or dismissed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getAnimationStyle()>
pub fn MenuPopupWindow::animation_style(self : MenuPopupWindow) -> Int32 {
  self.as_list_popup_window().animation_style()
}

///|
/// Returns the view that will be used to anchor this popup.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getAnchorView()>
pub fn MenuPopupWindow::anchor_view(
  self : MenuPopupWindow,
) -> @AndroidView.View? {
  self.as_list_popup_window().anchor_view()
}

///|
/// Sets the popup's anchor view.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setAnchorView(android.view.View)>
pub fn[T : @AndroidView.IsView] MenuPopupWindow::set_anchor_view(
  self : MenuPopupWindow,
  anchor : T?,
) -> Unit {
  self.as_list_popup_window().set_anchor_view(anchor)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getHorizontalOffset()>
pub fn MenuPopupWindow::horizontal_offset(self : MenuPopupWindow) -> Int32 {
  self.as_list_popup_window().horizontal_offset()
}

///|
/// Set the horizontal offset of this popup from its anchor view in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setHorizontalOffset(int)>
pub fn MenuPopupWindow::set_horizontal_offset(
  self : MenuPopupWindow,
  offset : Int32,
) -> Unit {
  self.as_list_popup_window().set_horizontal_offset(offset)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getVerticalOffset()>
pub fn MenuPopupWindow::vertical_offset(self : MenuPopupWindow) -> Int32 {
  self.as_list_popup_window().vertical_offset()
}

///|
/// Set the vertical offset of this popup from its anchor view in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setVerticalOffset(int)>
pub fn MenuPopupWindow::set_vertical_offset(
  self : MenuPopupWindow,
  offset : Int32,
) -> Unit {
  self.as_list_popup_window().set_vertical_offset(offset)
}

///|
/// Specifies the custom anchor-relative bounds of the popup's transition epicenter.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setEpicenterBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MenuPopupWindow::set_epicenter_bounds(
  self : MenuPopupWindow,
  bounds : T?,
) -> Unit {
  self.as_list_popup_window().set_epicenter_bounds(bounds)
}

///|
/// Return custom anchor-relative bounds of the popup's transition epicenter
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getEpicenterBounds()>
pub fn MenuPopupWindow::epicenter_bounds(
  self : MenuPopupWindow,
) -> @AndroidGraphics.Rect? {
  self.as_list_popup_window().epicenter_bounds()
}

///|
/// Set the gravity of the dropdown list.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setDropDownGravity(int)>
pub fn MenuPopupWindow::set_drop_down_gravity(
  self : MenuPopupWindow,
  gravity : Int32,
) -> Unit {
  self.as_list_popup_window().set_drop_down_gravity(gravity)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getWidth()>
pub fn MenuPopupWindow::width(self : MenuPopupWindow) -> Int32 {
  self.as_list_popup_window().width()
}

///|
/// Sets the width of the popup window in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setWidth(int)>
pub fn MenuPopupWindow::set_width(
  self : MenuPopupWindow,
  width : Int32,
) -> Unit {
  self.as_list_popup_window().set_width(width)
}

///|
/// Sets the width of the popup window by the size of its content.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setContentWidth(int)>
pub fn MenuPopupWindow::set_content_width(
  self : MenuPopupWindow,
  width : Int32,
) -> Unit {
  self.as_list_popup_window().set_content_width(width)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getHeight()>
pub fn MenuPopupWindow::height(self : MenuPopupWindow) -> Int32 {
  self.as_list_popup_window().height()
}

///|
/// Sets the height of the popup window in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setHeight(int)>
pub fn MenuPopupWindow::set_height(
  self : MenuPopupWindow,
  height : Int32,
) -> Unit {
  self.as_list_popup_window().set_height(height)
}

///|
/// Set the layout type for this popup window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setWindowLayoutType(int)>
pub fn MenuPopupWindow::set_window_layout_type(
  self : MenuPopupWindow,
  layout_type : Int32,
) -> Unit {
  self.as_list_popup_window().set_window_layout_type(layout_type)
}

///|
/// Sets a listener to receive events when a list item is clicked.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setOnItemClickListener(android.widget.AdapterView.OnItemClickListener)>
pub fn[T : @AndroidWidget.IsAdapterView_OnItemClickListener] MenuPopupWindow::set_on_item_click_listener(
  self : MenuPopupWindow,
  click_listener : T?,
) -> Unit {
  self.as_list_popup_window().set_on_item_click_listener(click_listener)
}

///|
/// Sets a listener to receive events when a list item is selected.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setOnItemSelectedListener(android.widget.AdapterView.OnItemSelectedListener)>
pub fn[T : @AndroidWidget.IsAdapterView_OnItemSelectedListener] MenuPopupWindow::set_on_item_selected_listener(
  self : MenuPopupWindow,
  selected_listener : T?,
) -> Unit {
  self.as_list_popup_window().set_on_item_selected_listener(selected_listener)
}

///|
/// Set a view to act as a user prompt for this popup window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setPromptView(android.view.View)>
pub fn[T : @AndroidView.IsView] MenuPopupWindow::set_prompt_view(
  self : MenuPopupWindow,
  prompt : T?,
) -> Unit {
  self.as_list_popup_window().set_prompt_view(prompt)
}

///|
/// Post a `#show()` call to the UI thread.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#postShow()>
pub fn MenuPopupWindow::post_show(self : MenuPopupWindow) -> Unit {
  self.as_list_popup_window().post_show()
}

///|
/// Show the popup list.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#show()>
pub fn MenuPopupWindow::show(self : MenuPopupWindow) -> Unit {
  self.as_list_popup_window().show()
}

///|
/// Dismiss the popup window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#dismiss()>
pub fn MenuPopupWindow::dismiss(self : MenuPopupWindow) -> Unit {
  self.as_list_popup_window().dismiss()
}

///|
/// Set a listener to receive a callback when the popup is dismissed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setOnDismissListener(android.widget.PopupWindow.OnDismissListener)>
pub fn[T : @AndroidWidget.IsPopupWindow_OnDismissListener] MenuPopupWindow::set_on_dismiss_listener(
  self : MenuPopupWindow,
  listener : T?,
) -> Unit {
  self.as_list_popup_window().set_on_dismiss_listener(listener)
}

///|
/// Control how the popup operates with an input method: one of `#INPUT_METHOD_FROM_FOCUSABLE`, `#INPUT_METHOD_NEEDED`, or `#INPUT_METHOD_NOT_NEEDED`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setInputMethodMode(int)>
pub fn MenuPopupWindow::set_input_method_mode(
  self : MenuPopupWindow,
  mode : Int32,
) -> Unit {
  self.as_list_popup_window().set_input_method_mode(mode)
}

///|
/// Return the current value in `#setInputMethodMode(int)`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getInputMethodMode()>
pub fn MenuPopupWindow::input_method_mode(self : MenuPopupWindow) -> Int32 {
  self.as_list_popup_window().input_method_mode()
}

///|
/// Set the selected position of the list.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setSelection(int)>
pub fn MenuPopupWindow::set_selection(
  self : MenuPopupWindow,
  position : Int32,
) -> Unit {
  self.as_list_popup_window().set_selection(position)
}

///|
/// Clear any current list selection.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#clearListSelection()>
pub fn MenuPopupWindow::clear_list_selection(self : MenuPopupWindow) -> Unit {
  self.as_list_popup_window().clear_list_selection()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#isShowing()>
pub fn MenuPopupWindow::is_showing(self : MenuPopupWindow) -> Bool {
  self.as_list_popup_window().is_showing()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#isInputMethodNotNeeded()>
pub fn MenuPopupWindow::is_input_method_not_needed(
  self : MenuPopupWindow,
) -> Bool {
  self.as_list_popup_window().is_input_method_not_needed()
}

///|
/// Perform an item click operation on the specified list adapter position.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#performItemClick(int)>
pub fn MenuPopupWindow::perform_item_click(
  self : MenuPopupWindow,
  position : Int32,
) -> Bool {
  self.as_list_popup_window().perform_item_click(position)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getSelectedItem()>
pub fn MenuPopupWindow::selected_item(
  self : MenuPopupWindow,
) -> @JavaLang.Object? {
  self.as_list_popup_window().selected_item()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getSelectedItemPosition()>
pub fn MenuPopupWindow::selected_item_position(self : MenuPopupWindow) -> Int32 {
  self.as_list_popup_window().selected_item_position()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getSelectedItemId()>
pub fn MenuPopupWindow::selected_item_id(self : MenuPopupWindow) -> Int64 {
  self.as_list_popup_window().selected_item_id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getSelectedView()>
pub fn MenuPopupWindow::selected_view(
  self : MenuPopupWindow,
) -> @AndroidView.View? {
  self.as_list_popup_window().selected_view()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#getListView()>
pub fn MenuPopupWindow::list_view(
  self : MenuPopupWindow,
) -> @AndroidWidget.ListView? {
  self.as_list_popup_window().list_view()
}

///|
/// Filter key down events.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MenuPopupWindow::on_key_down(
  self : MenuPopupWindow,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_list_popup_window().on_key_down(key_code, event)
}

///|
/// Filter key up events.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MenuPopupWindow::on_key_up(
  self : MenuPopupWindow,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_list_popup_window().on_key_up(key_code, event)
}

///|
/// Filter pre-IME key events.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MenuPopupWindow::on_key_pre_ime(
  self : MenuPopupWindow,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_list_popup_window().on_key_pre_ime(key_code, event)
}

///|
/// Returns an `OnTouchListener` that can be added to the source view to implement drag-to-open behavior.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#createDragToOpenListener(android.view.View)>
pub fn[T : @AndroidView.IsView] MenuPopupWindow::create_drag_to_open_listener(
  self : MenuPopupWindow,
  src : T,
) -> @AndroidView.View_OnTouchListener? {
  self.as_list_popup_window().create_drag_to_open_listener(src)
}

///|
/// a submenu correctly.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ListPopupWindow#setOverlapAnchor(boolean)>
pub fn MenuPopupWindow::set_overlap_anchor(
  self : MenuPopupWindow,
  overlap_anchor : Bool,
) -> Unit {
  self.as_list_popup_window().set_overlap_anchor(overlap_anchor)
}
