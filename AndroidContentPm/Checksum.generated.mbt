///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum>
/// java: android.content.pm.Checksum
pub struct Checksum(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Checksum with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Checksum with fn from_jobject(obj) {
  Checksum(obj)
}

///|
pub impl @JniRuntime.JavaObject for Checksum with fn static_class_name() {
  Some(b"android/content/pm/Checksum")
}

///|
pub impl Eq for Checksum with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Checksum with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Checksum with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Checksum with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Checksum with Eq::{equal, not_equal}

///|
pub extend Checksum with Hash::{hash_combine, hash}

///|
pub extend Checksum with Show::{output, to_string}

///|
pub impl @debug.Debug for Checksum with fn to_repr(self) {
  @debug.Repr::opaque_("Checksum", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Checksum with @debug.Debug::{to_repr}

///|
pub(open) trait IsChecksum {
  fn as_checksum(Self) -> Checksum
}

///|
pub impl IsChecksum for Checksum with fn as_checksum(self) {
  self
}

///|
pub extend Checksum with IsChecksum::{as_checksum}

///|
pub impl @AndroidOs.IsParcelable for Checksum with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Checksum with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Checksum with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Checksum with @JavaLang.IsObject::{as_object}

///|
let f_checksum__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/Checksum", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/Checksum;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#CREATOR>
pub fn Checksum::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_checksum__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn Checksum::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#TYPE_PARTIAL_MERKLE_ROOT_1M_SHA256>
pub const Checksum_TYPE_PARTIAL_MERKLE_ROOT_1M_SHA256 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#TYPE_PARTIAL_MERKLE_ROOT_1M_SHA512>
pub const Checksum_TYPE_PARTIAL_MERKLE_ROOT_1M_SHA512 : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#TYPE_WHOLE_MD5>
pub const Checksum_TYPE_WHOLE_MD5 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#TYPE_WHOLE_MERKLE_ROOT_4K_SHA256>
pub const Checksum_TYPE_WHOLE_MERKLE_ROOT_4K_SHA256 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#TYPE_WHOLE_SHA1>
pub const Checksum_TYPE_WHOLE_SHA1 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#TYPE_WHOLE_SHA256>
pub const Checksum_TYPE_WHOLE_SHA256 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#TYPE_WHOLE_SHA512>
pub const Checksum_TYPE_WHOLE_SHA512 : Int32 = 16

///|
let m_checksum__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Checksum", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#describeContents()>
pub fn Checksum::describe_contents(
  self : Checksum,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_checksum__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn Checksum::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_checksum__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Checksum", b"getType", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#getType()>
pub fn Checksum::get_type(self : Checksum) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_checksum__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn Checksum::get_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_checksum__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Checksum", b"<init>", b"(I[B)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#Checksum(int,%20byte[])>
pub fn Checksum::new(
  type_ : Int32,
  value : @JniRuntime.JByteArray,
) -> Checksum raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_checksum__new.borrow_args(2)
  args.set_i32(0, type_)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let made = m_checksum__new.invoke_new(args)
  m_checksum__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Checksum::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Checksum::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Checksum::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_checksum__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Checksum", b"getValue", b"()[B", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#getValue()>
pub fn Checksum::value(
  self : Checksum,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_checksum__value.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn Checksum::value_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_checksum__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Checksum", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Checksum#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Checksum::write_to_parcel(
  self : Checksum,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_checksum__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn Checksum::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] Checksum::cast(obj : T) -> Checksum? {
  @JniRuntime.cast(obj.as_jobject())
}
