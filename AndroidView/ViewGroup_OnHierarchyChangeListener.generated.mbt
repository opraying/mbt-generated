///|
/// Interface definition for a callback to be invoked when the hierarchy within this view changed.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.OnHierarchyChangeListener>
/// java: android.view.ViewGroup$OnHierarchyChangeListener
pub struct ViewGroup_OnHierarchyChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewGroup_OnHierarchyChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewGroup_OnHierarchyChangeListener with fn from_jobject(
  obj,
) {
  ViewGroup_OnHierarchyChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewGroup_OnHierarchyChangeListener with fn static_class_name() {
  Some(b"android/view/ViewGroup$OnHierarchyChangeListener")
}

///|
pub impl Eq for ViewGroup_OnHierarchyChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewGroup_OnHierarchyChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewGroup_OnHierarchyChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewGroup_OnHierarchyChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewGroup_OnHierarchyChangeListener with Eq::{equal, not_equal}

///|
pub extend ViewGroup_OnHierarchyChangeListener with Hash::{hash_combine, hash}

///|
pub extend ViewGroup_OnHierarchyChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewGroup_OnHierarchyChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewGroup_OnHierarchyChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewGroup_OnHierarchyChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewGroup_OnHierarchyChangeListener {
  fn as_view_group_on_hierarchy_change_listener(Self) -> ViewGroup_OnHierarchyChangeListener
}

///|
pub impl IsViewGroup_OnHierarchyChangeListener for ViewGroup_OnHierarchyChangeListener with fn as_view_group_on_hierarchy_change_listener(
  self,
) {
  self
}

///|
pub extend ViewGroup_OnHierarchyChangeListener with IsViewGroup_OnHierarchyChangeListener::{
  as_view_group_on_hierarchy_change_listener,
}

///|
pub impl @JavaLang.IsObject for ViewGroup_OnHierarchyChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewGroup_OnHierarchyChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_group_on_hierarchy_change_listener__on_child_view_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$OnHierarchyChangeListener", b"onChildViewAdded", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Called when a new child is added to a parent view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.OnHierarchyChangeListener#onChildViewAdded(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewGroup_OnHierarchyChangeListener::on_child_view_added(
  self : ViewGroup_OnHierarchyChangeListener,
  parent : T0,
  child : T1,
) -> Unit {
  m_view_group_on_hierarchy_change_listener__on_child_view_added.invoke_void_obj_obj(
    self.0,
    parent.as_view().as_jobject(),
    child.as_view().as_jobject(),
  )
}

///|
let m_view_group_on_hierarchy_change_listener__on_child_view_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$OnHierarchyChangeListener", b"onChildViewRemoved", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Called when a child is removed from a parent view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.OnHierarchyChangeListener#onChildViewRemoved(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewGroup_OnHierarchyChangeListener::on_child_view_removed(
  self : ViewGroup_OnHierarchyChangeListener,
  parent : T0,
  child : T1,
) -> Unit {
  m_view_group_on_hierarchy_change_listener__on_child_view_removed.invoke_void_obj_obj(
    self.0,
    parent.as_view().as_jobject(),
    child.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewGroup_OnHierarchyChangeListener::cast(
  obj : T,
) -> ViewGroup_OnHierarchyChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewGroup$OnHierarchyChangeListener`.
pub fn ViewGroup_OnHierarchyChangeListener::implement(
  on_child_view_added? : (View?, View?) -> Unit raise?,
  on_child_view_removed? : (View?, View?) -> Unit raise?,
) -> ViewGroup_OnHierarchyChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewGroup$OnHierarchyChangeListener"],
    (__sig, __args) => {
      if __sig == "onChildViewAdded(Landroid/view/View;Landroid/view/View;)V" &&
        __args.length() >= 2 {
        match on_child_view_added {
          None => None
          Some(__cb) => {
            let __a0 : View? = match __args[0] {
              None => None
              Some(obj) => Some(View::from_jobject(obj))
            }
            let __a1 : View? = match __args[1] {
              None => None
              Some(obj) => Some(View::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V" &&
        __args.length() >= 2 {
        match on_child_view_removed {
          None => None
          Some(__cb) => {
            let __a0 : View? = match __args[0] {
              None => None
              Some(obj) => Some(View::from_jobject(obj))
            }
            let __a1 : View? = match __args[1] {
              None => None
              Some(obj) => Some(View::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else {
        None
      }
    },
  )
  ViewGroup_OnHierarchyChangeListener::from_jobject(__proxy)
}
