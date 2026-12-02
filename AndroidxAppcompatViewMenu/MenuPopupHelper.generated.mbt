/// java: androidx.appcompat.view.menu.MenuPopupHelper
/// shell: name only
pub struct MenuPopupHelper(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MenuPopupHelper with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MenuPopupHelper with from_jobject(obj) {
  MenuPopupHelper(obj)
}

pub impl @JniRuntime.JavaObject for MenuPopupHelper with static_class_name() {
  Some(b"androidx/appcompat/view/menu/MenuPopupHelper")
}

pub impl Eq for MenuPopupHelper with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MenuPopupHelper with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MenuPopupHelper with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MenuPopupHelper with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MenuPopupHelper with Eq::{equal, not_equal}

pub extend MenuPopupHelper with Hash::{hash_combine, hash}

pub extend MenuPopupHelper with Show::{output, to_string}

pub impl @debug.Debug for MenuPopupHelper with to_repr(self) {
  @debug.Repr::opaque_("MenuPopupHelper", @debug.Repr::literal(self.0.to_string()))
}

pub extend MenuPopupHelper with @debug.Debug::{to_repr}

pub(open) trait IsMenuPopupHelper {
  as_menu_popup_helper(Self) -> MenuPopupHelper
}

pub impl IsMenuPopupHelper for MenuPopupHelper with as_menu_popup_helper(self) {
  self
}

pub extend MenuPopupHelper with IsMenuPopupHelper::{as_menu_popup_helper}

pub impl IsMenuHelper for MenuPopupHelper with as_menu_helper(self) {
  MenuHelper::from_jobject(self.0)
}

pub extend MenuPopupHelper with IsMenuHelper::{as_menu_helper}

