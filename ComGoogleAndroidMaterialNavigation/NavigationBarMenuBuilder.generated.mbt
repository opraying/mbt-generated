///|
/// Wrapper class for `MenuBuilder` that adds methods to support submenus as a part of the menu.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuBuilder>
/// java: com.google.android.material.navigation.NavigationBarMenuBuilder
pub struct NavigationBarMenuBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationBarMenuBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarMenuBuilder with fn from_jobject(
  obj,
) {
  NavigationBarMenuBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarMenuBuilder with fn static_class_name() {
  Some(b"com/google/android/material/navigation/NavigationBarMenuBuilder")
}

///|
pub impl Eq for NavigationBarMenuBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationBarMenuBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationBarMenuBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationBarMenuBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationBarMenuBuilder with Eq::{equal, not_equal}

///|
pub extend NavigationBarMenuBuilder with Hash::{hash_combine, hash}

///|
pub extend NavigationBarMenuBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationBarMenuBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationBarMenuBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationBarMenuBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationBarMenuBuilder {
  fn as_navigation_bar_menu_builder(Self) -> NavigationBarMenuBuilder
}

///|
pub impl IsNavigationBarMenuBuilder for NavigationBarMenuBuilder with fn as_navigation_bar_menu_builder(
  self,
) {
  self
}

///|
pub extend NavigationBarMenuBuilder with IsNavigationBarMenuBuilder::{
  as_navigation_bar_menu_builder,
}

///|
pub impl @JavaLang.IsObject for NavigationBarMenuBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationBarMenuBuilder with @JavaLang.IsObject::{as_object}

///|
let m_navigation_bar_menu_builder__content_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuBuilder", b"getContentItemCount",
  b"()I", false,
)

///|
/// Returns number of content (non-subheader) items in the menu.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuBuilder#getContentItemCount()>
pub fn NavigationBarMenuBuilder::content_item_count(
  self : NavigationBarMenuBuilder,
) -> Int32 {
  let value = m_navigation_bar_menu_builder__content_item_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_navigation_bar_menu_builder__get_item_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuBuilder", b"getItemAt",
  b"(I)Landroid/view/MenuItem;", false,
)

///|
/// Returns the item at the position i.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuBuilder#getItemAt(int)>
pub fn NavigationBarMenuBuilder::get_item_at(
  self : NavigationBarMenuBuilder,
  i : Int32,
) -> @AndroidView.MenuItem {
  let value = m_navigation_bar_menu_builder__get_item_at.invoke_obj_i32(
    self.0,
    i,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
  }
}

///|
let m_navigation_bar_menu_builder__perform_item_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuBuilder", b"performItemAction",
  b"(Landroid/view/MenuItem;Landroidx/appcompat/view/menu/MenuPresenter;I)Z", false,
)

///|
/// Calls the underlying `MenuBuilder#performItemAction(MenuItem, MenuPresenter, int)`
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuBuilder#performItemAction(android.view.MenuItem,%20androidx.appcompat.view.menu.MenuPresenter,%20int)>
pub fn[
  T0 : @AndroidView.IsMenuItem,
  T1 : @AndroidxAppcompatViewMenu.IsMenuPresenter,
] NavigationBarMenuBuilder::perform_item_action(
  self : NavigationBarMenuBuilder,
  item : T0,
  presenter : T1,
  flags : Int32,
) -> Bool {
  let args = m_navigation_bar_menu_builder__perform_item_action.borrow_args(3)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  let held1 = presenter.as_menu_presenter().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_navigation_bar_menu_builder__perform_item_action.invoke_bool(
    self.0,
    args,
  )
  m_navigation_bar_menu_builder__perform_item_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_navigation_bar_menu_builder__refresh_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuBuilder", b"refreshItems",
  b"()V", false,
)

///|
/// Refresh the items to match the current state of the underlying `MenuBuilder`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuBuilder#refreshItems()>
pub fn NavigationBarMenuBuilder::refresh_items(
  self : NavigationBarMenuBuilder,
) -> Unit {
  m_navigation_bar_menu_builder__refresh_items.invoke_void_0(self.0)
}

///|
let m_navigation_bar_menu_builder__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuBuilder", b"size", b"()I",
  false,
)

///|
/// Returns total number of items in the menu, including submenus, submenu items, and dividers.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuBuilder#size()>
pub fn NavigationBarMenuBuilder::size(self : NavigationBarMenuBuilder) -> Int32 {
  let value = m_navigation_bar_menu_builder__size.invoke_i32_0(self.0)
  value
}

///|
let m_navigation_bar_menu_builder__visible_content_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuBuilder", b"getVisibleContentItemCount",
  b"()I", false,
)

///|
/// Returns number of visible content (non-subheader) items in the menu.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuBuilder#getVisibleContentItemCount()>
pub fn NavigationBarMenuBuilder::visible_content_item_count(
  self : NavigationBarMenuBuilder,
) -> Int32 {
  let value = m_navigation_bar_menu_builder__visible_content_item_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_navigation_bar_menu_builder__visible_main_content_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuBuilder", b"getVisibleMainContentItemCount",
  b"()I", false,
)

///|
/// Returns number of visible main items in the menu, which correspond to any content items that are not under a subheader.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuBuilder#getVisibleMainContentItemCount()>
pub fn NavigationBarMenuBuilder::visible_main_content_item_count(
  self : NavigationBarMenuBuilder,
) -> Int32 {
  let value = m_navigation_bar_menu_builder__visible_main_content_item_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationBarMenuBuilder::cast(
  obj : T,
) -> NavigationBarMenuBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
