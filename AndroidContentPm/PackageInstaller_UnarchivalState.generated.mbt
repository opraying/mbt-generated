///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.UnarchivalState>
/// java: android.content.pm.PackageInstaller$UnarchivalState
pub struct PackageInstaller_UnarchivalState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_UnarchivalState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_UnarchivalState with fn from_jobject(
  obj,
) {
  PackageInstaller_UnarchivalState(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_UnarchivalState with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller$UnarchivalState")
}

///|
pub impl Eq for PackageInstaller_UnarchivalState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller_UnarchivalState with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller_UnarchivalState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller_UnarchivalState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller_UnarchivalState with Eq::{equal, not_equal}

///|
pub extend PackageInstaller_UnarchivalState with Hash::{hash_combine, hash}

///|
pub extend PackageInstaller_UnarchivalState with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageInstaller_UnarchivalState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PackageInstaller_UnarchivalState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller_UnarchivalState with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageInstaller_UnarchivalState {
  fn as_package_installer_unarchival_state(Self) -> PackageInstaller_UnarchivalState
}

///|
pub impl IsPackageInstaller_UnarchivalState for PackageInstaller_UnarchivalState with fn as_package_installer_unarchival_state(
  self,
) {
  self
}

///|
pub extend PackageInstaller_UnarchivalState with IsPackageInstaller_UnarchivalState::{
  as_package_installer_unarchival_state,
}

///|
pub impl @JavaLang.IsObject for PackageInstaller_UnarchivalState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller_UnarchivalState with @JavaLang.IsObject::{as_object}

///|
let m_package_installer_unarchival_state__create_generic_error_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$UnarchivalState", b"createGenericErrorState",
  b"(I)Landroid/content/pm/PackageInstaller$UnarchivalState;", true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.UnarchivalState#createGenericErrorState(int)>
pub fn PackageInstaller_UnarchivalState::create_generic_error_state(
  unarchive_id : Int32,
) -> PackageInstaller_UnarchivalState raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_package_installer_unarchival_state__create_generic_error_state.invoke_static_obj_i32(
    unarchive_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_UnarchivalState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageInstaller_UnarchivalState::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_UnarchivalState::create_generic_error_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer_unarchival_state__create_insufficient_storage_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$UnarchivalState", b"createInsufficientStorageState",
  b"(IJLandroid/app/PendingIntent;)Landroid/content/pm/PackageInstaller$UnarchivalState;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.UnarchivalState#createInsufficientStorageState(int,%20long,%20android.app.PendingIntent)>
pub fn PackageInstaller_UnarchivalState::create_insufficient_storage_state(
  unarchive_id : Int32,
  required_storage_bytes : Int64,
  user_action_intent : @JniRuntime.JObject?,
) -> PackageInstaller_UnarchivalState raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_package_installer_unarchival_state__create_insufficient_storage_state.borrow_args(
    3,
  )
  args.set_i32(0, unarchive_id)
  args.set_i64(1, required_storage_bytes)
  let held2 = match user_action_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_package_installer_unarchival_state__create_insufficient_storage_state.invoke_static_obj(
    args,
  )
  m_package_installer_unarchival_state__create_insufficient_storage_state.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_UnarchivalState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageInstaller_UnarchivalState::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_UnarchivalState::create_insufficient_storage_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer_unarchival_state__create_no_connectivity_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$UnarchivalState", b"createNoConnectivityState",
  b"(I)Landroid/content/pm/PackageInstaller$UnarchivalState;", true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.UnarchivalState#createNoConnectivityState(int)>
pub fn PackageInstaller_UnarchivalState::create_no_connectivity_state(
  unarchive_id : Int32,
) -> PackageInstaller_UnarchivalState raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_package_installer_unarchival_state__create_no_connectivity_state.invoke_static_obj_i32(
    unarchive_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_UnarchivalState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageInstaller_UnarchivalState::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_UnarchivalState::create_no_connectivity_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer_unarchival_state__create_ok_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$UnarchivalState", b"createOkState", b"(I)Landroid/content/pm/PackageInstaller$UnarchivalState;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.UnarchivalState#createOkState(int)>
pub fn PackageInstaller_UnarchivalState::create_ok_state(
  unarchive_id : Int32,
) -> PackageInstaller_UnarchivalState raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_package_installer_unarchival_state__create_ok_state.invoke_static_obj_i32(
    unarchive_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_UnarchivalState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageInstaller_UnarchivalState::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_UnarchivalState::create_ok_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer_unarchival_state__create_user_action_required_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$UnarchivalState", b"createUserActionRequiredState",
  b"(ILandroid/app/PendingIntent;)Landroid/content/pm/PackageInstaller$UnarchivalState;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.UnarchivalState#createUserActionRequiredState(int,%20android.app.PendingIntent)>
pub fn PackageInstaller_UnarchivalState::create_user_action_required_state(
  unarchive_id : Int32,
  user_action_intent : @JniRuntime.JObject,
) -> PackageInstaller_UnarchivalState raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_package_installer_unarchival_state__create_user_action_required_state.borrow_args(
    2,
  )
  args.set_i32(0, unarchive_id)
  let held1 = user_action_intent.as_jobject()
  args.set_obj(1, held1)
  let value = m_package_installer_unarchival_state__create_user_action_required_state.invoke_static_obj(
    args,
  )
  m_package_installer_unarchival_state__create_user_action_required_state.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_UnarchivalState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageInstaller_UnarchivalState::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_UnarchivalState::create_user_action_required_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller_UnarchivalState::cast(
  obj : T,
) -> PackageInstaller_UnarchivalState? {
  @JniRuntime.cast(obj.as_jobject())
}
