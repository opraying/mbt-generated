///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup>
/// java: android.media.Session2CommandGroup
pub struct Session2CommandGroup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Session2CommandGroup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Session2CommandGroup with fn from_jobject(
  obj,
) {
  Session2CommandGroup(obj)
}

///|
pub impl @JniRuntime.JavaObject for Session2CommandGroup with fn static_class_name() {
  Some(b"android/media/Session2CommandGroup")
}

///|
pub impl Eq for Session2CommandGroup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Session2CommandGroup with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Session2CommandGroup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Session2CommandGroup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Session2CommandGroup with Eq::{equal, not_equal}

///|
pub extend Session2CommandGroup with Hash::{hash_combine, hash}

///|
pub extend Session2CommandGroup with Show::{output, to_string}

///|
pub impl @debug.Debug for Session2CommandGroup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Session2CommandGroup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Session2CommandGroup with @debug.Debug::{to_repr}

///|
pub(open) trait IsSession2CommandGroup {
  fn as_session2command_group(Self) -> Session2CommandGroup
}

///|
pub impl IsSession2CommandGroup for Session2CommandGroup with fn as_session2command_group(
  self,
) {
  self
}

///|
pub extend Session2CommandGroup with IsSession2CommandGroup::{
  as_session2command_group,
}

///|
pub impl @AndroidOs.IsParcelable for Session2CommandGroup with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Session2CommandGroup with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Session2CommandGroup with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Session2CommandGroup with @JavaLang.IsObject::{as_object}

///|
let f_session2command_group__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/Session2CommandGroup", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/Session2CommandGroup;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup#CREATOR>
pub fn Session2CommandGroup::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_session2command_group__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn Session2CommandGroup::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_group__commands : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2CommandGroup", b"getCommands", b"()Ljava/util/Set;", false,
)

///|
/// Gets all commands of this command group.
/// signature: ()Ljava/util/Set<Landroid/media/Session2Command;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup#getCommands()>
pub fn Session2CommandGroup::commands(
  self : Session2CommandGroup,
) -> @JavaUtil.Set[Session2Command] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command_group__commands.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn Session2CommandGroup::commands_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_group__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2CommandGroup", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup#describeContents()>
pub fn Session2CommandGroup::describe_contents(
  self : Session2CommandGroup,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command_group__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn Session2CommandGroup::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_group__has_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2CommandGroup", b"hasCommand", b"(Landroid/media/Session2Command;)Z",
  false,
)

///|
/// Checks whether this command group has a command that matches given `command`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup#hasCommand(android.media.Session2Command)>
pub fn[T : IsSession2Command] Session2CommandGroup::has_command(
  self : Session2CommandGroup,
  command : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command_group__has_command.invoke_bool_obj(
    self.0,
    command.as_session2command().as_jobject(),
  )
  value
}

///|
pub fn Session2CommandGroup::has_command_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_group__has_command_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2CommandGroup", b"hasCommand", b"(I)Z", false,
)

///|
/// Checks whether this command group has a command that matches given `commandCode`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup#hasCommand(int)>
pub fn Session2CommandGroup::has_command_int(
  self : Session2CommandGroup,
  command_code : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command_group__has_command_int.invoke_bool_i32(
    self.0,
    command_code,
  )
  value
}

///|
pub fn Session2CommandGroup::has_command_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_group__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2CommandGroup", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Session2CommandGroup::write_to_parcel(
  self : Session2CommandGroup,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_session2command_group__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn Session2CommandGroup::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Session2CommandGroup::cast(
  obj : T,
) -> Session2CommandGroup? {
  @JniRuntime.cast(obj.as_jobject())
}
