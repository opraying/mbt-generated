///|
/// `DragAndDropPermissions` controls the access permissions for the content URIs associated with a `DragEvent`.
/// Docs: <https://developer.android.com/reference/android/view/DragAndDropPermissions>
/// java: android.view.DragAndDropPermissions
pub struct DragAndDropPermissions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DragAndDropPermissions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DragAndDropPermissions with fn from_jobject(
  obj,
) {
  DragAndDropPermissions(obj)
}

///|
pub impl @JniRuntime.JavaObject for DragAndDropPermissions with fn static_class_name() {
  Some(b"android/view/DragAndDropPermissions")
}

///|
pub impl Eq for DragAndDropPermissions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DragAndDropPermissions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DragAndDropPermissions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DragAndDropPermissions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DragAndDropPermissions with Eq::{equal, not_equal}

///|
pub extend DragAndDropPermissions with Hash::{hash_combine, hash}

///|
pub extend DragAndDropPermissions with Show::{output, to_string}

///|
pub impl @debug.Debug for DragAndDropPermissions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DragAndDropPermissions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DragAndDropPermissions with @debug.Debug::{to_repr}

///|
pub(open) trait IsDragAndDropPermissions {
  fn as_drag_and_drop_permissions(Self) -> DragAndDropPermissions
}

///|
pub impl IsDragAndDropPermissions for DragAndDropPermissions with fn as_drag_and_drop_permissions(
  self,
) {
  self
}

///|
pub extend DragAndDropPermissions with IsDragAndDropPermissions::{
  as_drag_and_drop_permissions,
}

///|
pub impl @AndroidOs.IsParcelable for DragAndDropPermissions with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend DragAndDropPermissions with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for DragAndDropPermissions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DragAndDropPermissions with @JavaLang.IsObject::{as_object}

///|
let f_drag_and_drop_permissions__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/DragAndDropPermissions", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/DragAndDropPermissions;>;
/// Docs: <https://developer.android.com/reference/android/view/DragAndDropPermissions#CREATOR>
pub fn DragAndDropPermissions::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_drag_and_drop_permissions__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_drag_and_drop_permissions__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragAndDropPermissions", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/DragAndDropPermissions#describeContents()>
pub fn DragAndDropPermissions::describe_contents(
  self : DragAndDropPermissions,
) -> Int32 {
  let value = m_drag_and_drop_permissions__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drag_and_drop_permissions__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragAndDropPermissions", b"release", b"()V", false,
)

///|
/// Revoke permissions explicitly.
/// Docs: <https://developer.android.com/reference/android/view/DragAndDropPermissions#release()>
pub fn DragAndDropPermissions::release(self : DragAndDropPermissions) -> Unit {
  m_drag_and_drop_permissions__release.invoke_void_0(self.0)
}

///|
let m_drag_and_drop_permissions__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragAndDropPermissions", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/DragAndDropPermissions#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] DragAndDropPermissions::write_to_parcel(
  self : DragAndDropPermissions,
  destination : T,
  flags : Int32,
) -> Unit {
  m_drag_and_drop_permissions__write_to_parcel.invoke_void_obj_i32(
    self.0,
    destination.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DragAndDropPermissions::cast(
  obj : T,
) -> DragAndDropPermissions? {
  @JniRuntime.cast(obj.as_jobject())
}
