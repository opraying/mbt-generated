///|
/// Used for being notified when a group is collapsed
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.OnGroupCollapseListener>
/// java: android.widget.ExpandableListView$OnGroupCollapseListener
pub struct ExpandableListView_OnGroupCollapseListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnGroupCollapseListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnGroupCollapseListener with fn from_jobject(
  obj,
) {
  ExpandableListView_OnGroupCollapseListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnGroupCollapseListener with fn static_class_name() {
  Some(b"android/widget/ExpandableListView$OnGroupCollapseListener")
}

///|
pub impl Eq for ExpandableListView_OnGroupCollapseListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ExpandableListView_OnGroupCollapseListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExpandableListView_OnGroupCollapseListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExpandableListView_OnGroupCollapseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExpandableListView_OnGroupCollapseListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ExpandableListView_OnGroupCollapseListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ExpandableListView_OnGroupCollapseListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ExpandableListView_OnGroupCollapseListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExpandableListView_OnGroupCollapseListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExpandableListView_OnGroupCollapseListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsExpandableListView_OnGroupCollapseListener {
  fn as_expandable_list_view_on_group_collapse_listener(Self) -> ExpandableListView_OnGroupCollapseListener
}

///|
pub impl IsExpandableListView_OnGroupCollapseListener for ExpandableListView_OnGroupCollapseListener with fn as_expandable_list_view_on_group_collapse_listener(
  self,
) {
  self
}

///|
pub extend ExpandableListView_OnGroupCollapseListener with IsExpandableListView_OnGroupCollapseListener::{
  as_expandable_list_view_on_group_collapse_listener,
}

///|
pub impl @JavaLang.IsObject for ExpandableListView_OnGroupCollapseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExpandableListView_OnGroupCollapseListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_expandable_list_view_on_group_collapse_listener__on_group_collapse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView$OnGroupCollapseListener", b"onGroupCollapse",
  b"(I)V", false,
)

///|
/// Callback method to be invoked when a group in this expandable list has been collapsed.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.OnGroupCollapseListener#onGroupCollapse(int)>
pub fn ExpandableListView_OnGroupCollapseListener::on_group_collapse(
  self : ExpandableListView_OnGroupCollapseListener,
  group_position : Int32,
) -> Unit {
  m_expandable_list_view_on_group_collapse_listener__on_group_collapse.invoke_void_i32(
    self.0,
    group_position,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ExpandableListView_OnGroupCollapseListener::cast(
  obj : T,
) -> ExpandableListView_OnGroupCollapseListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.ExpandableListView$OnGroupCollapseListener.onGroupCollapse`.
pub fn ExpandableListView_OnGroupCollapseListener::implement(
  on_group_collapse : (Int32) -> Unit raise?,
) -> ExpandableListView_OnGroupCollapseListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/ExpandableListView$OnGroupCollapseListener"],
    (__sig, __args) => {
      if __sig == "onGroupCollapse(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_group_collapse(__a0)
        None
      } else {
        None
      }
    },
  )
  ExpandableListView_OnGroupCollapseListener::from_jobject(__proxy)
}
