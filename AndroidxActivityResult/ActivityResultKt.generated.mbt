///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultKt>
/// java: androidx.activity.result.ActivityResultKt
pub struct ActivityResultKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultKt with fn from_jobject(obj) {
  ActivityResultKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultKt with fn static_class_name() {
  Some(b"androidx/activity/result/ActivityResultKt")
}

///|
pub impl Eq for ActivityResultKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultKt with Eq::{equal, not_equal}

///|
pub extend ActivityResultKt with Hash::{hash_combine, hash}

///|
pub extend ActivityResultKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityResultKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityResultKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultKt {
  fn as_activity_result_kt(Self) -> ActivityResultKt
}

///|
pub impl IsActivityResultKt for ActivityResultKt with fn as_activity_result_kt(
  self,
) {
  self
}

///|
pub extend ActivityResultKt with IsActivityResultKt::{as_activity_result_kt}

///|
pub impl @JavaLang.IsObject for ActivityResultKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultKt with @JavaLang.IsObject::{as_object}

///|
let m_activity_result_kt__component1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultKt", b"component1", b"(Landroidx/activity/result/ActivityResult;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultKt#component1(androidx.activity.result.ActivityResult)>
pub fn[T : IsActivityResult] ActivityResultKt::component1(
  receiver : T,
) -> Int32 {
  let value = m_activity_result_kt__component1.invoke_static_i32_obj(
    receiver.as_activity_result().as_jobject(),
  )
  value
}

///|
let m_activity_result_kt__component2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultKt", b"component2", b"(Landroidx/activity/result/ActivityResult;)Landroid/content/Intent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultKt#component2(androidx.activity.result.ActivityResult)>
pub fn[T : IsActivityResult] ActivityResultKt::component2(
  receiver : T,
) -> @AndroidContent.Intent? {
  let value = m_activity_result_kt__component2.invoke_static_obj_obj(
    receiver.as_activity_result().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultKt::cast(
  obj : T,
) -> ActivityResultKt? {
  @JniRuntime.cast(obj.as_jobject())
}
