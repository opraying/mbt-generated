/// java: androidx.appcompat.view.menu.MenuView$ItemView
/// shell: name only
pub struct MenuView_ItemView(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MenuView_ItemView with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MenuView_ItemView with from_jobject(obj) {
  MenuView_ItemView(obj)
}

pub impl @JniRuntime.JavaObject for MenuView_ItemView with static_class_name() {
  Some(b"androidx/appcompat/view/menu/MenuView$ItemView")
}

pub impl Eq for MenuView_ItemView with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MenuView_ItemView with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MenuView_ItemView with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MenuView_ItemView with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MenuView_ItemView with Eq::{equal, not_equal}

pub extend MenuView_ItemView with Hash::{hash_combine, hash}

pub extend MenuView_ItemView with Show::{output, to_string}

pub impl @debug.Debug for MenuView_ItemView with to_repr(self) {
  @debug.Repr::opaque_("MenuView_ItemView", @debug.Repr::literal(self.0.to_string()))
}

pub extend MenuView_ItemView with @debug.Debug::{to_repr}

pub(open) trait IsMenuView_ItemView {
  as_menu_view_item_view(Self) -> MenuView_ItemView
}

pub impl IsMenuView_ItemView for MenuView_ItemView with as_menu_view_item_view(self) {
  self
}

pub extend MenuView_ItemView with IsMenuView_ItemView::{as_menu_view_item_view}

