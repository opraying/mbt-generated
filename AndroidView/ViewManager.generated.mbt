/// Interface to let you add and remove child views to an Activity.
/// Docs: <https://developer.android.com/reference/android/view/ViewManager>
/// java: android.view.ViewManager
pub struct ViewManager(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewManager with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewManager with from_jobject(obj) {
  ViewManager(obj)
}

pub impl @JniRuntime.JavaObject for ViewManager with static_class_name() {
  Some(b"android/view/ViewManager")
}

pub impl Eq for ViewManager with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewManager with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewManager with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewManager with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewManager with Eq::{equal, not_equal}

pub extend ViewManager with Hash::{hash_combine, hash}

pub extend ViewManager with Show::{output, to_string}

pub impl @debug.Debug for ViewManager with to_repr(self) {
  @debug.Repr::opaque_("ViewManager", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewManager with @debug.Debug::{to_repr}

pub(open) trait IsViewManager {
  as_view_manager(Self) -> ViewManager
}

pub impl IsViewManager for ViewManager with as_view_manager(self) {
  self
}

pub extend ViewManager with IsViewManager::{as_view_manager}

pub impl @JavaLang.IsObject for ViewManager with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ViewManager with @JavaLang.IsObject::{as_object}

let m_view_manager__add_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/ViewManager", b"addView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V", false)
/// Assign the passed LayoutParams to the passed View and add the view to the window.
/// Docs: <https://developer.android.com/reference/android/view/ViewManager#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] ViewManager::add_view(self : ViewManager, view : T0, params : T1) -> Unit {
  let args = m_view_manager__add_view.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = params.as_view_group_layout_params().as_jobject()
  args.set_obj(1, held1)
  m_view_manager__add_view.invoke_void(self.0, args)
  m_view_manager__add_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_view_manager__remove_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/ViewManager", b"removeView", b"(Landroid/view/View;)V", false)
/// Docs: <https://developer.android.com/reference/android/view/ViewManager#removeView(android.view.View)>
pub fn[T : IsView] ViewManager::remove_view(self : ViewManager, view : T) -> Unit {
  m_view_manager__remove_view.invoke_void_obj(self.0, view.as_view().as_jobject())
}

let m_view_manager__update_view_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/ViewManager", b"updateViewLayout", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V", false)
/// Docs: <https://developer.android.com/reference/android/view/ViewManager#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] ViewManager::update_view_layout(self : ViewManager, view : T0, params : T1) -> Unit {
  let args = m_view_manager__update_view_layout.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = params.as_view_group_layout_params().as_jobject()
  args.set_obj(1, held1)
  m_view_manager__update_view_layout.invoke_void(self.0, args)
  m_view_manager__update_view_layout.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] ViewManager::cast(obj : T) -> ViewManager? {
  @JniRuntime.cast(obj.as_jobject())
}

