///|
/// Callbacks a `Parcelable` creator should implement.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelableCompatCreatorCallbacks>
/// java: androidx.core.os.ParcelableCompatCreatorCallbacks
pub struct ParcelableCompatCreatorCallbacks[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ParcelableCompatCreatorCallbacks[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ParcelableCompatCreatorCallbacks[T] with fn from_jobject(
  obj,
) {
  ParcelableCompatCreatorCallbacks(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ParcelableCompatCreatorCallbacks[T] with fn static_class_name() {
  Some(b"androidx/core/os/ParcelableCompatCreatorCallbacks")
}

///|
pub impl[T] Eq for ParcelableCompatCreatorCallbacks[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ParcelableCompatCreatorCallbacks[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ParcelableCompatCreatorCallbacks[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelableCompatCreatorCallbacks with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelableCompatCreatorCallbacks with Eq::{equal, not_equal}

///|
pub extend ParcelableCompatCreatorCallbacks with Hash::{hash_combine, hash}

///|
pub extend ParcelableCompatCreatorCallbacks with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ParcelableCompatCreatorCallbacks[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ParcelableCompatCreatorCallbacks",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParcelableCompatCreatorCallbacks with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelableCompatCreatorCallbacks {
  fn as_parcelable_compat_creator_callbacks(Self) -> ParcelableCompatCreatorCallbacks[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsParcelableCompatCreatorCallbacks for ParcelableCompatCreatorCallbacks[
  T,
] with fn as_parcelable_compat_creator_callbacks(self) {
  ParcelableCompatCreatorCallbacks::from_jobject(self.0)
}

///|
pub extend ParcelableCompatCreatorCallbacks with IsParcelableCompatCreatorCallbacks::{
  as_parcelable_compat_creator_callbacks,
}

///|
pub impl[T] @JavaLang.IsObject for ParcelableCompatCreatorCallbacks[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelableCompatCreatorCallbacks with @JavaLang.IsObject::{as_object}

///|
let m_parcelable_compat_creator_callbacks__create_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelableCompatCreatorCallbacks", b"createFromParcel", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (Landroid/os/Parcel;Ljava/lang/ClassLoader;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelableCompatCreatorCallbacks#createFromParcel(android.os.Parcel,%20java.lang.ClassLoader)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidOs.IsParcel,
  T1 : @JavaLang.IsClassLoader,
] ParcelableCompatCreatorCallbacks::create_from_parcel(
  self : ParcelableCompatCreatorCallbacks[T],
  in_ : T0,
  loader : T1,
) -> T? {
  let value = m_parcelable_compat_creator_callbacks__create_from_parcel.invoke_obj_obj_obj(
    self.0,
    in_.as_parcel().as_jobject(),
    loader.as_class_loader().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_parcelable_compat_creator_callbacks__new_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ParcelableCompatCreatorCallbacks", b"newArray", b"(I)[Ljava/lang/Object;",
  false,
)

///|
/// Create a new array of the Parcelable class.
/// signature: (I)[TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ParcelableCompatCreatorCallbacks#newArray(int)>
pub fn[T] ParcelableCompatCreatorCallbacks::new_array(
  self : ParcelableCompatCreatorCallbacks[T],
  size : Int32,
) -> @JniRuntime.JObjectArray[T]? {
  let value = m_parcelable_compat_creator_callbacks__new_array.invoke_obj_i32(
    self.0,
    size,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ParcelableCompatCreatorCallbacks::cast(
  obj : W,
) -> ParcelableCompatCreatorCallbacks[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
