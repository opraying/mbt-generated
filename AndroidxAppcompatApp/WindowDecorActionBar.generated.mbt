///|
/// WindowDecorActionBar is the ActionBar implementation used by devices of all screen sizes as part of the window decor layout.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar>
/// java: androidx.appcompat.app.WindowDecorActionBar
pub struct WindowDecorActionBar(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowDecorActionBar with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowDecorActionBar with fn from_jobject(
  obj,
) {
  WindowDecorActionBar(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowDecorActionBar with fn static_class_name() {
  Some(b"androidx/appcompat/app/WindowDecorActionBar")
}

///|
pub impl Eq for WindowDecorActionBar with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowDecorActionBar with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowDecorActionBar with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowDecorActionBar with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowDecorActionBar with Eq::{equal, not_equal}

///|
pub extend WindowDecorActionBar with Hash::{hash_combine, hash}

///|
pub extend WindowDecorActionBar with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowDecorActionBar with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowDecorActionBar",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowDecorActionBar with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowDecorActionBar {
  fn as_window_decor_action_bar(Self) -> WindowDecorActionBar
}

///|
pub impl IsWindowDecorActionBar for WindowDecorActionBar with fn as_window_decor_action_bar(
  self,
) {
  self
}

///|
pub extend WindowDecorActionBar with IsWindowDecorActionBar::{
  as_window_decor_action_bar,
}

///|
pub impl IsActionBar for WindowDecorActionBar with fn as_action_bar(self) {
  ActionBar::from_jobject(self.0)
}

///|
pub extend WindowDecorActionBar with IsActionBar::{as_action_bar}

///|
pub impl @AndroidxAppcompatWidget.IsActionBarOverlayLayout_ActionBarVisibilityCallback for WindowDecorActionBar with fn as_action_bar_overlay_layout_action_bar_visibility_callback(
  self,
) {
  @AndroidxAppcompatWidget.ActionBarOverlayLayout_ActionBarVisibilityCallback::from_jobject(
    self.0,
  )
}

///|
pub extend WindowDecorActionBar with @AndroidxAppcompatWidget.IsActionBarOverlayLayout_ActionBarVisibilityCallback::{
  as_action_bar_overlay_layout_action_bar_visibility_callback,
}

///|
pub impl @JavaLang.IsObject for WindowDecorActionBar with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowDecorActionBar with @JavaLang.IsObject::{as_object}

///|
let m_window_decor_action_bar__add_on_menu_visibility_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"addOnMenuVisibilityListener",
  b"(Landroidx/appcompat/app/ActionBar$OnMenuVisibilityListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#addOnMenuVisibilityListener(androidx.appcompat.app.ActionBar.OnMenuVisibilityListener)>
pub fn[T : IsActionBar_OnMenuVisibilityListener] WindowDecorActionBar::add_on_menu_visibility_listener(
  self : WindowDecorActionBar,
  listener : T,
) -> Unit {
  m_window_decor_action_bar__add_on_menu_visibility_listener.invoke_void_obj(
    self.0,
    listener.as_action_bar_on_menu_visibility_listener().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__add_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"addTab", b"(Landroidx/appcompat/app/ActionBar$Tab;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#addTab(androidx.appcompat.app.ActionBar.Tab)>
pub fn[T : IsActionBar_Tab] WindowDecorActionBar::add_tab(
  self : WindowDecorActionBar,
  tab : T,
) -> Unit {
  m_window_decor_action_bar__add_tab.invoke_void_obj(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__add_tab_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"addTab", b"(Landroidx/appcompat/app/ActionBar$Tab;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#addTab(androidx.appcompat.app.ActionBar.Tab,%20boolean)>
pub fn[T : IsActionBar_Tab] WindowDecorActionBar::add_tab_bool(
  self : WindowDecorActionBar,
  tab : T,
  set_selected : Bool,
) -> Unit {
  let args = m_window_decor_action_bar__add_tab_bool.borrow_args(2)
  let held0 = tab.as_action_bar_tab().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, set_selected)
  m_window_decor_action_bar__add_tab_bool.invoke_void(self.0, args)
  m_window_decor_action_bar__add_tab_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_window_decor_action_bar__add_tab_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"addTab", b"(Landroidx/appcompat/app/ActionBar$Tab;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#addTab(androidx.appcompat.app.ActionBar.Tab,%20int)>
pub fn[T : IsActionBar_Tab] WindowDecorActionBar::add_tab_int(
  self : WindowDecorActionBar,
  tab : T,
  position : Int32,
) -> Unit {
  m_window_decor_action_bar__add_tab_int.invoke_void_obj_i32(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
    position,
  )
}

///|
let m_window_decor_action_bar__add_tab_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"addTab", b"(Landroidx/appcompat/app/ActionBar$Tab;IZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#addTab(androidx.appcompat.app.ActionBar.Tab,%20int,%20boolean)>
pub fn[T : IsActionBar_Tab] WindowDecorActionBar::add_tab_int_bool(
  self : WindowDecorActionBar,
  tab : T,
  position : Int32,
  set_selected : Bool,
) -> Unit {
  let args = m_window_decor_action_bar__add_tab_int_bool.borrow_args(3)
  let held0 = tab.as_action_bar_tab().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  args.set_bool(2, set_selected)
  m_window_decor_action_bar__add_tab_int_bool.invoke_void(self.0, args)
  m_window_decor_action_bar__add_tab_int_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_window_decor_action_bar__animate_to_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"animateToMode", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#animateToMode(boolean)>
pub fn WindowDecorActionBar::animate_to_mode(
  self : WindowDecorActionBar,
  to_action_mode : Bool,
) -> Unit {
  m_window_decor_action_bar__animate_to_mode.invoke_void_bool(
    self.0,
    to_action_mode,
  )
}

///|
let m_window_decor_action_bar__collapse_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"collapseActionView", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#collapseActionView()>
pub fn WindowDecorActionBar::collapse_action_view(
  self : WindowDecorActionBar,
) -> Bool {
  let value = m_window_decor_action_bar__collapse_action_view.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_decor_action_bar__custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getCustomView", b"()Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getCustomView()>
pub fn WindowDecorActionBar::custom_view(
  self : WindowDecorActionBar,
) -> @AndroidView.View? {
  let value = m_window_decor_action_bar__custom_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar__dispatch_menu_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"dispatchMenuVisibilityChanged",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#dispatchMenuVisibilityChanged(boolean)>
pub fn WindowDecorActionBar::dispatch_menu_visibility_changed(
  self : WindowDecorActionBar,
  is_visible : Bool,
) -> Unit {
  m_window_decor_action_bar__dispatch_menu_visibility_changed.invoke_void_bool(
    self.0,
    is_visible,
  )
}

///|
let m_window_decor_action_bar__display_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getDisplayOptions", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getDisplayOptions()>
pub fn WindowDecorActionBar::display_options(
  self : WindowDecorActionBar,
) -> Int32 {
  let value = m_window_decor_action_bar__display_options.invoke_i32_0(self.0)
  value
}

///|
let m_window_decor_action_bar__do_hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"doHide", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#doHide(boolean)>
pub fn WindowDecorActionBar::do_hide(
  self : WindowDecorActionBar,
  from_system : Bool,
) -> Unit {
  m_window_decor_action_bar__do_hide.invoke_void_bool(self.0, from_system)
}

///|
let m_window_decor_action_bar__do_show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"doShow", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#doShow(boolean)>
pub fn WindowDecorActionBar::do_show(
  self : WindowDecorActionBar,
  from_system : Bool,
) -> Unit {
  m_window_decor_action_bar__do_show.invoke_void_bool(self.0, from_system)
}

///|
let m_window_decor_action_bar__elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getElevation", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getElevation()>
pub fn WindowDecorActionBar::elevation(self : WindowDecorActionBar) -> Float {
  let value = m_window_decor_action_bar__elevation.invoke_f32_0(self.0)
  value
}

///|
let m_window_decor_action_bar__enable_content_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"enableContentAnimations", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#enableContentAnimations(boolean)>
pub fn WindowDecorActionBar::enable_content_animations(
  self : WindowDecorActionBar,
  enabled : Bool,
) -> Unit {
  m_window_decor_action_bar__enable_content_animations.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_window_decor_action_bar__get_tab_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getTabAt", b"(I)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getTabAt(int)>
pub fn WindowDecorActionBar::get_tab_at(
  self : WindowDecorActionBar,
  index : Int32,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar__get_tab_at.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar__has_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"hasIcon", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#hasIcon()>
pub fn WindowDecorActionBar::has_icon(self : WindowDecorActionBar) -> Bool {
  let value = m_window_decor_action_bar__has_icon.invoke_bool_0(self.0)
  value
}

///|
let m_window_decor_action_bar__has_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"hasLogo", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#hasLogo()>
pub fn WindowDecorActionBar::has_logo(self : WindowDecorActionBar) -> Bool {
  let value = m_window_decor_action_bar__has_logo.invoke_bool_0(self.0)
  value
}

///|
let m_window_decor_action_bar__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getHeight()>
pub fn WindowDecorActionBar::height(self : WindowDecorActionBar) -> Int32 {
  let value = m_window_decor_action_bar__height.invoke_i32_0(self.0)
  value
}

///|
let m_window_decor_action_bar__hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"hide", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#hide()>
pub fn WindowDecorActionBar::hide(self : WindowDecorActionBar) -> Unit {
  m_window_decor_action_bar__hide.invoke_void_0(self.0)
}

///|
let m_window_decor_action_bar__hide_for_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"hideForSystem", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#hideForSystem()>
pub fn WindowDecorActionBar::hide_for_system(
  self : WindowDecorActionBar,
) -> Unit {
  m_window_decor_action_bar__hide_for_system.invoke_void_0(self.0)
}

///|
let m_window_decor_action_bar__hide_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getHideOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getHideOffset()>
pub fn WindowDecorActionBar::hide_offset(self : WindowDecorActionBar) -> Int32 {
  let value = m_window_decor_action_bar__hide_offset.invoke_i32_0(self.0)
  value
}

///|
let m_window_decor_action_bar__is_hide_on_content_scroll_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"isHideOnContentScrollEnabled",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#isHideOnContentScrollEnabled()>
pub fn WindowDecorActionBar::is_hide_on_content_scroll_enabled(
  self : WindowDecorActionBar,
) -> Bool {
  let value = m_window_decor_action_bar__is_hide_on_content_scroll_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_decor_action_bar__is_showing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"isShowing", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#isShowing()>
pub fn WindowDecorActionBar::is_showing(self : WindowDecorActionBar) -> Bool {
  let value = m_window_decor_action_bar__is_showing.invoke_bool_0(self.0)
  value
}

///|
let m_window_decor_action_bar__is_title_truncated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"isTitleTruncated", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#isTitleTruncated()>
pub fn WindowDecorActionBar::is_title_truncated(
  self : WindowDecorActionBar,
) -> Bool {
  let value = m_window_decor_action_bar__is_title_truncated.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_decor_action_bar__navigation_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getNavigationItemCount", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getNavigationItemCount()>
pub fn WindowDecorActionBar::navigation_item_count(
  self : WindowDecorActionBar,
) -> Int32 {
  let value = m_window_decor_action_bar__navigation_item_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_window_decor_action_bar__navigation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getNavigationMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getNavigationMode()>
pub fn WindowDecorActionBar::navigation_mode(
  self : WindowDecorActionBar,
) -> Int32 {
  let value = m_window_decor_action_bar__navigation_mode.invoke_i32_0(self.0)
  value
}

///|
let m_window_decor_action_bar__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"<init>", b"(Landroid/app/Dialog;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#WindowDecorActionBar(android.app.Dialog)>
pub fn[T : @AndroidApp.IsDialog] WindowDecorActionBar::new(
  dialog : T,
) -> WindowDecorActionBar {
  let made = m_window_decor_action_bar__new.invoke_new_obj(
    dialog.as_dialog().as_jobject(),
  )
  match made {
    Some(obj) => WindowDecorActionBar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowDecorActionBar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_decor_action_bar__new_activity_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"<init>", b"(Landroid/app/Activity;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#WindowDecorActionBar(android.app.Activity,%20boolean)>
pub fn[T : @AndroidApp.IsActivity] WindowDecorActionBar::new_activity_bool(
  activity : T,
  overlay_mode : Bool,
) -> WindowDecorActionBar {
  let args = m_window_decor_action_bar__new_activity_bool.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, overlay_mode)
  let made = m_window_decor_action_bar__new_activity_bool.invoke_new(args)
  m_window_decor_action_bar__new_activity_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => WindowDecorActionBar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowDecorActionBar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_decor_action_bar__new_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"newTab", b"()Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#newTab()>
pub fn WindowDecorActionBar::new_tab(
  self : WindowDecorActionBar,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar__new_tab.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar__new_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"<init>", b"(Landroid/view/View;)V",
  false,
)

///|
/// Only for edit mode.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#WindowDecorActionBar(android.view.View)>
pub fn[T : @AndroidView.IsView] WindowDecorActionBar::new_view(
  layout : T,
) -> WindowDecorActionBar {
  let made = m_window_decor_action_bar__new_view.invoke_new_obj(
    layout.as_view().as_jobject(),
  )
  match made {
    Some(obj) => WindowDecorActionBar::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowDecorActionBar::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_decor_action_bar__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] WindowDecorActionBar::on_configuration_changed(
  self : WindowDecorActionBar,
  new_config : T,
) -> Unit {
  m_window_decor_action_bar__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__on_content_scroll_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"onContentScrollStarted", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#onContentScrollStarted()>
pub fn WindowDecorActionBar::on_content_scroll_started(
  self : WindowDecorActionBar,
) -> Unit {
  m_window_decor_action_bar__on_content_scroll_started.invoke_void_0(self.0)
}

///|
let m_window_decor_action_bar__on_content_scroll_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"onContentScrollStopped", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#onContentScrollStopped()>
pub fn WindowDecorActionBar::on_content_scroll_stopped(
  self : WindowDecorActionBar,
) -> Unit {
  m_window_decor_action_bar__on_content_scroll_stopped.invoke_void_0(self.0)
}

///|
let m_window_decor_action_bar__on_key_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"onKeyShortcut", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WindowDecorActionBar::on_key_shortcut(
  self : WindowDecorActionBar,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_window_decor_action_bar__on_key_shortcut.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_decor_action_bar__on_key_shortcut.invoke_bool(
    self.0,
    args,
  )
  m_window_decor_action_bar__on_key_shortcut.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_window_decor_action_bar__on_window_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"onWindowVisibilityChanged", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#onWindowVisibilityChanged(int)>
pub fn WindowDecorActionBar::on_window_visibility_changed(
  self : WindowDecorActionBar,
  visibility : Int32,
) -> Unit {
  m_window_decor_action_bar__on_window_visibility_changed.invoke_void_i32(
    self.0,
    visibility,
  )
}

///|
let m_window_decor_action_bar__remove_all_tabs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"removeAllTabs", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#removeAllTabs()>
pub fn WindowDecorActionBar::remove_all_tabs(
  self : WindowDecorActionBar,
) -> Unit {
  m_window_decor_action_bar__remove_all_tabs.invoke_void_0(self.0)
}

///|
let m_window_decor_action_bar__remove_on_menu_visibility_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"removeOnMenuVisibilityListener",
  b"(Landroidx/appcompat/app/ActionBar$OnMenuVisibilityListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#removeOnMenuVisibilityListener(androidx.appcompat.app.ActionBar.OnMenuVisibilityListener)>
pub fn[T : IsActionBar_OnMenuVisibilityListener] WindowDecorActionBar::remove_on_menu_visibility_listener(
  self : WindowDecorActionBar,
  listener : T,
) -> Unit {
  m_window_decor_action_bar__remove_on_menu_visibility_listener.invoke_void_obj(
    self.0,
    listener.as_action_bar_on_menu_visibility_listener().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__remove_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"removeTab", b"(Landroidx/appcompat/app/ActionBar$Tab;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#removeTab(androidx.appcompat.app.ActionBar.Tab)>
pub fn[T : IsActionBar_Tab] WindowDecorActionBar::remove_tab(
  self : WindowDecorActionBar,
  tab : T,
) -> Unit {
  m_window_decor_action_bar__remove_tab.invoke_void_obj(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__remove_tab_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"removeTabAt", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#removeTabAt(int)>
pub fn WindowDecorActionBar::remove_tab_at(
  self : WindowDecorActionBar,
  position : Int32,
) -> Unit {
  m_window_decor_action_bar__remove_tab_at.invoke_void_i32(self.0, position)
}

///|
let m_window_decor_action_bar__request_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"requestFocus", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#requestFocus()>
pub fn WindowDecorActionBar::request_focus(self : WindowDecorActionBar) -> Bool {
  let value = m_window_decor_action_bar__request_focus.invoke_bool_0(self.0)
  value
}

///|
let m_window_decor_action_bar__select_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"selectTab", b"(Landroidx/appcompat/app/ActionBar$Tab;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#selectTab(androidx.appcompat.app.ActionBar.Tab)>
pub fn[T : IsActionBar_Tab] WindowDecorActionBar::select_tab(
  self : WindowDecorActionBar,
  tab : T,
) -> Unit {
  m_window_decor_action_bar__select_tab.invoke_void_obj(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__selected_navigation_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getSelectedNavigationIndex",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getSelectedNavigationIndex()>
pub fn WindowDecorActionBar::selected_navigation_index(
  self : WindowDecorActionBar,
) -> Int32 {
  let value = m_window_decor_action_bar__selected_navigation_index.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_window_decor_action_bar__selected_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getSelectedTab", b"()Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getSelectedTab()>
pub fn WindowDecorActionBar::selected_tab(
  self : WindowDecorActionBar,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar__selected_tab.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar__set_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WindowDecorActionBar::set_background_drawable(
  self : WindowDecorActionBar,
  d : T,
) -> Unit {
  m_window_decor_action_bar__set_background_drawable.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__set_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setCustomView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setCustomView(android.view.View)>
pub fn[T : @AndroidView.IsView] WindowDecorActionBar::set_custom_view(
  self : WindowDecorActionBar,
  view : T,
) -> Unit {
  m_window_decor_action_bar__set_custom_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__set_custom_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setCustomView", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setCustomView(int)>
pub fn WindowDecorActionBar::set_custom_view_int(
  self : WindowDecorActionBar,
  res_id : Int32,
) -> Unit {
  m_window_decor_action_bar__set_custom_view_int.invoke_void_i32(self.0, res_id)
}

///|
let m_window_decor_action_bar__set_custom_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setCustomView", b"(Landroid/view/View;Landroidx/appcompat/app/ActionBar$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setCustomView(android.view.View,%20androidx.appcompat.app.ActionBar.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : IsActionBar_LayoutParams] WindowDecorActionBar::set_custom_view_layout_params(
  self : WindowDecorActionBar,
  view : T0,
  layout_params : T1,
) -> Unit {
  m_window_decor_action_bar__set_custom_view_layout_params.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    layout_params.as_action_bar_layout_params().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__set_default_display_home_as_up_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setDefaultDisplayHomeAsUpEnabled",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setDefaultDisplayHomeAsUpEnabled(boolean)>
pub fn WindowDecorActionBar::set_default_display_home_as_up_enabled(
  self : WindowDecorActionBar,
  enable : Bool,
) -> Unit {
  m_window_decor_action_bar__set_default_display_home_as_up_enabled.invoke_void_bool(
    self.0,
    enable,
  )
}

///|
let m_window_decor_action_bar__set_display_home_as_up_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setDisplayHomeAsUpEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setDisplayHomeAsUpEnabled(boolean)>
pub fn WindowDecorActionBar::set_display_home_as_up_enabled(
  self : WindowDecorActionBar,
  show_home_as_up : Bool,
) -> Unit {
  m_window_decor_action_bar__set_display_home_as_up_enabled.invoke_void_bool(
    self.0,
    show_home_as_up,
  )
}

///|
let m_window_decor_action_bar__set_display_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setDisplayOptions", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setDisplayOptions(int)>
pub fn WindowDecorActionBar::set_display_options(
  self : WindowDecorActionBar,
  options : Int32,
) -> Unit {
  m_window_decor_action_bar__set_display_options.invoke_void_i32(
    self.0,
    options,
  )
}

///|
let m_window_decor_action_bar__set_display_options_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setDisplayOptions", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setDisplayOptions(int,%20int)>
pub fn WindowDecorActionBar::set_display_options_int(
  self : WindowDecorActionBar,
  options : Int32,
  mask : Int32,
) -> Unit {
  m_window_decor_action_bar__set_display_options_int.invoke_void_i32_i32(
    self.0,
    options,
    mask,
  )
}

///|
let m_window_decor_action_bar__set_display_show_custom_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setDisplayShowCustomEnabled",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setDisplayShowCustomEnabled(boolean)>
pub fn WindowDecorActionBar::set_display_show_custom_enabled(
  self : WindowDecorActionBar,
  show_custom : Bool,
) -> Unit {
  m_window_decor_action_bar__set_display_show_custom_enabled.invoke_void_bool(
    self.0,
    show_custom,
  )
}

///|
let m_window_decor_action_bar__set_display_show_home_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setDisplayShowHomeEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setDisplayShowHomeEnabled(boolean)>
pub fn WindowDecorActionBar::set_display_show_home_enabled(
  self : WindowDecorActionBar,
  show_home : Bool,
) -> Unit {
  m_window_decor_action_bar__set_display_show_home_enabled.invoke_void_bool(
    self.0,
    show_home,
  )
}

///|
let m_window_decor_action_bar__set_display_show_title_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setDisplayShowTitleEnabled",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setDisplayShowTitleEnabled(boolean)>
pub fn WindowDecorActionBar::set_display_show_title_enabled(
  self : WindowDecorActionBar,
  show_title : Bool,
) -> Unit {
  m_window_decor_action_bar__set_display_show_title_enabled.invoke_void_bool(
    self.0,
    show_title,
  )
}

///|
let m_window_decor_action_bar__set_display_use_logo_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setDisplayUseLogoEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setDisplayUseLogoEnabled(boolean)>
pub fn WindowDecorActionBar::set_display_use_logo_enabled(
  self : WindowDecorActionBar,
  use_logo : Bool,
) -> Unit {
  m_window_decor_action_bar__set_display_use_logo_enabled.invoke_void_bool(
    self.0,
    use_logo,
  )
}

///|
let m_window_decor_action_bar__set_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setElevation", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setElevation(float)>
pub fn WindowDecorActionBar::set_elevation(
  self : WindowDecorActionBar,
  elevation : Float,
) -> Unit {
  m_window_decor_action_bar__set_elevation.invoke_void_f32(self.0, elevation)
}

///|
let m_window_decor_action_bar__set_hide_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setHideOffset", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setHideOffset(int)>
pub fn WindowDecorActionBar::set_hide_offset(
  self : WindowDecorActionBar,
  offset : Int32,
) -> Unit {
  m_window_decor_action_bar__set_hide_offset.invoke_void_i32(self.0, offset)
}

///|
let m_window_decor_action_bar__set_hide_on_content_scroll_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setHideOnContentScrollEnabled",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setHideOnContentScrollEnabled(boolean)>
pub fn WindowDecorActionBar::set_hide_on_content_scroll_enabled(
  self : WindowDecorActionBar,
  hide_on_content_scroll : Bool,
) -> Unit {
  m_window_decor_action_bar__set_hide_on_content_scroll_enabled.invoke_void_bool(
    self.0,
    hide_on_content_scroll,
  )
}

///|
let m_window_decor_action_bar__set_home_action_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setHomeActionContentDescription",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setHomeActionContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WindowDecorActionBar::set_home_action_content_description(
  self : WindowDecorActionBar,
  description : T,
) -> Unit {
  m_window_decor_action_bar__set_home_action_content_description.invoke_void_obj(
    self.0,
    description.to_char_sequence(),
  )
}

///|
let m_window_decor_action_bar__set_home_action_content_description_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setHomeActionContentDescription",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setHomeActionContentDescription(int)>
pub fn WindowDecorActionBar::set_home_action_content_description_int(
  self : WindowDecorActionBar,
  res_id : Int32,
) -> Unit {
  m_window_decor_action_bar__set_home_action_content_description_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_window_decor_action_bar__set_home_as_up_indicator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setHomeAsUpIndicator", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setHomeAsUpIndicator(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WindowDecorActionBar::set_home_as_up_indicator(
  self : WindowDecorActionBar,
  indicator : T,
) -> Unit {
  m_window_decor_action_bar__set_home_as_up_indicator.invoke_void_obj(
    self.0,
    indicator.as_drawable().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__set_home_as_up_indicator_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setHomeAsUpIndicator", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setHomeAsUpIndicator(int)>
pub fn WindowDecorActionBar::set_home_as_up_indicator_int(
  self : WindowDecorActionBar,
  res_id : Int32,
) -> Unit {
  m_window_decor_action_bar__set_home_as_up_indicator_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_window_decor_action_bar__set_home_button_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setHomeButtonEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setHomeButtonEnabled(boolean)>
pub fn WindowDecorActionBar::set_home_button_enabled(
  self : WindowDecorActionBar,
  enable : Bool,
) -> Unit {
  m_window_decor_action_bar__set_home_button_enabled.invoke_void_bool(
    self.0,
    enable,
  )
}

///|
let m_window_decor_action_bar__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WindowDecorActionBar::set_icon(
  self : WindowDecorActionBar,
  icon : T,
) -> Unit {
  m_window_decor_action_bar__set_icon.invoke_void_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setIcon", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setIcon(int)>
pub fn WindowDecorActionBar::set_icon_int(
  self : WindowDecorActionBar,
  res_id : Int32,
) -> Unit {
  m_window_decor_action_bar__set_icon_int.invoke_void_i32(self.0, res_id)
}

///|
let m_window_decor_action_bar__set_list_navigation_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setListNavigationCallbacks",
  b"(Landroid/widget/SpinnerAdapter;Landroidx/appcompat/app/ActionBar$OnNavigationListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setListNavigationCallbacks(android.widget.SpinnerAdapter,%20androidx.appcompat.app.ActionBar.OnNavigationListener)>
pub fn[
  T0 : @AndroidWidget.IsSpinnerAdapter,
  T1 : IsActionBar_OnNavigationListener,
] WindowDecorActionBar::set_list_navigation_callbacks(
  self : WindowDecorActionBar,
  adapter : T0,
  callback : T1,
) -> Unit {
  m_window_decor_action_bar__set_list_navigation_callbacks.invoke_void_obj_obj(
    self.0,
    adapter.as_spinner_adapter().as_jobject(),
    callback.as_action_bar_on_navigation_listener().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__set_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setLogo", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setLogo(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WindowDecorActionBar::set_logo(
  self : WindowDecorActionBar,
  logo : T,
) -> Unit {
  m_window_decor_action_bar__set_logo.invoke_void_obj(
    self.0,
    logo.as_drawable().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__set_logo_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setLogo", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setLogo(int)>
pub fn WindowDecorActionBar::set_logo_int(
  self : WindowDecorActionBar,
  res_id : Int32,
) -> Unit {
  m_window_decor_action_bar__set_logo_int.invoke_void_i32(self.0, res_id)
}

///|
let m_window_decor_action_bar__set_navigation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setNavigationMode", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setNavigationMode(int)>
pub fn WindowDecorActionBar::set_navigation_mode(
  self : WindowDecorActionBar,
  mode : Int32,
) -> Unit {
  m_window_decor_action_bar__set_navigation_mode.invoke_void_i32(self.0, mode)
}

///|
let m_window_decor_action_bar__set_selected_navigation_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setSelectedNavigationItem", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setSelectedNavigationItem(int)>
pub fn WindowDecorActionBar::set_selected_navigation_item(
  self : WindowDecorActionBar,
  position : Int32,
) -> Unit {
  m_window_decor_action_bar__set_selected_navigation_item.invoke_void_i32(
    self.0,
    position,
  )
}

///|
let m_window_decor_action_bar__set_show_hide_animation_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setShowHideAnimationEnabled",
  b"(Z)V", false,
)

///|
/// Enables or disables animation between show/hide states.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setShowHideAnimationEnabled(boolean)>
pub fn WindowDecorActionBar::set_show_hide_animation_enabled(
  self : WindowDecorActionBar,
  enabled : Bool,
) -> Unit {
  m_window_decor_action_bar__set_show_hide_animation_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_window_decor_action_bar__set_split_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setSplitBackgroundDrawable",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setSplitBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WindowDecorActionBar::set_split_background_drawable(
  self : WindowDecorActionBar,
  d : T,
) -> Unit {
  m_window_decor_action_bar__set_split_background_drawable.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__set_stacked_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setStackedBackgroundDrawable",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setStackedBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WindowDecorActionBar::set_stacked_background_drawable(
  self : WindowDecorActionBar,
  d : T,
) -> Unit {
  m_window_decor_action_bar__set_stacked_background_drawable.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_window_decor_action_bar__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setSubtitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WindowDecorActionBar::set_subtitle(
  self : WindowDecorActionBar,
  subtitle : T,
) -> Unit {
  m_window_decor_action_bar__set_subtitle.invoke_void_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
}

///|
let m_window_decor_action_bar__set_subtitle_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setSubtitle", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setSubtitle(int)>
pub fn WindowDecorActionBar::set_subtitle_int(
  self : WindowDecorActionBar,
  res_id : Int32,
) -> Unit {
  m_window_decor_action_bar__set_subtitle_int.invoke_void_i32(self.0, res_id)
}

///|
let m_window_decor_action_bar__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WindowDecorActionBar::set_title(
  self : WindowDecorActionBar,
  title : T,
) -> Unit {
  m_window_decor_action_bar__set_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_window_decor_action_bar__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setTitle", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setTitle(int)>
pub fn WindowDecorActionBar::set_title_int(
  self : WindowDecorActionBar,
  res_id : Int32,
) -> Unit {
  m_window_decor_action_bar__set_title_int.invoke_void_i32(self.0, res_id)
}

///|
let m_window_decor_action_bar__set_window_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"setWindowTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#setWindowTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WindowDecorActionBar::set_window_title(
  self : WindowDecorActionBar,
  title : T,
) -> Unit {
  m_window_decor_action_bar__set_window_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_window_decor_action_bar__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"show", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#show()>
pub fn WindowDecorActionBar::show(self : WindowDecorActionBar) -> Unit {
  m_window_decor_action_bar__show.invoke_void_0(self.0)
}

///|
let m_window_decor_action_bar__show_for_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"showForSystem", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#showForSystem()>
pub fn WindowDecorActionBar::show_for_system(
  self : WindowDecorActionBar,
) -> Unit {
  m_window_decor_action_bar__show_for_system.invoke_void_0(self.0)
}

///|
let m_window_decor_action_bar__start_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"startActionMode", b"(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#startActionMode(androidx.appcompat.view.ActionMode.Callback)>
pub fn[T : @AndroidxAppcompatView.IsActionMode_Callback] WindowDecorActionBar::start_action_mode(
  self : WindowDecorActionBar,
  callback : T,
) -> @AndroidxAppcompatView.ActionMode? {
  let value = m_window_decor_action_bar__start_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxAppcompatView.ActionMode::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getSubtitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getSubtitle()>
pub fn WindowDecorActionBar::subtitle(
  self : WindowDecorActionBar,
) -> @JavaLang.CharSequence? {
  let value = m_window_decor_action_bar__subtitle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar__tab_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getTabCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getTabCount()>
pub fn WindowDecorActionBar::tab_count(self : WindowDecorActionBar) -> Int32 {
  let value = m_window_decor_action_bar__tab_count.invoke_i32_0(self.0)
  value
}

///|
let m_window_decor_action_bar__themed_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getThemedContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getThemedContext()>
pub fn WindowDecorActionBar::themed_context(
  self : WindowDecorActionBar,
) -> @AndroidContent.Context? {
  let value = m_window_decor_action_bar__themed_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar#getTitle()>
pub fn WindowDecorActionBar::title(
  self : WindowDecorActionBar,
) -> @JavaLang.CharSequence? {
  let value = m_window_decor_action_bar__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowDecorActionBar::cast(
  obj : T,
) -> WindowDecorActionBar? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#openOptionsMenu()>
pub fn WindowDecorActionBar::open_options_menu(
  self : WindowDecorActionBar,
) -> Bool {
  self.as_action_bar().open_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#closeOptionsMenu()>
pub fn WindowDecorActionBar::close_options_menu(
  self : WindowDecorActionBar,
) -> Bool {
  self.as_action_bar().close_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#invalidateOptionsMenu()>
pub fn WindowDecorActionBar::invalidate_options_menu(
  self : WindowDecorActionBar,
) -> Bool {
  self.as_action_bar().invalidate_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar#onMenuKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] WindowDecorActionBar::on_menu_key_event(
  self : WindowDecorActionBar,
  event : T,
) -> Bool {
  self.as_action_bar().on_menu_key_event(event)
}
