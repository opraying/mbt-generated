///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ViewTreeFullyDrawnReporterOwner>
/// java: androidx.activity.ViewTreeFullyDrawnReporterOwner
pub struct ViewTreeFullyDrawnReporterOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeFullyDrawnReporterOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeFullyDrawnReporterOwner with fn from_jobject(
  obj,
) {
  ViewTreeFullyDrawnReporterOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeFullyDrawnReporterOwner with fn static_class_name() {
  Some(b"androidx/activity/ViewTreeFullyDrawnReporterOwner")
}

///|
pub impl Eq for ViewTreeFullyDrawnReporterOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeFullyDrawnReporterOwner with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeFullyDrawnReporterOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeFullyDrawnReporterOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeFullyDrawnReporterOwner with Eq::{equal, not_equal}

///|
pub extend ViewTreeFullyDrawnReporterOwner with Hash::{hash_combine, hash}

///|
pub extend ViewTreeFullyDrawnReporterOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewTreeFullyDrawnReporterOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewTreeFullyDrawnReporterOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeFullyDrawnReporterOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeFullyDrawnReporterOwner {
  fn as_view_tree_fully_drawn_reporter_owner(Self) -> ViewTreeFullyDrawnReporterOwner
}

///|
pub impl IsViewTreeFullyDrawnReporterOwner for ViewTreeFullyDrawnReporterOwner with fn as_view_tree_fully_drawn_reporter_owner(
  self,
) {
  self
}

///|
pub extend ViewTreeFullyDrawnReporterOwner with IsViewTreeFullyDrawnReporterOwner::{
  as_view_tree_fully_drawn_reporter_owner,
}

///|
pub impl @JavaLang.IsObject for ViewTreeFullyDrawnReporterOwner with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeFullyDrawnReporterOwner with @JavaLang.IsObject::{as_object}

///|
let m_view_tree_fully_drawn_reporter_owner__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ViewTreeFullyDrawnReporterOwner", b"get", b"(Landroid/view/View;)Landroidx/activity/FullyDrawnReporterOwner;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ViewTreeFullyDrawnReporterOwner#get(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewTreeFullyDrawnReporterOwner::get(
  receiver : T,
) -> FullyDrawnReporterOwner? {
  let value = m_view_tree_fully_drawn_reporter_owner__get.invoke_static_obj_obj(
    receiver.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FullyDrawnReporterOwner::from_jobject(obj))
  }
}

///|
let m_view_tree_fully_drawn_reporter_owner__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ViewTreeFullyDrawnReporterOwner", b"set", b"(Landroid/view/View;Landroidx/activity/FullyDrawnReporterOwner;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ViewTreeFullyDrawnReporterOwner#set(android.view.View,%20androidx.activity.FullyDrawnReporterOwner)>
pub fn[T0 : @AndroidView.IsView, T1 : IsFullyDrawnReporterOwner] ViewTreeFullyDrawnReporterOwner::set(
  receiver : T0,
  fully_drawn_reporter_owner : T1,
) -> Unit {
  let args = m_view_tree_fully_drawn_reporter_owner__set.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = fully_drawn_reporter_owner
    .as_fully_drawn_reporter_owner()
    .as_jobject()
  args.set_obj(1, held1)
  m_view_tree_fully_drawn_reporter_owner__set.invoke_static_void(args)
  m_view_tree_fully_drawn_reporter_owner__set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeFullyDrawnReporterOwner::cast(
  obj : T,
) -> ViewTreeFullyDrawnReporterOwner? {
  @JniRuntime.cast(obj.as_jobject())
}
