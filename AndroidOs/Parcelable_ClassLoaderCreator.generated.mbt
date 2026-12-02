/// Specialization of `Creator` that allows you to receive the ClassLoader the object is being created in.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;Landroid/os/Parcelable$Creator<TT;>;
/// Docs: <https://developer.android.com/reference/android/os/Parcelable.ClassLoaderCreator>
/// java: android.os.Parcelable$ClassLoaderCreator
pub struct Parcelable_ClassLoaderCreator[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for Parcelable_ClassLoaderCreator[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for Parcelable_ClassLoaderCreator[T] with from_jobject(obj) {
  Parcelable_ClassLoaderCreator(obj)
}

pub impl[T] @JniRuntime.JavaObject for Parcelable_ClassLoaderCreator[T] with static_class_name() {
  Some(b"android/os/Parcelable$ClassLoaderCreator")
}

pub impl[T] Eq for Parcelable_ClassLoaderCreator[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for Parcelable_ClassLoaderCreator[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for Parcelable_ClassLoaderCreator[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Parcelable_ClassLoaderCreator with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Parcelable_ClassLoaderCreator with Eq::{equal, not_equal}

pub extend Parcelable_ClassLoaderCreator with Hash::{hash_combine, hash}

pub extend Parcelable_ClassLoaderCreator with Show::{output, to_string}

pub impl[T] @debug.Debug for Parcelable_ClassLoaderCreator[T] with to_repr(self) {
  @debug.Repr::opaque_("Parcelable_ClassLoaderCreator", @debug.Repr::literal(self.0.to_string()))
}

pub extend Parcelable_ClassLoaderCreator with @debug.Debug::{to_repr}

pub(open) trait IsParcelable_ClassLoaderCreator {
  as_parcelable_class_loader_creator(Self) -> Parcelable_ClassLoaderCreator[@JniRuntime.JObject]
}

pub impl[T] IsParcelable_ClassLoaderCreator for Parcelable_ClassLoaderCreator[T] with as_parcelable_class_loader_creator(self) {
  Parcelable_ClassLoaderCreator::from_jobject(self.0)
}

pub extend Parcelable_ClassLoaderCreator with IsParcelable_ClassLoaderCreator::{as_parcelable_class_loader_creator}

pub impl[T] IsParcelable_Creator for Parcelable_ClassLoaderCreator[T] with as_parcelable_creator(self) {
  Parcelable_Creator::from_jobject(self.0)
}

pub extend Parcelable_ClassLoaderCreator with IsParcelable_Creator::{as_parcelable_creator}

pub impl[T] @JavaLang.IsObject for Parcelable_ClassLoaderCreator[T] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Parcelable_ClassLoaderCreator with @JavaLang.IsObject::{as_object}

let m_parcelable_class_loader_creator__create_from_parcel_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcelable$ClassLoaderCreator", b"createFromParcel", b"(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;", false)
/// Create a new instance of the Parcelable class, instantiating it from the given Parcel whose data had previously been written by `Parcelable#writeToParcel Parcelable.writeToParcel()`
/// signature: (Landroid/os/Parcel;Ljava/lang/ClassLoader;)TT;
/// Docs: <https://developer.android.com/reference/android/os/Parcelable.ClassLoaderCreator#createFromParcel(android.os.Parcel,%20java.lang.ClassLoader)>
pub fn[T : @JniRuntime.JavaObject, T0 : IsParcel, T1 : @JavaLang.IsClassLoader] Parcelable_ClassLoaderCreator::create_from_parcel_class_loader(self : Parcelable_ClassLoaderCreator[T], source : T0, loader : T1) -> T? {
  let args = m_parcelable_class_loader_creator__create_from_parcel_class_loader.borrow_args(2)
  let held0 = source.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let value = m_parcelable_class_loader_creator__create_from_parcel_class_loader.invoke_obj(self.0, args)
  m_parcelable_class_loader_creator__create_from_parcel_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

pub fn[W : @JniRuntime.JavaObject, T] Parcelable_ClassLoaderCreator::cast(obj : W) -> Parcelable_ClassLoaderCreator[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Create a new instance of the Parcelable class, instantiating it from the given Parcel whose data had previously been written by `Parcelable#writeToParcel Parcelable.writeToParcel()`.
/// signature: (Landroid/os/Parcel;)TT;
/// Docs: <https://developer.android.com/reference/android/os/Parcelable.Creator#createFromParcel(android.os.Parcel)>
pub fn[T : @JniRuntime.JavaObject, W : IsParcel] Parcelable_ClassLoaderCreator::create_from_parcel(self : Parcelable_ClassLoaderCreator[T], source : W) -> T? {
  let super_ : Parcelable_Creator[T] = Parcelable_Creator::from_jobject(self.0)
  super_.create_from_parcel(source)
}

/// Create a new array of the Parcelable class.
/// signature: (I)[TT;
/// Docs: <https://developer.android.com/reference/android/os/Parcelable.Creator#newArray(int)>
pub fn[T] Parcelable_ClassLoaderCreator::new_array(self : Parcelable_ClassLoaderCreator[T], size : Int) -> @JniRuntime.JObjectArray[T]? {
  let super_ : Parcelable_Creator[T] = Parcelable_Creator::from_jobject(self.0)
  super_.new_array(size)
}

