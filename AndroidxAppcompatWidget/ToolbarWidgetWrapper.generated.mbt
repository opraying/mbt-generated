///|
/// Internal class used to interact with the Toolbar widget without exposing interface methods to the public API.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper>
/// java: androidx.appcompat.widget.ToolbarWidgetWrapper
pub struct ToolbarWidgetWrapper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ToolbarWidgetWrapper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ToolbarWidgetWrapper with fn from_jobject(
  obj,
) {
  ToolbarWidgetWrapper(obj)
}

///|
pub impl @JniRuntime.JavaObject for ToolbarWidgetWrapper with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ToolbarWidgetWrapper")
}

///|
pub impl Eq for ToolbarWidgetWrapper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ToolbarWidgetWrapper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ToolbarWidgetWrapper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ToolbarWidgetWrapper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ToolbarWidgetWrapper with Eq::{equal, not_equal}

///|
pub extend ToolbarWidgetWrapper with Hash::{hash_combine, hash}

///|
pub extend ToolbarWidgetWrapper with Show::{output, to_string}

///|
pub impl @debug.Debug for ToolbarWidgetWrapper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ToolbarWidgetWrapper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ToolbarWidgetWrapper with @debug.Debug::{to_repr}

///|
pub(open) trait IsToolbarWidgetWrapper {
  fn as_toolbar_widget_wrapper(Self) -> ToolbarWidgetWrapper
}

///|
pub impl IsToolbarWidgetWrapper for ToolbarWidgetWrapper with fn as_toolbar_widget_wrapper(
  self,
) {
  self
}

///|
pub extend ToolbarWidgetWrapper with IsToolbarWidgetWrapper::{
  as_toolbar_widget_wrapper,
}

///|
pub impl IsDecorToolbar for ToolbarWidgetWrapper with fn as_decor_toolbar(self) {
  DecorToolbar::from_jobject(self.0)
}

///|
pub extend ToolbarWidgetWrapper with IsDecorToolbar::{as_decor_toolbar}

///|
pub impl @JavaLang.IsObject for ToolbarWidgetWrapper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ToolbarWidgetWrapper with @JavaLang.IsObject::{as_object}

///|
let m_toolbar_widget_wrapper__animate_to_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"animateToVisibility", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#animateToVisibility(int)>
pub fn ToolbarWidgetWrapper::animate_to_visibility(
  self : ToolbarWidgetWrapper,
  visibility : Int32,
) -> Unit {
  m_toolbar_widget_wrapper__animate_to_visibility.invoke_void_i32(
    self.0,
    visibility,
  )
}

///|
let m_toolbar_widget_wrapper__can_show_overflow_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"canShowOverflowMenu", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#canShowOverflowMenu()>
pub fn ToolbarWidgetWrapper::can_show_overflow_menu(
  self : ToolbarWidgetWrapper,
) -> Bool {
  let value = m_toolbar_widget_wrapper__can_show_overflow_menu.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_toolbar_widget_wrapper__collapse_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"collapseActionView", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#collapseActionView()>
pub fn ToolbarWidgetWrapper::collapse_action_view(
  self : ToolbarWidgetWrapper,
) -> Unit {
  m_toolbar_widget_wrapper__collapse_action_view.invoke_void_0(self.0)
}

///|
let m_toolbar_widget_wrapper__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getContext()>
pub fn ToolbarWidgetWrapper::context(
  self : ToolbarWidgetWrapper,
) -> @AndroidContent.Context? {
  let value = m_toolbar_widget_wrapper__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_toolbar_widget_wrapper__custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getCustomView", b"()Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getCustomView()>
pub fn ToolbarWidgetWrapper::custom_view(
  self : ToolbarWidgetWrapper,
) -> @AndroidView.View? {
  let value = m_toolbar_widget_wrapper__custom_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_toolbar_widget_wrapper__dismiss_popup_menus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"dismissPopupMenus", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#dismissPopupMenus()>
pub fn ToolbarWidgetWrapper::dismiss_popup_menus(
  self : ToolbarWidgetWrapper,
) -> Unit {
  m_toolbar_widget_wrapper__dismiss_popup_menus.invoke_void_0(self.0)
}

///|
let m_toolbar_widget_wrapper__display_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getDisplayOptions", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getDisplayOptions()>
pub fn ToolbarWidgetWrapper::display_options(
  self : ToolbarWidgetWrapper,
) -> Int32 {
  let value = m_toolbar_widget_wrapper__display_options.invoke_i32_0(self.0)
  value
}

///|
let m_toolbar_widget_wrapper__dropdown_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getDropdownItemCount", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getDropdownItemCount()>
pub fn ToolbarWidgetWrapper::dropdown_item_count(
  self : ToolbarWidgetWrapper,
) -> Int32 {
  let value = m_toolbar_widget_wrapper__dropdown_item_count.invoke_i32_0(self.0)
  value
}

///|
let m_toolbar_widget_wrapper__dropdown_selected_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getDropdownSelectedPosition",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getDropdownSelectedPosition()>
pub fn ToolbarWidgetWrapper::dropdown_selected_position(
  self : ToolbarWidgetWrapper,
) -> Int32 {
  let value = m_toolbar_widget_wrapper__dropdown_selected_position.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_toolbar_widget_wrapper__has_embedded_tabs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"hasEmbeddedTabs", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#hasEmbeddedTabs()>
pub fn ToolbarWidgetWrapper::has_embedded_tabs(
  self : ToolbarWidgetWrapper,
) -> Bool {
  let value = m_toolbar_widget_wrapper__has_embedded_tabs.invoke_bool_0(self.0)
  value
}

///|
let m_toolbar_widget_wrapper__has_expanded_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"hasExpandedActionView", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#hasExpandedActionView()>
pub fn ToolbarWidgetWrapper::has_expanded_action_view(
  self : ToolbarWidgetWrapper,
) -> Bool {
  let value = m_toolbar_widget_wrapper__has_expanded_action_view.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_toolbar_widget_wrapper__has_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"hasIcon", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#hasIcon()>
pub fn ToolbarWidgetWrapper::has_icon(self : ToolbarWidgetWrapper) -> Bool {
  let value = m_toolbar_widget_wrapper__has_icon.invoke_bool_0(self.0)
  value
}

///|
let m_toolbar_widget_wrapper__has_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"hasLogo", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#hasLogo()>
pub fn ToolbarWidgetWrapper::has_logo(self : ToolbarWidgetWrapper) -> Bool {
  let value = m_toolbar_widget_wrapper__has_logo.invoke_bool_0(self.0)
  value
}

///|
let m_toolbar_widget_wrapper__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getHeight()>
pub fn ToolbarWidgetWrapper::height(self : ToolbarWidgetWrapper) -> Int32 {
  let value = m_toolbar_widget_wrapper__height.invoke_i32_0(self.0)
  value
}

///|
let m_toolbar_widget_wrapper__hide_overflow_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"hideOverflowMenu", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#hideOverflowMenu()>
pub fn ToolbarWidgetWrapper::hide_overflow_menu(
  self : ToolbarWidgetWrapper,
) -> Bool {
  let value = m_toolbar_widget_wrapper__hide_overflow_menu.invoke_bool_0(self.0)
  value
}

///|
let m_toolbar_widget_wrapper__init_indeterminate_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"initIndeterminateProgress",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#initIndeterminateProgress()>
pub fn ToolbarWidgetWrapper::init_indeterminate_progress(
  self : ToolbarWidgetWrapper,
) -> Unit {
  m_toolbar_widget_wrapper__init_indeterminate_progress.invoke_void_0(self.0)
}

///|
let m_toolbar_widget_wrapper__init_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"initProgress", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#initProgress()>
pub fn ToolbarWidgetWrapper::init_progress(self : ToolbarWidgetWrapper) -> Unit {
  m_toolbar_widget_wrapper__init_progress.invoke_void_0(self.0)
}

///|
let m_toolbar_widget_wrapper__is_overflow_menu_show_pending : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"isOverflowMenuShowPending",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#isOverflowMenuShowPending()>
pub fn ToolbarWidgetWrapper::is_overflow_menu_show_pending(
  self : ToolbarWidgetWrapper,
) -> Bool {
  let value = m_toolbar_widget_wrapper__is_overflow_menu_show_pending.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_toolbar_widget_wrapper__is_overflow_menu_showing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"isOverflowMenuShowing", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#isOverflowMenuShowing()>
pub fn ToolbarWidgetWrapper::is_overflow_menu_showing(
  self : ToolbarWidgetWrapper,
) -> Bool {
  let value = m_toolbar_widget_wrapper__is_overflow_menu_showing.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_toolbar_widget_wrapper__is_title_truncated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"isTitleTruncated", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#isTitleTruncated()>
pub fn ToolbarWidgetWrapper::is_title_truncated(
  self : ToolbarWidgetWrapper,
) -> Bool {
  let value = m_toolbar_widget_wrapper__is_title_truncated.invoke_bool_0(self.0)
  value
}

///|
let m_toolbar_widget_wrapper__menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getMenu", b"()Landroid/view/Menu;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getMenu()>
pub fn ToolbarWidgetWrapper::menu(
  self : ToolbarWidgetWrapper,
) -> @AndroidView.Menu? {
  let value = m_toolbar_widget_wrapper__menu.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Menu::from_jobject(obj))
  }
}

///|
let m_toolbar_widget_wrapper__navigation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getNavigationMode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getNavigationMode()>
pub fn ToolbarWidgetWrapper::navigation_mode(
  self : ToolbarWidgetWrapper,
) -> Int32 {
  let value = m_toolbar_widget_wrapper__navigation_mode.invoke_i32_0(self.0)
  value
}

///|
let m_toolbar_widget_wrapper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"<init>", b"(Landroidx/appcompat/widget/Toolbar;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#ToolbarWidgetWrapper(androidx.appcompat.widget.Toolbar,%20boolean)>
pub fn[T : IsToolbar] ToolbarWidgetWrapper::new(
  toolbar : T,
  style : Bool,
) -> ToolbarWidgetWrapper {
  let args = m_toolbar_widget_wrapper__new.borrow_args(2)
  let held0 = toolbar.as_toolbar().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, style)
  let made = m_toolbar_widget_wrapper__new.invoke_new(args)
  m_toolbar_widget_wrapper__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ToolbarWidgetWrapper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ToolbarWidgetWrapper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_widget_wrapper__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"<init>", b"(Landroidx/appcompat/widget/Toolbar;ZII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#ToolbarWidgetWrapper(androidx.appcompat.widget.Toolbar,%20boolean,%20int,%20int)>
pub fn[T : IsToolbar] ToolbarWidgetWrapper::new_int_int(
  toolbar : T,
  style : Bool,
  default_navigation_content_description : Int32,
  default_navigation_icon : Int32,
) -> ToolbarWidgetWrapper {
  let args = m_toolbar_widget_wrapper__new_int_int.borrow_args(4)
  let held0 = toolbar.as_toolbar().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, style)
  args.set_i32(2, default_navigation_content_description)
  args.set_i32(3, default_navigation_icon)
  let made = m_toolbar_widget_wrapper__new_int_int.invoke_new(args)
  m_toolbar_widget_wrapper__new_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ToolbarWidgetWrapper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ToolbarWidgetWrapper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_widget_wrapper__restore_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"restoreHierarchyState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ToolbarWidgetWrapper::restore_hierarchy_state(
  self : ToolbarWidgetWrapper,
  toolbar_states : T,
) -> Unit {
  m_toolbar_widget_wrapper__restore_hierarchy_state.invoke_void_obj(
    self.0,
    toolbar_states.as_sparse_array().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__save_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"saveHierarchyState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ToolbarWidgetWrapper::save_hierarchy_state(
  self : ToolbarWidgetWrapper,
  toolbar_states : T,
) -> Unit {
  m_toolbar_widget_wrapper__save_hierarchy_state.invoke_void_obj(
    self.0,
    toolbar_states.as_sparse_array().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ToolbarWidgetWrapper::set_background_drawable(
  self : ToolbarWidgetWrapper,
  d : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_background_drawable.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_collapsible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setCollapsible", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setCollapsible(boolean)>
pub fn ToolbarWidgetWrapper::set_collapsible(
  self : ToolbarWidgetWrapper,
  collapsible : Bool,
) -> Unit {
  m_toolbar_widget_wrapper__set_collapsible.invoke_void_bool(
    self.0,
    collapsible,
  )
}

///|
let m_toolbar_widget_wrapper__set_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setCustomView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setCustomView(android.view.View)>
pub fn[T : @AndroidView.IsView] ToolbarWidgetWrapper::set_custom_view(
  self : ToolbarWidgetWrapper,
  view : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_custom_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_default_navigation_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setDefaultNavigationContentDescription",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setDefaultNavigationContentDescription(int)>
pub fn ToolbarWidgetWrapper::set_default_navigation_content_description(
  self : ToolbarWidgetWrapper,
  default_navigation_content_description : Int32,
) -> Unit {
  m_toolbar_widget_wrapper__set_default_navigation_content_description.invoke_void_i32(
    self.0,
    default_navigation_content_description,
  )
}

///|
let m_toolbar_widget_wrapper__set_default_navigation_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setDefaultNavigationIcon",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setDefaultNavigationIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ToolbarWidgetWrapper::set_default_navigation_icon(
  self : ToolbarWidgetWrapper,
  default_navigation_icon : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_default_navigation_icon.invoke_void_obj(
    self.0,
    default_navigation_icon.as_drawable().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_display_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setDisplayOptions", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setDisplayOptions(int)>
pub fn ToolbarWidgetWrapper::set_display_options(
  self : ToolbarWidgetWrapper,
  new_opts : Int32,
) -> Unit {
  m_toolbar_widget_wrapper__set_display_options.invoke_void_i32(
    self.0,
    new_opts,
  )
}

///|
let m_toolbar_widget_wrapper__set_dropdown_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setDropdownParams", b"(Landroid/widget/SpinnerAdapter;Landroid/widget/AdapterView$OnItemSelectedListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setDropdownParams(android.widget.SpinnerAdapter,%20android.widget.AdapterView.OnItemSelectedListener)>
pub fn[
  T0 : @AndroidWidget.IsSpinnerAdapter,
  T1 : @AndroidWidget.IsAdapterView_OnItemSelectedListener,
] ToolbarWidgetWrapper::set_dropdown_params(
  self : ToolbarWidgetWrapper,
  adapter : T0,
  listener : T1,
) -> Unit {
  m_toolbar_widget_wrapper__set_dropdown_params.invoke_void_obj_obj(
    self.0,
    adapter.as_spinner_adapter().as_jobject(),
    listener.as_adapter_view_on_item_selected_listener().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_dropdown_selected_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setDropdownSelectedPosition",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setDropdownSelectedPosition(int)>
pub fn ToolbarWidgetWrapper::set_dropdown_selected_position(
  self : ToolbarWidgetWrapper,
  position : Int32,
) -> Unit {
  m_toolbar_widget_wrapper__set_dropdown_selected_position.invoke_void_i32(
    self.0,
    position,
  )
}

///|
let m_toolbar_widget_wrapper__set_embedded_tab_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setEmbeddedTabView", b"(Landroidx/appcompat/widget/ScrollingTabContainerView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setEmbeddedTabView(androidx.appcompat.widget.ScrollingTabContainerView)>
pub fn[T : IsScrollingTabContainerView] ToolbarWidgetWrapper::set_embedded_tab_view(
  self : ToolbarWidgetWrapper,
  tab_view : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_embedded_tab_view.invoke_void_obj(
    self.0,
    tab_view.as_scrolling_tab_container_view().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_home_button_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setHomeButtonEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setHomeButtonEnabled(boolean)>
pub fn ToolbarWidgetWrapper::set_home_button_enabled(
  self : ToolbarWidgetWrapper,
  enable : Bool,
) -> Unit {
  m_toolbar_widget_wrapper__set_home_button_enabled.invoke_void_bool(
    self.0,
    enable,
  )
}

///|
let m_toolbar_widget_wrapper__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ToolbarWidgetWrapper::set_icon(
  self : ToolbarWidgetWrapper,
  d : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_icon.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setIcon", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setIcon(int)>
pub fn ToolbarWidgetWrapper::set_icon_int(
  self : ToolbarWidgetWrapper,
  res_id : Int32,
) -> Unit {
  m_toolbar_widget_wrapper__set_icon_int.invoke_void_i32(self.0, res_id)
}

///|
let m_toolbar_widget_wrapper__set_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setLogo", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setLogo(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ToolbarWidgetWrapper::set_logo(
  self : ToolbarWidgetWrapper,
  d : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_logo.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_logo_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setLogo", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setLogo(int)>
pub fn ToolbarWidgetWrapper::set_logo_int(
  self : ToolbarWidgetWrapper,
  res_id : Int32,
) -> Unit {
  m_toolbar_widget_wrapper__set_logo_int.invoke_void_i32(self.0, res_id)
}

///|
let m_toolbar_widget_wrapper__set_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setMenu", b"(Landroid/view/Menu;Landroidx/appcompat/view/menu/MenuPresenter$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setMenu(android.view.Menu,%20androidx.appcompat.view.menu.MenuPresenter.Callback)>
pub fn[
  T0 : @AndroidView.IsMenu,
  T1 : @AndroidxAppcompatViewMenu.IsMenuPresenter_Callback,
] ToolbarWidgetWrapper::set_menu(
  self : ToolbarWidgetWrapper,
  menu : T0,
  cb : T1,
) -> Unit {
  m_toolbar_widget_wrapper__set_menu.invoke_void_obj_obj(
    self.0,
    menu.as_menu().as_jobject(),
    cb.as_menu_presenter_callback().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_menu_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setMenuCallbacks", b"(Landroidx/appcompat/view/menu/MenuPresenter$Callback;Landroidx/appcompat/view/menu/MenuBuilder$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setMenuCallbacks(androidx.appcompat.view.menu.MenuPresenter.Callback,%20androidx.appcompat.view.menu.MenuBuilder.Callback)>
pub fn[
  T0 : @AndroidxAppcompatViewMenu.IsMenuPresenter_Callback,
  T1 : @AndroidxAppcompatViewMenu.IsMenuBuilder_Callback,
] ToolbarWidgetWrapper::set_menu_callbacks(
  self : ToolbarWidgetWrapper,
  action_menu_presenter_callback : T0,
  menu_builder_callback : T1,
) -> Unit {
  m_toolbar_widget_wrapper__set_menu_callbacks.invoke_void_obj_obj(
    self.0,
    action_menu_presenter_callback.as_menu_presenter_callback().as_jobject(),
    menu_builder_callback.as_menu_builder_callback().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_menu_prepared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setMenuPrepared", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setMenuPrepared()>
pub fn ToolbarWidgetWrapper::set_menu_prepared(
  self : ToolbarWidgetWrapper,
) -> Unit {
  m_toolbar_widget_wrapper__set_menu_prepared.invoke_void_0(self.0)
}

///|
let m_toolbar_widget_wrapper__set_navigation_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setNavigationContentDescription",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setNavigationContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ToolbarWidgetWrapper::set_navigation_content_description(
  self : ToolbarWidgetWrapper,
  description : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_navigation_content_description.invoke_void_obj(
    self.0,
    description.to_char_sequence(),
  )
}

///|
let m_toolbar_widget_wrapper__set_navigation_content_description_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setNavigationContentDescription",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setNavigationContentDescription(int)>
pub fn ToolbarWidgetWrapper::set_navigation_content_description_int(
  self : ToolbarWidgetWrapper,
  res_id : Int32,
) -> Unit {
  m_toolbar_widget_wrapper__set_navigation_content_description_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_toolbar_widget_wrapper__set_navigation_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setNavigationIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setNavigationIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ToolbarWidgetWrapper::set_navigation_icon(
  self : ToolbarWidgetWrapper,
  icon : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_navigation_icon.invoke_void_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_navigation_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setNavigationIcon", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setNavigationIcon(int)>
pub fn ToolbarWidgetWrapper::set_navigation_icon_int(
  self : ToolbarWidgetWrapper,
  res_id : Int32,
) -> Unit {
  m_toolbar_widget_wrapper__set_navigation_icon_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_toolbar_widget_wrapper__set_navigation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setNavigationMode", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setNavigationMode(int)>
pub fn ToolbarWidgetWrapper::set_navigation_mode(
  self : ToolbarWidgetWrapper,
  mode : Int32,
) -> Unit {
  m_toolbar_widget_wrapper__set_navigation_mode.invoke_void_i32(self.0, mode)
}

///|
let m_toolbar_widget_wrapper__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setSubtitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ToolbarWidgetWrapper::set_subtitle(
  self : ToolbarWidgetWrapper,
  subtitle : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_subtitle.invoke_void_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
}

///|
let m_toolbar_widget_wrapper__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ToolbarWidgetWrapper::set_title(
  self : ToolbarWidgetWrapper,
  title : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_toolbar_widget_wrapper__set_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setVisibility", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setVisibility(int)>
pub fn ToolbarWidgetWrapper::set_visibility(
  self : ToolbarWidgetWrapper,
  visible : Int32,
) -> Unit {
  m_toolbar_widget_wrapper__set_visibility.invoke_void_i32(self.0, visible)
}

///|
let m_toolbar_widget_wrapper__set_window_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setWindowCallback", b"(Landroid/view/Window$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setWindowCallback(android.view.Window.Callback)>
pub fn[T : @AndroidView.IsWindow_Callback] ToolbarWidgetWrapper::set_window_callback(
  self : ToolbarWidgetWrapper,
  cb : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_window_callback.invoke_void_obj(
    self.0,
    cb.as_window_callback().as_jobject(),
  )
}

///|
let m_toolbar_widget_wrapper__set_window_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setWindowTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setWindowTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ToolbarWidgetWrapper::set_window_title(
  self : ToolbarWidgetWrapper,
  title : T,
) -> Unit {
  m_toolbar_widget_wrapper__set_window_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_toolbar_widget_wrapper__setup_animator_to_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"setupAnimatorToVisibility",
  b"(IJ)Landroidx/core/view/ViewPropertyAnimatorCompat;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#setupAnimatorToVisibility(int,%20long)>
pub fn ToolbarWidgetWrapper::setup_animator_to_visibility(
  self : ToolbarWidgetWrapper,
  visibility : Int32,
  duration : Int64,
) -> @AndroidxCoreView.ViewPropertyAnimatorCompat? {
  let args = m_toolbar_widget_wrapper__setup_animator_to_visibility.borrow_args(
    2,
  )
  args.set_i32(0, visibility)
  args.set_i64(1, duration)
  let value = m_toolbar_widget_wrapper__setup_animator_to_visibility.invoke_obj(
    self.0,
    args,
  )
  m_toolbar_widget_wrapper__setup_animator_to_visibility.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreView.ViewPropertyAnimatorCompat::from_jobject(obj))
  }
}

///|
let m_toolbar_widget_wrapper__show_overflow_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"showOverflowMenu", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#showOverflowMenu()>
pub fn ToolbarWidgetWrapper::show_overflow_menu(
  self : ToolbarWidgetWrapper,
) -> Bool {
  let value = m_toolbar_widget_wrapper__show_overflow_menu.invoke_bool_0(self.0)
  value
}

///|
let m_toolbar_widget_wrapper__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getSubtitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getSubtitle()>
pub fn ToolbarWidgetWrapper::subtitle(
  self : ToolbarWidgetWrapper,
) -> @JavaLang.CharSequence? {
  let value = m_toolbar_widget_wrapper__subtitle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_toolbar_widget_wrapper__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getTitle()>
pub fn ToolbarWidgetWrapper::title(
  self : ToolbarWidgetWrapper,
) -> @JavaLang.CharSequence? {
  let value = m_toolbar_widget_wrapper__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_toolbar_widget_wrapper__view_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getViewGroup", b"()Landroid/view/ViewGroup;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getViewGroup()>
pub fn ToolbarWidgetWrapper::view_group(
  self : ToolbarWidgetWrapper,
) -> @AndroidView.ViewGroup? {
  let value = m_toolbar_widget_wrapper__view_group.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ViewGroup::from_jobject(obj))
  }
}

///|
let m_toolbar_widget_wrapper__visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ToolbarWidgetWrapper", b"getVisibility", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ToolbarWidgetWrapper#getVisibility()>
pub fn ToolbarWidgetWrapper::visibility(self : ToolbarWidgetWrapper) -> Int32 {
  let value = m_toolbar_widget_wrapper__visibility.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ToolbarWidgetWrapper::cast(
  obj : T,
) -> ToolbarWidgetWrapper? {
  @JniRuntime.cast(obj.as_jobject())
}
