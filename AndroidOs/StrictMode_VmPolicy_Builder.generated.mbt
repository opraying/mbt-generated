///|
/// Creates `VmPolicy` instances.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder>
/// java: android.os.StrictMode$VmPolicy$Builder
pub struct StrictMode_VmPolicy_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StrictMode_VmPolicy_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_VmPolicy_Builder with fn from_jobject(
  obj,
) {
  StrictMode_VmPolicy_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_VmPolicy_Builder with fn static_class_name() {
  Some(b"android/os/StrictMode$VmPolicy$Builder")
}

///|
pub impl Eq for StrictMode_VmPolicy_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StrictMode_VmPolicy_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StrictMode_VmPolicy_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StrictMode_VmPolicy_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StrictMode_VmPolicy_Builder with Eq::{equal, not_equal}

///|
pub extend StrictMode_VmPolicy_Builder with Hash::{hash_combine, hash}

///|
pub extend StrictMode_VmPolicy_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for StrictMode_VmPolicy_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StrictMode_VmPolicy_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StrictMode_VmPolicy_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsStrictMode_VmPolicy_Builder {
  fn as_strict_mode_vm_policy_builder(Self) -> StrictMode_VmPolicy_Builder
}

///|
pub impl IsStrictMode_VmPolicy_Builder for StrictMode_VmPolicy_Builder with fn as_strict_mode_vm_policy_builder(
  self,
) {
  self
}

///|
pub extend StrictMode_VmPolicy_Builder with IsStrictMode_VmPolicy_Builder::{
  as_strict_mode_vm_policy_builder,
}

///|
pub impl @JavaLang.IsObject for StrictMode_VmPolicy_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StrictMode_VmPolicy_Builder with @JavaLang.IsObject::{as_object}

///|
let m_strict_mode_vm_policy_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"build", b"()Landroid/os/StrictMode$VmPolicy;",
  false,
)

///|
/// Construct the VmPolicy instance.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#build()>
pub fn StrictMode_VmPolicy_Builder::build(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy? {
  let value = m_strict_mode_vm_policy_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(StrictMode_VmPolicy::from_jobject(obj))
  }
}

///|
let m_strict_mode_vm_policy_builder__detect_activity_leaks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectActivityLeaks", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect leaks of `android.app.Activity` subclasses.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectActivityLeaks()>
pub fn StrictMode_VmPolicy_Builder::detect_activity_leaks(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__detect_activity_leaks.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__detect_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectAll", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect everything that's potentially suspect.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectAll()>
pub fn StrictMode_VmPolicy_Builder::detect_all(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__detect_all.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__detect_cleartext_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectCleartextNetwork", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect any network traffic from the calling app which is not wrapped in SSL/TLS.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectCleartextNetwork()>
pub fn StrictMode_VmPolicy_Builder::detect_cleartext_network(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__detect_cleartext_network.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__detect_content_uri_without_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectContentUriWithoutPermission",
  b"()Landroid/os/StrictMode$VmPolicy$Builder;", false,
)

///|
/// Detect when the calling application sends a `content://` android.net.Uri} to another app without setting Intent#FLAG_GRANT_READ_URI_PERMISSION} or Intent#FLAG_GRANT_WRITE_URI_PERMISSION}.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectContentUriWithoutPermission()>
pub fn StrictMode_VmPolicy_Builder::detect_content_uri_without_permission(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__detect_content_uri_without_permission.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__detect_credential_protected_while_locked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectCredentialProtectedWhileLocked",
  b"()Landroid/os/StrictMode$VmPolicy$Builder;", false,
)

///|
/// Detect access to filesystem paths stored in credential protected storage areas while the user is locked.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectCredentialProtectedWhileLocked()>
pub fn StrictMode_VmPolicy_Builder::detect_credential_protected_while_locked(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_strict_mode_vm_policy_builder__detect_credential_protected_while_locked.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_VmPolicy_Builder::detect_credential_protected_while_locked_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_strict_mode_vm_policy_builder__detect_file_uri_exposure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectFileUriExposure", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect when the calling application exposes a `file://` `android.net.Uri` to another app.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectFileUriExposure()>
pub fn StrictMode_VmPolicy_Builder::detect_file_uri_exposure(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__detect_file_uri_exposure.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__detect_implicit_direct_boot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectImplicitDirectBoot", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect any implicit reliance on Direct Boot automatic filtering of `PackageManager` values.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectImplicitDirectBoot()>
pub fn StrictMode_VmPolicy_Builder::detect_implicit_direct_boot(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_strict_mode_vm_policy_builder__detect_implicit_direct_boot.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_VmPolicy_Builder::detect_implicit_direct_boot_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_strict_mode_vm_policy_builder__detect_incorrect_context_use : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectIncorrectContextUse", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect attempts to invoke a method on a `Context` that is not suited for such operation.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectIncorrectContextUse()>
pub fn StrictMode_VmPolicy_Builder::detect_incorrect_context_use(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_strict_mode_vm_policy_builder__detect_incorrect_context_use.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_VmPolicy_Builder::detect_incorrect_context_use_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_strict_mode_vm_policy_builder__detect_leaked_closable_objects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectLeakedClosableObjects", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect when an `java.io.Closeable` or other object with an explicit termination method is finalized without having been closed.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectLeakedClosableObjects()>
pub fn StrictMode_VmPolicy_Builder::detect_leaked_closable_objects(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__detect_leaked_closable_objects.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__detect_leaked_registration_objects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectLeakedRegistrationObjects",
  b"()Landroid/os/StrictMode$VmPolicy$Builder;", false,
)

///|
/// Detect when a `BroadcastReceiver` or `ServiceConnection` is leaked during `Context` teardown.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectLeakedRegistrationObjects()>
pub fn StrictMode_VmPolicy_Builder::detect_leaked_registration_objects(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__detect_leaked_registration_objects.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__detect_leaked_sql_lite_objects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectLeakedSqlLiteObjects", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect when an `android.database.sqlite.SQLiteCursor` or other SQLite object is finalized without having been closed.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectLeakedSqlLiteObjects()>
pub fn StrictMode_VmPolicy_Builder::detect_leaked_sql_lite_objects(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__detect_leaked_sql_lite_objects.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__detect_non_sdk_api_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectNonSdkApiUsage", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect reflective usage of APIs that are not part of the public Android SDK.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectNonSdkApiUsage()>
pub fn StrictMode_VmPolicy_Builder::detect_non_sdk_api_usage(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_strict_mode_vm_policy_builder__detect_non_sdk_api_usage.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_VmPolicy_Builder::detect_non_sdk_api_usage_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_strict_mode_vm_policy_builder__detect_unsafe_intent_launch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectUnsafeIntentLaunch", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect when your app sends an unsafe `Intent`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectUnsafeIntentLaunch()>
pub fn StrictMode_VmPolicy_Builder::detect_unsafe_intent_launch(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_strict_mode_vm_policy_builder__detect_unsafe_intent_launch.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_VmPolicy_Builder::detect_unsafe_intent_launch_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_strict_mode_vm_policy_builder__detect_untagged_sockets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"detectUntaggedSockets", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Detect any sockets in the calling app which have not been tagged using TrafficStats}.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#detectUntaggedSockets()>
pub fn StrictMode_VmPolicy_Builder::detect_untagged_sockets(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__detect_untagged_sockets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#Builder()>
pub fn StrictMode_VmPolicy_Builder::new() -> StrictMode_VmPolicy_Builder {
  let made = m_strict_mode_vm_policy_builder__new.invoke_new_0()
  match made {
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_strict_mode_vm_policy_builder__new_vm_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"<init>", b"(Landroid/os/StrictMode$VmPolicy;)V",
  false,
)

///|
/// Build upon an existing VmPolicy.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#Builder(android.os.StrictMode.VmPolicy)>
pub fn[T : IsStrictMode_VmPolicy] StrictMode_VmPolicy_Builder::new_vm_policy(
  base : T,
) -> StrictMode_VmPolicy_Builder {
  let made = m_strict_mode_vm_policy_builder__new_vm_policy.invoke_new_obj(
    base.as_strict_mode_vm_policy().as_jobject(),
  )
  match made {
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_strict_mode_vm_policy_builder__penalty_death : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"penaltyDeath", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Crashes the whole process on violation.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#penaltyDeath()>
pub fn StrictMode_VmPolicy_Builder::penalty_death(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__penalty_death.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__penalty_death_on_cleartext_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"penaltyDeathOnCleartextNetwork", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Crashes the whole process when cleartext network traffic is detected.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#penaltyDeathOnCleartextNetwork()>
pub fn StrictMode_VmPolicy_Builder::penalty_death_on_cleartext_network(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__penalty_death_on_cleartext_network.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__penalty_death_on_file_uri_exposure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"penaltyDeathOnFileUriExposure", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Crashes the whole process when a `file://` `android.net.Uri` is exposed beyond this app.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#penaltyDeathOnFileUriExposure()>
pub fn StrictMode_VmPolicy_Builder::penalty_death_on_file_uri_exposure(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__penalty_death_on_file_uri_exposure.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__penalty_drop_box : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"penaltyDropBox", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Enable detected violations log a stacktrace and timing data to the android.os.DropBoxManager DropBox} on policy violation.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#penaltyDropBox()>
pub fn StrictMode_VmPolicy_Builder::penalty_drop_box(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__penalty_drop_box.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__penalty_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"penaltyListener", b"(Ljava/util/concurrent/Executor;Landroid/os/StrictMode$OnVmViolationListener;)Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Call #`OnVmViolationListener#onVmViolation(Violation)` on every violation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#penaltyListener(java.util.concurrent.Executor,%20android.os.StrictMode.OnVmViolationListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsStrictMode_OnVmViolationListener,
] StrictMode_VmPolicy_Builder::penalty_listener(
  self : StrictMode_VmPolicy_Builder,
  executor : T0,
  listener : T1,
) -> StrictMode_VmPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_strict_mode_vm_policy_builder__penalty_listener.invoke_obj_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_strict_mode_on_vm_violation_listener().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_VmPolicy_Builder::penalty_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_strict_mode_vm_policy_builder__penalty_log : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"penaltyLog", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Log detected violations to the system log.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#penaltyLog()>
pub fn StrictMode_VmPolicy_Builder::penalty_log(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder {
  let value = m_strict_mode_vm_policy_builder__penalty_log.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_vm_policy_builder__permit_non_sdk_api_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"permitNonSdkApiUsage", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Permit reflective usage of APIs that are not part of the public Android SDK.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#permitNonSdkApiUsage()>
pub fn StrictMode_VmPolicy_Builder::permit_non_sdk_api_usage(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_strict_mode_vm_policy_builder__permit_non_sdk_api_usage.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_VmPolicy_Builder::permit_non_sdk_api_usage_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_strict_mode_vm_policy_builder__permit_unsafe_intent_launch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"permitUnsafeIntentLaunch", b"()Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Permit your app to launch any `Intent` which originated from outside your app.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#permitUnsafeIntentLaunch()>
pub fn StrictMode_VmPolicy_Builder::permit_unsafe_intent_launch(
  self : StrictMode_VmPolicy_Builder,
) -> StrictMode_VmPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_strict_mode_vm_policy_builder__permit_unsafe_intent_launch.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_VmPolicy_Builder::permit_unsafe_intent_launch_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_strict_mode_vm_policy_builder__set_class_instance_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy$Builder", b"setClassInstanceLimit", b"(Ljava/lang/Class;I)Landroid/os/StrictMode$VmPolicy$Builder;",
  false,
)

///|
/// Set an upper bound on how many instances of a class can be in memory at once.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy.Builder#setClassInstanceLimit(java.lang.Class,%20int)>
pub fn[T : @JavaLang.IsClass] StrictMode_VmPolicy_Builder::set_class_instance_limit(
  self : StrictMode_VmPolicy_Builder,
  klass : T,
  instance_limit : Int32,
) -> StrictMode_VmPolicy_Builder {
  let args = m_strict_mode_vm_policy_builder__set_class_instance_limit.borrow_args(
    2,
  )
  let held0 = klass.as_class().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, instance_limit)
  let value = m_strict_mode_vm_policy_builder__set_class_instance_limit.invoke_obj(
    self.0,
    args,
  )
  m_strict_mode_vm_policy_builder__set_class_instance_limit.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_VmPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_VmPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StrictMode_VmPolicy_Builder::cast(
  obj : T,
) -> StrictMode_VmPolicy_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
