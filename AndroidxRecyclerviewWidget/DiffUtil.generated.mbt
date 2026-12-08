///|
/// DiffUtil is a utility class that calculates the difference between two lists and outputs a list of update operations that converts the first list into the second one.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil>
/// java: androidx.recyclerview.widget.DiffUtil
pub struct DiffUtil(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DiffUtil with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DiffUtil with fn from_jobject(obj) {
  DiffUtil(obj)
}

///|
pub impl @JniRuntime.JavaObject for DiffUtil with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/DiffUtil")
}

///|
pub impl Eq for DiffUtil with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DiffUtil with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DiffUtil with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DiffUtil with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DiffUtil with Eq::{equal, not_equal}

///|
pub extend DiffUtil with Hash::{hash_combine, hash}

///|
pub extend DiffUtil with Show::{output, to_string}

///|
pub impl @debug.Debug for DiffUtil with fn to_repr(self) {
  @debug.Repr::opaque_("DiffUtil", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DiffUtil with @debug.Debug::{to_repr}

///|
pub(open) trait IsDiffUtil {
  fn as_diff_util(Self) -> DiffUtil
}

///|
pub impl IsDiffUtil for DiffUtil with fn as_diff_util(self) {
  self
}

///|
pub extend DiffUtil with IsDiffUtil::{as_diff_util}

///|
pub impl @JavaLang.IsObject for DiffUtil with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DiffUtil with @JavaLang.IsObject::{as_object}

///|
let m_diff_util__calculate_diff : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil", b"calculateDiff", b"(Landroidx/recyclerview/widget/DiffUtil$Callback;)Landroidx/recyclerview/widget/DiffUtil$DiffResult;",
  true,
)

///|
/// Calculates the list of update operations that can covert one list into the other one.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil#calculateDiff(androidx.recyclerview.widget.DiffUtil.Callback)>
pub fn[T : IsDiffUtil_Callback] DiffUtil::calculate_diff(
  cb : T,
) -> DiffUtil_DiffResult {
  let value = m_diff_util__calculate_diff.invoke_static_obj_obj(
    cb.as_diff_util_callback().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DiffUtil_DiffResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DiffUtil_DiffResult::from_jobject(obj)
  }
}

///|
let m_diff_util__calculate_diff_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil", b"calculateDiff", b"(Landroidx/recyclerview/widget/DiffUtil$Callback;Z)Landroidx/recyclerview/widget/DiffUtil$DiffResult;",
  true,
)

///|
/// Calculates the list of update operations that can covert one list into the other one.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil#calculateDiff(androidx.recyclerview.widget.DiffUtil.Callback,%20boolean)>
pub fn[T : IsDiffUtil_Callback] DiffUtil::calculate_diff_bool(
  cb : T,
  detect_moves : Bool,
) -> DiffUtil_DiffResult {
  let args = m_diff_util__calculate_diff_bool.borrow_args(2)
  let held0 = cb.as_diff_util_callback().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, detect_moves)
  let value = m_diff_util__calculate_diff_bool.invoke_static_obj(args)
  m_diff_util__calculate_diff_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DiffUtil_DiffResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DiffUtil_DiffResult::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DiffUtil::cast(obj : T) -> DiffUtil? {
  @JniRuntime.cast(obj.as_jobject())
}
