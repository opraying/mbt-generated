/// java: androidx.appcompat.view.menu.ListMenuPresenter
/// shell: name only
pub struct ListMenuPresenter(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ListMenuPresenter with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ListMenuPresenter with from_jobject(obj) {
  ListMenuPresenter(obj)
}

pub impl @JniRuntime.JavaObject for ListMenuPresenter with static_class_name() {
  Some(b"androidx/appcompat/view/menu/ListMenuPresenter")
}

pub impl Eq for ListMenuPresenter with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ListMenuPresenter with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ListMenuPresenter with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ListMenuPresenter with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ListMenuPresenter with Eq::{equal, not_equal}

pub extend ListMenuPresenter with Hash::{hash_combine, hash}

pub extend ListMenuPresenter with Show::{output, to_string}

pub impl @debug.Debug for ListMenuPresenter with to_repr(self) {
  @debug.Repr::opaque_("ListMenuPresenter", @debug.Repr::literal(self.0.to_string()))
}

pub extend ListMenuPresenter with @debug.Debug::{to_repr}

pub(open) trait IsListMenuPresenter {
  as_list_menu_presenter(Self) -> ListMenuPresenter
}

pub impl IsListMenuPresenter for ListMenuPresenter with as_list_menu_presenter(self) {
  self
}

pub extend ListMenuPresenter with IsListMenuPresenter::{as_list_menu_presenter}

pub impl IsMenuPresenter for ListMenuPresenter with as_menu_presenter(self) {
  MenuPresenter::from_jobject(self.0)
}

pub extend ListMenuPresenter with IsMenuPresenter::{as_menu_presenter}

