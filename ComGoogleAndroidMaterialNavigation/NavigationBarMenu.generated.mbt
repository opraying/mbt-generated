///|
/// Provides a `MenuBuilder` that can be used to build a menu that can be placed inside navigation bar view such as the bottom navigation menu or the navigation rail view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenu>
/// java: com.google.android.material.navigation.NavigationBarMenu
pub struct NavigationBarMenu(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationBarMenu with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarMenu with fn from_jobject(obj) {
  NavigationBarMenu(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarMenu with fn static_class_name() {
  Some(b"com/google/android/material/navigation/NavigationBarMenu")
}

///|
pub impl Eq for NavigationBarMenu with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationBarMenu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationBarMenu with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationBarMenu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationBarMenu with Eq::{equal, not_equal}

///|
pub extend NavigationBarMenu with Hash::{hash_combine, hash}

///|
pub extend NavigationBarMenu with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationBarMenu with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationBarMenu",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationBarMenu with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationBarMenu {
  fn as_navigation_bar_menu(Self) -> NavigationBarMenu
}

///|
pub impl IsNavigationBarMenu for NavigationBarMenu with fn as_navigation_bar_menu(
  self,
) {
  self
}

///|
pub extend NavigationBarMenu with IsNavigationBarMenu::{as_navigation_bar_menu}

///|
pub impl @AndroidView.IsMenu for NavigationBarMenu with fn as_menu(self) {
  @AndroidView.Menu::from_jobject(self.0)
}

///|
pub extend NavigationBarMenu with @AndroidView.IsMenu::{as_menu}

///|
pub impl @AndroidxAppcompatViewMenu.IsMenuBuilder for NavigationBarMenu with fn as_menu_builder(
  self,
) {
  @AndroidxAppcompatViewMenu.MenuBuilder::from_jobject(self.0)
}

///|
pub extend NavigationBarMenu with @AndroidxAppcompatViewMenu.IsMenuBuilder::{
  as_menu_builder,
}

///|
pub impl @AndroidxCoreInternalView.IsSupportMenu for NavigationBarMenu with fn as_support_menu(
  self,
) {
  @AndroidxCoreInternalView.SupportMenu::from_jobject(self.0)
}

///|
pub extend NavigationBarMenu with @AndroidxCoreInternalView.IsSupportMenu::{
  as_support_menu,
}

///|
pub impl @JavaLang.IsObject for NavigationBarMenu with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationBarMenu with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenu#NO_MAX_ITEM_LIMIT>
pub const NavigationBarMenu_NO_MAX_ITEM_LIMIT : Int32 = 2147483647

///|
let m_navigation_bar_menu__add_internal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenu", b"addInternal", b"(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenu#addInternal(int,%20int,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NavigationBarMenu::add_internal(
  self : NavigationBarMenu,
  group : Int32,
  id : Int32,
  category_order : Int32,
  title : T,
) -> @AndroidView.MenuItem {
  let args = m_navigation_bar_menu__add_internal.borrow_args(4)
  args.set_i32(0, group)
  args.set_i32(1, id)
  args.set_i32(2, category_order)
  let held3 = title.to_char_sequence()
  args.set_obj(3, held3)
  let value = m_navigation_bar_menu__add_internal.invoke_obj(self.0, args)
  m_navigation_bar_menu__add_internal.release_args()
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
  }
}

///|
let m_navigation_bar_menu__add_sub_menu_int_int_int_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenu", b"addSubMenu", b"(IIILjava/lang/CharSequence;)Landroid/view/SubMenu;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenu#addSubMenu(int,%20int,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NavigationBarMenu::add_sub_menu_int_int_int_char_sequence(
  self : NavigationBarMenu,
  group : Int32,
  id : Int32,
  category_order : Int32,
  title : T,
) -> @AndroidView.SubMenu {
  let args = m_navigation_bar_menu__add_sub_menu_int_int_int_char_sequence.borrow_args(
    4,
  )
  args.set_i32(0, group)
  args.set_i32(1, id)
  args.set_i32(2, category_order)
  let held3 = title.to_char_sequence()
  args.set_obj(3, held3)
  let value = m_navigation_bar_menu__add_sub_menu_int_int_int_char_sequence.invoke_obj(
    self.0,
    args,
  )
  m_navigation_bar_menu__add_sub_menu_int_int_int_char_sequence.release_args()
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.SubMenu::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.SubMenu::from_jobject(obj)
  }
}

///|
let m_navigation_bar_menu__max_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenu", b"getMaxItemCount",
  b"()I", false,
)

///|
/// Returns the maximum number of items that can be shown in NavigationBarMenu.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenu#getMaxItemCount()>
pub fn NavigationBarMenu::max_item_count(self : NavigationBarMenu) -> Int32 {
  let value = m_navigation_bar_menu__max_item_count.invoke_i32_0(self.0)
  value
}

///|
let m_navigation_bar_menu__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenu", b"<init>", b"(Landroid/content/Context;Ljava/lang/Class;IZ)V",
  false,
)

///|
/// signature: (Landroid/content/Context;Ljava/lang/Class<*>;IZ)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenu#NavigationBarMenu(android.content.Context,%20java.lang.Class,%20int,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaLang.IsClass] NavigationBarMenu::new(
  context : T0,
  view_class : T1,
  max_item_count : Int32,
  sub_menu_supported : Bool,
) -> NavigationBarMenu {
  let args = m_navigation_bar_menu__new.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_class.as_class().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, max_item_count)
  args.set_bool(3, sub_menu_supported)
  let made = m_navigation_bar_menu__new.invoke_new(args)
  m_navigation_bar_menu__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NavigationBarMenu::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NavigationBarMenu::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationBarMenu::cast(
  obj : T,
) -> NavigationBarMenu? {
  @JniRuntime.cast(obj.as_jobject())
}
