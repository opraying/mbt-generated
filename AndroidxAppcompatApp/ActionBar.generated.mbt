///|
/// A primary toolbar within the activity that may display the activity title, application-level navigation affordances, and other interactive items.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar>
/// java: androidx.appcompat.app.ActionBar
pub struct ActionBar(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBar with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBar with fn from_jobject(obj) {
  ActionBar(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBar with fn static_class_name() {
  Some(b"androidx/appcompat/app/ActionBar")
}

///|
pub impl Eq for ActionBar with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBar with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBar with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBar with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBar with Eq::{equal, not_equal}

///|
pub extend ActionBar with Hash::{hash_combine, hash}

///|
pub extend ActionBar with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBar with fn to_repr(self) {
  @debug.Repr::opaque_("ActionBar", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ActionBar with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBar {
  fn as_action_bar(Self) -> ActionBar
}

///|
pub impl IsActionBar for ActionBar with fn as_action_bar(self) {
  self
}

///|
pub extend ActionBar with IsActionBar::{as_action_bar}

///|
pub impl @JavaLang.IsObject for ActionBar with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBar with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#DISPLAY_HOME_AS_UP>
pub const ActionBar_DISPLAY_HOME_AS_UP : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#DISPLAY_SHOW_CUSTOM>
pub const ActionBar_DISPLAY_SHOW_CUSTOM : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#DISPLAY_SHOW_HOME>
pub const ActionBar_DISPLAY_SHOW_HOME : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#DISPLAY_SHOW_TITLE>
pub const ActionBar_DISPLAY_SHOW_TITLE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#DISPLAY_USE_LOGO>
pub const ActionBar_DISPLAY_USE_LOGO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#NAVIGATION_MODE_LIST>
pub const ActionBar_NAVIGATION_MODE_LIST : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#NAVIGATION_MODE_STANDARD>
pub const ActionBar_NAVIGATION_MODE_STANDARD : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#NAVIGATION_MODE_TABS>
pub const ActionBar_NAVIGATION_MODE_TABS : Int32 = 2

///|
let m_action_bar__add_on_menu_visibility_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"addOnMenuVisibilityListener", b"(Landroidx/appcompat/app/ActionBar$OnMenuVisibilityListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#addOnMenuVisibilityListener(androidx.appcompat.app.ActionBar.OnMenuVisibilityListener)>
pub fn[T : IsActionBar_OnMenuVisibilityListener] ActionBar::add_on_menu_visibility_listener(
  self : ActionBar,
  listener : T,
) -> Unit {
  m_action_bar__add_on_menu_visibility_listener.invoke_void_obj(
    self.0,
    listener.as_action_bar_on_menu_visibility_listener().as_jobject(),
  )
}

///|
let m_action_bar__add_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"addTab", b"(Landroidx/appcompat/app/ActionBar$Tab;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#addTab(androidx.appcompat.app.ActionBar.Tab)>
pub fn[T : IsActionBar_Tab] ActionBar::add_tab(
  self : ActionBar,
  tab : T,
) -> Unit {
  m_action_bar__add_tab.invoke_void_obj(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
  )
}

///|
let m_action_bar__add_tab_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"addTab", b"(Landroidx/appcompat/app/ActionBar$Tab;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#addTab(androidx.appcompat.app.ActionBar.Tab,%20boolean)>
pub fn[T : IsActionBar_Tab] ActionBar::add_tab_bool(
  self : ActionBar,
  tab : T,
  setSelected : Bool,
) -> Unit {
  let args = m_action_bar__add_tab_bool.borrow_args(2)
  let held0 = tab.as_action_bar_tab().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, setSelected)
  m_action_bar__add_tab_bool.invoke_void(self.0, args)
  m_action_bar__add_tab_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_action_bar__add_tab_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"addTab", b"(Landroidx/appcompat/app/ActionBar$Tab;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#addTab(androidx.appcompat.app.ActionBar.Tab,%20int)>
pub fn[T : IsActionBar_Tab] ActionBar::add_tab_int(
  self : ActionBar,
  tab : T,
  position : Int32,
) -> Unit {
  m_action_bar__add_tab_int.invoke_void_obj_i32(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
    position,
  )
}

///|
let m_action_bar__add_tab_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"addTab", b"(Landroidx/appcompat/app/ActionBar$Tab;IZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#addTab(androidx.appcompat.app.ActionBar.Tab,%20int,%20boolean)>
pub fn[T : IsActionBar_Tab] ActionBar::add_tab_int_bool(
  self : ActionBar,
  tab : T,
  position : Int32,
  setSelected : Bool,
) -> Unit {
  let args = m_action_bar__add_tab_int_bool.borrow_args(3)
  let held0 = tab.as_action_bar_tab().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  args.set_bool(2, setSelected)
  m_action_bar__add_tab_int_bool.invoke_void(self.0, args)
  m_action_bar__add_tab_int_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_action_bar__close_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"closeOptionsMenu", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#closeOptionsMenu()>
pub fn ActionBar::close_options_menu(self : ActionBar) -> Bool {
  let value = m_action_bar__close_options_menu.invoke_bool_0(self.0)
  value
}

///|
let m_action_bar__collapse_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"collapseActionView", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#collapseActionView()>
pub fn ActionBar::collapse_action_view(self : ActionBar) -> Bool {
  let value = m_action_bar__collapse_action_view.invoke_bool_0(self.0)
  value
}

///|
let m_action_bar__custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getCustomView", b"()Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getCustomView()>
pub fn ActionBar::custom_view(self : ActionBar) -> @AndroidView.View? {
  let value = m_action_bar__custom_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_action_bar__dispatch_menu_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"dispatchMenuVisibilityChanged", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#dispatchMenuVisibilityChanged(boolean)>
pub fn ActionBar::dispatch_menu_visibility_changed(
  self : ActionBar,
  visible : Bool,
) -> Unit {
  m_action_bar__dispatch_menu_visibility_changed.invoke_void_bool(
    self.0,
    visible,
  )
}

///|
let m_action_bar__display_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getDisplayOptions", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getDisplayOptions()>
pub fn ActionBar::display_options(self : ActionBar) -> Int32 {
  let value = m_action_bar__display_options.invoke_i32_0(self.0)
  value
}

///|
let m_action_bar__elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getElevation", b"()F", false,
)

///|
/// Get the Z-axis elevation of the action bar in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getElevation()>
pub fn ActionBar::elevation(self : ActionBar) -> Float {
  let value = m_action_bar__elevation.invoke_f32_0(self.0)
  value
}

///|
let m_action_bar__get_tab_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getTabAt", b"(I)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Returns the tab at the specified index.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getTabAt(int)>
pub fn ActionBar::get_tab_at(self : ActionBar, index : Int32) -> ActionBar_Tab? {
  let value = m_action_bar__get_tab_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getHeight", b"()I", false,
)

///|
/// Retrieve the current height of the ActionBar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getHeight()>
pub fn ActionBar::height(self : ActionBar) -> Int32 {
  let value = m_action_bar__height.invoke_i32_0(self.0)
  value
}

///|
let m_action_bar__hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"hide", b"()V", false,
)

///|
/// Hide the ActionBar if it is currently showing.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#hide()>
pub fn ActionBar::hide(self : ActionBar) -> Unit {
  m_action_bar__hide.invoke_void_0(self.0)
}

///|
let m_action_bar__hide_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getHideOffset", b"()I", false,
)

///|
/// Return the current vertical offset of the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getHideOffset()>
pub fn ActionBar::hide_offset(self : ActionBar) -> Int32 {
  let value = m_action_bar__hide_offset.invoke_i32_0(self.0)
  value
}

///|
let m_action_bar__invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"invalidateOptionsMenu", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#invalidateOptionsMenu()>
pub fn ActionBar::invalidate_options_menu(self : ActionBar) -> Bool {
  let value = m_action_bar__invalidate_options_menu.invoke_bool_0(self.0)
  value
}

///|
let m_action_bar__is_hide_on_content_scroll_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"isHideOnContentScrollEnabled", b"()Z", false,
)

///|
/// Return whether the action bar is configured to scroll out of sight along with a `View#setNestedScrollingEnabled(boolean) nested scrolling child`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#isHideOnContentScrollEnabled()>
pub fn ActionBar::is_hide_on_content_scroll_enabled(self : ActionBar) -> Bool {
  let value = m_action_bar__is_hide_on_content_scroll_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_action_bar__is_showing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"isShowing", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#isShowing()>
pub fn ActionBar::is_showing(self : ActionBar) -> Bool {
  let value = m_action_bar__is_showing.invoke_bool_0(self.0)
  value
}

///|
let m_action_bar__is_title_truncated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"isTitleTruncated", b"()Z", false,
)

///|
/// Returns true if the Title field has been truncated during layout for lack of available space.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#isTitleTruncated()>
pub fn ActionBar::is_title_truncated(self : ActionBar) -> Bool {
  let value = m_action_bar__is_title_truncated.invoke_bool_0(self.0)
  value
}

///|
let m_action_bar__navigation_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getNavigationItemCount", b"()I", false,
)

///|
/// Get the number of navigation items present in the current navigation mode.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getNavigationItemCount()>
pub fn ActionBar::navigation_item_count(self : ActionBar) -> Int32 {
  let value = m_action_bar__navigation_item_count.invoke_i32_0(self.0)
  value
}

///|
let m_action_bar__navigation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getNavigationMode", b"()I", false,
)

///|
/// Returns the current navigation mode.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getNavigationMode()>
pub fn ActionBar::navigation_mode(self : ActionBar) -> Int32 {
  let value = m_action_bar__navigation_mode.invoke_i32_0(self.0)
  value
}

///|
let m_action_bar__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#ActionBar()>
pub fn ActionBar::new() -> ActionBar {
  let made = m_action_bar__new.invoke_new_0()
  match made {
    Some(obj) => ActionBar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_bar__new_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"newTab", b"()Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Create and return a new `Tab`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#newTab()>
pub fn ActionBar::new_tab(self : ActionBar) -> ActionBar_Tab? {
  let value = m_action_bar__new_tab.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ActionBar::on_configuration_changed(
  self : ActionBar,
  config : T,
) -> Unit {
  m_action_bar__on_configuration_changed.invoke_void_obj(
    self.0,
    config.as_configuration().as_jobject(),
  )
}

///|
let m_action_bar__on_key_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"onKeyShortcut", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ActionBar::on_key_shortcut(
  self : ActionBar,
  key_code : Int32,
  ev : T,
) -> Bool {
  let args = m_action_bar__on_key_shortcut.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = ev.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_action_bar__on_key_shortcut.invoke_bool(self.0, args)
  m_action_bar__on_key_shortcut.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_action_bar__on_menu_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"onMenuKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#onMenuKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ActionBar::on_menu_key_event(
  self : ActionBar,
  event : T,
) -> Bool {
  let value = m_action_bar__on_menu_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_action_bar__open_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"openOptionsMenu", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#openOptionsMenu()>
pub fn ActionBar::open_options_menu(self : ActionBar) -> Bool {
  let value = m_action_bar__open_options_menu.invoke_bool_0(self.0)
  value
}

///|
let m_action_bar__remove_all_tabs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"removeAllTabs", b"()V", false,
)

///|
/// Remove all tabs from the action bar and deselect the current tab.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#removeAllTabs()>
pub fn ActionBar::remove_all_tabs(self : ActionBar) -> Unit {
  m_action_bar__remove_all_tabs.invoke_void_0(self.0)
}

///|
let m_action_bar__remove_on_menu_visibility_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"removeOnMenuVisibilityListener", b"(Landroidx/appcompat/app/ActionBar$OnMenuVisibilityListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#removeOnMenuVisibilityListener(androidx.appcompat.app.ActionBar.OnMenuVisibilityListener)>
pub fn[T : IsActionBar_OnMenuVisibilityListener] ActionBar::remove_on_menu_visibility_listener(
  self : ActionBar,
  listener : T,
) -> Unit {
  m_action_bar__remove_on_menu_visibility_listener.invoke_void_obj(
    self.0,
    listener.as_action_bar_on_menu_visibility_listener().as_jobject(),
  )
}

///|
let m_action_bar__remove_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"removeTab", b"(Landroidx/appcompat/app/ActionBar$Tab;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#removeTab(androidx.appcompat.app.ActionBar.Tab)>
pub fn[T : IsActionBar_Tab] ActionBar::remove_tab(
  self : ActionBar,
  tab : T,
) -> Unit {
  m_action_bar__remove_tab.invoke_void_obj(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
  )
}

///|
let m_action_bar__remove_tab_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"removeTabAt", b"(I)V", false,
)

///|
/// Remove a tab from the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#removeTabAt(int)>
pub fn ActionBar::remove_tab_at(self : ActionBar, position : Int32) -> Unit {
  m_action_bar__remove_tab_at.invoke_void_i32(self.0, position)
}

///|
let m_action_bar__select_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"selectTab", b"(Landroidx/appcompat/app/ActionBar$Tab;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#selectTab(androidx.appcompat.app.ActionBar.Tab)>
pub fn[T : IsActionBar_Tab] ActionBar::select_tab(
  self : ActionBar,
  tab : T,
) -> Unit {
  m_action_bar__select_tab.invoke_void_obj(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
  )
}

///|
let m_action_bar__selected_navigation_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getSelectedNavigationIndex", b"()I", false,
)

///|
/// Get the position of the selected navigation item in list or tabbed navigation modes.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getSelectedNavigationIndex()>
pub fn ActionBar::selected_navigation_index(self : ActionBar) -> Int32 {
  let value = m_action_bar__selected_navigation_index.invoke_i32_0(self.0)
  value
}

///|
let m_action_bar__selected_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getSelectedTab", b"()Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Returns the currently selected tab if in tabbed navigation mode and there is at least one tab present.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getSelectedTab()>
pub fn ActionBar::selected_tab(self : ActionBar) -> ActionBar_Tab? {
  let value = m_action_bar__selected_tab.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar__set_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the ActionBar's background.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ActionBar::set_background_drawable(
  self : ActionBar,
  d : T?,
) -> Unit {
  let held0 = match d {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_action_bar__set_background_drawable.invoke_void_obj(self.0, held0)
}

///|
let m_action_bar__set_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setCustomView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Set the action bar into custom navigation mode, supplying a view for custom navigation.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setCustomView(android.view.View)>
pub fn[T : @AndroidView.IsView] ActionBar::set_custom_view(
  self : ActionBar,
  view : T,
) -> Unit {
  m_action_bar__set_custom_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_action_bar__set_custom_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setCustomView", b"(I)V", false,
)

///|
/// Set the action bar into custom navigation mode, supplying a view for custom navigation.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setCustomView(int)>
pub fn ActionBar::set_custom_view_int(self : ActionBar, res_id : Int32) -> Unit {
  m_action_bar__set_custom_view_int.invoke_void_i32(self.0, res_id)
}

///|
let m_action_bar__set_custom_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setCustomView", b"(Landroid/view/View;Landroidx/appcompat/app/ActionBar$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setCustomView(android.view.View,%20androidx.appcompat.app.ActionBar.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : IsActionBar_LayoutParams] ActionBar::set_custom_view_layout_params(
  self : ActionBar,
  view : T0,
  layoutParams : T1,
) -> Unit {
  m_action_bar__set_custom_view_layout_params.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    layoutParams.as_action_bar_layout_params().as_jobject(),
  )
}

///|
let m_action_bar__set_default_display_home_as_up_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setDefaultDisplayHomeAsUpEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setDefaultDisplayHomeAsUpEnabled(boolean)>
pub fn ActionBar::set_default_display_home_as_up_enabled(
  self : ActionBar,
  enabled : Bool,
) -> Unit {
  m_action_bar__set_default_display_home_as_up_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_action_bar__set_display_home_as_up_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setDisplayHomeAsUpEnabled", b"(Z)V", false,
)

///|
/// Set whether home should be displayed as an "up" affordance.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setDisplayHomeAsUpEnabled(boolean)>
pub fn ActionBar::set_display_home_as_up_enabled(
  self : ActionBar,
  show_home_as_up : Bool,
) -> Unit {
  m_action_bar__set_display_home_as_up_enabled.invoke_void_bool(
    self.0,
    show_home_as_up,
  )
}

///|
let m_action_bar__set_display_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setDisplayOptions", b"(I)V", false,
)

///|
/// Set display options.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setDisplayOptions(int)>
pub fn ActionBar::set_display_options(
  self : ActionBar,
  options : Int32,
) -> Unit {
  m_action_bar__set_display_options.invoke_void_i32(self.0, options)
}

///|
let m_action_bar__set_display_options_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setDisplayOptions", b"(II)V", false,
)

///|
/// Set selected display options.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setDisplayOptions(int,%20int)>
pub fn ActionBar::set_display_options_int(
  self : ActionBar,
  options : Int32,
  mask : Int32,
) -> Unit {
  m_action_bar__set_display_options_int.invoke_void_i32_i32(
    self.0,
    options,
    mask,
  )
}

///|
let m_action_bar__set_display_show_custom_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setDisplayShowCustomEnabled", b"(Z)V", false,
)

///|
/// Set whether a custom view should be displayed, if set.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setDisplayShowCustomEnabled(boolean)>
pub fn ActionBar::set_display_show_custom_enabled(
  self : ActionBar,
  show_custom : Bool,
) -> Unit {
  m_action_bar__set_display_show_custom_enabled.invoke_void_bool(
    self.0,
    show_custom,
  )
}

///|
let m_action_bar__set_display_show_home_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setDisplayShowHomeEnabled", b"(Z)V", false,
)

///|
/// Set whether to include the application home affordance in the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setDisplayShowHomeEnabled(boolean)>
pub fn ActionBar::set_display_show_home_enabled(
  self : ActionBar,
  show_home : Bool,
) -> Unit {
  m_action_bar__set_display_show_home_enabled.invoke_void_bool(
    self.0,
    show_home,
  )
}

///|
let m_action_bar__set_display_show_title_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setDisplayShowTitleEnabled", b"(Z)V", false,
)

///|
/// Set whether an activity title/subtitle should be displayed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setDisplayShowTitleEnabled(boolean)>
pub fn ActionBar::set_display_show_title_enabled(
  self : ActionBar,
  show_title : Bool,
) -> Unit {
  m_action_bar__set_display_show_title_enabled.invoke_void_bool(
    self.0,
    show_title,
  )
}

///|
let m_action_bar__set_display_use_logo_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setDisplayUseLogoEnabled", b"(Z)V", false,
)

///|
/// Set whether to display the activity logo rather than the activity icon.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setDisplayUseLogoEnabled(boolean)>
pub fn ActionBar::set_display_use_logo_enabled(
  self : ActionBar,
  use_logo : Bool,
) -> Unit {
  m_action_bar__set_display_use_logo_enabled.invoke_void_bool(self.0, use_logo)
}

///|
let m_action_bar__set_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setElevation", b"(F)V", false,
)

///|
/// Set the Z-axis elevation of the action bar in pixels.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setElevation(float)>
pub fn ActionBar::set_elevation(self : ActionBar, elevation : Float) -> Unit {
  m_action_bar__set_elevation.invoke_void_f32(self.0, elevation)
}

///|
let m_action_bar__set_hide_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setHideOffset", b"(I)V", false,
)

///|
/// Set the current hide offset of the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setHideOffset(int)>
pub fn ActionBar::set_hide_offset(self : ActionBar, offset : Int32) -> Unit {
  m_action_bar__set_hide_offset.invoke_void_i32(self.0, offset)
}

///|
let m_action_bar__set_hide_on_content_scroll_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setHideOnContentScrollEnabled", b"(Z)V",
  false,
)

///|
/// Enable hiding the action bar on content scroll.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setHideOnContentScrollEnabled(boolean)>
pub fn ActionBar::set_hide_on_content_scroll_enabled(
  self : ActionBar,
  hide_on_content_scroll : Bool,
) -> Unit {
  m_action_bar__set_hide_on_content_scroll_enabled.invoke_void_bool(
    self.0,
    hide_on_content_scroll,
  )
}

///|
let m_action_bar__set_home_action_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setHomeActionContentDescription", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set an alternate description for the Home/Up action, when enabled.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setHomeActionContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ActionBar::set_home_action_content_description(
  self : ActionBar,
  description : T,
) -> Unit {
  m_action_bar__set_home_action_content_description.invoke_void_obj(
    self.0,
    description.to_char_sequence(),
  )
}

///|
let m_action_bar__set_home_action_content_description_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setHomeActionContentDescription", b"(I)V",
  false,
)

///|
/// Set an alternate description for the Home/Up action, when enabled.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setHomeActionContentDescription(int)>
pub fn ActionBar::set_home_action_content_description_int(
  self : ActionBar,
  res_id : Int32,
) -> Unit {
  m_action_bar__set_home_action_content_description_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_action_bar__set_home_as_up_indicator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setHomeAsUpIndicator", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set an alternate drawable to display next to the icon/logo/title when `#DISPLAY_HOME_AS_UP` is enabled.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setHomeAsUpIndicator(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ActionBar::set_home_as_up_indicator(
  self : ActionBar,
  indicator : T?,
) -> Unit {
  let held0 = match indicator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_action_bar__set_home_as_up_indicator.invoke_void_obj(self.0, held0)
}

///|
let m_action_bar__set_home_as_up_indicator_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setHomeAsUpIndicator", b"(I)V", false,
)

///|
/// Set an alternate drawable to display next to the icon/logo/title when `#DISPLAY_HOME_AS_UP` is enabled.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setHomeAsUpIndicator(int)>
pub fn ActionBar::set_home_as_up_indicator_int(
  self : ActionBar,
  res_id : Int32,
) -> Unit {
  m_action_bar__set_home_as_up_indicator_int.invoke_void_i32(self.0, res_id)
}

///|
let m_action_bar__set_home_button_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setHomeButtonEnabled", b"(Z)V", false,
)

///|
/// Enable or disable the "home" button in the corner of the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setHomeButtonEnabled(boolean)>
pub fn ActionBar::set_home_button_enabled(
  self : ActionBar,
  enabled : Bool,
) -> Unit {
  m_action_bar__set_home_button_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_action_bar__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the icon to display in the 'home' section of the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ActionBar::set_icon(
  self : ActionBar,
  icon : T,
) -> Unit {
  m_action_bar__set_icon.invoke_void_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
}

///|
let m_action_bar__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setIcon", b"(I)V", false,
)

///|
/// Set the icon to display in the 'home' section of the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setIcon(int)>
pub fn ActionBar::set_icon_int(self : ActionBar, res_id : Int32) -> Unit {
  m_action_bar__set_icon_int.invoke_void_i32(self.0, res_id)
}

///|
let m_action_bar__set_list_navigation_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setListNavigationCallbacks", b"(Landroid/widget/SpinnerAdapter;Landroidx/appcompat/app/ActionBar$OnNavigationListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setListNavigationCallbacks(android.widget.SpinnerAdapter,%20androidx.appcompat.app.ActionBar.OnNavigationListener)>
pub fn[
  T0 : @AndroidWidget.IsSpinnerAdapter,
  T1 : IsActionBar_OnNavigationListener,
] ActionBar::set_list_navigation_callbacks(
  self : ActionBar,
  adapter : T0,
  callback : T1,
) -> Unit {
  m_action_bar__set_list_navigation_callbacks.invoke_void_obj_obj(
    self.0,
    adapter.as_spinner_adapter().as_jobject(),
    callback.as_action_bar_on_navigation_listener().as_jobject(),
  )
}

///|
let m_action_bar__set_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setLogo", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the logo to display in the 'home' section of the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setLogo(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ActionBar::set_logo(
  self : ActionBar,
  logo : T,
) -> Unit {
  m_action_bar__set_logo.invoke_void_obj(
    self.0,
    logo.as_drawable().as_jobject(),
  )
}

///|
let m_action_bar__set_logo_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setLogo", b"(I)V", false,
)

///|
/// Set the logo to display in the 'home' section of the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setLogo(int)>
pub fn ActionBar::set_logo_int(self : ActionBar, res_id : Int32) -> Unit {
  m_action_bar__set_logo_int.invoke_void_i32(self.0, res_id)
}

///|
let m_action_bar__set_navigation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setNavigationMode", b"(I)V", false,
)

///|
/// Set the current navigation mode.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setNavigationMode(int)>
pub fn ActionBar::set_navigation_mode(self : ActionBar, mode : Int32) -> Unit {
  m_action_bar__set_navigation_mode.invoke_void_i32(self.0, mode)
}

///|
let m_action_bar__set_selected_navigation_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setSelectedNavigationItem", b"(I)V", false,
)

///|
/// Set the selected navigation item in list or tabbed navigation modes.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setSelectedNavigationItem(int)>
pub fn ActionBar::set_selected_navigation_item(
  self : ActionBar,
  position : Int32,
) -> Unit {
  m_action_bar__set_selected_navigation_item.invoke_void_i32(self.0, position)
}

///|
let m_action_bar__set_show_hide_animation_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setShowHideAnimationEnabled", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setShowHideAnimationEnabled(boolean)>
pub fn ActionBar::set_show_hide_animation_enabled(
  self : ActionBar,
  enabled : Bool,
) -> Unit {
  m_action_bar__set_show_hide_animation_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_action_bar__set_split_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setSplitBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the ActionBar's split background.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setSplitBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ActionBar::set_split_background_drawable(
  self : ActionBar,
  d : T,
) -> Unit {
  m_action_bar__set_split_background_drawable.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_action_bar__set_stacked_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setStackedBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the ActionBar's stacked background.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setStackedBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ActionBar::set_stacked_background_drawable(
  self : ActionBar,
  d : T,
) -> Unit {
  m_action_bar__set_stacked_background_drawable.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_action_bar__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setSubtitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the action bar's subtitle.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ActionBar::set_subtitle(
  self : ActionBar,
  subtitle : T,
) -> Unit {
  m_action_bar__set_subtitle.invoke_void_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
}

///|
let m_action_bar__set_subtitle_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setSubtitle", b"(I)V", false,
)

///|
/// Set the action bar's subtitle.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setSubtitle(int)>
pub fn ActionBar::set_subtitle_int(self : ActionBar, res_id : Int32) -> Unit {
  m_action_bar__set_subtitle_int.invoke_void_i32(self.0, res_id)
}

///|
let m_action_bar__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the action bar's title.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ActionBar::set_title(
  self : ActionBar,
  title : T,
) -> Unit {
  m_action_bar__set_title.invoke_void_obj(self.0, title.to_char_sequence())
}

///|
let m_action_bar__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setTitle", b"(I)V", false,
)

///|
/// Set the action bar's title.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setTitle(int)>
pub fn ActionBar::set_title_int(self : ActionBar, res_id : Int32) -> Unit {
  m_action_bar__set_title_int.invoke_void_i32(self.0, res_id)
}

///|
let m_action_bar__set_window_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"setWindowTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#setWindowTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ActionBar::set_window_title(
  self : ActionBar,
  title : T,
) -> Unit {
  m_action_bar__set_window_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_action_bar__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"show", b"()V", false,
)

///|
/// Show the ActionBar if it is not currently showing.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#show()>
pub fn ActionBar::show(self : ActionBar) -> Unit {
  m_action_bar__show.invoke_void_0(self.0)
}

///|
let m_action_bar__start_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"startActionMode", b"(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#startActionMode(androidx.appcompat.view.ActionMode.Callback)>
pub fn[T : @AndroidxAppcompatView.IsActionMode_Callback] ActionBar::start_action_mode(
  self : ActionBar,
  callback : T,
) -> @AndroidxAppcompatView.ActionMode? {
  let value = m_action_bar__start_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxAppcompatView.ActionMode::from_jobject(obj))
  }
}

///|
let m_action_bar__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getSubtitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the current ActionBar subtitle in standard mode.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getSubtitle()>
pub fn ActionBar::subtitle(self : ActionBar) -> @JavaLang.CharSequence? {
  let value = m_action_bar__subtitle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_action_bar__tab_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getTabCount", b"()I", false,
)

///|
/// Returns the number of tabs currently registered with the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getTabCount()>
pub fn ActionBar::tab_count(self : ActionBar) -> Int32 {
  let value = m_action_bar__tab_count.invoke_i32_0(self.0)
  value
}

///|
let m_action_bar__themed_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getThemedContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Returns a `Context` with an appropriate theme for creating views that will appear in the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getThemedContext()>
pub fn ActionBar::themed_context(self : ActionBar) -> @AndroidContent.Context? {
  let value = m_action_bar__themed_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_action_bar__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the current ActionBar title in standard mode.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#getTitle()>
pub fn ActionBar::title(self : ActionBar) -> @JavaLang.CharSequence? {
  let value = m_action_bar__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBar::cast(obj : T) -> ActionBar? {
  @JniRuntime.cast(obj.as_jobject())
}
