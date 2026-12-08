///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ViewTypeStorage.IsolatedViewTypeStorage>
/// java: androidx.recyclerview.widget.ViewTypeStorage$IsolatedViewTypeStorage
pub struct ViewTypeStorage_IsolatedViewTypeStorage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTypeStorage_IsolatedViewTypeStorage with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTypeStorage_IsolatedViewTypeStorage with fn from_jobject(
  obj,
) {
  ViewTypeStorage_IsolatedViewTypeStorage(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTypeStorage_IsolatedViewTypeStorage with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ViewTypeStorage$IsolatedViewTypeStorage")
}

///|
pub impl Eq for ViewTypeStorage_IsolatedViewTypeStorage with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTypeStorage_IsolatedViewTypeStorage with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTypeStorage_IsolatedViewTypeStorage with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTypeStorage_IsolatedViewTypeStorage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTypeStorage_IsolatedViewTypeStorage with Eq::{equal, not_equal}

///|
pub extend ViewTypeStorage_IsolatedViewTypeStorage with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewTypeStorage_IsolatedViewTypeStorage with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewTypeStorage_IsolatedViewTypeStorage with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTypeStorage_IsolatedViewTypeStorage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTypeStorage_IsolatedViewTypeStorage with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTypeStorage_IsolatedViewTypeStorage {
  fn as_view_type_storage_isolated_view_type_storage(Self) -> ViewTypeStorage_IsolatedViewTypeStorage
}

///|
pub impl IsViewTypeStorage_IsolatedViewTypeStorage for ViewTypeStorage_IsolatedViewTypeStorage with fn as_view_type_storage_isolated_view_type_storage(
  self,
) {
  self
}

///|
pub extend ViewTypeStorage_IsolatedViewTypeStorage with IsViewTypeStorage_IsolatedViewTypeStorage::{
  as_view_type_storage_isolated_view_type_storage,
}

///|
pub impl @JavaLang.IsObject for ViewTypeStorage_IsolatedViewTypeStorage with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTypeStorage_IsolatedViewTypeStorage with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_type_storage_isolated_view_type_storage__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ViewTypeStorage$IsolatedViewTypeStorage", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ViewTypeStorage.IsolatedViewTypeStorage#IsolatedViewTypeStorage()>
pub fn ViewTypeStorage_IsolatedViewTypeStorage::new() -> ViewTypeStorage_IsolatedViewTypeStorage {
  let made = m_view_type_storage_isolated_view_type_storage__new.invoke_new_0()
  match made {
    Some(obj) => ViewTypeStorage_IsolatedViewTypeStorage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewTypeStorage_IsolatedViewTypeStorage::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTypeStorage_IsolatedViewTypeStorage::cast(
  obj : T,
) -> ViewTypeStorage_IsolatedViewTypeStorage? {
  @JniRuntime.cast(obj.as_jobject())
}
