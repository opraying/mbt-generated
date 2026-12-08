///|
/// The `VolumeShaper.Operation` class is used to specify operations to the `VolumeShaper` that affect the volume change.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Operation>
/// java: android.media.VolumeShaper$Operation
pub struct VolumeShaper_Operation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VolumeShaper_Operation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VolumeShaper_Operation with fn from_jobject(
  obj,
) {
  VolumeShaper_Operation(obj)
}

///|
pub impl @JniRuntime.JavaObject for VolumeShaper_Operation with fn static_class_name() {
  Some(b"android/media/VolumeShaper$Operation")
}

///|
pub impl Eq for VolumeShaper_Operation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VolumeShaper_Operation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VolumeShaper_Operation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VolumeShaper_Operation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VolumeShaper_Operation with Eq::{equal, not_equal}

///|
pub extend VolumeShaper_Operation with Hash::{hash_combine, hash}

///|
pub extend VolumeShaper_Operation with Show::{output, to_string}

///|
pub impl @debug.Debug for VolumeShaper_Operation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VolumeShaper_Operation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VolumeShaper_Operation with @debug.Debug::{to_repr}

///|
pub(open) trait IsVolumeShaper_Operation {
  fn as_volume_shaper_operation(Self) -> VolumeShaper_Operation
}

///|
pub impl IsVolumeShaper_Operation for VolumeShaper_Operation with fn as_volume_shaper_operation(
  self,
) {
  self
}

///|
pub extend VolumeShaper_Operation with IsVolumeShaper_Operation::{
  as_volume_shaper_operation,
}

///|
pub impl @AndroidOs.IsParcelable for VolumeShaper_Operation with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend VolumeShaper_Operation with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for VolumeShaper_Operation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VolumeShaper_Operation with @JavaLang.IsObject::{as_object}

///|
let f_volume_shaper_operation__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/VolumeShaper$Operation", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/VolumeShaper$Operation;>;
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Operation#CREATOR>
pub fn VolumeShaper_Operation::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_volume_shaper_operation__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_volume_shaper_operation__play : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/VolumeShaper$Operation", b"PLAY", b"Landroid/media/VolumeShaper$Operation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Operation#PLAY>
pub fn VolumeShaper_Operation::get_play() -> VolumeShaper_Operation? {
  match f_volume_shaper_operation__play.get_static_obj() {
    None => None
    Some(obj) => Some(VolumeShaper_Operation::from_jobject(obj))
  }
}

///|
let f_volume_shaper_operation__reverse : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/VolumeShaper$Operation", b"REVERSE", b"Landroid/media/VolumeShaper$Operation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Operation#REVERSE>
pub fn VolumeShaper_Operation::get_reverse() -> VolumeShaper_Operation? {
  match f_volume_shaper_operation__reverse.get_static_obj() {
    None => None
    Some(obj) => Some(VolumeShaper_Operation::from_jobject(obj))
  }
}

///|
let m_volume_shaper_operation__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Operation", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Operation#describeContents()>
pub fn VolumeShaper_Operation::describe_contents(
  self : VolumeShaper_Operation,
) -> Int32 {
  let value = m_volume_shaper_operation__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_volume_shaper_operation__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Operation", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Operation#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VolumeShaper_Operation::equals(
  self : VolumeShaper_Operation,
  o : T,
) -> Bool {
  let value = m_volume_shaper_operation__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_volume_shaper_operation__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Operation", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Operation#hashCode()>
pub fn VolumeShaper_Operation::hash_code(
  self : VolumeShaper_Operation,
) -> Int32 {
  let value = m_volume_shaper_operation__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_volume_shaper_operation__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Operation", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Operation#toString()>
pub fn VolumeShaper_Operation::to_string_(
  self : VolumeShaper_Operation,
) -> String? {
  let value = m_volume_shaper_operation__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_volume_shaper_operation__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Operation", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Operation#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] VolumeShaper_Operation::write_to_parcel(
  self : VolumeShaper_Operation,
  dest : T,
  flags : Int32,
) -> Unit {
  m_volume_shaper_operation__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] VolumeShaper_Operation::cast(
  obj : T,
) -> VolumeShaper_Operation? {
  @JniRuntime.cast(obj.as_jobject())
}
