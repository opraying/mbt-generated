///|
/// Used for being notified when a group is expanded
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.OnGroupExpandListener>
/// java: android.widget.ExpandableListView$OnGroupExpandListener
pub struct ExpandableListView_OnGroupExpandListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnGroupExpandListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnGroupExpandListener with fn from_jobject(
  obj,
) {
  ExpandableListView_OnGroupExpandListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnGroupExpandListener with fn static_class_name() {
  Some(b"android/widget/ExpandableListView$OnGroupExpandListener")
}

///|
pub impl Eq for ExpandableListView_OnGroupExpandListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ExpandableListView_OnGroupExpandListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExpandableListView_OnGroupExpandListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExpandableListView_OnGroupExpandListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExpandableListView_OnGroupExpandListener with Eq::{equal, not_equal}

///|
pub extend ExpandableListView_OnGroupExpandListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ExpandableListView_OnGroupExpandListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ExpandableListView_OnGroupExpandListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExpandableListView_OnGroupExpandListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExpandableListView_OnGroupExpandListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsExpandableListView_OnGroupExpandListener {
  fn as_expandable_list_view_on_group_expand_listener(Self) -> ExpandableListView_OnGroupExpandListener
}

///|
pub impl IsExpandableListView_OnGroupExpandListener for ExpandableListView_OnGroupExpandListener with fn as_expandable_list_view_on_group_expand_listener(
  self,
) {
  self
}

///|
pub extend ExpandableListView_OnGroupExpandListener with IsExpandableListView_OnGroupExpandListener::{
  as_expandable_list_view_on_group_expand_listener,
}

///|
pub impl @JavaLang.IsObject for ExpandableListView_OnGroupExpandListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExpandableListView_OnGroupExpandListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_expandable_list_view_on_group_expand_listener__on_group_expand : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView$OnGroupExpandListener", b"onGroupExpand", b"(I)V",
  false,
)

///|
/// Callback method to be invoked when a group in this expandable list has been expanded.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.OnGroupExpandListener#onGroupExpand(int)>
pub fn ExpandableListView_OnGroupExpandListener::on_group_expand(
  self : ExpandableListView_OnGroupExpandListener,
  group_position : Int32,
) -> Unit {
  m_expandable_list_view_on_group_expand_listener__on_group_expand.invoke_void_i32(
    self.0,
    group_position,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ExpandableListView_OnGroupExpandListener::cast(
  obj : T,
) -> ExpandableListView_OnGroupExpandListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.ExpandableListView$OnGroupExpandListener.onGroupExpand`.
pub fn ExpandableListView_OnGroupExpandListener::implement(
  on_group_expand : (Int32) -> Unit raise?,
) -> ExpandableListView_OnGroupExpandListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/ExpandableListView$OnGroupExpandListener"],
    (__sig, __args) => {
      if __sig == "onGroupExpand(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_group_expand(__a0)
        None
      } else {
        None
      }
    },
  )
  ExpandableListView_OnGroupExpandListener::from_jobject(__proxy)
}
