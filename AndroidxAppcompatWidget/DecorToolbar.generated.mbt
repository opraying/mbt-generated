///|
/// Common interface for a toolbar that sits as part of the window decor.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar>
/// java: androidx.appcompat.widget.DecorToolbar
pub struct DecorToolbar(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DecorToolbar with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DecorToolbar with fn from_jobject(obj) {
  DecorToolbar(obj)
}

///|
pub impl @JniRuntime.JavaObject for DecorToolbar with fn static_class_name() {
  Some(b"androidx/appcompat/widget/DecorToolbar")
}

///|
pub impl Eq for DecorToolbar with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DecorToolbar with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DecorToolbar with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DecorToolbar with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DecorToolbar with Eq::{equal, not_equal}

///|
pub extend DecorToolbar with Hash::{hash_combine, hash}

///|
pub extend DecorToolbar with Show::{output, to_string}

///|
pub impl @debug.Debug for DecorToolbar with fn to_repr(self) {
  @debug.Repr::opaque_("DecorToolbar", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DecorToolbar with @debug.Debug::{to_repr}

///|
pub(open) trait IsDecorToolbar {
  fn as_decor_toolbar(Self) -> DecorToolbar
}

///|
pub impl IsDecorToolbar for DecorToolbar with fn as_decor_toolbar(self) {
  self
}

///|
pub extend DecorToolbar with IsDecorToolbar::{as_decor_toolbar}

///|
pub impl @JavaLang.IsObject for DecorToolbar with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DecorToolbar with @JavaLang.IsObject::{as_object}

///|
let m_decor_toolbar__animate_to_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"animateToVisibility", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#animateToVisibility(int)>
pub fn DecorToolbar::animate_to_visibility(
  self : DecorToolbar,
  visibility : Int32,
) -> Unit {
  m_decor_toolbar__animate_to_visibility.invoke_void_i32(self.0, visibility)
}

///|
let m_decor_toolbar__can_show_overflow_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"canShowOverflowMenu", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#canShowOverflowMenu()>
pub fn DecorToolbar::can_show_overflow_menu(self : DecorToolbar) -> Bool {
  let value = m_decor_toolbar__can_show_overflow_menu.invoke_bool_0(self.0)
  value
}

///|
let m_decor_toolbar__collapse_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"collapseActionView", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#collapseActionView()>
pub fn DecorToolbar::collapse_action_view(self : DecorToolbar) -> Unit {
  m_decor_toolbar__collapse_action_view.invoke_void_0(self.0)
}

///|
let m_decor_toolbar__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getContext()>
pub fn DecorToolbar::context(self : DecorToolbar) -> @AndroidContent.Context? {
  let value = m_decor_toolbar__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_decor_toolbar__custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getCustomView", b"()Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getCustomView()>
pub fn DecorToolbar::custom_view(self : DecorToolbar) -> @AndroidView.View? {
  let value = m_decor_toolbar__custom_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_decor_toolbar__dismiss_popup_menus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"dismissPopupMenus", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#dismissPopupMenus()>
pub fn DecorToolbar::dismiss_popup_menus(self : DecorToolbar) -> Unit {
  m_decor_toolbar__dismiss_popup_menus.invoke_void_0(self.0)
}

///|
let m_decor_toolbar__display_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getDisplayOptions", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getDisplayOptions()>
pub fn DecorToolbar::display_options(self : DecorToolbar) -> Int32 {
  let value = m_decor_toolbar__display_options.invoke_i32_0(self.0)
  value
}

///|
let m_decor_toolbar__dropdown_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getDropdownItemCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getDropdownItemCount()>
pub fn DecorToolbar::dropdown_item_count(self : DecorToolbar) -> Int32 {
  let value = m_decor_toolbar__dropdown_item_count.invoke_i32_0(self.0)
  value
}

///|
let m_decor_toolbar__dropdown_selected_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getDropdownSelectedPosition", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getDropdownSelectedPosition()>
pub fn DecorToolbar::dropdown_selected_position(self : DecorToolbar) -> Int32 {
  let value = m_decor_toolbar__dropdown_selected_position.invoke_i32_0(self.0)
  value
}

///|
let m_decor_toolbar__has_embedded_tabs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"hasEmbeddedTabs", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#hasEmbeddedTabs()>
pub fn DecorToolbar::has_embedded_tabs(self : DecorToolbar) -> Bool {
  let value = m_decor_toolbar__has_embedded_tabs.invoke_bool_0(self.0)
  value
}

///|
let m_decor_toolbar__has_expanded_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"hasExpandedActionView", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#hasExpandedActionView()>
pub fn DecorToolbar::has_expanded_action_view(self : DecorToolbar) -> Bool {
  let value = m_decor_toolbar__has_expanded_action_view.invoke_bool_0(self.0)
  value
}

///|
let m_decor_toolbar__has_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"hasIcon", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#hasIcon()>
pub fn DecorToolbar::has_icon(self : DecorToolbar) -> Bool {
  let value = m_decor_toolbar__has_icon.invoke_bool_0(self.0)
  value
}

///|
let m_decor_toolbar__has_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"hasLogo", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#hasLogo()>
pub fn DecorToolbar::has_logo(self : DecorToolbar) -> Bool {
  let value = m_decor_toolbar__has_logo.invoke_bool_0(self.0)
  value
}

///|
let m_decor_toolbar__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getHeight()>
pub fn DecorToolbar::height(self : DecorToolbar) -> Int32 {
  let value = m_decor_toolbar__height.invoke_i32_0(self.0)
  value
}

///|
let m_decor_toolbar__hide_overflow_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"hideOverflowMenu", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#hideOverflowMenu()>
pub fn DecorToolbar::hide_overflow_menu(self : DecorToolbar) -> Bool {
  let value = m_decor_toolbar__hide_overflow_menu.invoke_bool_0(self.0)
  value
}

///|
let m_decor_toolbar__init_indeterminate_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"initIndeterminateProgress", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#initIndeterminateProgress()>
pub fn DecorToolbar::init_indeterminate_progress(self : DecorToolbar) -> Unit {
  m_decor_toolbar__init_indeterminate_progress.invoke_void_0(self.0)
}

///|
let m_decor_toolbar__init_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"initProgress", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#initProgress()>
pub fn DecorToolbar::init_progress(self : DecorToolbar) -> Unit {
  m_decor_toolbar__init_progress.invoke_void_0(self.0)
}

///|
let m_decor_toolbar__is_overflow_menu_show_pending : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"isOverflowMenuShowPending", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#isOverflowMenuShowPending()>
pub fn DecorToolbar::is_overflow_menu_show_pending(self : DecorToolbar) -> Bool {
  let value = m_decor_toolbar__is_overflow_menu_show_pending.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_decor_toolbar__is_overflow_menu_showing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"isOverflowMenuShowing", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#isOverflowMenuShowing()>
pub fn DecorToolbar::is_overflow_menu_showing(self : DecorToolbar) -> Bool {
  let value = m_decor_toolbar__is_overflow_menu_showing.invoke_bool_0(self.0)
  value
}

///|
let m_decor_toolbar__is_title_truncated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"isTitleTruncated", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#isTitleTruncated()>
pub fn DecorToolbar::is_title_truncated(self : DecorToolbar) -> Bool {
  let value = m_decor_toolbar__is_title_truncated.invoke_bool_0(self.0)
  value
}

///|
let m_decor_toolbar__menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getMenu", b"()Landroid/view/Menu;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getMenu()>
pub fn DecorToolbar::menu(self : DecorToolbar) -> @AndroidView.Menu? {
  let value = m_decor_toolbar__menu.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Menu::from_jobject(obj))
  }
}

///|
let m_decor_toolbar__navigation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getNavigationMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getNavigationMode()>
pub fn DecorToolbar::navigation_mode(self : DecorToolbar) -> Int32 {
  let value = m_decor_toolbar__navigation_mode.invoke_i32_0(self.0)
  value
}

///|
let m_decor_toolbar__restore_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"restoreHierarchyState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] DecorToolbar::restore_hierarchy_state(
  self : DecorToolbar,
  toolbar_states : T,
) -> Unit {
  m_decor_toolbar__restore_hierarchy_state.invoke_void_obj(
    self.0,
    toolbar_states.as_sparse_array().as_jobject(),
  )
}

///|
let m_decor_toolbar__save_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"saveHierarchyState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] DecorToolbar::save_hierarchy_state(
  self : DecorToolbar,
  toolbar_states : T,
) -> Unit {
  m_decor_toolbar__save_hierarchy_state.invoke_void_obj(
    self.0,
    toolbar_states.as_sparse_array().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DecorToolbar::set_background_drawable(
  self : DecorToolbar,
  d : T,
) -> Unit {
  m_decor_toolbar__set_background_drawable.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_collapsible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setCollapsible", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setCollapsible(boolean)>
pub fn DecorToolbar::set_collapsible(
  self : DecorToolbar,
  collapsible : Bool,
) -> Unit {
  m_decor_toolbar__set_collapsible.invoke_void_bool(self.0, collapsible)
}

///|
let m_decor_toolbar__set_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setCustomView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setCustomView(android.view.View)>
pub fn[T : @AndroidView.IsView] DecorToolbar::set_custom_view(
  self : DecorToolbar,
  view : T,
) -> Unit {
  m_decor_toolbar__set_custom_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_default_navigation_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setDefaultNavigationContentDescription",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setDefaultNavigationContentDescription(int)>
pub fn DecorToolbar::set_default_navigation_content_description(
  self : DecorToolbar,
  default_navigation_content_description : Int32,
) -> Unit {
  m_decor_toolbar__set_default_navigation_content_description.invoke_void_i32(
    self.0,
    default_navigation_content_description,
  )
}

///|
let m_decor_toolbar__set_default_navigation_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setDefaultNavigationIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setDefaultNavigationIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DecorToolbar::set_default_navigation_icon(
  self : DecorToolbar,
  icon : T,
) -> Unit {
  m_decor_toolbar__set_default_navigation_icon.invoke_void_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_display_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setDisplayOptions", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setDisplayOptions(int)>
pub fn DecorToolbar::set_display_options(
  self : DecorToolbar,
  opts : Int32,
) -> Unit {
  m_decor_toolbar__set_display_options.invoke_void_i32(self.0, opts)
}

///|
let m_decor_toolbar__set_dropdown_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setDropdownParams", b"(Landroid/widget/SpinnerAdapter;Landroid/widget/AdapterView$OnItemSelectedListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setDropdownParams(android.widget.SpinnerAdapter,%20android.widget.AdapterView.OnItemSelectedListener)>
pub fn[
  T0 : @AndroidWidget.IsSpinnerAdapter,
  T1 : @AndroidWidget.IsAdapterView_OnItemSelectedListener,
] DecorToolbar::set_dropdown_params(
  self : DecorToolbar,
  adapter : T0,
  listener : T1,
) -> Unit {
  m_decor_toolbar__set_dropdown_params.invoke_void_obj_obj(
    self.0,
    adapter.as_spinner_adapter().as_jobject(),
    listener.as_adapter_view_on_item_selected_listener().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_dropdown_selected_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setDropdownSelectedPosition", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setDropdownSelectedPosition(int)>
pub fn DecorToolbar::set_dropdown_selected_position(
  self : DecorToolbar,
  position : Int32,
) -> Unit {
  m_decor_toolbar__set_dropdown_selected_position.invoke_void_i32(
    self.0,
    position,
  )
}

///|
let m_decor_toolbar__set_embedded_tab_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setEmbeddedTabView", b"(Landroidx/appcompat/widget/ScrollingTabContainerView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setEmbeddedTabView(androidx.appcompat.widget.ScrollingTabContainerView)>
pub fn[T : IsScrollingTabContainerView] DecorToolbar::set_embedded_tab_view(
  self : DecorToolbar,
  tab_view : T,
) -> Unit {
  m_decor_toolbar__set_embedded_tab_view.invoke_void_obj(
    self.0,
    tab_view.as_scrolling_tab_container_view().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_home_button_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setHomeButtonEnabled", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setHomeButtonEnabled(boolean)>
pub fn DecorToolbar::set_home_button_enabled(
  self : DecorToolbar,
  enable : Bool,
) -> Unit {
  m_decor_toolbar__set_home_button_enabled.invoke_void_bool(self.0, enable)
}

///|
let m_decor_toolbar__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DecorToolbar::set_icon(
  self : DecorToolbar,
  d : T,
) -> Unit {
  m_decor_toolbar__set_icon.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setIcon", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setIcon(int)>
pub fn DecorToolbar::set_icon_int(self : DecorToolbar, res_id : Int32) -> Unit {
  m_decor_toolbar__set_icon_int.invoke_void_i32(self.0, res_id)
}

///|
let m_decor_toolbar__set_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setLogo", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setLogo(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DecorToolbar::set_logo(
  self : DecorToolbar,
  d : T,
) -> Unit {
  m_decor_toolbar__set_logo.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_logo_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setLogo", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setLogo(int)>
pub fn DecorToolbar::set_logo_int(self : DecorToolbar, res_id : Int32) -> Unit {
  m_decor_toolbar__set_logo_int.invoke_void_i32(self.0, res_id)
}

///|
let m_decor_toolbar__set_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setMenu", b"(Landroid/view/Menu;Landroidx/appcompat/view/menu/MenuPresenter$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setMenu(android.view.Menu,%20androidx.appcompat.view.menu.MenuPresenter.Callback)>
pub fn[
  T0 : @AndroidView.IsMenu,
  T1 : @AndroidxAppcompatViewMenu.IsMenuPresenter_Callback,
] DecorToolbar::set_menu(
  self : DecorToolbar,
  menu : T0,
  cb : T1,
) -> Unit {
  m_decor_toolbar__set_menu.invoke_void_obj_obj(
    self.0,
    menu.as_menu().as_jobject(),
    cb.as_menu_presenter_callback().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_menu_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setMenuCallbacks", b"(Landroidx/appcompat/view/menu/MenuPresenter$Callback;Landroidx/appcompat/view/menu/MenuBuilder$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setMenuCallbacks(androidx.appcompat.view.menu.MenuPresenter.Callback,%20androidx.appcompat.view.menu.MenuBuilder.Callback)>
pub fn[
  T0 : @AndroidxAppcompatViewMenu.IsMenuPresenter_Callback,
  T1 : @AndroidxAppcompatViewMenu.IsMenuBuilder_Callback,
] DecorToolbar::set_menu_callbacks(
  self : DecorToolbar,
  presenter_callback : T0,
  menu_builder_callback : T1,
) -> Unit {
  m_decor_toolbar__set_menu_callbacks.invoke_void_obj_obj(
    self.0,
    presenter_callback.as_menu_presenter_callback().as_jobject(),
    menu_builder_callback.as_menu_builder_callback().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_menu_prepared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setMenuPrepared", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setMenuPrepared()>
pub fn DecorToolbar::set_menu_prepared(self : DecorToolbar) -> Unit {
  m_decor_toolbar__set_menu_prepared.invoke_void_0(self.0)
}

///|
let m_decor_toolbar__set_navigation_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setNavigationContentDescription",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setNavigationContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DecorToolbar::set_navigation_content_description(
  self : DecorToolbar,
  description : T,
) -> Unit {
  m_decor_toolbar__set_navigation_content_description.invoke_void_obj(
    self.0,
    description.to_char_sequence(),
  )
}

///|
let m_decor_toolbar__set_navigation_content_description_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setNavigationContentDescription",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setNavigationContentDescription(int)>
pub fn DecorToolbar::set_navigation_content_description_int(
  self : DecorToolbar,
  res_id : Int32,
) -> Unit {
  m_decor_toolbar__set_navigation_content_description_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_decor_toolbar__set_navigation_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setNavigationIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setNavigationIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DecorToolbar::set_navigation_icon(
  self : DecorToolbar,
  icon : T,
) -> Unit {
  m_decor_toolbar__set_navigation_icon.invoke_void_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_navigation_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setNavigationIcon", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setNavigationIcon(int)>
pub fn DecorToolbar::set_navigation_icon_int(
  self : DecorToolbar,
  res_id : Int32,
) -> Unit {
  m_decor_toolbar__set_navigation_icon_int.invoke_void_i32(self.0, res_id)
}

///|
let m_decor_toolbar__set_navigation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setNavigationMode", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setNavigationMode(int)>
pub fn DecorToolbar::set_navigation_mode(
  self : DecorToolbar,
  mode : Int32,
) -> Unit {
  m_decor_toolbar__set_navigation_mode.invoke_void_i32(self.0, mode)
}

///|
let m_decor_toolbar__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setSubtitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DecorToolbar::set_subtitle(
  self : DecorToolbar,
  subtitle : T,
) -> Unit {
  m_decor_toolbar__set_subtitle.invoke_void_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
}

///|
let m_decor_toolbar__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DecorToolbar::set_title(
  self : DecorToolbar,
  title : T,
) -> Unit {
  m_decor_toolbar__set_title.invoke_void_obj(self.0, title.to_char_sequence())
}

///|
let m_decor_toolbar__set_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setVisibility", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setVisibility(int)>
pub fn DecorToolbar::set_visibility(
  self : DecorToolbar,
  visible : Int32,
) -> Unit {
  m_decor_toolbar__set_visibility.invoke_void_i32(self.0, visible)
}

///|
let m_decor_toolbar__set_window_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setWindowCallback", b"(Landroid/view/Window$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setWindowCallback(android.view.Window.Callback)>
pub fn[T : @AndroidView.IsWindow_Callback] DecorToolbar::set_window_callback(
  self : DecorToolbar,
  cb : T,
) -> Unit {
  m_decor_toolbar__set_window_callback.invoke_void_obj(
    self.0,
    cb.as_window_callback().as_jobject(),
  )
}

///|
let m_decor_toolbar__set_window_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setWindowTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setWindowTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DecorToolbar::set_window_title(
  self : DecorToolbar,
  title : T,
) -> Unit {
  m_decor_toolbar__set_window_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_decor_toolbar__setup_animator_to_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"setupAnimatorToVisibility", b"(IJ)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#setupAnimatorToVisibility(int,%20long)>
pub fn DecorToolbar::setup_animator_to_visibility(
  self : DecorToolbar,
  visibility : Int32,
  duration : Int64,
) -> @AndroidxCoreView.ViewPropertyAnimatorCompat? {
  let args = m_decor_toolbar__setup_animator_to_visibility.borrow_args(2)
  args.set_i32(0, visibility)
  args.set_i64(1, duration)
  let value = m_decor_toolbar__setup_animator_to_visibility.invoke_obj(
    self.0,
    args,
  )
  m_decor_toolbar__setup_animator_to_visibility.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreView.ViewPropertyAnimatorCompat::from_jobject(obj))
  }
}

///|
let m_decor_toolbar__show_overflow_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"showOverflowMenu", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#showOverflowMenu()>
pub fn DecorToolbar::show_overflow_menu(self : DecorToolbar) -> Bool {
  let value = m_decor_toolbar__show_overflow_menu.invoke_bool_0(self.0)
  value
}

///|
let m_decor_toolbar__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getSubtitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getSubtitle()>
pub fn DecorToolbar::subtitle(self : DecorToolbar) -> @JavaLang.CharSequence? {
  let value = m_decor_toolbar__subtitle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_decor_toolbar__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getTitle()>
pub fn DecorToolbar::title(self : DecorToolbar) -> @JavaLang.CharSequence? {
  let value = m_decor_toolbar__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_decor_toolbar__view_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getViewGroup", b"()Landroid/view/ViewGroup;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getViewGroup()>
pub fn DecorToolbar::view_group(self : DecorToolbar) -> @AndroidView.ViewGroup? {
  let value = m_decor_toolbar__view_group.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ViewGroup::from_jobject(obj))
  }
}

///|
let m_decor_toolbar__visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorToolbar", b"getVisibility", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorToolbar#getVisibility()>
pub fn DecorToolbar::visibility(self : DecorToolbar) -> Int32 {
  let value = m_decor_toolbar__visibility.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DecorToolbar::cast(obj : T) -> DecorToolbar? {
  @JniRuntime.cast(obj.as_jobject())
}
