/// Interface definition for a callback to be invoked when the hierarchy within this view changed.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.OnHierarchyChangeListener>
/// java: android.view.ViewGroup$OnHierarchyChangeListener
pub struct ViewGroup_OnHierarchyChangeListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewGroup_OnHierarchyChangeListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewGroup_OnHierarchyChangeListener with from_jobject(obj) {
  ViewGroup_OnHierarchyChangeListener(obj)
}

pub impl @JniRuntime.JavaObject for ViewGroup_OnHierarchyChangeListener with static_class_name() {
  Some(b"android/view/ViewGroup$OnHierarchyChangeListener")
}

pub impl Eq for ViewGroup_OnHierarchyChangeListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewGroup_OnHierarchyChangeListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewGroup_OnHierarchyChangeListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewGroup_OnHierarchyChangeListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewGroup_OnHierarchyChangeListener with Eq::{equal, not_equal}

pub extend ViewGroup_OnHierarchyChangeListener with Hash::{hash_combine, hash}

pub extend ViewGroup_OnHierarchyChangeListener with Show::{output, to_string}

pub impl @debug.Debug for ViewGroup_OnHierarchyChangeListener with to_repr(self) {
  @debug.Repr::opaque_("ViewGroup_OnHierarchyChangeListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewGroup_OnHierarchyChangeListener with @debug.Debug::{to_repr}

pub(open) trait IsViewGroup_OnHierarchyChangeListener {
  as_view_group_on_hierarchy_change_listener(Self) -> ViewGroup_OnHierarchyChangeListener
}

pub impl IsViewGroup_OnHierarchyChangeListener for ViewGroup_OnHierarchyChangeListener with as_view_group_on_hierarchy_change_listener(self) {
  self
}

pub extend ViewGroup_OnHierarchyChangeListener with IsViewGroup_OnHierarchyChangeListener::{as_view_group_on_hierarchy_change_listener}

pub impl @JavaLang.IsObject for ViewGroup_OnHierarchyChangeListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ViewGroup_OnHierarchyChangeListener with @JavaLang.IsObject::{as_object}

let m_view_group_on_hierarchy_change_listener__on_child_view_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/ViewGroup$OnHierarchyChangeListener", b"onChildViewAdded", b"(Landroid/view/View;Landroid/view/View;)V", false)
/// Called when a new child is added to a parent view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.OnHierarchyChangeListener#onChildViewAdded(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewGroup_OnHierarchyChangeListener::on_child_view_added(self : ViewGroup_OnHierarchyChangeListener, parent : T0, child : T1) -> Unit {
  let args = m_view_group_on_hierarchy_change_listener__on_child_view_added.borrow_args(2)
  let held0 = parent.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  m_view_group_on_hierarchy_change_listener__on_child_view_added.invoke_void(self.0, args)
  m_view_group_on_hierarchy_change_listener__on_child_view_added.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_view_group_on_hierarchy_change_listener__on_child_view_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/ViewGroup$OnHierarchyChangeListener", b"onChildViewRemoved", b"(Landroid/view/View;Landroid/view/View;)V", false)
/// Called when a child is removed from a parent view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.OnHierarchyChangeListener#onChildViewRemoved(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewGroup_OnHierarchyChangeListener::on_child_view_removed(self : ViewGroup_OnHierarchyChangeListener, parent : T0, child : T1) -> Unit {
  let args = m_view_group_on_hierarchy_change_listener__on_child_view_removed.borrow_args(2)
  let held0 = parent.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  m_view_group_on_hierarchy_change_listener__on_child_view_removed.invoke_void(self.0, args)
  m_view_group_on_hierarchy_change_listener__on_child_view_removed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] ViewGroup_OnHierarchyChangeListener::cast(obj : T) -> ViewGroup_OnHierarchyChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

