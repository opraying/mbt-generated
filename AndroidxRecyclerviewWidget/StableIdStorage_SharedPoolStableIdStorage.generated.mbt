///|
/// A pass-through implementation that reports the stable id in sub adapters as is.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.SharedPoolStableIdStorage>
/// java: androidx.recyclerview.widget.StableIdStorage$SharedPoolStableIdStorage
pub struct StableIdStorage_SharedPoolStableIdStorage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_SharedPoolStableIdStorage with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_SharedPoolStableIdStorage with fn from_jobject(
  obj,
) {
  StableIdStorage_SharedPoolStableIdStorage(obj)
}

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_SharedPoolStableIdStorage with fn static_class_name() {
  Some(
    b"androidx/recyclerview/widget/StableIdStorage$SharedPoolStableIdStorage",
  )
}

///|
pub impl Eq for StableIdStorage_SharedPoolStableIdStorage with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for StableIdStorage_SharedPoolStableIdStorage with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StableIdStorage_SharedPoolStableIdStorage with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StableIdStorage_SharedPoolStableIdStorage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StableIdStorage_SharedPoolStableIdStorage with Eq::{equal, not_equal}

///|
pub extend StableIdStorage_SharedPoolStableIdStorage with Hash::{
  hash_combine,
  hash,
}

///|
pub extend StableIdStorage_SharedPoolStableIdStorage with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for StableIdStorage_SharedPoolStableIdStorage with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "StableIdStorage_SharedPoolStableIdStorage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StableIdStorage_SharedPoolStableIdStorage with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsStableIdStorage_SharedPoolStableIdStorage {
  fn as_stable_id_storage_shared_pool_stable_id_storage(Self) -> StableIdStorage_SharedPoolStableIdStorage
}

///|
pub impl IsStableIdStorage_SharedPoolStableIdStorage for StableIdStorage_SharedPoolStableIdStorage with fn as_stable_id_storage_shared_pool_stable_id_storage(
  self,
) {
  self
}

///|
pub extend StableIdStorage_SharedPoolStableIdStorage with IsStableIdStorage_SharedPoolStableIdStorage::{
  as_stable_id_storage_shared_pool_stable_id_storage,
}

///|
pub impl @JavaLang.IsObject for StableIdStorage_SharedPoolStableIdStorage with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StableIdStorage_SharedPoolStableIdStorage with @JavaLang.IsObject::{
  as_object,
}

///|
let m_stable_id_storage_shared_pool_stable_id_storage__create_stable_id_lookup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StableIdStorage$SharedPoolStableIdStorage", b"createStableIdLookup",
  b"()Landroidx/recyclerview/widget/StableIdStorage$StableIdLookup;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.SharedPoolStableIdStorage#createStableIdLookup()>
pub fn StableIdStorage_SharedPoolStableIdStorage::create_stable_id_lookup(
  self : StableIdStorage_SharedPoolStableIdStorage,
) -> StableIdStorage_StableIdLookup {
  let value = m_stable_id_storage_shared_pool_stable_id_storage__create_stable_id_lookup.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StableIdStorage_StableIdLookup::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StableIdStorage_StableIdLookup::from_jobject(obj)
  }
}

///|
let m_stable_id_storage_shared_pool_stable_id_storage__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StableIdStorage$SharedPoolStableIdStorage", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.SharedPoolStableIdStorage#SharedPoolStableIdStorage()>
pub fn StableIdStorage_SharedPoolStableIdStorage::new() -> StableIdStorage_SharedPoolStableIdStorage {
  let made = m_stable_id_storage_shared_pool_stable_id_storage__new.invoke_new_0()
  match made {
    Some(obj) => StableIdStorage_SharedPoolStableIdStorage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StableIdStorage_SharedPoolStableIdStorage::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StableIdStorage_SharedPoolStableIdStorage::cast(
  obj : T,
) -> StableIdStorage_SharedPoolStableIdStorage? {
  @JniRuntime.cast(obj.as_jobject())
}
