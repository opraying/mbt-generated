///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks.Companion>
/// java: androidx.lifecycle.ReportFragment$LifecycleCallbacks$Companion
pub struct ReportFragment_LifecycleCallbacks_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReportFragment_LifecycleCallbacks_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReportFragment_LifecycleCallbacks_Companion with fn from_jobject(
  obj,
) {
  ReportFragment_LifecycleCallbacks_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReportFragment_LifecycleCallbacks_Companion with fn static_class_name() {
  Some(b"androidx/lifecycle/ReportFragment$LifecycleCallbacks$Companion")
}

///|
pub impl Eq for ReportFragment_LifecycleCallbacks_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ReportFragment_LifecycleCallbacks_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReportFragment_LifecycleCallbacks_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReportFragment_LifecycleCallbacks_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReportFragment_LifecycleCallbacks_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend ReportFragment_LifecycleCallbacks_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ReportFragment_LifecycleCallbacks_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ReportFragment_LifecycleCallbacks_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ReportFragment_LifecycleCallbacks_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReportFragment_LifecycleCallbacks_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsReportFragment_LifecycleCallbacks_Companion {
  fn as_report_fragment_lifecycle_callbacks_companion(Self) -> ReportFragment_LifecycleCallbacks_Companion
}

///|
pub impl IsReportFragment_LifecycleCallbacks_Companion for ReportFragment_LifecycleCallbacks_Companion with fn as_report_fragment_lifecycle_callbacks_companion(
  self,
) {
  self
}

///|
pub extend ReportFragment_LifecycleCallbacks_Companion with IsReportFragment_LifecycleCallbacks_Companion::{
  as_report_fragment_lifecycle_callbacks_companion,
}

///|
pub impl @JavaLang.IsObject for ReportFragment_LifecycleCallbacks_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ReportFragment_LifecycleCallbacks_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_report_fragment_lifecycle_callbacks_companion__register_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks$Companion", b"registerIn",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks.Companion#registerIn(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks_Companion::register_in(
  self : ReportFragment_LifecycleCallbacks_Companion,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks_companion__register_in.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ReportFragment_LifecycleCallbacks_Companion::cast(
  obj : T,
) -> ReportFragment_LifecycleCallbacks_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
