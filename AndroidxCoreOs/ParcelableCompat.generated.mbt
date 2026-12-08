///|
/// Helper for accessing features in `android.os.Parcelable`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelableCompat>
/// java: androidx.core.os.ParcelableCompat
pub struct ParcelableCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelableCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelableCompat with fn from_jobject(obj) {
  ParcelableCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelableCompat with fn static_class_name() {
  Some(b"androidx/core/os/ParcelableCompat")
}

///|
pub impl Eq for ParcelableCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelableCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelableCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelableCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelableCompat with Eq::{equal, not_equal}

///|
pub extend ParcelableCompat with Hash::{hash_combine, hash}

///|
pub extend ParcelableCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ParcelableCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ParcelableCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParcelableCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelableCompat {
  fn as_parcelable_compat(Self) -> ParcelableCompat
}

///|
pub impl IsParcelableCompat for ParcelableCompat with fn as_parcelable_compat(
  self,
) {
  self
}

///|
pub extend ParcelableCompat with IsParcelableCompat::{as_parcelable_compat}

///|
pub impl @JavaLang.IsObject for ParcelableCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelableCompat with @JavaLang.IsObject::{as_object}

///|
let m_parcelable_compat__new_creator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelableCompat", b"newCreator", b"(Landroidx/core/os/ParcelableCompatCreatorCallbacks;)Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// Factory method for `Parcelable.Creator`.
/// signature: <T:Ljava/lang/Object;>(Landroidx/core/os/ParcelableCompatCreatorCallbacks<TT;>;)Landroid/os/Parcelable$Creator<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelableCompat#newCreator(androidx.core.os.ParcelableCompatCreatorCallbacks)>
pub fn[T] ParcelableCompat::new_creator(
  callbacks : ParcelableCompatCreatorCallbacks[T],
) -> @AndroidOs.Parcelable_Creator[T]? {
  let value = m_parcelable_compat__new_creator.invoke_static_obj_obj(
    callbacks.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelableCompat::cast(
  obj : T,
) -> ParcelableCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
