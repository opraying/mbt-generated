///|
/// java: android.app.assist.AssistContent
/// shell: name only
pub struct AssistContent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AssistContent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AssistContent with fn from_jobject(obj) {
  AssistContent(obj)
}

///|
pub impl @JniRuntime.JavaObject for AssistContent with fn static_class_name() {
  Some(b"android/app/assist/AssistContent")
}

///|
pub impl Eq for AssistContent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AssistContent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AssistContent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AssistContent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AssistContent with Eq::{equal, not_equal}

///|
pub extend AssistContent with Hash::{hash_combine, hash}

///|
pub extend AssistContent with Show::{output, to_string}

///|
pub impl @debug.Debug for AssistContent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AssistContent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AssistContent with @debug.Debug::{to_repr}

///|
pub(open) trait IsAssistContent {
  fn as_assist_content(Self) -> AssistContent
}

///|
pub impl IsAssistContent for AssistContent with fn as_assist_content(self) {
  self
}

///|
pub extend AssistContent with IsAssistContent::{as_assist_content}
