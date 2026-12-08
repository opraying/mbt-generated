///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.Companion>
/// java: androidx.lifecycle.ReportFragment$Companion
pub struct ReportFragment_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReportFragment_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReportFragment_Companion with fn from_jobject(
  obj,
) {
  ReportFragment_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReportFragment_Companion with fn static_class_name() {
  Some(b"androidx/lifecycle/ReportFragment$Companion")
}

///|
pub impl Eq for ReportFragment_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ReportFragment_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReportFragment_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReportFragment_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReportFragment_Companion with Eq::{equal, not_equal}

///|
pub extend ReportFragment_Companion with Hash::{hash_combine, hash}

///|
pub extend ReportFragment_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for ReportFragment_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ReportFragment_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReportFragment_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsReportFragment_Companion {
  fn as_report_fragment_companion(Self) -> ReportFragment_Companion
}

///|
pub impl IsReportFragment_Companion for ReportFragment_Companion with fn as_report_fragment_companion(
  self,
) {
  self
}

///|
pub extend ReportFragment_Companion with IsReportFragment_Companion::{
  as_report_fragment_companion,
}

///|
pub impl @JavaLang.IsObject for ReportFragment_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ReportFragment_Companion with @JavaLang.IsObject::{as_object}

///|
let m_report_fragment_companion__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$Companion", b"get", b"(Landroid/app/Activity;)Landroidx/lifecycle/ReportFragment;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.Companion#get(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_Companion::get(
  self : ReportFragment_Companion,
  receiver : T,
) -> ReportFragment {
  let value = m_report_fragment_companion__get.invoke_obj_obj(
    self.0,
    receiver.as_activity().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ReportFragment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ReportFragment::from_jobject(obj)
  }
}

///|
let m_report_fragment_companion__inject_if_needed_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$Companion", b"injectIfNeededIn", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.Companion#injectIfNeededIn(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_Companion::inject_if_needed_in(
  self : ReportFragment_Companion,
  activity : T,
) -> Unit {
  m_report_fragment_companion__inject_if_needed_in.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ReportFragment_Companion::cast(
  obj : T,
) -> ReportFragment_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
