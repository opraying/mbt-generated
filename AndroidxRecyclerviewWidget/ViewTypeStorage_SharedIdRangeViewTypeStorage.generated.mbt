///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ViewTypeStorage.SharedIdRangeViewTypeStorage>
/// java: androidx.recyclerview.widget.ViewTypeStorage$SharedIdRangeViewTypeStorage
pub struct ViewTypeStorage_SharedIdRangeViewTypeStorage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTypeStorage_SharedIdRangeViewTypeStorage with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTypeStorage_SharedIdRangeViewTypeStorage with fn from_jobject(
  obj,
) {
  ViewTypeStorage_SharedIdRangeViewTypeStorage(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTypeStorage_SharedIdRangeViewTypeStorage with fn static_class_name() {
  Some(
    b"androidx/recyclerview/widget/ViewTypeStorage$SharedIdRangeViewTypeStorage",
  )
}

///|
pub impl Eq for ViewTypeStorage_SharedIdRangeViewTypeStorage with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTypeStorage_SharedIdRangeViewTypeStorage with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTypeStorage_SharedIdRangeViewTypeStorage with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTypeStorage_SharedIdRangeViewTypeStorage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTypeStorage_SharedIdRangeViewTypeStorage with Eq::{
  equal,
  not_equal,
}

///|
pub extend ViewTypeStorage_SharedIdRangeViewTypeStorage with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewTypeStorage_SharedIdRangeViewTypeStorage with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewTypeStorage_SharedIdRangeViewTypeStorage with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTypeStorage_SharedIdRangeViewTypeStorage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTypeStorage_SharedIdRangeViewTypeStorage with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsViewTypeStorage_SharedIdRangeViewTypeStorage {
  fn as_view_type_storage_shared_id_range_view_type_storage(Self) -> ViewTypeStorage_SharedIdRangeViewTypeStorage
}

///|
pub impl IsViewTypeStorage_SharedIdRangeViewTypeStorage for ViewTypeStorage_SharedIdRangeViewTypeStorage with fn as_view_type_storage_shared_id_range_view_type_storage(
  self,
) {
  self
}

///|
pub extend ViewTypeStorage_SharedIdRangeViewTypeStorage with IsViewTypeStorage_SharedIdRangeViewTypeStorage::{
  as_view_type_storage_shared_id_range_view_type_storage,
}

///|
pub impl @JavaLang.IsObject for ViewTypeStorage_SharedIdRangeViewTypeStorage with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTypeStorage_SharedIdRangeViewTypeStorage with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_type_storage_shared_id_range_view_type_storage__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ViewTypeStorage$SharedIdRangeViewTypeStorage", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ViewTypeStorage.SharedIdRangeViewTypeStorage#SharedIdRangeViewTypeStorage()>
pub fn ViewTypeStorage_SharedIdRangeViewTypeStorage::new() -> ViewTypeStorage_SharedIdRangeViewTypeStorage {
  let made = m_view_type_storage_shared_id_range_view_type_storage__new.invoke_new_0()
  match made {
    Some(obj) => ViewTypeStorage_SharedIdRangeViewTypeStorage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewTypeStorage_SharedIdRangeViewTypeStorage::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTypeStorage_SharedIdRangeViewTypeStorage::cast(
  obj : T,
) -> ViewTypeStorage_SharedIdRangeViewTypeStorage? {
  @JniRuntime.cast(obj.as_jobject())
}
