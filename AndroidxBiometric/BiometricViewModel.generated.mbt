///|
/// A container for data associated with an ongoing authentication session, including intermediate values needed to display the prompt UI.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricViewModel>
/// java: androidx.biometric.BiometricViewModel
pub struct BiometricViewModel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricViewModel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricViewModel with fn from_jobject(obj) {
  BiometricViewModel(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricViewModel with fn static_class_name() {
  Some(b"androidx/biometric/BiometricViewModel")
}

///|
pub impl Eq for BiometricViewModel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricViewModel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricViewModel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricViewModel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricViewModel with Eq::{equal, not_equal}

///|
pub extend BiometricViewModel with Hash::{hash_combine, hash}

///|
pub extend BiometricViewModel with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricViewModel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BiometricViewModel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricViewModel with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricViewModel {
  fn as_biometric_view_model(Self) -> BiometricViewModel
}

///|
pub impl IsBiometricViewModel for BiometricViewModel with fn as_biometric_view_model(
  self,
) {
  self
}

///|
pub extend BiometricViewModel with IsBiometricViewModel::{
  as_biometric_view_model,
}

///|
pub impl @AndroidxLifecycle.IsViewModel for BiometricViewModel with fn as_view_model(
  self,
) {
  @AndroidxLifecycle.ViewModel::from_jobject(self.0)
}

///|
pub extend BiometricViewModel with @AndroidxLifecycle.IsViewModel::{
  as_view_model,
}

///|
pub impl @JavaLang.IsObject for BiometricViewModel with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricViewModel with @JavaLang.IsObject::{as_object}

///|
let m_biometric_view_model__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricViewModel", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricViewModel#BiometricViewModel()>
pub fn BiometricViewModel::new() -> BiometricViewModel {
  let made = m_biometric_view_model__new.invoke_new_0()
  match made {
    Some(obj) => BiometricViewModel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricViewModel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricViewModel::cast(
  obj : T,
) -> BiometricViewModel? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#onCleared()>
pub fn BiometricViewModel::on_cleared(self : BiometricViewModel) -> Unit {
  self.as_view_model().on_cleared()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#addCloseable(java.lang.String,%20java.lang.AutoCloseable)>
pub fn[T : @JavaLang.IsAutoCloseable] BiometricViewModel::add_closeable_string_auto_closeable(
  self : BiometricViewModel,
  key : String,
  closeable : T,
) -> Unit {
  self.as_view_model().add_closeable_string_auto_closeable(key, closeable)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#addCloseable(java.lang.AutoCloseable)>
pub fn[T : @JavaLang.IsAutoCloseable] BiometricViewModel::add_closeable(
  self : BiometricViewModel,
  closeable : T,
) -> Unit {
  self.as_view_model().add_closeable(closeable)
}

///|
/// signature: <T::Ljava/lang/AutoCloseable;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#getCloseable(java.lang.String)>
pub fn BiometricViewModel::get_closeable(
  self : BiometricViewModel,
  key : String,
) -> @JavaLang.AutoCloseable? {
  self.as_view_model().get_closeable(key)
}
