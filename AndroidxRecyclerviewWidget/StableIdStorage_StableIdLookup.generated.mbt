///|
/// Interface that provides `NestedAdapterWrapper`s a way to map their local stable ids into global stable ids, based on the configuration of the `ConcatAdapter`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.StableIdLookup>
/// java: androidx.recyclerview.widget.StableIdStorage$StableIdLookup
pub struct StableIdStorage_StableIdLookup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_StableIdLookup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_StableIdLookup with fn from_jobject(
  obj,
) {
  StableIdStorage_StableIdLookup(obj)
}

///|
pub impl @JniRuntime.JavaObject for StableIdStorage_StableIdLookup with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/StableIdStorage$StableIdLookup")
}

///|
pub impl Eq for StableIdStorage_StableIdLookup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StableIdStorage_StableIdLookup with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StableIdStorage_StableIdLookup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StableIdStorage_StableIdLookup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StableIdStorage_StableIdLookup with Eq::{equal, not_equal}

///|
pub extend StableIdStorage_StableIdLookup with Hash::{hash_combine, hash}

///|
pub extend StableIdStorage_StableIdLookup with Show::{output, to_string}

///|
pub impl @debug.Debug for StableIdStorage_StableIdLookup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StableIdStorage_StableIdLookup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StableIdStorage_StableIdLookup with @debug.Debug::{to_repr}

///|
pub(open) trait IsStableIdStorage_StableIdLookup {
  fn as_stable_id_storage_stable_id_lookup(Self) -> StableIdStorage_StableIdLookup
}

///|
pub impl IsStableIdStorage_StableIdLookup for StableIdStorage_StableIdLookup with fn as_stable_id_storage_stable_id_lookup(
  self,
) {
  self
}

///|
pub extend StableIdStorage_StableIdLookup with IsStableIdStorage_StableIdLookup::{
  as_stable_id_storage_stable_id_lookup,
}

///|
pub impl @JavaLang.IsObject for StableIdStorage_StableIdLookup with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StableIdStorage_StableIdLookup with @JavaLang.IsObject::{as_object}

///|
let m_stable_id_storage_stable_id_lookup__local_to_global : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StableIdStorage$StableIdLookup", b"localToGlobal",
  b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StableIdStorage.StableIdLookup#localToGlobal(long)>
pub fn StableIdStorage_StableIdLookup::local_to_global(
  self : StableIdStorage_StableIdLookup,
  local_id : Int64,
) -> Int64 {
  let args = m_stable_id_storage_stable_id_lookup__local_to_global.borrow_args(
    1,
  )
  args.set_i64(0, local_id)
  let value = m_stable_id_storage_stable_id_lookup__local_to_global.invoke_i64(
    self.0,
    args,
  )
  m_stable_id_storage_stable_id_lookup__local_to_global.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StableIdStorage_StableIdLookup::cast(
  obj : T,
) -> StableIdStorage_StableIdLookup? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.StableIdStorage$StableIdLookup.localToGlobal`.
pub fn StableIdStorage_StableIdLookup::implement(
  local_to_global : (Int64) -> Int64 raise?,
) -> StableIdStorage_StableIdLookup raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/recyclerview/widget/StableIdStorage$StableIdLookup"],
    (__sig, __args) => {
      if __sig == "localToGlobal(J)J" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_long(__args[0])
        Some(@JniRuntime.box_long(local_to_global(__a0)))
      } else {
        None
      }
    },
  )
  StableIdStorage_StableIdLookup::from_jobject(__proxy)
}
