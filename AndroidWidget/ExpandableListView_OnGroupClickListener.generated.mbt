///|
/// Interface definition for a callback to be invoked when a group in this expandable list has been clicked.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.OnGroupClickListener>
/// java: android.widget.ExpandableListView$OnGroupClickListener
pub struct ExpandableListView_OnGroupClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnGroupClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnGroupClickListener with fn from_jobject(
  obj,
) {
  ExpandableListView_OnGroupClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnGroupClickListener with fn static_class_name() {
  Some(b"android/widget/ExpandableListView$OnGroupClickListener")
}

///|
pub impl Eq for ExpandableListView_OnGroupClickListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ExpandableListView_OnGroupClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExpandableListView_OnGroupClickListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExpandableListView_OnGroupClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExpandableListView_OnGroupClickListener with Eq::{equal, not_equal}

///|
pub extend ExpandableListView_OnGroupClickListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ExpandableListView_OnGroupClickListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ExpandableListView_OnGroupClickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExpandableListView_OnGroupClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExpandableListView_OnGroupClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsExpandableListView_OnGroupClickListener {
  fn as_expandable_list_view_on_group_click_listener(Self) -> ExpandableListView_OnGroupClickListener
}

///|
pub impl IsExpandableListView_OnGroupClickListener for ExpandableListView_OnGroupClickListener with fn as_expandable_list_view_on_group_click_listener(
  self,
) {
  self
}

///|
pub extend ExpandableListView_OnGroupClickListener with IsExpandableListView_OnGroupClickListener::{
  as_expandable_list_view_on_group_click_listener,
}

///|
pub impl @JavaLang.IsObject for ExpandableListView_OnGroupClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExpandableListView_OnGroupClickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_expandable_list_view_on_group_click_listener__on_group_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView$OnGroupClickListener", b"onGroupClick", b"(Landroid/widget/ExpandableListView;Landroid/view/View;IJ)Z",
  false,
)

///|
/// Callback method to be invoked when a group in this expandable list has been clicked.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.OnGroupClickListener#onGroupClick(android.widget.ExpandableListView,%20android.view.View,%20int,%20long)>
pub fn[T0 : IsExpandableListView, T1 : @AndroidView.IsView] ExpandableListView_OnGroupClickListener::on_group_click(
  self : ExpandableListView_OnGroupClickListener,
  parent : T0,
  v : T1,
  group_position : Int32,
  id : Int64,
) -> Bool {
  let args = m_expandable_list_view_on_group_click_listener__on_group_click.borrow_args(
    4,
  )
  let held0 = parent.as_expandable_list_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, group_position)
  args.set_i64(3, id)
  let value = m_expandable_list_view_on_group_click_listener__on_group_click.invoke_bool(
    self.0,
    args,
  )
  m_expandable_list_view_on_group_click_listener__on_group_click.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ExpandableListView_OnGroupClickListener::cast(
  obj : T,
) -> ExpandableListView_OnGroupClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.ExpandableListView$OnGroupClickListener.onGroupClick`.
pub fn ExpandableListView_OnGroupClickListener::implement(
  on_group_click : (ExpandableListView?, @AndroidView.View?, Int32, Int64) -> Bool raise?,
) -> ExpandableListView_OnGroupClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/ExpandableListView$OnGroupClickListener"],
    (__sig, __args) => {
      if __sig ==
        "onGroupClick(Landroid/widget/ExpandableListView;Landroid/view/View;IJ)Z" &&
        __args.length() >= 4 {
        let __a0 : ExpandableListView? = match __args[0] {
          None => None
          Some(obj) => Some(ExpandableListView::from_jobject(obj))
        }
        let __a1 : @AndroidView.View? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_long(__args[3])
        Some(@JniRuntime.box_bool(on_group_click(__a0, __a1, __a2, __a3)))
      } else {
        None
      }
    },
  )
  ExpandableListView_OnGroupClickListener::from_jobject(__proxy)
}
