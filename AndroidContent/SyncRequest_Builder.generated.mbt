///|
/// Builder class for a `SyncRequest`.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder>
/// java: android.content.SyncRequest$Builder
pub struct SyncRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncRequest_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncRequest_Builder with fn from_jobject(
  obj,
) {
  SyncRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncRequest_Builder with fn static_class_name() {
  Some(b"android/content/SyncRequest$Builder")
}

///|
pub impl Eq for SyncRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncRequest_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncRequest_Builder with Eq::{equal, not_equal}

///|
pub extend SyncRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend SyncRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SyncRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SyncRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncRequest_Builder {
  fn as_sync_request_builder(Self) -> SyncRequest_Builder
}

///|
pub impl IsSyncRequest_Builder for SyncRequest_Builder with fn as_sync_request_builder(
  self,
) {
  self
}

///|
pub extend SyncRequest_Builder with IsSyncRequest_Builder::{
  as_sync_request_builder,
}

///|
pub impl @JavaLang.IsObject for SyncRequest_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_sync_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"build", b"()Landroid/content/SyncRequest;",
  false,
)

///|
/// Performs validation over the request and throws the runtime exception IllegalArgumentException if this validation fails.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#build()>
pub fn SyncRequest_Builder::build(self : SyncRequest_Builder) -> SyncRequest? {
  let value = m_sync_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SyncRequest::from_jobject(obj))
  }
}

///|
let m_sync_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#Builder()>
pub fn SyncRequest_Builder::new() -> SyncRequest_Builder {
  let made = m_sync_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sync_request_builder__set_disallow_metered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"setDisallowMetered", b"(Z)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Will throw an IllegalArgumentException if called and `#setIgnoreSettings(boolean ignoreSettings)` has already been called.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#setDisallowMetered(boolean)>
pub fn SyncRequest_Builder::set_disallow_metered(
  self : SyncRequest_Builder,
  disallow : Bool,
) -> SyncRequest_Builder {
  let args = m_sync_request_builder__set_disallow_metered.borrow_args(1)
  args.set_bool(0, disallow)
  let value = m_sync_request_builder__set_disallow_metered.invoke_obj(
    self.0,
    args,
  )
  m_sync_request_builder__set_disallow_metered.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
let m_sync_request_builder__set_expedited : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"setExpedited", b"(Z)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// An expedited sync runs immediately and can preempt other non-expedited running syncs.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#setExpedited(boolean)>
pub fn SyncRequest_Builder::set_expedited(
  self : SyncRequest_Builder,
  expedited : Bool,
) -> SyncRequest_Builder {
  let args = m_sync_request_builder__set_expedited.borrow_args(1)
  args.set_bool(0, expedited)
  let value = m_sync_request_builder__set_expedited.invoke_obj(self.0, args)
  m_sync_request_builder__set_expedited.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
let m_sync_request_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Developer-provided extras handed back when sync actually occurs.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SyncRequest_Builder::set_extras(
  self : SyncRequest_Builder,
  bundle : T,
) -> SyncRequest_Builder {
  let value = m_sync_request_builder__set_extras.invoke_obj_obj(
    self.0,
    bundle.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
let m_sync_request_builder__set_ignore_backoff : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"setIgnoreBackoff", b"(Z)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Convenience function for setting `ContentResolver#SYNC_EXTRAS_IGNORE_BACKOFF`.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#setIgnoreBackoff(boolean)>
pub fn SyncRequest_Builder::set_ignore_backoff(
  self : SyncRequest_Builder,
  ignore_backoff : Bool,
) -> SyncRequest_Builder {
  let args = m_sync_request_builder__set_ignore_backoff.borrow_args(1)
  args.set_bool(0, ignore_backoff)
  let value = m_sync_request_builder__set_ignore_backoff.invoke_obj(
    self.0,
    args,
  )
  m_sync_request_builder__set_ignore_backoff.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
let m_sync_request_builder__set_ignore_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"setIgnoreSettings", b"(Z)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Convenience function for setting `ContentResolver#SYNC_EXTRAS_IGNORE_SETTINGS`.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#setIgnoreSettings(boolean)>
pub fn SyncRequest_Builder::set_ignore_settings(
  self : SyncRequest_Builder,
  ignore_settings : Bool,
) -> SyncRequest_Builder {
  let args = m_sync_request_builder__set_ignore_settings.borrow_args(1)
  args.set_bool(0, ignore_settings)
  let value = m_sync_request_builder__set_ignore_settings.invoke_obj(
    self.0,
    args,
  )
  m_sync_request_builder__set_ignore_settings.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
let m_sync_request_builder__set_manual : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"setManual", b"(Z)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Convenience function for setting `ContentResolver#SYNC_EXTRAS_MANUAL`.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#setManual(boolean)>
pub fn SyncRequest_Builder::set_manual(
  self : SyncRequest_Builder,
  is_manual : Bool,
) -> SyncRequest_Builder {
  let args = m_sync_request_builder__set_manual.borrow_args(1)
  args.set_bool(0, is_manual)
  let value = m_sync_request_builder__set_manual.invoke_obj(self.0, args)
  m_sync_request_builder__set_manual.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
let m_sync_request_builder__set_no_retry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"setNoRetry", b"(Z)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Convenience function for setting `ContentResolver#SYNC_EXTRAS_DO_NOT_RETRY`.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#setNoRetry(boolean)>
pub fn SyncRequest_Builder::set_no_retry(
  self : SyncRequest_Builder,
  no_retry : Bool,
) -> SyncRequest_Builder {
  let args = m_sync_request_builder__set_no_retry.borrow_args(1)
  args.set_bool(0, no_retry)
  let value = m_sync_request_builder__set_no_retry.invoke_obj(self.0, args)
  m_sync_request_builder__set_no_retry.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
let m_sync_request_builder__set_requires_charging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"setRequiresCharging", b"(Z)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Specify whether the sync requires the phone to be plugged in.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#setRequiresCharging(boolean)>
pub fn SyncRequest_Builder::set_requires_charging(
  self : SyncRequest_Builder,
  requires_charging : Bool,
) -> SyncRequest_Builder {
  let args = m_sync_request_builder__set_requires_charging.borrow_args(1)
  args.set_bool(0, requires_charging)
  let value = m_sync_request_builder__set_requires_charging.invoke_obj(
    self.0,
    args,
  )
  m_sync_request_builder__set_requires_charging.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
let m_sync_request_builder__set_schedule_as_expedited_job : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"setScheduleAsExpeditedJob", b"(Z)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Convenience function for setting `ContentResolver#SYNC_EXTRAS_SCHEDULE_AS_EXPEDITED_JOB`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#setScheduleAsExpeditedJob(boolean)>
pub fn SyncRequest_Builder::set_schedule_as_expedited_job(
  self : SyncRequest_Builder,
  schedule_as_expedited_job : Bool,
) -> SyncRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_sync_request_builder__set_schedule_as_expedited_job.borrow_args(
    1,
  )
  args.set_bool(0, schedule_as_expedited_job)
  let value = m_sync_request_builder__set_schedule_as_expedited_job.invoke_obj(
    self.0,
    args,
  )
  m_sync_request_builder__set_schedule_as_expedited_job.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn SyncRequest_Builder::set_schedule_as_expedited_job_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_sync_request_builder__set_sync_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"setSyncAdapter", b"(Landroid/accounts/Account;Ljava/lang/String;)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Specify an authority and account for this transfer.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#setSyncAdapter(android.accounts.Account,%20java.lang.String)>
pub fn[T : @AndroidAccounts.IsAccount] SyncRequest_Builder::set_sync_adapter(
  self : SyncRequest_Builder,
  account : T,
  authority : String,
) -> SyncRequest_Builder {
  let args = m_sync_request_builder__set_sync_adapter.borrow_args(2)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let value = m_sync_request_builder__set_sync_adapter.invoke_obj(self.0, args)
  args.drop_locals()
  m_sync_request_builder__set_sync_adapter.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
let m_sync_request_builder__sync_once : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"syncOnce", b"()Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Request that a sync occur immediately.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#syncOnce()>
pub fn SyncRequest_Builder::sync_once(
  self : SyncRequest_Builder,
) -> SyncRequest_Builder {
  let value = m_sync_request_builder__sync_once.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
let m_sync_request_builder__sync_periodic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest$Builder", b"syncPeriodic", b"(JJ)Landroid/content/SyncRequest$Builder;",
  false,
)

///|
/// Build a periodic sync.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest.Builder#syncPeriodic(long,%20long)>
pub fn SyncRequest_Builder::sync_periodic(
  self : SyncRequest_Builder,
  poll_frequency : Int64,
  before_seconds : Int64,
) -> SyncRequest_Builder {
  let args = m_sync_request_builder__sync_periodic.borrow_args(2)
  args.set_i64(0, poll_frequency)
  args.set_i64(1, before_seconds)
  let value = m_sync_request_builder__sync_periodic.invoke_obj(self.0, args)
  m_sync_request_builder__sync_periodic.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncRequest_Builder::cast(
  obj : T,
) -> SyncRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
