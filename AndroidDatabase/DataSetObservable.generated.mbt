///|
/// signature: Landroid/database/Observable<Landroid/database/DataSetObserver;>;
/// Docs: <https://developer.android.com/reference/android/database/DataSetObservable>
/// java: android.database.DataSetObservable
pub struct DataSetObservable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DataSetObservable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DataSetObservable with fn from_jobject(obj) {
  DataSetObservable(obj)
}

///|
pub impl @JniRuntime.JavaObject for DataSetObservable with fn static_class_name() {
  Some(b"android/database/DataSetObservable")
}

///|
pub impl Eq for DataSetObservable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DataSetObservable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DataSetObservable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DataSetObservable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DataSetObservable with Eq::{equal, not_equal}

///|
pub extend DataSetObservable with Hash::{hash_combine, hash}

///|
pub extend DataSetObservable with Show::{output, to_string}

///|
pub impl @debug.Debug for DataSetObservable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DataSetObservable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DataSetObservable with @debug.Debug::{to_repr}

///|
pub(open) trait IsDataSetObservable {
  fn as_data_set_observable(Self) -> DataSetObservable
}

///|
pub impl IsDataSetObservable for DataSetObservable with fn as_data_set_observable(
  self,
) {
  self
}

///|
pub extend DataSetObservable with IsDataSetObservable::{as_data_set_observable}

///|
pub impl IsObservable for DataSetObservable with fn as_observable(self) {
  Observable::from_jobject(self.0)
}

///|
pub extend DataSetObservable with IsObservable::{as_observable}

///|
pub impl @JavaLang.IsObject for DataSetObservable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DataSetObservable with @JavaLang.IsObject::{as_object}

///|
let m_data_set_observable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DataSetObservable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DataSetObservable#DataSetObservable()>
pub fn DataSetObservable::new() -> DataSetObservable {
  let made = m_data_set_observable__new.invoke_new_0()
  match made {
    Some(obj) => DataSetObservable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DataSetObservable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_data_set_observable__notify_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DataSetObservable", b"notifyChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DataSetObservable#notifyChanged()>
pub fn DataSetObservable::notify_changed(self : DataSetObservable) -> Unit {
  m_data_set_observable__notify_changed.invoke_void_0(self.0)
}

///|
let m_data_set_observable__notify_invalidated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DataSetObservable", b"notifyInvalidated", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DataSetObservable#notifyInvalidated()>
pub fn DataSetObservable::notify_invalidated(self : DataSetObservable) -> Unit {
  m_data_set_observable__notify_invalidated.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] DataSetObservable::cast(
  obj : T,
) -> DataSetObservable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/android/database/Observable#registerObserver(java.lang.Object)>
pub fn[T : IsDataSetObserver] DataSetObservable::register_observer(
  self : DataSetObservable,
  observer : T,
) -> Unit {
  let super_ : Observable[DataSetObserver] = Observable::from_jobject(self.0)
  super_.register_observer(observer.as_data_set_observer())
}

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/android/database/Observable#unregisterObserver(java.lang.Object)>
pub fn[T : IsDataSetObserver] DataSetObservable::unregister_observer(
  self : DataSetObservable,
  observer : T,
) -> Unit {
  let super_ : Observable[DataSetObserver] = Observable::from_jobject(self.0)
  super_.unregister_observer(observer.as_data_set_observer())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Observable#unregisterAll()>
pub fn DataSetObservable::unregister_all(self : DataSetObservable) -> Unit {
  let super_ : Observable[DataSetObserver] = Observable::from_jobject(self.0)
  super_.unregister_all()
}
