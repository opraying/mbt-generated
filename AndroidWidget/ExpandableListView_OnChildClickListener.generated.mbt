///|
/// Interface definition for a callback to be invoked when a child in this expandable list has been clicked.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.OnChildClickListener>
/// java: android.widget.ExpandableListView$OnChildClickListener
pub struct ExpandableListView_OnChildClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnChildClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnChildClickListener with fn from_jobject(
  obj,
) {
  ExpandableListView_OnChildClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView_OnChildClickListener with fn static_class_name() {
  Some(b"android/widget/ExpandableListView$OnChildClickListener")
}

///|
pub impl Eq for ExpandableListView_OnChildClickListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ExpandableListView_OnChildClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExpandableListView_OnChildClickListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExpandableListView_OnChildClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExpandableListView_OnChildClickListener with Eq::{equal, not_equal}

///|
pub extend ExpandableListView_OnChildClickListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ExpandableListView_OnChildClickListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ExpandableListView_OnChildClickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExpandableListView_OnChildClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExpandableListView_OnChildClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsExpandableListView_OnChildClickListener {
  fn as_expandable_list_view_on_child_click_listener(Self) -> ExpandableListView_OnChildClickListener
}

///|
pub impl IsExpandableListView_OnChildClickListener for ExpandableListView_OnChildClickListener with fn as_expandable_list_view_on_child_click_listener(
  self,
) {
  self
}

///|
pub extend ExpandableListView_OnChildClickListener with IsExpandableListView_OnChildClickListener::{
  as_expandable_list_view_on_child_click_listener,
}

///|
pub impl @JavaLang.IsObject for ExpandableListView_OnChildClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExpandableListView_OnChildClickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_expandable_list_view_on_child_click_listener__on_child_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView$OnChildClickListener", b"onChildClick", b"(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z",
  false,
)

///|
/// Callback method to be invoked when a child in this expandable list has been clicked.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView.OnChildClickListener#onChildClick(android.widget.ExpandableListView,%20android.view.View,%20int,%20int,%20long)>
pub fn[T0 : IsExpandableListView, T1 : @AndroidView.IsView] ExpandableListView_OnChildClickListener::on_child_click(
  self : ExpandableListView_OnChildClickListener,
  parent : T0,
  v : T1,
  group_position : Int32,
  child_position : Int32,
  id : Int64,
) -> Bool {
  let args = m_expandable_list_view_on_child_click_listener__on_child_click.borrow_args(
    5,
  )
  let held0 = parent.as_expandable_list_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, group_position)
  args.set_i32(3, child_position)
  args.set_i64(4, id)
  let value = m_expandable_list_view_on_child_click_listener__on_child_click.invoke_bool(
    self.0,
    args,
  )
  m_expandable_list_view_on_child_click_listener__on_child_click.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ExpandableListView_OnChildClickListener::cast(
  obj : T,
) -> ExpandableListView_OnChildClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.ExpandableListView$OnChildClickListener.onChildClick`.
pub fn ExpandableListView_OnChildClickListener::implement(
  on_child_click : (
    ExpandableListView?,
    @AndroidView.View?,
    Int32,
    Int32,
    Int64,
  ) -> Bool raise?,
) -> ExpandableListView_OnChildClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/ExpandableListView$OnChildClickListener"],
    (__sig, __args) => {
      if __sig ==
        "onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z" &&
        __args.length() >= 5 {
        let __a0 : ExpandableListView? = match __args[0] {
          None => None
          Some(obj) => Some(ExpandableListView::from_jobject(obj))
        }
        let __a1 : @AndroidView.View? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_int(__args[3])
        let __a4 = @JniRuntime.unbox_long(__args[4])
        Some(@JniRuntime.box_bool(on_child_click(__a0, __a1, __a2, __a3, __a4)))
      } else {
        None
      }
    },
  )
  ExpandableListView_OnChildClickListener::from_jobject(__proxy)
}
