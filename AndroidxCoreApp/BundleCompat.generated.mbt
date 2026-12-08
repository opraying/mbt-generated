///|
/// Helper for accessing features in `Bundle`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/BundleCompat>
/// java: androidx.core.app.BundleCompat
pub struct BundleCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BundleCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BundleCompat with fn from_jobject(obj) {
  BundleCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for BundleCompat with fn static_class_name() {
  Some(b"androidx/core/app/BundleCompat")
}

///|
pub impl Eq for BundleCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BundleCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BundleCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BundleCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BundleCompat with Eq::{equal, not_equal}

///|
pub extend BundleCompat with Hash::{hash_combine, hash}

///|
pub extend BundleCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for BundleCompat with fn to_repr(self) {
  @debug.Repr::opaque_("BundleCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BundleCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsBundleCompat {
  fn as_bundle_compat(Self) -> BundleCompat
}

///|
pub impl IsBundleCompat for BundleCompat with fn as_bundle_compat(self) {
  self
}

///|
pub extend BundleCompat with IsBundleCompat::{as_bundle_compat}

///|
pub impl @JavaLang.IsObject for BundleCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BundleCompat with @JavaLang.IsObject::{as_object}

///|
let m_bundle_compat__get_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/BundleCompat", b"getBinder", b"(Landroid/os/Bundle;Ljava/lang/String;)Landroid/os/IBinder;",
  true,
)

///|
/// A convenience method to handle getting an `IBinder` inside a `Bundle` for all Android versions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/BundleCompat#getBinder(android.os.Bundle,%20java.lang.String)>
pub fn[T : @AndroidOs.IsBundle] BundleCompat::get_binder(
  bundle : T,
  key : String?,
) -> @AndroidOs.IBinder? {
  let args = m_bundle_compat__get_binder.borrow_args(2)
  let held0 = bundle.as_bundle().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, key)
  let value = m_bundle_compat__get_binder.invoke_static_obj(args)
  args.drop_locals()
  m_bundle_compat__get_binder.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_bundle_compat__put_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/BundleCompat", b"putBinder", b"(Landroid/os/Bundle;Ljava/lang/String;Landroid/os/IBinder;)V",
  true,
)

///|
/// A convenience method to handle putting an `IBinder` inside a `Bundle` for all Android versions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/BundleCompat#putBinder(android.os.Bundle,%20java.lang.String,%20android.os.IBinder)>
pub fn[T0 : @AndroidOs.IsBundle, T2 : @AndroidOs.IsIBinder] BundleCompat::put_binder(
  bundle : T0,
  key : String?,
  binder : T2?,
) -> Unit {
  let args = m_bundle_compat__put_binder.borrow_args(3)
  let held0 = bundle.as_bundle().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, key)
  let held2 = match binder {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_i_binder().as_jobject()
  }
  args.set_obj(2, held2)
  m_bundle_compat__put_binder.invoke_static_void(args)
  args.drop_locals()
  m_bundle_compat__put_binder.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] BundleCompat::cast(obj : T) -> BundleCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
