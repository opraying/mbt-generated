///|
/// Representation of a user on the device.
/// Docs: <https://developer.android.com/reference/android/os/UserHandle>
/// java: android.os.UserHandle
pub struct UserHandle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserHandle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserHandle with fn from_jobject(obj) {
  UserHandle(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserHandle with fn static_class_name() {
  Some(b"android/os/UserHandle")
}

///|
pub impl Eq for UserHandle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserHandle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserHandle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserHandle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserHandle with Eq::{equal, not_equal}

///|
pub extend UserHandle with Hash::{hash_combine, hash}

///|
pub extend UserHandle with Show::{output, to_string}

///|
pub impl @debug.Debug for UserHandle with fn to_repr(self) {
  @debug.Repr::opaque_("UserHandle", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend UserHandle with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserHandle {
  fn as_user_handle(Self) -> UserHandle
}

///|
pub impl IsUserHandle for UserHandle with fn as_user_handle(self) {
  self
}

///|
pub extend UserHandle with IsUserHandle::{as_user_handle}

///|
pub impl IsParcelable for UserHandle with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend UserHandle with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for UserHandle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserHandle with @JavaLang.IsObject::{as_object}

///|
let f_user_handle__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/UserHandle", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/UserHandle;>;
/// Docs: <https://developer.android.com/reference/android/os/UserHandle#CREATOR>
pub fn UserHandle::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_user_handle__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_user_handle__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserHandle", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/UserHandle#describeContents()>
pub fn UserHandle::describe_contents(self : UserHandle) -> Int32 {
  let value = m_user_handle__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_user_handle__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserHandle", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/UserHandle#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserHandle::equals(
  self : UserHandle,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_user_handle__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_user_handle__get_user_handle_for_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserHandle", b"getUserHandleForUid", b"(I)Landroid/os/UserHandle;",
  true,
)

///|
/// Returns the user for a given uid.
/// Docs: <https://developer.android.com/reference/android/os/UserHandle#getUserHandleForUid(int)>
pub fn UserHandle::get_user_handle_for_uid(uid : Int32) -> UserHandle? {
  let value = m_user_handle__get_user_handle_for_uid.invoke_static_obj_i32(uid)
  match value {
    None => None
    Some(obj) => Some(UserHandle::from_jobject(obj))
  }
}

///|
let m_user_handle__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserHandle", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/UserHandle#hashCode()>
pub fn UserHandle::hash_code(self : UserHandle) -> Int32 {
  let value = m_user_handle__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_user_handle__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserHandle", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Instantiate a new UserHandle from the data in a Parcel that was previously written with `#writeToParcel(Parcel, int)`.
/// Docs: <https://developer.android.com/reference/android/os/UserHandle#UserHandle(android.os.Parcel)>
pub fn[T : IsParcel] UserHandle::new(in_ : T) -> UserHandle {
  let made = m_user_handle__new.invoke_new_obj(in_.as_parcel().as_jobject())
  match made {
    Some(obj) => UserHandle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserHandle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_handle__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserHandle", b"readFromParcel", b"(Landroid/os/Parcel;)Landroid/os/UserHandle;",
  true,
)

///|
/// Read a UserHandle from a Parcel that was previously written with `#writeToParcel(UserHandle, Parcel)`, returning either a null or new object as appropriate.
/// Docs: <https://developer.android.com/reference/android/os/UserHandle#readFromParcel(android.os.Parcel)>
pub fn[T : IsParcel] UserHandle::read_from_parcel(in_ : T) -> UserHandle? {
  let value = m_user_handle__read_from_parcel.invoke_static_obj_obj(
    in_.as_parcel().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserHandle::from_jobject(obj))
  }
}

///|
let m_user_handle__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserHandle", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/UserHandle#toString()>
pub fn UserHandle::to_string_(self : UserHandle) -> String? {
  let value = m_user_handle__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_user_handle__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserHandle", b"writeToParcel", b"(Landroid/os/UserHandle;Landroid/os/Parcel;)V",
  true,
)

///|
/// Write a UserHandle to a Parcel, handling null pointers.
/// Docs: <https://developer.android.com/reference/android/os/UserHandle#writeToParcel(android.os.UserHandle,%20android.os.Parcel)>
pub fn[T0 : IsUserHandle, T1 : IsParcel] UserHandle::write_to_parcel(
  h : T0,
  out : T1,
) -> Unit {
  let args = m_user_handle__write_to_parcel.borrow_args(2)
  let held0 = h.as_user_handle().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_parcel().as_jobject()
  args.set_obj(1, held1)
  m_user_handle__write_to_parcel.invoke_static_void(args)
  m_user_handle__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_user_handle__write_to_parcel_parcel_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserHandle", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/UserHandle#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] UserHandle::write_to_parcel_parcel_int(
  self : UserHandle,
  out : T,
  flags : Int32,
) -> Unit {
  m_user_handle__write_to_parcel_parcel_int.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] UserHandle::cast(obj : T) -> UserHandle? {
  @JniRuntime.cast(obj.as_jobject())
}
