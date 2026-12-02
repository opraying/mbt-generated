/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult.Companion>
/// java: androidx.activity.result.ActivityResult$Companion
pub struct ActivityResult_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResult_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResult_Companion with from_jobject(obj) {
  ActivityResult_Companion(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResult_Companion with static_class_name() {
  Some(b"androidx/activity/result/ActivityResult$Companion")
}

pub impl Eq for ActivityResult_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResult_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResult_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResult_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResult_Companion with Eq::{equal, not_equal}

pub extend ActivityResult_Companion with Hash::{hash_combine, hash}

pub extend ActivityResult_Companion with Show::{output, to_string}

pub impl @debug.Debug for ActivityResult_Companion with to_repr(self) {
  @debug.Repr::opaque_("ActivityResult_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResult_Companion with @debug.Debug::{to_repr}

pub(open) trait IsActivityResult_Companion {
  as_activity_result_companion(Self) -> ActivityResult_Companion
}

pub impl IsActivityResult_Companion for ActivityResult_Companion with as_activity_result_companion(self) {
  self
}

pub extend ActivityResult_Companion with IsActivityResult_Companion::{as_activity_result_companion}

pub impl @JavaLang.IsObject for ActivityResult_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResult_Companion with @JavaLang.IsObject::{as_object}

let m_activity_result_companion__result_code_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/activity/result/ActivityResult$Companion", b"resultCodeToString", b"(I)Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResult.Companion#resultCodeToString(int)>
pub fn ActivityResult_Companion::result_code_to_string(self : ActivityResult_Companion, result_code : Int) -> String {
  let value = m_activity_result_companion__result_code_to_string.invoke_string_i32(self.0, result_code)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

pub fn[T : @JniRuntime.JavaObject] ActivityResult_Companion::cast(obj : T) -> ActivityResult_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

