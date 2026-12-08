///|
/// This class is a Parcelable wrapper around `UUID` which is an immutable representation of a 128-bit universally unique identifier.
/// Docs: <https://developer.android.com/reference/android/os/ParcelUuid>
/// java: android.os.ParcelUuid
pub struct ParcelUuid(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelUuid with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelUuid with fn from_jobject(obj) {
  ParcelUuid(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelUuid with fn static_class_name() {
  Some(b"android/os/ParcelUuid")
}

///|
pub impl Eq for ParcelUuid with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelUuid with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelUuid with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelUuid with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelUuid with Eq::{equal, not_equal}

///|
pub extend ParcelUuid with Hash::{hash_combine, hash}

///|
pub extend ParcelUuid with Show::{output, to_string}

///|
pub impl @debug.Debug for ParcelUuid with fn to_repr(self) {
  @debug.Repr::opaque_("ParcelUuid", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ParcelUuid with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelUuid {
  fn as_parcel_uuid(Self) -> ParcelUuid
}

///|
pub impl IsParcelUuid for ParcelUuid with fn as_parcel_uuid(self) {
  self
}

///|
pub extend ParcelUuid with IsParcelUuid::{as_parcel_uuid}

///|
pub impl IsParcelable for ParcelUuid with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend ParcelUuid with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ParcelUuid with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelUuid with @JavaLang.IsObject::{as_object}

///|
let f_parcel_uuid__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/ParcelUuid", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/ParcelUuid;>;
/// Docs: <https://developer.android.com/reference/android/os/ParcelUuid#CREATOR>
pub fn ParcelUuid::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_parcel_uuid__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_parcel_uuid__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelUuid", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelUuid#describeContents()>
pub fn ParcelUuid::describe_contents(self : ParcelUuid) -> Int32 {
  let value = m_parcel_uuid__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_parcel_uuid__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelUuid", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this ParcelUuid to another object for equality.
/// Docs: <https://developer.android.com/reference/android/os/ParcelUuid#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ParcelUuid::equals(
  self : ParcelUuid,
  object : T?,
) -> Bool {
  let held0 = match object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_parcel_uuid__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_parcel_uuid__from_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelUuid", b"fromString", b"(Ljava/lang/String;)Landroid/os/ParcelUuid;",
  true,
)

///|
/// Creates a new ParcelUuid from a string representation of `UUID`.
/// Docs: <https://developer.android.com/reference/android/os/ParcelUuid#fromString(java.lang.String)>
pub fn ParcelUuid::from_string(uuid : String) -> ParcelUuid? {
  let args = m_parcel_uuid__from_string.borrow_args(1)
  args.set_string(0, uuid)
  let value = m_parcel_uuid__from_string.invoke_static_obj(args)
  args.drop_locals()
  m_parcel_uuid__from_string.release_args()
  match value {
    None => None
    Some(obj) => Some(ParcelUuid::from_jobject(obj))
  }
}

///|
let m_parcel_uuid__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelUuid", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelUuid#hashCode()>
pub fn ParcelUuid::hash_code(self : ParcelUuid) -> Int32 {
  let value = m_parcel_uuid__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_parcel_uuid__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelUuid", b"<init>", b"(Ljava/util/UUID;)V", false,
)

///|
/// Constructor creates a ParcelUuid instance from the given `UUID`.
/// Docs: <https://developer.android.com/reference/android/os/ParcelUuid#ParcelUuid(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] ParcelUuid::new(uuid : T) -> ParcelUuid {
  let made = m_parcel_uuid__new.invoke_new_obj(uuid.as_uuid().as_jobject())
  match made {
    Some(obj) => ParcelUuid::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ParcelUuid::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_parcel_uuid__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelUuid", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of the ParcelUuid For example: 0000110B-0000-1000-8000-00805F9B34FB will be the return value.
/// Docs: <https://developer.android.com/reference/android/os/ParcelUuid#toString()>
pub fn ParcelUuid::to_string_(self : ParcelUuid) -> String? {
  let value = m_parcel_uuid__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_parcel_uuid__uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelUuid", b"getUuid", b"()Ljava/util/UUID;", false,
)

///|
/// Get the `UUID` represented by the ParcelUuid.
/// Docs: <https://developer.android.com/reference/android/os/ParcelUuid#getUuid()>
pub fn ParcelUuid::uuid(self : ParcelUuid) -> @JavaUtil.UUID? {
  let value = m_parcel_uuid__uuid.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.UUID::from_jobject(obj))
  }
}

///|
let m_parcel_uuid__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelUuid", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelUuid#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] ParcelUuid::write_to_parcel(
  self : ParcelUuid,
  dest : T,
  flags : Int32,
) -> Unit {
  m_parcel_uuid__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelUuid::cast(obj : T) -> ParcelUuid? {
  @JniRuntime.cast(obj.as_jobject())
}
