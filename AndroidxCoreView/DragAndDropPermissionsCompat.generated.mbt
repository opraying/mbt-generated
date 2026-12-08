///|
/// Helper for accessing features in `DragAndDropPermissions` a backwards compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragAndDropPermissionsCompat>
/// java: androidx.core.view.DragAndDropPermissionsCompat
pub struct DragAndDropPermissionsCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DragAndDropPermissionsCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DragAndDropPermissionsCompat with fn from_jobject(
  obj,
) {
  DragAndDropPermissionsCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DragAndDropPermissionsCompat with fn static_class_name() {
  Some(b"androidx/core/view/DragAndDropPermissionsCompat")
}

///|
pub impl Eq for DragAndDropPermissionsCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DragAndDropPermissionsCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DragAndDropPermissionsCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DragAndDropPermissionsCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DragAndDropPermissionsCompat with Eq::{equal, not_equal}

///|
pub extend DragAndDropPermissionsCompat with Hash::{hash_combine, hash}

///|
pub extend DragAndDropPermissionsCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for DragAndDropPermissionsCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DragAndDropPermissionsCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DragAndDropPermissionsCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDragAndDropPermissionsCompat {
  fn as_drag_and_drop_permissions_compat(Self) -> DragAndDropPermissionsCompat
}

///|
pub impl IsDragAndDropPermissionsCompat for DragAndDropPermissionsCompat with fn as_drag_and_drop_permissions_compat(
  self,
) {
  self
}

///|
pub extend DragAndDropPermissionsCompat with IsDragAndDropPermissionsCompat::{
  as_drag_and_drop_permissions_compat,
}

///|
pub impl @JavaLang.IsObject for DragAndDropPermissionsCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DragAndDropPermissionsCompat with @JavaLang.IsObject::{as_object}

///|
let m_drag_and_drop_permissions_compat__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DragAndDropPermissionsCompat", b"release", b"()V", false,
)

///|
/// Revoke the permission grant explicitly.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragAndDropPermissionsCompat#release()>
pub fn DragAndDropPermissionsCompat::release(
  self : DragAndDropPermissionsCompat,
) -> Unit {
  m_drag_and_drop_permissions_compat__release.invoke_void_0(self.0)
}

///|
let m_drag_and_drop_permissions_compat__request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DragAndDropPermissionsCompat", b"request", b"(Landroid/app/Activity;Landroid/view/DragEvent;)Landroidx/core/view/DragAndDropPermissionsCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/DragAndDropPermissionsCompat#request(android.app.Activity,%20android.view.DragEvent)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidView.IsDragEvent] DragAndDropPermissionsCompat::request(
  activity : T0,
  drag_event : T1,
) -> DragAndDropPermissionsCompat? {
  let args = m_drag_and_drop_permissions_compat__request.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = drag_event.as_drag_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_drag_and_drop_permissions_compat__request.invoke_static_obj(
    args,
  )
  m_drag_and_drop_permissions_compat__request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DragAndDropPermissionsCompat::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DragAndDropPermissionsCompat::cast(
  obj : T,
) -> DragAndDropPermissionsCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
