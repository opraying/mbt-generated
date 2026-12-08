///|
/// Utility class for constructing synthetic back stacks for cross-task navigation on Android 3.0 and newer.
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder>
/// java: android.app.TaskStackBuilder
pub struct TaskStackBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TaskStackBuilder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TaskStackBuilder with fn from_jobject(obj) {
  TaskStackBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TaskStackBuilder with fn static_class_name() {
  Some(b"android/app/TaskStackBuilder")
}

///|
pub impl Eq for TaskStackBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TaskStackBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TaskStackBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TaskStackBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TaskStackBuilder with Eq::{equal, not_equal}

///|
pub extend TaskStackBuilder with Hash::{hash_combine, hash}

///|
pub extend TaskStackBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TaskStackBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TaskStackBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TaskStackBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTaskStackBuilder {
  fn as_task_stack_builder(Self) -> TaskStackBuilder
}

///|
pub impl IsTaskStackBuilder for TaskStackBuilder with fn as_task_stack_builder(
  self,
) {
  self
}

///|
pub extend TaskStackBuilder with IsTaskStackBuilder::{as_task_stack_builder}

///|
pub impl @JavaLang.IsObject for TaskStackBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TaskStackBuilder with @JavaLang.IsObject::{as_object}

///|
let m_task_stack_builder__add_next_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"addNextIntent", b"(Landroid/content/Intent;)Landroid/app/TaskStackBuilder;",
  false,
)

///|
/// Add a new Intent to the task stack.
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#addNextIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TaskStackBuilder::add_next_intent(
  self : TaskStackBuilder,
  next_intent : T,
) -> TaskStackBuilder {
  let value = m_task_stack_builder__add_next_intent.invoke_obj_obj(
    self.0,
    next_intent.as_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TaskStackBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TaskStackBuilder::from_jobject(obj)
  }
}

///|
let m_task_stack_builder__add_next_intent_with_parent_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"addNextIntentWithParentStack", b"(Landroid/content/Intent;)Landroid/app/TaskStackBuilder;",
  false,
)

///|
/// Add a new Intent with the resolved chain of parents for the target activity to the task stack.
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#addNextIntentWithParentStack(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TaskStackBuilder::add_next_intent_with_parent_stack(
  self : TaskStackBuilder,
  next_intent : T,
) -> TaskStackBuilder {
  let value = m_task_stack_builder__add_next_intent_with_parent_stack.invoke_obj_obj(
    self.0,
    next_intent.as_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TaskStackBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TaskStackBuilder::from_jobject(obj)
  }
}

///|
let m_task_stack_builder__add_parent_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"addParentStack", b"(Landroid/app/Activity;)Landroid/app/TaskStackBuilder;",
  false,
)

///|
/// Add the activity parent chain as specified by the `Activity#getParentActivityIntent() getParentActivityIntent()` method of the activity specified and the `android.R.attr#parentActivityName parentActivityName`
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#addParentStack(android.app.Activity)>
pub fn[T : IsActivity] TaskStackBuilder::add_parent_stack(
  self : TaskStackBuilder,
  source_activity : T,
) -> TaskStackBuilder {
  let value = m_task_stack_builder__add_parent_stack.invoke_obj_obj(
    self.0,
    source_activity.as_activity().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TaskStackBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TaskStackBuilder::from_jobject(obj)
  }
}

///|
let m_task_stack_builder__add_parent_stack_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"addParentStack", b"(Ljava/lang/Class;)Landroid/app/TaskStackBuilder;",
  false,
)

///|
/// Add the activity parent chain as specified by the `android.R.attr#parentActivityName parentActivityName` attribute of the activity (or activity-alias) element in the application's manifest
/// signature: (Ljava/lang/Class<*>;)Landroid/app/TaskStackBuilder;
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#addParentStack(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TaskStackBuilder::add_parent_stack_class(
  self : TaskStackBuilder,
  source_activity_class : T,
) -> TaskStackBuilder {
  let value = m_task_stack_builder__add_parent_stack_class.invoke_obj_obj(
    self.0,
    source_activity_class.as_class().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TaskStackBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TaskStackBuilder::from_jobject(obj)
  }
}

///|
let m_task_stack_builder__add_parent_stack_component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"addParentStack", b"(Landroid/content/ComponentName;)Landroid/app/TaskStackBuilder;",
  false,
)

///|
/// Add the activity parent chain as specified by the `android.R.attr#parentActivityName parentActivityName` attribute of the activity (or activity-alias) element in the application's manifest
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#addParentStack(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] TaskStackBuilder::add_parent_stack_component_name(
  self : TaskStackBuilder,
  source_activity_name : T,
) -> TaskStackBuilder {
  let value = m_task_stack_builder__add_parent_stack_component_name.invoke_obj_obj(
    self.0,
    source_activity_name.as_component_name().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TaskStackBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TaskStackBuilder::from_jobject(obj)
  }
}

///|
let m_task_stack_builder__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"create", b"(Landroid/content/Context;)Landroid/app/TaskStackBuilder;",
  true,
)

///|
/// Return a new TaskStackBuilder for launching a fresh task stack consisting of a series of activities.
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#create(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] TaskStackBuilder::create(
  context : T,
) -> TaskStackBuilder? {
  let value = m_task_stack_builder__create.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TaskStackBuilder::from_jobject(obj))
  }
}

///|
let m_task_stack_builder__edit_intent_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"editIntentAt", b"(I)Landroid/content/Intent;",
  false,
)

///|
/// Return the intent at the specified index for modification.
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#editIntentAt(int)>
pub fn TaskStackBuilder::edit_intent_at(
  self : TaskStackBuilder,
  index : Int32,
) -> @AndroidContent.Intent? {
  let value = m_task_stack_builder__edit_intent_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_task_stack_builder__get_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"getPendingIntent", b"(II)Landroid/app/PendingIntent;",
  false,
)

///|
/// Obtain a `PendingIntent` for launching the task constructed by this builder so far.
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#getPendingIntent(int,%20int)>
pub fn TaskStackBuilder::get_pending_intent(
  self : TaskStackBuilder,
  request_code : Int32,
  flags : Int32,
) -> PendingIntent? {
  let value = m_task_stack_builder__get_pending_intent.invoke_obj_i32_i32(
    self.0,
    request_code,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_task_stack_builder__get_pending_intent_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"getPendingIntent", b"(IILandroid/os/Bundle;)Landroid/app/PendingIntent;",
  false,
)

///|
/// Obtain a `PendingIntent` for launching the task constructed by this builder so far.
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#getPendingIntent(int,%20int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TaskStackBuilder::get_pending_intent_bundle(
  self : TaskStackBuilder,
  request_code : Int32,
  flags : Int32,
  options : T,
) -> PendingIntent? {
  let args = m_task_stack_builder__get_pending_intent_bundle.borrow_args(3)
  args.set_i32(0, request_code)
  args.set_i32(1, flags)
  let held2 = options.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_task_stack_builder__get_pending_intent_bundle.invoke_obj(
    self.0,
    args,
  )
  m_task_stack_builder__get_pending_intent_bundle.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_task_stack_builder__intent_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"getIntentCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#getIntentCount()>
pub fn TaskStackBuilder::intent_count(self : TaskStackBuilder) -> Int32 {
  let value = m_task_stack_builder__intent_count.invoke_i32_0(self.0)
  value
}

///|
let m_task_stack_builder__intents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"getIntents", b"()[Landroid/content/Intent;",
  false,
)

///|
/// Return an array containing the intents added to this builder.
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#getIntents()>
pub fn TaskStackBuilder::intents(
  self : TaskStackBuilder,
) -> @JniRuntime.JObjectArray[@AndroidContent.Intent] {
  let value = m_task_stack_builder__intents.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_task_stack_builder__start_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"startActivities", b"()V", false,
)

///|
/// Start the task stack constructed by this builder.
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#startActivities()>
pub fn TaskStackBuilder::start_activities(self : TaskStackBuilder) -> Unit {
  m_task_stack_builder__start_activities.invoke_void_0(self.0)
}

///|
let m_task_stack_builder__start_activities_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskStackBuilder", b"startActivities", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Start the task stack constructed by this builder.
/// Docs: <https://developer.android.com/reference/android/app/TaskStackBuilder#startActivities(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TaskStackBuilder::start_activities_bundle(
  self : TaskStackBuilder,
  options : T,
) -> Unit {
  m_task_stack_builder__start_activities_bundle.invoke_void_obj(
    self.0,
    options.as_bundle().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TaskStackBuilder::cast(
  obj : T,
) -> TaskStackBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
