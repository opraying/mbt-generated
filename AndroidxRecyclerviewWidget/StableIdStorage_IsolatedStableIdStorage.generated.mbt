///|
/// An isolating implementation that ensures the stable ids among adapters do not conflict with each-other.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.IsolatedStableIdStorage>
/// java: androidx.recyclerview.widget.StableIdStorage$IsolatedStableIdStorage
pub struct StableIdStorage_IsolatedStableIdStorage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_IsolatedStableIdStorage with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_IsolatedStableIdStorage with fn from_jobject(
  obj,
) {
  StableIdStorage_IsolatedStableIdStorage(obj)
}

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_IsolatedStableIdStorage with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/StableIdStorage$IsolatedStableIdStorage")
}

///|
pub impl Eq for StableIdStorage_IsolatedStableIdStorage with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for StableIdStorage_IsolatedStableIdStorage with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StableIdStorage_IsolatedStableIdStorage with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StableIdStorage_IsolatedStableIdStorage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StableIdStorage_IsolatedStableIdStorage with Eq::{equal, not_equal}

///|
pub extend StableIdStorage_IsolatedStableIdStorage with Hash::{
  hash_combine,
  hash,
}

///|
pub extend StableIdStorage_IsolatedStableIdStorage with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for StableIdStorage_IsolatedStableIdStorage with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "StableIdStorage_IsolatedStableIdStorage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StableIdStorage_IsolatedStableIdStorage with @debug.Debug::{to_repr}

///|
pub(open) trait IsStableIdStorage_IsolatedStableIdStorage {
  fn as_stable_id_storage_isolated_stable_id_storage(Self) -> StableIdStorage_IsolatedStableIdStorage
}

///|
pub impl IsStableIdStorage_IsolatedStableIdStorage for StableIdStorage_IsolatedStableIdStorage with fn as_stable_id_storage_isolated_stable_id_storage(
  self,
) {
  self
}

///|
pub extend StableIdStorage_IsolatedStableIdStorage with IsStableIdStorage_IsolatedStableIdStorage::{
  as_stable_id_storage_isolated_stable_id_storage,
}

///|
pub impl @JavaLang.IsObject for StableIdStorage_IsolatedStableIdStorage with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StableIdStorage_IsolatedStableIdStorage with @JavaLang.IsObject::{
  as_object,
}

///|
let m_stable_id_storage_isolated_stable_id_storage__create_stable_id_lookup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StableIdStorage$IsolatedStableIdStorage", b"createStableIdLookup",
  b"()Landroidx/recyclerview/widget/StableIdStorage$StableIdLookup;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.IsolatedStableIdStorage#createStableIdLookup()>
pub fn StableIdStorage_IsolatedStableIdStorage::create_stable_id_lookup(
  self : StableIdStorage_IsolatedStableIdStorage,
) -> StableIdStorage_StableIdLookup {
  let value = m_stable_id_storage_isolated_stable_id_storage__create_stable_id_lookup.invoke_obj_0(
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
let m_stable_id_storage_isolated_stable_id_storage__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StableIdStorage$IsolatedStableIdStorage", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.IsolatedStableIdStorage#IsolatedStableIdStorage()>
pub fn StableIdStorage_IsolatedStableIdStorage::new() -> StableIdStorage_IsolatedStableIdStorage {
  let made = m_stable_id_storage_isolated_stable_id_storage__new.invoke_new_0()
  match made {
    Some(obj) => StableIdStorage_IsolatedStableIdStorage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StableIdStorage_IsolatedStableIdStorage::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StableIdStorage_IsolatedStableIdStorage::cast(
  obj : T,
) -> StableIdStorage_IsolatedStableIdStorage? {
  @JniRuntime.cast(obj.as_jobject())
}
