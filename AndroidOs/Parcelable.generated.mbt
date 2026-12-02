/// Interface for classes whose instances can be written to and restored from a `Parcel`.
/// Docs: <https://developer.android.com/reference/android/os/Parcelable>
/// java: android.os.Parcelable
pub struct Parcelable(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Parcelable with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Parcelable with from_jobject(obj) {
  Parcelable(obj)
}

pub impl @JniRuntime.JavaObject for Parcelable with static_class_name() {
  Some(b"android/os/Parcelable")
}

pub impl Eq for Parcelable with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Parcelable with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Parcelable with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Parcelable with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Parcelable with Eq::{equal, not_equal}

pub extend Parcelable with Hash::{hash_combine, hash}

pub extend Parcelable with Show::{output, to_string}

pub impl @debug.Debug for Parcelable with to_repr(self) {
  @debug.Repr::opaque_("Parcelable", @debug.Repr::literal(self.0.to_string()))
}

pub extend Parcelable with @debug.Debug::{to_repr}

pub(open) trait IsParcelable {
  as_parcelable(Self) -> Parcelable
}

pub impl IsParcelable for Parcelable with as_parcelable(self) {
  self
}

pub extend Parcelable with IsParcelable::{as_parcelable}

pub impl @JavaLang.IsObject for Parcelable with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Parcelable with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/os/Parcelable#CONTENTS_FILE_DESCRIPTOR>
pub const Parcelable_CONTENTS_FILE_DESCRIPTOR : Int = 1

/// Docs: <https://developer.android.com/reference/android/os/Parcelable#PARCELABLE_WRITE_RETURN_VALUE>
pub const Parcelable_PARCELABLE_WRITE_RETURN_VALUE : Int = 1

let m_parcelable__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcelable", b"describeContents", b"()I", false)
/// Describe the kinds of special objects contained in this Parcelable instance's marshaled representation.
/// Docs: <https://developer.android.com/reference/android/os/Parcelable#describeContents()>
pub fn Parcelable::describe_contents(self : Parcelable) -> Int {
  let value = m_parcelable__describe_contents.invoke_i32_0(self.0)
  value
}

let m_parcelable__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/Parcelable", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Flatten this object in to a Parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] Parcelable::write_to_parcel(self : Parcelable, dest : T, flags : Int) -> Unit {
  let args = m_parcelable__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_parcelable__write_to_parcel.invoke_void(self.0, args)
  m_parcelable__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] Parcelable::cast(obj : T) -> Parcelable? {
  @JniRuntime.cast(obj.as_jobject())
}

