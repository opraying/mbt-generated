///|
/// Subclass of `Menu` for sub menus.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu>
/// java: android.view.SubMenu
pub struct SubMenu(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SubMenu with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SubMenu with fn from_jobject(obj) {
  SubMenu(obj)
}

///|
pub impl @JniRuntime.JavaObject for SubMenu with fn static_class_name() {
  Some(b"android/view/SubMenu")
}

///|
pub impl Eq for SubMenu with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SubMenu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SubMenu with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SubMenu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SubMenu with Eq::{equal, not_equal}

///|
pub extend SubMenu with Hash::{hash_combine, hash}

///|
pub extend SubMenu with Show::{output, to_string}

///|
pub impl @debug.Debug for SubMenu with fn to_repr(self) {
  @debug.Repr::opaque_("SubMenu", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SubMenu with @debug.Debug::{to_repr}

///|
pub(open) trait IsSubMenu {
  fn as_sub_menu(Self) -> SubMenu
}

///|
pub impl IsSubMenu for SubMenu with fn as_sub_menu(self) {
  self
}

///|
pub extend SubMenu with IsSubMenu::{as_sub_menu}

///|
pub impl IsMenu for SubMenu with fn as_menu(self) {
  Menu::from_jobject(self.0)
}

///|
pub extend SubMenu with IsMenu::{as_menu}

///|
pub impl @JavaLang.IsObject for SubMenu with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SubMenu with @JavaLang.IsObject::{as_object}

///|
let m_sub_menu__clear_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SubMenu", b"clearHeader", b"()V", false,
)

///|
/// Clears the header of the submenu.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu#clearHeader()>
pub fn SubMenu::clear_header(self : SubMenu) -> Unit {
  m_sub_menu__clear_header.invoke_void_0(self.0)
}

///|
let m_sub_menu__item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SubMenu", b"getItem", b"()Landroid/view/MenuItem;", false,
)

///|
/// Gets the `MenuItem` that represents this submenu in the parent menu.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu#getItem()>
pub fn SubMenu::item(self : SubMenu) -> MenuItem? {
  let value = m_sub_menu__item.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MenuItem::from_jobject(obj))
  }
}

///|
let m_sub_menu__set_header_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SubMenu", b"setHeaderIcon", b"(Landroid/graphics/drawable/Drawable;)Landroid/view/SubMenu;",
  false,
)

///|
/// Sets the submenu header's icon to the icon given in icon `Drawable`.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu#setHeaderIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SubMenu::set_header_icon(
  self : SubMenu,
  icon : T,
) -> SubMenu? {
  let value = m_sub_menu__set_header_icon.invoke_obj_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_sub_menu__set_header_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SubMenu", b"setHeaderIcon", b"(I)Landroid/view/SubMenu;", false,
)

///|
/// Sets the submenu header's icon to the icon given in iconRes resource id.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu#setHeaderIcon(int)>
pub fn SubMenu::set_header_icon_int(
  self : SubMenu,
  icon_res : Int32,
) -> SubMenu? {
  let value = m_sub_menu__set_header_icon_int.invoke_obj_i32(self.0, icon_res)
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_sub_menu__set_header_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SubMenu", b"setHeaderTitle", b"(Ljava/lang/CharSequence;)Landroid/view/SubMenu;",
  false,
)

///|
/// Sets the submenu header's title to the title given in title.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu#setHeaderTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SubMenu::set_header_title(
  self : SubMenu,
  title : T,
) -> SubMenu? {
  let value = m_sub_menu__set_header_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_sub_menu__set_header_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SubMenu", b"setHeaderTitle", b"(I)Landroid/view/SubMenu;", false,
)

///|
/// Sets the submenu header's title to the title given in titleRes resource identifier.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu#setHeaderTitle(int)>
pub fn SubMenu::set_header_title_int(
  self : SubMenu,
  title_res : Int32,
) -> SubMenu? {
  let value = m_sub_menu__set_header_title_int.invoke_obj_i32(self.0, title_res)
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_sub_menu__set_header_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SubMenu", b"setHeaderView", b"(Landroid/view/View;)Landroid/view/SubMenu;",
  false,
)

///|
/// Sets the header of the submenu to the `View` given in view.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu#setHeaderView(android.view.View)>
pub fn[T : IsView] SubMenu::set_header_view(
  self : SubMenu,
  view : T,
) -> SubMenu? {
  let value = m_sub_menu__set_header_view.invoke_obj_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_sub_menu__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SubMenu", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)Landroid/view/SubMenu;",
  false,
)

///|
/// Change the icon associated with this submenu's item in its parent menu.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SubMenu::set_icon(
  self : SubMenu,
  icon : T,
) -> SubMenu? {
  let value = m_sub_menu__set_icon.invoke_obj_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
let m_sub_menu__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SubMenu", b"setIcon", b"(I)Landroid/view/SubMenu;", false,
)

///|
/// Change the icon associated with this submenu's item in its parent menu.
/// Docs: <https://developer.android.com/reference/android/view/SubMenu#setIcon(int)>
pub fn SubMenu::set_icon_int(self : SubMenu, icon_res : Int32) -> SubMenu? {
  let value = m_sub_menu__set_icon_int.invoke_obj_i32(self.0, icon_res)
  match value {
    None => None
    Some(obj) => Some(SubMenu::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SubMenu::cast(obj : T) -> SubMenu? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Add a new item to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SubMenu::add(
  self : SubMenu,
  title : T,
) -> MenuItem? {
  self.as_menu().add(title)
}

///|
/// Add a new item to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(int)>
pub fn SubMenu::add_int(self : SubMenu, title_res : Int32) -> MenuItem? {
  self.as_menu().add_int(title_res)
}

///|
/// Add a new item to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(int,%20int,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SubMenu::add_int_int_int_char_sequence(
  self : SubMenu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title : T,
) -> MenuItem? {
  self.as_menu().add_int_int_int_char_sequence(group_id, item_id, order, title)
}

///|
/// Variation on `#add(int, int, int, CharSequence)` that takes a string resource identifier instead of the string itself.
/// Docs: <https://developer.android.com/reference/android/view/Menu#add(int,%20int,%20int,%20int)>
pub fn SubMenu::add_int_int_int_int(
  self : SubMenu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title_res : Int32,
) -> MenuItem? {
  self.as_menu().add_int_int_int_int(group_id, item_id, order, title_res)
}

///|
/// Add a new sub-menu to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SubMenu::add_sub_menu(
  self : SubMenu,
  title : T,
) -> SubMenu? {
  self.as_menu().add_sub_menu(title)
}

///|
/// Add a new sub-menu to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(int)>
pub fn SubMenu::add_sub_menu_int(self : SubMenu, title_res : Int32) -> SubMenu? {
  self.as_menu().add_sub_menu_int(title_res)
}

///|
/// Add a new sub-menu to the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(int,%20int,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SubMenu::add_sub_menu_int_int_int_char_sequence(
  self : SubMenu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title : T,
) -> SubMenu? {
  self
  .as_menu()
  .add_sub_menu_int_int_int_char_sequence(group_id, item_id, order, title)
}

///|
/// Variation on `#addSubMenu(int, int, int, CharSequence)` that takes a string resource identifier for the title instead of the string itself.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addSubMenu(int,%20int,%20int,%20int)>
pub fn SubMenu::add_sub_menu_int_int_int_int(
  self : SubMenu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  title_res : Int32,
) -> SubMenu? {
  self
  .as_menu()
  .add_sub_menu_int_int_int_int(group_id, item_id, order, title_res)
}

///|
/// Add a group of menu items corresponding to actions that can be performed for a particular Intent.
/// Docs: <https://developer.android.com/reference/android/view/Menu#addIntentOptions(int,%20int,%20int,%20android.content.ComponentName,%20android.content.Intent[],%20android.content.Intent,%20int,%20android.view.MenuItem[])>
pub fn[T3 : @AndroidContent.IsComponentName, T5 : @AndroidContent.IsIntent] SubMenu::add_intent_options(
  self : SubMenu,
  group_id : Int32,
  item_id : Int32,
  order : Int32,
  caller : T3,
  specifics : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  intent : T5,
  flags : Int32,
  out_specific_items : @JniRuntime.JObjectArray[MenuItem],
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
pub fn SubMenu::remove_item(self : SubMenu, id : Int32) -> Unit {
  self.as_menu().remove_item(id)
}

///|
/// Remove all items in the given group.
/// Docs: <https://developer.android.com/reference/android/view/Menu#removeGroup(int)>
pub fn SubMenu::remove_group(self : SubMenu, group_id : Int32) -> Unit {
  self.as_menu().remove_group(group_id)
}

///|
/// Remove all existing items from the menu, leaving it empty as if it had just been created.
/// Docs: <https://developer.android.com/reference/android/view/Menu#clear()>
pub fn SubMenu::clear(self : SubMenu) -> Unit {
  self.as_menu().clear()
}

///|
/// Control whether a particular group of items can show a check mark.
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupCheckable(int,%20boolean,%20boolean)>
pub fn SubMenu::set_group_checkable(
  self : SubMenu,
  group : Int32,
  checkable : Bool,
  exclusive : Bool,
) -> Unit {
  self.as_menu().set_group_checkable(group, checkable, exclusive)
}

///|
/// Show or hide all menu items that are in the given group.
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupVisible(int,%20boolean)>
pub fn SubMenu::set_group_visible(
  self : SubMenu,
  group : Int32,
  visible : Bool,
) -> Unit {
  self.as_menu().set_group_visible(group, visible)
}

///|
/// Enable or disable all menu items that are in the given group.
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupEnabled(int,%20boolean)>
pub fn SubMenu::set_group_enabled(
  self : SubMenu,
  group : Int32,
  enabled : Bool,
) -> Unit {
  self.as_menu().set_group_enabled(group, enabled)
}

///|
/// Return whether the menu currently has item items that are visible.
/// Docs: <https://developer.android.com/reference/android/view/Menu#hasVisibleItems()>
pub fn SubMenu::has_visible_items(self : SubMenu) -> Bool {
  self.as_menu().has_visible_items()
}

///|
/// Return the menu item with a particular identifier.
/// Docs: <https://developer.android.com/reference/android/view/Menu#findItem(int)>
pub fn SubMenu::find_item(self : SubMenu, id : Int32) -> MenuItem? {
  self.as_menu().find_item(id)
}

///|
/// Get the number of items in the menu.
/// Docs: <https://developer.android.com/reference/android/view/Menu#size()>
pub fn SubMenu::size(self : SubMenu) -> Int32 {
  self.as_menu().size()
}

///|
/// Gets the menu item at the given index.
/// Docs: <https://developer.android.com/reference/android/view/Menu#getItem(int)>
pub fn SubMenu::get_item(self : SubMenu, index : Int32) -> MenuItem? {
  self.as_menu().get_item(index)
}

///|
/// Closes the menu, if open.
/// Docs: <https://developer.android.com/reference/android/view/Menu#close()>
pub fn SubMenu::close(self : SubMenu) -> Unit {
  self.as_menu().close()
}

///|
/// Execute the menu item action associated with the given shortcut character.
/// Docs: <https://developer.android.com/reference/android/view/Menu#performShortcut(int,%20android.view.KeyEvent,%20int)>
pub fn[T : IsKeyEvent] SubMenu::perform_shortcut(
  self : SubMenu,
  key_code : Int32,
  event : T,
  flags : Int32,
) -> Bool {
  self.as_menu().perform_shortcut(key_code, event, flags)
}

///|
/// Is a keypress one of the defined shortcut keys for this window.
/// Docs: <https://developer.android.com/reference/android/view/Menu#isShortcutKey(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] SubMenu::is_shortcut_key(
  self : SubMenu,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_menu().is_shortcut_key(key_code, event)
}

///|
/// Execute the menu item action associated with the given menu identifier.
/// Docs: <https://developer.android.com/reference/android/view/Menu#performIdentifierAction(int,%20int)>
pub fn SubMenu::perform_identifier_action(
  self : SubMenu,
  id : Int32,
  flags : Int32,
) -> Bool {
  self.as_menu().perform_identifier_action(id, flags)
}

///|
/// Control whether the menu should be running in qwerty mode (alphabetic shortcuts) or 12-key mode (numeric shortcuts).
/// Docs: <https://developer.android.com/reference/android/view/Menu#setQwertyMode(boolean)>
pub fn SubMenu::set_qwerty_mode(self : SubMenu, is_qwerty : Bool) -> Unit {
  self.as_menu().set_qwerty_mode(is_qwerty)
}

///|
/// Enable or disable the group dividers.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Menu#setGroupDividerEnabled(boolean)>
pub fn SubMenu::set_group_divider_enabled(
  self : SubMenu,
  group_divider_enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_menu().set_group_divider_enabled(group_divider_enabled)
}
