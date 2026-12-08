///|
/// Returns `RecyclerView#NO_ID` for all positions.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.NoStableIdStorage>
/// java: androidx.recyclerview.widget.StableIdStorage$NoStableIdStorage
pub struct StableIdStorage_NoStableIdStorage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_NoStableIdStorage with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_NoStableIdStorage with fn from_jobject(
  obj,
) {
  StableIdStorage_NoStableIdStorage(obj)
}

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_NoStableIdStorage with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/StableIdStorage$NoStableIdStorage")
}

///|
pub impl Eq for StableIdStorage_NoStableIdStorage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StableIdStorage_NoStableIdStorage with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StableIdStorage_NoStableIdStorage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StableIdStorage_NoStableIdStorage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StableIdStorage_NoStableIdStorage with Eq::{equal, not_equal}

///|
pub extend StableIdStorage_NoStableIdStorage with Hash::{hash_combine, hash}

///|
pub extend StableIdStorage_NoStableIdStorage with Show::{output, to_string}

///|
pub impl @debug.Debug for StableIdStorage_NoStableIdStorage with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "StableIdStorage_NoStableIdStorage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StableIdStorage_NoStableIdStorage with @debug.Debug::{to_repr}

///|
pub(open) trait IsStableIdStorage_NoStableIdStorage {
  fn as_stable_id_storage_no_stable_id_storage(Self) -> StableIdStorage_NoStableIdStorage
}

///|
pub impl IsStableIdStorage_NoStableIdStorage for StableIdStorage_NoStableIdStorage with fn as_stable_id_storage_no_stable_id_storage(
  self,
) {
  self
}

///|
pub extend StableIdStorage_NoStableIdStorage with IsStableIdStorage_NoStableIdStorage::{
  as_stable_id_storage_no_stable_id_storage,
}

///|
pub impl @JavaLang.IsObject for StableIdStorage_NoStableIdStorage with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StableIdStorage_NoStableIdStorage with @JavaLang.IsObject::{
  as_object,
}

///|
let m_stable_id_storage_no_stable_id_storage__create_stable_id_lookup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StableIdStorage$NoStableIdStorage", b"createStableIdLookup",
  b"()Landroidx/recyclerview/widget/StableIdStorage$StableIdLookup;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.NoStableIdStorage#createStableIdLookup()>
pub fn StableIdStorage_NoStableIdStorage::create_stable_id_lookup(
  self : StableIdStorage_NoStableIdStorage,
) -> StableIdStorage_StableIdLookup {
  let value = m_stable_id_storage_no_stable_id_storage__create_stable_id_lookup.invoke_obj_0(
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
let m_stable_id_storage_no_stable_id_storage__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StableIdStorage$NoStableIdStorage", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.NoStableIdStorage#NoStableIdStorage()>
pub fn StableIdStorage_NoStableIdStorage::new() -> StableIdStorage_NoStableIdStorage {
  let made = m_stable_id_storage_no_stable_id_storage__new.invoke_new_0()
  match made {
    Some(obj) => StableIdStorage_NoStableIdStorage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StableIdStorage_NoStableIdStorage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StableIdStorage_NoStableIdStorage::cast(
  obj : T,
) -> StableIdStorage_NoStableIdStorage? {
  @JniRuntime.cast(obj.as_jobject())
}
