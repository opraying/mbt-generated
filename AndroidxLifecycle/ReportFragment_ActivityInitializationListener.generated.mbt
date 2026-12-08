///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.ActivityInitializationListener>
/// java: androidx.lifecycle.ReportFragment$ActivityInitializationListener
pub struct ReportFragment_ActivityInitializationListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReportFragment_ActivityInitializationListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReportFragment_ActivityInitializationListener with fn from_jobject(
  obj,
) {
  ReportFragment_ActivityInitializationListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReportFragment_ActivityInitializationListener with fn static_class_name() {
  Some(b"androidx/lifecycle/ReportFragment$ActivityInitializationListener")
}

///|
pub impl Eq for ReportFragment_ActivityInitializationListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ReportFragment_ActivityInitializationListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReportFragment_ActivityInitializationListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReportFragment_ActivityInitializationListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReportFragment_ActivityInitializationListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ReportFragment_ActivityInitializationListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ReportFragment_ActivityInitializationListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ReportFragment_ActivityInitializationListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ReportFragment_ActivityInitializationListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReportFragment_ActivityInitializationListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsReportFragment_ActivityInitializationListener {
  fn as_report_fragment_activity_initialization_listener(Self) -> ReportFragment_ActivityInitializationListener
}

///|
pub impl IsReportFragment_ActivityInitializationListener for ReportFragment_ActivityInitializationListener with fn as_report_fragment_activity_initialization_listener(
  self,
) {
  self
}

///|
pub extend ReportFragment_ActivityInitializationListener with IsReportFragment_ActivityInitializationListener::{
  as_report_fragment_activity_initialization_listener,
}

///|
pub impl @JavaLang.IsObject for ReportFragment_ActivityInitializationListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ReportFragment_ActivityInitializationListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_report_fragment_activity_initialization_listener__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$ActivityInitializationListener", b"onCreate",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.ActivityInitializationListener#onCreate()>
pub fn ReportFragment_ActivityInitializationListener::on_create(
  self : ReportFragment_ActivityInitializationListener,
) -> Unit {
  m_report_fragment_activity_initialization_listener__on_create.invoke_void_0(
    self.0,
  )
}

///|
let m_report_fragment_activity_initialization_listener__on_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$ActivityInitializationListener", b"onResume",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.ActivityInitializationListener#onResume()>
pub fn ReportFragment_ActivityInitializationListener::on_resume(
  self : ReportFragment_ActivityInitializationListener,
) -> Unit {
  m_report_fragment_activity_initialization_listener__on_resume.invoke_void_0(
    self.0,
  )
}

///|
let m_report_fragment_activity_initialization_listener__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$ActivityInitializationListener", b"onStart",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.ActivityInitializationListener#onStart()>
pub fn ReportFragment_ActivityInitializationListener::on_start(
  self : ReportFragment_ActivityInitializationListener,
) -> Unit {
  m_report_fragment_activity_initialization_listener__on_start.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ReportFragment_ActivityInitializationListener::cast(
  obj : T,
) -> ReportFragment_ActivityInitializationListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.lifecycle.ReportFragment$ActivityInitializationListener`.
pub fn ReportFragment_ActivityInitializationListener::implement(
  on_create? : () -> Unit raise?,
  on_start? : () -> Unit raise?,
  on_resume? : () -> Unit raise?,
) -> ReportFragment_ActivityInitializationListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/lifecycle/ReportFragment$ActivityInitializationListener"],
    (__sig, _args) => {
      if __sig == "onCreate()V" {
        match on_create {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onStart()V" {
        match on_start {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onResume()V" {
        match on_resume {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  ReportFragment_ActivityInitializationListener::from_jobject(__proxy)
}
