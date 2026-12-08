///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/TaskStackBuilder.SupportParentable>
/// java: androidx.core.app.TaskStackBuilder$SupportParentable
pub struct TaskStackBuilder_SupportParentable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TaskStackBuilder_SupportParentable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TaskStackBuilder_SupportParentable with fn from_jobject(
  obj,
) {
  TaskStackBuilder_SupportParentable(obj)
}

///|
pub impl @JniRuntime.JavaObject for TaskStackBuilder_SupportParentable with fn static_class_name() {
  Some(b"androidx/core/app/TaskStackBuilder$SupportParentable")
}

///|
pub impl Eq for TaskStackBuilder_SupportParentable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TaskStackBuilder_SupportParentable with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TaskStackBuilder_SupportParentable with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TaskStackBuilder_SupportParentable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TaskStackBuilder_SupportParentable with Eq::{equal, not_equal}

///|
pub extend TaskStackBuilder_SupportParentable with Hash::{hash_combine, hash}

///|
pub extend TaskStackBuilder_SupportParentable with Show::{output, to_string}

///|
pub impl @debug.Debug for TaskStackBuilder_SupportParentable with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TaskStackBuilder_SupportParentable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TaskStackBuilder_SupportParentable with @debug.Debug::{to_repr}

///|
pub(open) trait IsTaskStackBuilder_SupportParentable {
  fn as_task_stack_builder_support_parentable(Self) -> TaskStackBuilder_SupportParentable
}

///|
pub impl IsTaskStackBuilder_SupportParentable for TaskStackBuilder_SupportParentable with fn as_task_stack_builder_support_parentable(
  self,
) {
  self
}

///|
pub extend TaskStackBuilder_SupportParentable with IsTaskStackBuilder_SupportParentable::{
  as_task_stack_builder_support_parentable,
}

///|
pub impl @JavaLang.IsObject for TaskStackBuilder_SupportParentable with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TaskStackBuilder_SupportParentable with @JavaLang.IsObject::{
  as_object,
}

///|
let m_task_stack_builder_support_parentable__support_parent_activity_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/TaskStackBuilder$SupportParentable", b"getSupportParentActivityIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/TaskStackBuilder.SupportParentable#getSupportParentActivityIntent()>
pub fn TaskStackBuilder_SupportParentable::support_parent_activity_intent(
  self : TaskStackBuilder_SupportParentable,
) -> @AndroidContent.Intent? {
  let value = m_task_stack_builder_support_parentable__support_parent_activity_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TaskStackBuilder_SupportParentable::cast(
  obj : T,
) -> TaskStackBuilder_SupportParentable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.TaskStackBuilder$SupportParentable.getSupportParentActivityIntent`.
pub fn TaskStackBuilder_SupportParentable::implement(
  support_parent_activity_intent : () -> @AndroidContent.Intent? raise?,
) -> TaskStackBuilder_SupportParentable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/TaskStackBuilder$SupportParentable"],
    (__sig, _args) => {
      if __sig == "getSupportParentActivityIntent()Landroid/content/Intent;" {
        match support_parent_activity_intent() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  TaskStackBuilder_SupportParentable::from_jobject(__proxy)
}
