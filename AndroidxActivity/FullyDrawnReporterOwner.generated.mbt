///|
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporterOwner>
/// java: androidx.activity.FullyDrawnReporterOwner
pub struct FullyDrawnReporterOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FullyDrawnReporterOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FullyDrawnReporterOwner with fn from_jobject(
  obj,
) {
  FullyDrawnReporterOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for FullyDrawnReporterOwner with fn static_class_name() {
  Some(b"androidx/activity/FullyDrawnReporterOwner")
}

///|
pub impl Eq for FullyDrawnReporterOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FullyDrawnReporterOwner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FullyDrawnReporterOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FullyDrawnReporterOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FullyDrawnReporterOwner with Eq::{equal, not_equal}

///|
pub extend FullyDrawnReporterOwner with Hash::{hash_combine, hash}

///|
pub extend FullyDrawnReporterOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for FullyDrawnReporterOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FullyDrawnReporterOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FullyDrawnReporterOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsFullyDrawnReporterOwner {
  fn as_fully_drawn_reporter_owner(Self) -> FullyDrawnReporterOwner
}

///|
pub impl IsFullyDrawnReporterOwner for FullyDrawnReporterOwner with fn as_fully_drawn_reporter_owner(
  self,
) {
  self
}

///|
pub extend FullyDrawnReporterOwner with IsFullyDrawnReporterOwner::{
  as_fully_drawn_reporter_owner,
}

///|
pub impl @JavaLang.IsObject for FullyDrawnReporterOwner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FullyDrawnReporterOwner with @JavaLang.IsObject::{as_object}

///|
let m_fully_drawn_reporter_owner__fully_drawn_reporter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/FullyDrawnReporterOwner", b"getFullyDrawnReporter", b"()Landroidx/activity/FullyDrawnReporter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/FullyDrawnReporterOwner#getFullyDrawnReporter()>
pub fn FullyDrawnReporterOwner::fully_drawn_reporter(
  self : FullyDrawnReporterOwner,
) -> FullyDrawnReporter {
  let value = m_fully_drawn_reporter_owner__fully_drawn_reporter.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FullyDrawnReporter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FullyDrawnReporter::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FullyDrawnReporterOwner::cast(
  obj : T,
) -> FullyDrawnReporterOwner? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.activity.FullyDrawnReporterOwner.getFullyDrawnReporter`.
pub fn FullyDrawnReporterOwner::implement(
  fully_drawn_reporter : () -> FullyDrawnReporter raise?,
) -> FullyDrawnReporterOwner raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/activity/FullyDrawnReporterOwner"],
    (__sig, _args) => {
      if __sig ==
        "getFullyDrawnReporter()Landroidx/activity/FullyDrawnReporter;" {
        Some(fully_drawn_reporter().as_jobject())
      } else {
        None
      }
    },
  )
  FullyDrawnReporterOwner::from_jobject(__proxy)
}
