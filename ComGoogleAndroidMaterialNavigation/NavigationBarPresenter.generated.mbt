///|
/// For internal use only.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter>
/// java: com.google.android.material.navigation.NavigationBarPresenter
pub struct NavigationBarPresenter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationBarPresenter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarPresenter with fn from_jobject(
  obj,
) {
  NavigationBarPresenter(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarPresenter with fn static_class_name() {
  Some(b"com/google/android/material/navigation/NavigationBarPresenter")
}

///|
pub impl Eq for NavigationBarPresenter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationBarPresenter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationBarPresenter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationBarPresenter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationBarPresenter with Eq::{equal, not_equal}

///|
pub extend NavigationBarPresenter with Hash::{hash_combine, hash}

///|
pub extend NavigationBarPresenter with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationBarPresenter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationBarPresenter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationBarPresenter with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationBarPresenter {
  fn as_navigation_bar_presenter(Self) -> NavigationBarPresenter
}

///|
pub impl IsNavigationBarPresenter for NavigationBarPresenter with fn as_navigation_bar_presenter(
  self,
) {
  self
}

///|
pub extend NavigationBarPresenter with IsNavigationBarPresenter::{
  as_navigation_bar_presenter,
}

///|
pub impl @AndroidxAppcompatViewMenu.IsMenuPresenter for NavigationBarPresenter with fn as_menu_presenter(
  self,
) {
  @AndroidxAppcompatViewMenu.MenuPresenter::from_jobject(self.0)
}

///|
pub extend NavigationBarPresenter with @AndroidxAppcompatViewMenu.IsMenuPresenter::{
  as_menu_presenter,
}

///|
pub impl @JavaLang.IsObject for NavigationBarPresenter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationBarPresenter with @JavaLang.IsObject::{as_object}

///|
let m_navigation_bar_presenter__collapse_item_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"collapseItemActionView",
  b"(Landroidx/appcompat/view/menu/MenuBuilder;Landroidx/appcompat/view/menu/MenuItemImpl;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#collapseItemActionView(androidx.appcompat.view.menu.MenuBuilder,%20androidx.appcompat.view.menu.MenuItemImpl)>
pub fn[
  T0 : @AndroidxAppcompatViewMenu.IsMenuBuilder,
  T1 : @AndroidxAppcompatViewMenu.IsMenuItemImpl,
] NavigationBarPresenter::collapse_item_action_view(
  self : NavigationBarPresenter,
  menu : T0?,
  item : T1?,
) -> Bool {
  let args = m_navigation_bar_presenter__collapse_item_action_view.borrow_args(
    2,
  )
  let held0 = match menu {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_menu_builder().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match item {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_menu_item_impl().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_navigation_bar_presenter__collapse_item_action_view.invoke_bool(
    self.0,
    args,
  )
  m_navigation_bar_presenter__collapse_item_action_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_navigation_bar_presenter__expand_item_action_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"expandItemActionView",
  b"(Landroidx/appcompat/view/menu/MenuBuilder;Landroidx/appcompat/view/menu/MenuItemImpl;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#expandItemActionView(androidx.appcompat.view.menu.MenuBuilder,%20androidx.appcompat.view.menu.MenuItemImpl)>
pub fn[
  T0 : @AndroidxAppcompatViewMenu.IsMenuBuilder,
  T1 : @AndroidxAppcompatViewMenu.IsMenuItemImpl,
] NavigationBarPresenter::expand_item_action_view(
  self : NavigationBarPresenter,
  menu : T0?,
  item : T1?,
) -> Bool {
  let args = m_navigation_bar_presenter__expand_item_action_view.borrow_args(2)
  let held0 = match menu {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_menu_builder().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match item {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_menu_item_impl().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_navigation_bar_presenter__expand_item_action_view.invoke_bool(
    self.0,
    args,
  )
  m_navigation_bar_presenter__expand_item_action_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_navigation_bar_presenter__flag_action_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"flagActionItems",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#flagActionItems()>
pub fn NavigationBarPresenter::flag_action_items(
  self : NavigationBarPresenter,
) -> Bool {
  let value = m_navigation_bar_presenter__flag_action_items.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_navigation_bar_presenter__get_menu_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"getMenuView",
  b"(Landroid/view/ViewGroup;)Landroidx/appcompat/view/menu/MenuView;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#getMenuView(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] NavigationBarPresenter::get_menu_view(
  self : NavigationBarPresenter,
  root : T?,
) -> @AndroidxAppcompatViewMenu.MenuView? {
  let held0 = match root {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group().as_jobject()
  }
  let value = m_navigation_bar_presenter__get_menu_view.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxAppcompatViewMenu.MenuView::from_jobject(obj))
  }
}

///|
let m_navigation_bar_presenter__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"getId", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#getId()>
pub fn NavigationBarPresenter::id(self : NavigationBarPresenter) -> Int32 {
  let value = m_navigation_bar_presenter__id.invoke_i32_0(self.0)
  value
}

///|
let m_navigation_bar_presenter__init_for_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"initForMenu",
  b"(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#initForMenu(android.content.Context,%20androidx.appcompat.view.menu.MenuBuilder)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidxAppcompatViewMenu.IsMenuBuilder,
] NavigationBarPresenter::init_for_menu(
  self : NavigationBarPresenter,
  context : T0,
  menu : T1,
) -> Unit {
  m_navigation_bar_presenter__init_for_menu.invoke_void_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    menu.as_menu_builder().as_jobject(),
  )
}

///|
let m_navigation_bar_presenter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#NavigationBarPresenter()>
pub fn NavigationBarPresenter::new() -> NavigationBarPresenter {
  let made = m_navigation_bar_presenter__new.invoke_new_0()
  match made {
    Some(obj) => NavigationBarPresenter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NavigationBarPresenter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_navigation_bar_presenter__on_close_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"onCloseMenu",
  b"(Landroidx/appcompat/view/menu/MenuBuilder;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#onCloseMenu(androidx.appcompat.view.menu.MenuBuilder,%20boolean)>
pub fn[T : @AndroidxAppcompatViewMenu.IsMenuBuilder] NavigationBarPresenter::on_close_menu(
  self : NavigationBarPresenter,
  menu : T?,
  all_menus_are_closing : Bool,
) -> Unit {
  let args = m_navigation_bar_presenter__on_close_menu.borrow_args(2)
  let held0 = match menu {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_menu_builder().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_bool(1, all_menus_are_closing)
  m_navigation_bar_presenter__on_close_menu.invoke_void(self.0, args)
  m_navigation_bar_presenter__on_close_menu.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_navigation_bar_presenter__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"onRestoreInstanceState",
  b"(Landroid/os/Parcelable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] NavigationBarPresenter::on_restore_instance_state(
  self : NavigationBarPresenter,
  state : T,
) -> Unit {
  m_navigation_bar_presenter__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_parcelable().as_jobject(),
  )
}

///|
let m_navigation_bar_presenter__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"onSaveInstanceState",
  b"()Landroid/os/Parcelable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#onSaveInstanceState()>
pub fn NavigationBarPresenter::on_save_instance_state(
  self : NavigationBarPresenter,
) -> @AndroidOs.Parcelable {
  let value = m_navigation_bar_presenter__on_save_instance_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable::from_jobject(obj)
  }
}

///|
let m_navigation_bar_presenter__on_sub_menu_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"onSubMenuSelected",
  b"(Landroidx/appcompat/view/menu/SubMenuBuilder;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#onSubMenuSelected(androidx.appcompat.view.menu.SubMenuBuilder)>
pub fn[T : @AndroidxAppcompatViewMenu.IsSubMenuBuilder] NavigationBarPresenter::on_sub_menu_selected(
  self : NavigationBarPresenter,
  sub_menu : T?,
) -> Bool {
  let held0 = match sub_menu {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sub_menu_builder().as_jobject()
  }
  let value = m_navigation_bar_presenter__on_sub_menu_selected.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_navigation_bar_presenter__set_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"setCallback",
  b"(Landroidx/appcompat/view/menu/MenuPresenter$Callback;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#setCallback(androidx.appcompat.view.menu.MenuPresenter.Callback)>
pub fn[T : @AndroidxAppcompatViewMenu.IsMenuPresenter_Callback] NavigationBarPresenter::set_callback(
  self : NavigationBarPresenter,
  cb : T?,
) -> Unit {
  let held0 = match cb {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_menu_presenter_callback().as_jobject()
  }
  m_navigation_bar_presenter__set_callback.invoke_void_obj(self.0, held0)
}

///|
let m_navigation_bar_presenter__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"setId", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#setId(int)>
pub fn NavigationBarPresenter::set_id(
  self : NavigationBarPresenter,
  id : Int32,
) -> Unit {
  m_navigation_bar_presenter__set_id.invoke_void_i32(self.0, id)
}

///|
let m_navigation_bar_presenter__set_menu_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"setMenuView",
  b"(Lcom/google/android/material/navigation/NavigationBarMenuView;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#setMenuView(com.google.android.material.navigation.NavigationBarMenuView)>
pub fn[T : IsNavigationBarMenuView] NavigationBarPresenter::set_menu_view(
  self : NavigationBarPresenter,
  menu_view : T,
) -> Unit {
  m_navigation_bar_presenter__set_menu_view.invoke_void_obj(
    self.0,
    menu_view.as_navigation_bar_menu_view().as_jobject(),
  )
}

///|
let m_navigation_bar_presenter__set_update_suspended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"setUpdateSuspended",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#setUpdateSuspended(boolean)>
pub fn NavigationBarPresenter::set_update_suspended(
  self : NavigationBarPresenter,
  update_suspended : Bool,
) -> Unit {
  m_navigation_bar_presenter__set_update_suspended.invoke_void_bool(
    self.0,
    update_suspended,
  )
}

///|
let m_navigation_bar_presenter__update_menu_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarPresenter", b"updateMenuView",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarPresenter#updateMenuView(boolean)>
pub fn NavigationBarPresenter::update_menu_view(
  self : NavigationBarPresenter,
  cleared : Bool,
) -> Unit {
  m_navigation_bar_presenter__update_menu_view.invoke_void_bool(self.0, cleared)
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationBarPresenter::cast(
  obj : T,
) -> NavigationBarPresenter? {
  @JniRuntime.cast(obj.as_jobject())
}
