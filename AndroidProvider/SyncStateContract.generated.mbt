///|
/// The ContentProvider contract for associating data with ana data array account.
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract>
/// java: android.provider.SyncStateContract
pub struct SyncStateContract(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncStateContract with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncStateContract with fn from_jobject(obj) {
  SyncStateContract(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncStateContract with fn static_class_name() {
  Some(b"android/provider/SyncStateContract")
}

///|
pub impl Eq for SyncStateContract with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncStateContract with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncStateContract with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncStateContract with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncStateContract with Eq::{equal, not_equal}

///|
pub extend SyncStateContract with Hash::{hash_combine, hash}

///|
pub extend SyncStateContract with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncStateContract with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SyncStateContract",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SyncStateContract with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncStateContract {
  fn as_sync_state_contract(Self) -> SyncStateContract
}

///|
pub impl IsSyncStateContract for SyncStateContract with fn as_sync_state_contract(
  self,
) {
  self
}

///|
pub extend SyncStateContract with IsSyncStateContract::{as_sync_state_contract}

///|
pub impl @JavaLang.IsObject for SyncStateContract with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncStateContract with @JavaLang.IsObject::{as_object}

///|
let m_sync_state_contract__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SyncStateContract", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract#SyncStateContract()>
pub fn SyncStateContract::new() -> SyncStateContract {
  let made = m_sync_state_contract__new.invoke_new_0()
  match made {
    Some(obj) => SyncStateContract::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncStateContract::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncStateContract::cast(
  obj : T,
) -> SyncStateContract? {
  @JniRuntime.cast(obj.as_jobject())
}
