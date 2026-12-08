///|
/// Information about a particular kind of Intent that is being monitored.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor>
/// java: android.app.Instrumentation$ActivityMonitor
pub struct Instrumentation_ActivityMonitor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Instrumentation_ActivityMonitor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Instrumentation_ActivityMonitor with fn from_jobject(
  obj,
) {
  Instrumentation_ActivityMonitor(obj)
}

///|
pub impl @JniRuntime.JavaObject for Instrumentation_ActivityMonitor with fn static_class_name() {
  Some(b"android/app/Instrumentation$ActivityMonitor")
}

///|
pub impl Eq for Instrumentation_ActivityMonitor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Instrumentation_ActivityMonitor with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Instrumentation_ActivityMonitor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Instrumentation_ActivityMonitor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Instrumentation_ActivityMonitor with Eq::{equal, not_equal}

///|
pub extend Instrumentation_ActivityMonitor with Hash::{hash_combine, hash}

///|
pub extend Instrumentation_ActivityMonitor with Show::{output, to_string}

///|
pub impl @debug.Debug for Instrumentation_ActivityMonitor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Instrumentation_ActivityMonitor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Instrumentation_ActivityMonitor with @debug.Debug::{to_repr}

///|
pub(open) trait IsInstrumentation_ActivityMonitor {
  fn as_instrumentation_activity_monitor(Self) -> Instrumentation_ActivityMonitor
}

///|
pub impl IsInstrumentation_ActivityMonitor for Instrumentation_ActivityMonitor with fn as_instrumentation_activity_monitor(
  self,
) {
  self
}

///|
pub extend Instrumentation_ActivityMonitor with IsInstrumentation_ActivityMonitor::{
  as_instrumentation_activity_monitor,
}

///|
pub impl @JavaLang.IsObject for Instrumentation_ActivityMonitor with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Instrumentation_ActivityMonitor with @JavaLang.IsObject::{as_object}

///|
let m_instrumentation_activity_monitor__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"getFilter", b"()Landroid/content/IntentFilter;",
  false,
)

///|
/// Retrieve the filter associated with this ActivityMonitor.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#getFilter()>
pub fn Instrumentation_ActivityMonitor::filter(
  self : Instrumentation_ActivityMonitor,
) -> @AndroidContent.IntentFilter? {
  let value = m_instrumentation_activity_monitor__filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.IntentFilter::from_jobject(obj))
  }
}

///|
let m_instrumentation_activity_monitor__hits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"getHits", b"()I", false,
)

///|
/// Retrieve the number of times the monitor has been hit so far.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#getHits()>
pub fn Instrumentation_ActivityMonitor::hits(
  self : Instrumentation_ActivityMonitor,
) -> Int32 {
  let value = m_instrumentation_activity_monitor__hits.invoke_i32_0(self.0)
  value
}

///|
let m_instrumentation_activity_monitor__is_blocking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"isBlocking", b"()Z", false,
)

///|
/// Check whether this monitor blocks activity starts (not allowing the actual activity to run) or allows them to execute normally.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#isBlocking()>
pub fn Instrumentation_ActivityMonitor::is_blocking(
  self : Instrumentation_ActivityMonitor,
) -> Bool {
  let value = m_instrumentation_activity_monitor__is_blocking.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_instrumentation_activity_monitor__last_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"getLastActivity", b"()Landroid/app/Activity;",
  false,
)

///|
/// Retrieve the most recent activity class that was seen by this monitor.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#getLastActivity()>
pub fn Instrumentation_ActivityMonitor::last_activity(
  self : Instrumentation_ActivityMonitor,
) -> Activity? {
  let value = m_instrumentation_activity_monitor__last_activity.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_instrumentation_activity_monitor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"<init>", b"(Landroid/content/IntentFilter;Landroid/app/Instrumentation$ActivityResult;Z)V",
  false,
)

///|
/// Create a new ActivityMonitor that looks for a particular kind of intent to be started.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#ActivityMonitor(android.content.IntentFilter,%20android.app.Instrumentation.ActivityResult,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsIntentFilter,
  T1 : IsInstrumentation_ActivityResult,
] Instrumentation_ActivityMonitor::new(
  which : T0,
  result : T1,
  block : Bool,
) -> Instrumentation_ActivityMonitor {
  let args = m_instrumentation_activity_monitor__new.borrow_args(3)
  let held0 = which.as_intent_filter().as_jobject()
  args.set_obj(0, held0)
  let held1 = result.as_instrumentation_activity_result().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, block)
  let made = m_instrumentation_activity_monitor__new.invoke_new(args)
  m_instrumentation_activity_monitor__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Instrumentation_ActivityMonitor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Instrumentation_ActivityMonitor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_instrumentation_activity_monitor__new_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"<init>", b"()V", false,
)

///|
/// Create a new ActivityMonitor that can be used for intercepting any activity to be started.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#ActivityMonitor()>
pub fn Instrumentation_ActivityMonitor::new_noargs() -> Instrumentation_ActivityMonitor {
  let made = m_instrumentation_activity_monitor__new_noargs.invoke_new_0()
  match made {
    Some(obj) => Instrumentation_ActivityMonitor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Instrumentation_ActivityMonitor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_instrumentation_activity_monitor__new_string_activity_result_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"<init>", b"(Ljava/lang/String;Landroid/app/Instrumentation$ActivityResult;Z)V",
  false,
)

///|
/// Create a new ActivityMonitor that looks for a specific activity class to be started.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#ActivityMonitor(java.lang.String,%20android.app.Instrumentation.ActivityResult,%20boolean)>
pub fn[T : IsInstrumentation_ActivityResult] Instrumentation_ActivityMonitor::new_string_activity_result_bool(
  cls : String,
  result : T,
  block : Bool,
) -> Instrumentation_ActivityMonitor {
  let args = m_instrumentation_activity_monitor__new_string_activity_result_bool.borrow_args(
    3,
  )
  args.set_string(0, cls)
  let held1 = result.as_instrumentation_activity_result().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, block)
  let made = m_instrumentation_activity_monitor__new_string_activity_result_bool.invoke_new(
    args,
  )
  args.drop_locals()
  m_instrumentation_activity_monitor__new_string_activity_result_bool.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Instrumentation_ActivityMonitor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Instrumentation_ActivityMonitor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_instrumentation_activity_monitor__on_start_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"onStartActivity", b"(Landroid/content/Intent;)Landroid/app/Instrumentation$ActivityResult;",
  false,
)

///|
/// Used for intercepting any started activity.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#onStartActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Instrumentation_ActivityMonitor::on_start_activity(
  self : Instrumentation_ActivityMonitor,
  intent : T,
) -> Instrumentation_ActivityResult? {
  let value = m_instrumentation_activity_monitor__on_start_activity.invoke_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Instrumentation_ActivityResult::from_jobject(obj))
  }
}

///|
let m_instrumentation_activity_monitor__result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"getResult", b"()Landroid/app/Instrumentation$ActivityResult;",
  false,
)

///|
/// Retrieve the result associated with this ActivityMonitor, or null if none.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#getResult()>
pub fn Instrumentation_ActivityMonitor::result(
  self : Instrumentation_ActivityMonitor,
) -> Instrumentation_ActivityResult? {
  let value = m_instrumentation_activity_monitor__result.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Instrumentation_ActivityResult::from_jobject(obj))
  }
}

///|
let m_instrumentation_activity_monitor__wait_for_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"waitForActivity", b"()Landroid/app/Activity;",
  false,
)

///|
/// Block until an Activity is created that matches this monitor, returning the resulting activity.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#waitForActivity()>
pub fn Instrumentation_ActivityMonitor::wait_for_activity(
  self : Instrumentation_ActivityMonitor,
) -> Activity? {
  let value = m_instrumentation_activity_monitor__wait_for_activity.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_instrumentation_activity_monitor__wait_for_activity_with_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityMonitor", b"waitForActivityWithTimeout",
  b"(J)Landroid/app/Activity;", false,
)

///|
/// Block until an Activity is created that matches this monitor, returning the resulting activity or till the timeOut period expires.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityMonitor#waitForActivityWithTimeout(long)>
pub fn Instrumentation_ActivityMonitor::wait_for_activity_with_timeout(
  self : Instrumentation_ActivityMonitor,
  time_out : Int64,
) -> Activity? {
  let value = m_instrumentation_activity_monitor__wait_for_activity_with_timeout.invoke_obj_i64(
    self.0,
    time_out,
  )
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Instrumentation_ActivityMonitor::cast(
  obj : T,
) -> Instrumentation_ActivityMonitor? {
  @JniRuntime.cast(obj.as_jobject())
}
