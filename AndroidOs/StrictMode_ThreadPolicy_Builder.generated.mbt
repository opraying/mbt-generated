///|
/// Creates `ThreadPolicy` instances.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder>
/// java: android.os.StrictMode$ThreadPolicy$Builder
pub struct StrictMode_ThreadPolicy_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StrictMode_ThreadPolicy_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_ThreadPolicy_Builder with fn from_jobject(
  obj,
) {
  StrictMode_ThreadPolicy_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_ThreadPolicy_Builder with fn static_class_name() {
  Some(b"android/os/StrictMode$ThreadPolicy$Builder")
}

///|
pub impl Eq for StrictMode_ThreadPolicy_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StrictMode_ThreadPolicy_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StrictMode_ThreadPolicy_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StrictMode_ThreadPolicy_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StrictMode_ThreadPolicy_Builder with Eq::{equal, not_equal}

///|
pub extend StrictMode_ThreadPolicy_Builder with Hash::{hash_combine, hash}

///|
pub extend StrictMode_ThreadPolicy_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for StrictMode_ThreadPolicy_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StrictMode_ThreadPolicy_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StrictMode_ThreadPolicy_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsStrictMode_ThreadPolicy_Builder {
  fn as_strict_mode_thread_policy_builder(Self) -> StrictMode_ThreadPolicy_Builder
}

///|
pub impl IsStrictMode_ThreadPolicy_Builder for StrictMode_ThreadPolicy_Builder with fn as_strict_mode_thread_policy_builder(
  self,
) {
  self
}

///|
pub extend StrictMode_ThreadPolicy_Builder with IsStrictMode_ThreadPolicy_Builder::{
  as_strict_mode_thread_policy_builder,
}

///|
pub impl @JavaLang.IsObject for StrictMode_ThreadPolicy_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StrictMode_ThreadPolicy_Builder with @JavaLang.IsObject::{as_object}

///|
let m_strict_mode_thread_policy_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"build", b"()Landroid/os/StrictMode$ThreadPolicy;",
  false,
)

///|
/// Construct the ThreadPolicy instance.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#build()>
pub fn StrictMode_ThreadPolicy_Builder::build(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy? {
  let value = m_strict_mode_thread_policy_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(StrictMode_ThreadPolicy::from_jobject(obj))
  }
}

///|
let m_strict_mode_thread_policy_builder__detect_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"detectAll", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Detect everything that's potentially suspect.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#detectAll()>
pub fn StrictMode_ThreadPolicy_Builder::detect_all(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__detect_all.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__detect_custom_slow_calls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"detectCustomSlowCalls", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Enable detection of slow calls.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#detectCustomSlowCalls()>
pub fn StrictMode_ThreadPolicy_Builder::detect_custom_slow_calls(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__detect_custom_slow_calls.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__detect_disk_reads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"detectDiskReads", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Enable detection of disk reads.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#detectDiskReads()>
pub fn StrictMode_ThreadPolicy_Builder::detect_disk_reads(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__detect_disk_reads.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__detect_disk_writes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"detectDiskWrites", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Enable detection of disk writes.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#detectDiskWrites()>
pub fn StrictMode_ThreadPolicy_Builder::detect_disk_writes(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__detect_disk_writes.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__detect_explicit_gc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"detectExplicitGc", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Detect calls to `Runtime#gc()`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#detectExplicitGc()>
pub fn StrictMode_ThreadPolicy_Builder::detect_explicit_gc(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_strict_mode_thread_policy_builder__detect_explicit_gc.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_ThreadPolicy_Builder::detect_explicit_gc_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_strict_mode_thread_policy_builder__detect_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"detectNetwork", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Enable detection of network operations.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#detectNetwork()>
pub fn StrictMode_ThreadPolicy_Builder::detect_network(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__detect_network.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__detect_resource_mismatches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"detectResourceMismatches", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Enables detection of mismatches between defined resource types and getter calls.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#detectResourceMismatches()>
pub fn StrictMode_ThreadPolicy_Builder::detect_resource_mismatches(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__detect_resource_mismatches.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__detect_unbuffered_io : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"detectUnbufferedIo", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Detect unbuffered input/output operations.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#detectUnbufferedIo()>
pub fn StrictMode_ThreadPolicy_Builder::detect_unbuffered_io(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__detect_unbuffered_io.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"<init>", b"()V", false,
)

///|
/// Create a Builder that detects nothing and has no violations.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#Builder()>
pub fn StrictMode_ThreadPolicy_Builder::new() -> StrictMode_ThreadPolicy_Builder {
  let made = m_strict_mode_thread_policy_builder__new.invoke_new_0()
  match made {
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_strict_mode_thread_policy_builder__new_thread_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"<init>", b"(Landroid/os/StrictMode$ThreadPolicy;)V",
  false,
)

///|
/// Initialize a Builder from an existing ThreadPolicy.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#Builder(android.os.StrictMode.ThreadPolicy)>
pub fn[T : IsStrictMode_ThreadPolicy] StrictMode_ThreadPolicy_Builder::new_thread_policy(
  policy : T,
) -> StrictMode_ThreadPolicy_Builder {
  let made = m_strict_mode_thread_policy_builder__new_thread_policy.invoke_new_obj(
    policy.as_strict_mode_thread_policy().as_jobject(),
  )
  match made {
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_strict_mode_thread_policy_builder__penalty_death : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"penaltyDeath", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Crash the whole process on violation.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#penaltyDeath()>
pub fn StrictMode_ThreadPolicy_Builder::penalty_death(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__penalty_death.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__penalty_death_on_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"penaltyDeathOnNetwork", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Crash the whole process on any network usage.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#penaltyDeathOnNetwork()>
pub fn StrictMode_ThreadPolicy_Builder::penalty_death_on_network(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__penalty_death_on_network.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__penalty_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"penaltyDialog", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Show an annoying dialog to the developer on detected violations, rate-limited to be only a little annoying.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#penaltyDialog()>
pub fn StrictMode_ThreadPolicy_Builder::penalty_dialog(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__penalty_dialog.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__penalty_drop_box : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"penaltyDropBox", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Enable detected violations log a stacktrace and timing data to the android.os.DropBoxManager DropBox} on policy violation.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#penaltyDropBox()>
pub fn StrictMode_ThreadPolicy_Builder::penalty_drop_box(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__penalty_drop_box.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__penalty_flash_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"penaltyFlashScreen", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Flash the screen during a violation.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#penaltyFlashScreen()>
pub fn StrictMode_ThreadPolicy_Builder::penalty_flash_screen(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__penalty_flash_screen.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__penalty_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"penaltyListener", b"(Ljava/util/concurrent/Executor;Landroid/os/StrictMode$OnThreadViolationListener;)Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Call #`OnThreadViolationListener#onThreadViolation(Violation)` on specified executor every violation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#penaltyListener(java.util.concurrent.Executor,%20android.os.StrictMode.OnThreadViolationListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsStrictMode_OnThreadViolationListener,
] StrictMode_ThreadPolicy_Builder::penalty_listener(
  self : StrictMode_ThreadPolicy_Builder,
  executor : T0,
  listener : T1,
) -> StrictMode_ThreadPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_strict_mode_thread_policy_builder__penalty_listener.invoke_obj_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_strict_mode_on_thread_violation_listener().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_ThreadPolicy_Builder::penalty_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_strict_mode_thread_policy_builder__penalty_log : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"penaltyLog", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Log detected violations to the system log.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#penaltyLog()>
pub fn StrictMode_ThreadPolicy_Builder::penalty_log(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__penalty_log.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__permit_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"permitAll", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Disable the detection of everything.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#permitAll()>
pub fn StrictMode_ThreadPolicy_Builder::permit_all(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__permit_all.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__permit_custom_slow_calls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"permitCustomSlowCalls", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Disable detection of slow calls.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#permitCustomSlowCalls()>
pub fn StrictMode_ThreadPolicy_Builder::permit_custom_slow_calls(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__permit_custom_slow_calls.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__permit_disk_reads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"permitDiskReads", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Disable detection of disk reads.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#permitDiskReads()>
pub fn StrictMode_ThreadPolicy_Builder::permit_disk_reads(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__permit_disk_reads.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__permit_disk_writes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"permitDiskWrites", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Disable detection of disk writes.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#permitDiskWrites()>
pub fn StrictMode_ThreadPolicy_Builder::permit_disk_writes(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__permit_disk_writes.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__permit_explicit_gc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"permitExplicitGc", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Disable detection of calls to `Runtime#gc()`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#permitExplicitGc()>
pub fn StrictMode_ThreadPolicy_Builder::permit_explicit_gc(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_strict_mode_thread_policy_builder__permit_explicit_gc.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn StrictMode_ThreadPolicy_Builder::permit_explicit_gc_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_strict_mode_thread_policy_builder__permit_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"permitNetwork", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Disable detection of network operations.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#permitNetwork()>
pub fn StrictMode_ThreadPolicy_Builder::permit_network(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__permit_network.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__permit_resource_mismatches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"permitResourceMismatches", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Disable detection of mismatches between defined resource types and getter calls.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#permitResourceMismatches()>
pub fn StrictMode_ThreadPolicy_Builder::permit_resource_mismatches(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__permit_resource_mismatches.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
let m_strict_mode_thread_policy_builder__permit_unbuffered_io : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy$Builder", b"permitUnbufferedIo", b"()Landroid/os/StrictMode$ThreadPolicy$Builder;",
  false,
)

///|
/// Disable detection of unbuffered input/output operations.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy.Builder#permitUnbufferedIo()>
pub fn StrictMode_ThreadPolicy_Builder::permit_unbuffered_io(
  self : StrictMode_ThreadPolicy_Builder,
) -> StrictMode_ThreadPolicy_Builder {
  let value = m_strict_mode_thread_policy_builder__permit_unbuffered_io.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StrictMode_ThreadPolicy_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StrictMode_ThreadPolicy_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StrictMode_ThreadPolicy_Builder::cast(
  obj : T,
) -> StrictMode_ThreadPolicy_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
