///|
/// Docs: <https://developer.android.com/reference/android/database/DataSetObserver>
/// java: android.database.DataSetObserver
pub struct DataSetObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DataSetObserver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DataSetObserver with fn from_jobject(obj) {
  DataSetObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for DataSetObserver with fn static_class_name() {
  Some(b"android/database/DataSetObserver")
}

///|
pub impl Eq for DataSetObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DataSetObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DataSetObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DataSetObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DataSetObserver with Eq::{equal, not_equal}

///|
pub extend DataSetObserver with Hash::{hash_combine, hash}

///|
pub extend DataSetObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for DataSetObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DataSetObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DataSetObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsDataSetObserver {
  fn as_data_set_observer(Self) -> DataSetObserver
}

///|
pub impl IsDataSetObserver for DataSetObserver with fn as_data_set_observer(
  self,
) {
  self
}

///|
pub extend DataSetObserver with IsDataSetObserver::{as_data_set_observer}

///|
pub impl @JavaLang.IsObject for DataSetObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DataSetObserver with @JavaLang.IsObject::{as_object}

///|
let m_data_set_observer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DataSetObserver", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DataSetObserver#DataSetObserver()>
pub fn DataSetObserver::new() -> DataSetObserver {
  let made = m_data_set_observer__new.invoke_new_0()
  match made {
    Some(obj) => DataSetObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DataSetObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_data_set_observer__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DataSetObserver", b"onChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DataSetObserver#onChanged()>
pub fn DataSetObserver::on_changed(self : DataSetObserver) -> Unit {
  m_data_set_observer__on_changed.invoke_void_0(self.0)
}

///|
let m_data_set_observer__on_invalidated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DataSetObserver", b"onInvalidated", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DataSetObserver#onInvalidated()>
pub fn DataSetObserver::on_invalidated(self : DataSetObserver) -> Unit {
  m_data_set_observer__on_invalidated.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] DataSetObserver::cast(
  obj : T,
) -> DataSetObserver? {
  @JniRuntime.cast(obj.as_jobject())
}
