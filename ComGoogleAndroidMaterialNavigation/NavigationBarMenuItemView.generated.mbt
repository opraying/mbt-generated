/// Interface for views that represent the Navigation Bar menu items.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuItemView>
/// java: com.google.android.material.navigation.NavigationBarMenuItemView
pub struct NavigationBarMenuItemView(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for NavigationBarMenuItemView with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for NavigationBarMenuItemView with from_jobject(obj) {
  NavigationBarMenuItemView(obj)
}

pub impl @JniRuntime.JavaObject for NavigationBarMenuItemView with static_class_name() {
  Some(b"com/google/android/material/navigation/NavigationBarMenuItemView")
}

pub impl Eq for NavigationBarMenuItemView with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for NavigationBarMenuItemView with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for NavigationBarMenuItemView with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend NavigationBarMenuItemView with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend NavigationBarMenuItemView with Eq::{equal, not_equal}

pub extend NavigationBarMenuItemView with Hash::{hash_combine, hash}

pub extend NavigationBarMenuItemView with Show::{output, to_string}

pub impl @debug.Debug for NavigationBarMenuItemView with to_repr(self) {
  @debug.Repr::opaque_("NavigationBarMenuItemView", @debug.Repr::literal(self.0.to_string()))
}

pub extend NavigationBarMenuItemView with @debug.Debug::{to_repr}

pub(open) trait IsNavigationBarMenuItemView {
  as_navigation_bar_menu_item_view(Self) -> NavigationBarMenuItemView
}

pub impl IsNavigationBarMenuItemView for NavigationBarMenuItemView with as_navigation_bar_menu_item_view(self) {
  self
}

pub extend NavigationBarMenuItemView with IsNavigationBarMenuItemView::{as_navigation_bar_menu_item_view}

pub impl @AndroidxAppcompatViewMenu.IsMenuView_ItemView for NavigationBarMenuItemView with as_menu_view_item_view(self) {
  @AndroidxAppcompatViewMenu.MenuView_ItemView::from_jobject(self.0)
}

pub extend NavigationBarMenuItemView with @AndroidxAppcompatViewMenu.IsMenuView_ItemView::{as_menu_view_item_view}

pub impl @JavaLang.IsObject for NavigationBarMenuItemView with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend NavigationBarMenuItemView with @JavaLang.IsObject::{as_object}

let m_navigation_bar_menu_item_view__is_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/google/android/material/navigation/NavigationBarMenuItemView", b"isExpanded", b"()Z", false)
/// Whether or not the item's bar expanded state is expanded.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuItemView#isExpanded()>
pub fn NavigationBarMenuItemView::is_expanded(self : NavigationBarMenuItemView) -> Bool {
  let value = m_navigation_bar_menu_item_view__is_expanded.invoke_bool_0(self.0)
  value
}

let m_navigation_bar_menu_item_view__is_only_visible_when_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/google/android/material/navigation/NavigationBarMenuItemView", b"isOnlyVisibleWhenExpanded", b"()Z", false)
/// Whether or not to only show the item when expanded.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuItemView#isOnlyVisibleWhenExpanded()>
pub fn NavigationBarMenuItemView::is_only_visible_when_expanded(self : NavigationBarMenuItemView) -> Bool {
  let value = m_navigation_bar_menu_item_view__is_only_visible_when_expanded.invoke_bool_0(self.0)
  value
}

let m_navigation_bar_menu_item_view__set_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/google/android/material/navigation/NavigationBarMenuItemView", b"setExpanded", b"(Z)V", false)
/// Update the bar expanded state in item.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuItemView#setExpanded(boolean)>
pub fn NavigationBarMenuItemView::set_expanded(self : NavigationBarMenuItemView, expanded : Bool) -> Unit {
  m_navigation_bar_menu_item_view__set_expanded.invoke_void_bool(self.0, expanded)
}

let m_navigation_bar_menu_item_view__set_only_show_when_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/google/android/material/navigation/NavigationBarMenuItemView", b"setOnlyShowWhenExpanded", b"(Z)V", false)
/// Set whether or not to only show the item when expanded.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuItemView#setOnlyShowWhenExpanded(boolean)>
pub fn NavigationBarMenuItemView::set_only_show_when_expanded(self : NavigationBarMenuItemView, only_show_when_expanded : Bool) -> Unit {
  m_navigation_bar_menu_item_view__set_only_show_when_expanded.invoke_void_bool(self.0, only_show_when_expanded)
}

pub fn[T : @JniRuntime.JavaObject] NavigationBarMenuItemView::cast(obj : T) -> NavigationBarMenuItemView? {
  @JniRuntime.cast(obj.as_jobject())
}

