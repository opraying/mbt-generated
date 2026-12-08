///|
/// Interface that must be implemented and provided as a public CREATOR field that generates instances of your Parcelable class from a Parcel.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/os/Parcelable.Creator>
/// java: android.os.Parcelable$Creator
pub struct Parcelable_Creator[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Parcelable_Creator[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Parcelable_Creator[T] with fn from_jobject(
  obj,
) {
  Parcelable_Creator(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Parcelable_Creator[T] with fn static_class_name() {
  Some(b"android/os/Parcelable$Creator")
}

///|
pub impl[T] Eq for Parcelable_Creator[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Parcelable_Creator[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Parcelable_Creator[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Parcelable_Creator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Parcelable_Creator with Eq::{equal, not_equal}

///|
pub extend Parcelable_Creator with Hash::{hash_combine, hash}

///|
pub extend Parcelable_Creator with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Parcelable_Creator[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Parcelable_Creator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Parcelable_Creator with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelable_Creator {
  fn as_parcelable_creator(Self) -> Parcelable_Creator[@JniRuntime.JObject]
}

///|
pub impl[T] IsParcelable_Creator for Parcelable_Creator[T] with fn as_parcelable_creator(
  self,
) {
  Parcelable_Creator::from_jobject(self.0)
}

///|
pub extend Parcelable_Creator with IsParcelable_Creator::{as_parcelable_creator}

///|
pub impl[T] @JavaLang.IsObject for Parcelable_Creator[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Parcelable_Creator with @JavaLang.IsObject::{as_object}

///|
let m_parcelable_creator__create_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Parcelable$Creator", b"createFromParcel", b"(Landroid/os/Parcel;)Ljava/lang/Object;",
  false,
)

///|
/// Create a new instance of the Parcelable class, instantiating it from the given Parcel whose data had previously been written by `Parcelable#writeToParcel Parcelable.writeToParcel()`.
/// signature: (Landroid/os/Parcel;)TT;
/// Docs: <https://developer.android.com/reference/android/os/Parcelable.Creator#createFromParcel(android.os.Parcel)>
pub fn[T : @JniRuntime.JavaObject, W : IsParcel] Parcelable_Creator::create_from_parcel(
  self : Parcelable_Creator[T],
  source : W,
) -> T? {
  let value = m_parcelable_creator__create_from_parcel.invoke_obj_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_parcelable_creator__new_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Parcelable$Creator", b"newArray", b"(I)[Ljava/lang/Object;", false,
)

///|
/// Create a new array of the Parcelable class.
/// signature: (I)[TT;
/// Docs: <https://developer.android.com/reference/android/os/Parcelable.Creator#newArray(int)>
pub fn[T] Parcelable_Creator::new_array(
  self : Parcelable_Creator[T],
  size : Int32,
) -> @JniRuntime.JObjectArray[T]? {
  let value = m_parcelable_creator__new_array.invoke_obj_i32(self.0, size)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Parcelable_Creator::cast(
  obj : W,
) -> Parcelable_Creator[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
