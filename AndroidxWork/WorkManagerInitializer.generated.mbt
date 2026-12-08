///|
/// Initializes `androidx.work.WorkManager` using `androidx.startup`.
/// signature: Ljava/lang/Object;Landroidx/startup/Initializer<Landroidx/work/WorkManager;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManagerInitializer>
/// java: androidx.work.WorkManagerInitializer
pub struct WorkManagerInitializer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkManagerInitializer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkManagerInitializer with fn from_jobject(
  obj,
) {
  WorkManagerInitializer(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkManagerInitializer with fn static_class_name() {
  Some(b"androidx/work/WorkManagerInitializer")
}

///|
pub impl Eq for WorkManagerInitializer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkManagerInitializer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkManagerInitializer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkManagerInitializer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkManagerInitializer with Eq::{equal, not_equal}

///|
pub extend WorkManagerInitializer with Hash::{hash_combine, hash}

///|
pub extend WorkManagerInitializer with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkManagerInitializer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkManagerInitializer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkManagerInitializer with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkManagerInitializer {
  fn as_work_manager_initializer(Self) -> WorkManagerInitializer
}

///|
pub impl IsWorkManagerInitializer for WorkManagerInitializer with fn as_work_manager_initializer(
  self,
) {
  self
}

///|
pub extend WorkManagerInitializer with IsWorkManagerInitializer::{
  as_work_manager_initializer,
}

///|
pub impl @AndroidxStartup.IsInitializer for WorkManagerInitializer with fn as_initializer(
  self,
) {
  @AndroidxStartup.Initializer::from_jobject(self.0)
}

///|
pub extend WorkManagerInitializer with @AndroidxStartup.IsInitializer::{
  as_initializer,
}

///|
pub impl @JavaLang.IsObject for WorkManagerInitializer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkManagerInitializer with @JavaLang.IsObject::{as_object}

///|
let m_work_manager_initializer__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManagerInitializer", b"create", b"(Landroid/content/Context;)Landroidx/work/WorkManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManagerInitializer#create(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WorkManagerInitializer::create(
  self : WorkManagerInitializer,
  context : T,
) -> WorkManager {
  let value = m_work_manager_initializer__create.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkManager::from_jobject(obj)
  }
}

///|
let m_work_manager_initializer__dependencies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManagerInitializer", b"dependencies", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/Class<+Landroidx/startup/Initializer<*>;>;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManagerInitializer#dependencies()>
pub fn WorkManagerInitializer::dependencies(
  self : WorkManagerInitializer,
) -> @JavaUtil.List[
  @JavaLang.Class[@AndroidxStartup.Initializer[@JniRuntime.JObject]],
] {
  let value = m_work_manager_initializer__dependencies.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_work_manager_initializer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManagerInitializer", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManagerInitializer#WorkManagerInitializer()>
pub fn WorkManagerInitializer::new() -> WorkManagerInitializer {
  let made = m_work_manager_initializer__new.invoke_new_0()
  match made {
    Some(obj) => WorkManagerInitializer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkManagerInitializer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkManagerInitializer::cast(
  obj : T,
) -> WorkManagerInitializer? {
  @JniRuntime.cast(obj.as_jobject())
}
