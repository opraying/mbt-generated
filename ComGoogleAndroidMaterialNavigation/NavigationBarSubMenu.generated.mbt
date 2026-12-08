///|
/// This is a `SubMenuBuilder` that it notifies the parent `NavigationBarMenu` of its menu updates.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarSubMenu>
/// java: com.google.android.material.navigation.NavigationBarSubMenu
pub struct NavigationBarSubMenu(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationBarSubMenu with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarSubMenu with fn from_jobject(
  obj,
) {
  NavigationBarSubMenu(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarSubMenu with fn static_class_name() {
  Some(b"com/google/android/material/navigation/NavigationBarSubMenu")
}

///|
pub impl Eq for NavigationBarSubMenu with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationBarSubMenu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationBarSubMenu with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationBarSubMenu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationBarSubMenu with Eq::{equal, not_equal}

///|
pub extend NavigationBarSubMenu with Hash::{hash_combine, hash}

///|
pub extend NavigationBarSubMenu with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationBarSubMenu with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationBarSubMenu",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationBarSubMenu with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationBarSubMenu {
  fn as_navigation_bar_sub_menu(Self) -> NavigationBarSubMenu
}

///|
pub impl IsNavigationBarSubMenu for NavigationBarSubMenu with fn as_navigation_bar_sub_menu(
  self,
) {
  self
}

///|
pub extend NavigationBarSubMenu with IsNavigationBarSubMenu::{
  as_navigation_bar_sub_menu,
}

///|
pub impl @AndroidView.IsMenu for NavigationBarSubMenu with fn as_menu(self) {
  @AndroidView.Menu::from_jobject(self.0)
}

///|
pub extend NavigationBarSubMenu with @AndroidView.IsMenu::{as_menu}

///|
pub impl @AndroidView.IsSubMenu for NavigationBarSubMenu with fn as_sub_menu(
  self,
) {
  @AndroidView.SubMenu::from_jobject(self.0)
}

///|
pub extend NavigationBarSubMenu with @AndroidView.IsSubMenu::{as_sub_menu}

///|
pub impl @AndroidxAppcompatViewMenu.IsMenuBuilder for NavigationBarSubMenu with fn as_menu_builder(
  self,
) {
  @AndroidxAppcompatViewMenu.MenuBuilder::from_jobject(self.0)
}

///|
pub extend NavigationBarSubMenu with @AndroidxAppcompatViewMenu.IsMenuBuilder::{
  as_menu_builder,
}

///|
pub impl @AndroidxAppcompatViewMenu.IsSubMenuBuilder for NavigationBarSubMenu with fn as_sub_menu_builder(
  self,
) {
  @AndroidxAppcompatViewMenu.SubMenuBuilder::from_jobject(self.0)
}

///|
pub extend NavigationBarSubMenu with @AndroidxAppcompatViewMenu.IsSubMenuBuilder::{
  as_sub_menu_builder,
}

///|
pub impl @AndroidxCoreInternalView.IsSupportMenu for NavigationBarSubMenu with fn as_support_menu(
  self,
) {
  @AndroidxCoreInternalView.SupportMenu::from_jobject(self.0)
}

///|
pub extend NavigationBarSubMenu with @AndroidxCoreInternalView.IsSupportMenu::{
  as_support_menu,
}

///|
pub impl @JavaLang.IsObject for NavigationBarSubMenu with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationBarSubMenu with @JavaLang.IsObject::{as_object}

///|
let m_navigation_bar_sub_menu__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarSubMenu", b"<init>", b"(Landroid/content/Context;Lcom/google/android/material/navigation/NavigationBarMenu;Landroidx/appcompat/view/menu/MenuItemImpl;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarSubMenu#NavigationBarSubMenu(android.content.Context,%20com.google.android.material.navigation.NavigationBarMenu,%20androidx.appcompat.view.menu.MenuItemImpl)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsNavigationBarMenu,
  T2 : @AndroidxAppcompatViewMenu.IsMenuItemImpl,
] NavigationBarSubMenu::new(
  context : T0,
  menu : T1,
  item : T2,
) -> NavigationBarSubMenu {
  let args = m_navigation_bar_sub_menu__new.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = menu.as_navigation_bar_menu().as_jobject()
  args.set_obj(1, held1)
  let held2 = item.as_menu_item_impl().as_jobject()
  args.set_obj(2, held2)
  let made = m_navigation_bar_sub_menu__new.invoke_new(args)
  m_navigation_bar_sub_menu__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => NavigationBarSubMenu::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NavigationBarSubMenu::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_navigation_bar_sub_menu__on_items_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarSubMenu", b"onItemsChanged",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarSubMenu#onItemsChanged(boolean)>
pub fn NavigationBarSubMenu::on_items_changed(
  self : NavigationBarSubMenu,
  structure_changed : Bool,
) -> Unit {
  m_navigation_bar_sub_menu__on_items_changed.invoke_void_bool(
    self.0,
    structure_changed,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationBarSubMenu::cast(
  obj : T,
) -> NavigationBarSubMenu? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Clears the header of the submenu.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu#clearHeader()>
pub fn NavigationBarSubMenu::clear_header(self : NavigationBarSubMenu) -> Unit {
  self.as_sub_menu().clear_header()
}

///|
/// Add a new item to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NavigationBarSubMenu::add(
  self : NavigationBarSubMenu,
  title : T,
) -> @AndroidView.MenuItem? {
  self.as_menu().add(title)
}

///|
/// Add a new item to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(int)>
pub fn NavigationBarSubMenu::add_int(
  self : NavigationBarSubMenu,
  title_res : Int32,
) -> @AndroidView.MenuItem? {
  self.as_menu().add_int(title_res)
}

///|
/// Add a new item to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(int,%20int,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NavigationBarSubMenu::add_int_int_int_char_sequence(
  self : NavigationBarSubMenu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title : T,
) -> @AndroidView.MenuItem? {
  self.as_menu().add_int_int_int_char_sequence(group_id, item_id, order, title)
}

///|
/// Variation on `#add(int, int, int, CharSequence)` that takes a string resource identifier instead of the string itself.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(int,%20int,%20int,%20int)>
pub fn NavigationBarSubMenu::add_int_int_int_int(
  self : NavigationBarSubMenu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title_res : Int32,
) -> @AndroidView.MenuItem? {
  self.as_menu().add_int_int_int_int(group_id, item_id, order, title_res)
}

///|
/// Add a new sub-menu to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NavigationBarSubMenu::add_sub_menu(
  self : NavigationBarSubMenu,
  title : T,
) -> @AndroidView.SubMenu? {
  self.as_menu().add_sub_menu(title)
}

///|
/// Add a new sub-menu to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(int)>
pub fn NavigationBarSubMenu::add_sub_menu_int(
  self : NavigationBarSubMenu,
  title_res : Int32,
) -> @AndroidView.SubMenu? {
  self.as_menu().add_sub_menu_int(title_res)
}

///|
/// Add a new sub-menu to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(int,%20int,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NavigationBarSubMenu::add_sub_menu_int_int_int_char_sequence(
  self : NavigationBarSubMenu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title : T,
) -> @AndroidView.SubMenu? {
  self
  .as_menu()
  .add_sub_menu_int_int_int_char_sequence(group_id, item_id, order, title)
}

///|
/// Variation on `#addSubMenu(int, int, int, CharSequence)` that takes a string resource identifier for the title instead of the string itself.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(int,%20int,%20int,%20int)>
pub fn NavigationBarSubMenu::add_sub_menu_int_int_int_int(
  self : NavigationBarSubMenu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title_res : Int32,
) -> @AndroidView.SubMenu? {
  self
  .as_menu()
  .add_sub_menu_int_int_int_int(group_id, item_id, order, title_res)
}

///|
/// Add a group of menu items corresponding to actions that can be performed for a particular Intent.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addIntentOptions(int,%20int,%20int,%20android.content.ComponentName,%20android.content.Intent[],%20android.content.Intent,%20int,%20android.view.MenuItem[])>
pub fn[T3 : @AndroidContent.IsComponentName, T5 : @AndroidContent.IsIntent] NavigationBarSubMenu::add_intent_options(
  self : NavigationBarSubMenu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  caller : T3,
  specifics : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  intent : T5,
  flags : Int32,
  out_specific_items : @JniRuntime.JObjectArray[@AndroidView.MenuItem],
) -> Int32 {
  self
  .as_menu()
  .add_intent_options(
    group_id, item_id, order, caller, specifics, intent, flags, out_specific_items,
  )
}

///|
/// Remove the item with the given identifier.
/// Docs: <https://developer.android.com/reference/android/view/Menu#removeItem(int)>
pub fn NavigationBarSubMenu::remove_item(
  self : NavigationBarSubMenu,
  id : Int32,
) -> Unit {
  self.as_menu().remove_item(id)
}

///|
/// Remove all items in the given group.
/// Docs: <https://developer.android.com/reference/android/view/Menu#removeGroup(int)>
pub fn NavigationBarSubMenu::remove_group(
  self : NavigationBarSubMenu,
  group_id : Int32,
) -> Unit {
  self.as_menu().remove_group(group_id)
}

///|
/// Remove all existing items from the menu, leaving it empty as if it had just been created.
/// Docs: <https://developer.android.com/reference/android/view/Menu#clear()>
pub fn NavigationBarSubMenu::clear(self : NavigationBarSubMenu) -> Unit {
  self.as_menu().clear()
}

///|
/// Control whether a particular group of items can show a check mark.
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupCheckable(int,%20boolean,%20boolean)>
pub fn NavigationBarSubMenu::set_group_checkable(
  self : NavigationBarSubMenu,
  group : Int32,
  checkable : Bool,
  exclusive : Bool,
) -> Unit {
  self.as_menu().set_group_checkable(group, checkable, exclusive)
}

///|
/// Show or hide all menu items that are in the given group.
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupVisible(int,%20boolean)>
pub fn NavigationBarSubMenu::set_group_visible(
  self : NavigationBarSubMenu,
  group : Int32,
  visible : Bool,
) -> Unit {
  self.as_menu().set_group_visible(group, visible)
}

///|
/// Enable or disable all menu items that are in the given group.
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupEnabled(int,%20boolean)>
pub fn NavigationBarSubMenu::set_group_enabled(
  self : NavigationBarSubMenu,
  group : Int32,
  enabled : Bool,
) -> Unit {
  self.as_menu().set_group_enabled(group, enabled)
}

///|
/// Return whether the menu currently has item items that are visible.
/// Docs: <https://developer.android.com/reference/android/view/Menu#hasVisibleItems()>
pub fn NavigationBarSubMenu::has_visible_items(
  self : NavigationBarSubMenu,
) -> Bool {
  self.as_menu().has_visible_items()
}

///|
/// Return the menu item with a particular identifier.
/// Docs: <https://developer.android.com/reference/android/view/Menu#findItem(int)>
pub fn NavigationBarSubMenu::find_item(
  self : NavigationBarSubMenu,
  id : Int32,
) -> @AndroidView.MenuItem? {
  self.as_menu().find_item(id)
}

///|
/// Get the number of items in the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#size()>
pub fn NavigationBarSubMenu::size(self : NavigationBarSubMenu) -> Int32 {
  self.as_menu().size()
}

///|
/// Gets the menu item at the given index.
/// Docs: <https://developer.android.com/reference/android/view/Menu#getItem(int)>
pub fn NavigationBarSubMenu::get_item(
  self : NavigationBarSubMenu,
  index : Int32,
) -> @AndroidView.MenuItem? {
  self.as_menu().get_item(index)
}

///|
/// Closes the menu, if open.
/// Docs: <https://developer.android.com/reference/android/view/Menu#close()>
pub fn NavigationBarSubMenu::close(self : NavigationBarSubMenu) -> Unit {
  self.as_menu().close()
}

///|
/// Execute the menu item action associated with the given shortcut character.
/// Docs: <https://developer.android.com/reference/android/view/Menu#performShortcut(int,%20android.view.KeyEvent,%20int)>
pub fn[T : @AndroidView.IsKeyEvent] NavigationBarSubMenu::perform_shortcut(
  self : NavigationBarSubMenu,
  key_code : Int32,
  event : T,
  flags : Int32,
) -> Bool {
  self.as_menu().perform_shortcut(key_code, event, flags)
}

///|
/// Is a keypress one of the defined shortcut keys for this window.
/// Docs: <https://developer.android.com/reference/android/view/Menu#isShortcutKey(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NavigationBarSubMenu::is_shortcut_key(
  self : NavigationBarSubMenu,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_menu().is_shortcut_key(key_code, event)
}

///|
/// Execute the menu item action associated with the given menu identifier.
/// Docs: <https://developer.android.com/reference/android/view/Menu#performIdentifierAction(int,%20int)>
pub fn NavigationBarSubMenu::perform_identifier_action(
  self : NavigationBarSubMenu,
  id : Int32,
  flags : Int32,
) -> Bool {
  self.as_menu().perform_identifier_action(id, flags)
}
