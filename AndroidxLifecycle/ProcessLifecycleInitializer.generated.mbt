///|
/// signature: Ljava/lang/Object;Landroidx/startup/Initializer<Landroidx/lifecycle/LifecycleOwner;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ProcessLifecycleInitializer>
/// java: androidx.lifecycle.ProcessLifecycleInitializer
pub struct ProcessLifecycleInitializer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProcessLifecycleInitializer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProcessLifecycleInitializer with fn from_jobject(
  obj,
) {
  ProcessLifecycleInitializer(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProcessLifecycleInitializer with fn static_class_name() {
  Some(b"androidx/lifecycle/ProcessLifecycleInitializer")
}

///|
pub impl Eq for ProcessLifecycleInitializer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProcessLifecycleInitializer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProcessLifecycleInitializer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProcessLifecycleInitializer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProcessLifecycleInitializer with Eq::{equal, not_equal}

///|
pub extend ProcessLifecycleInitializer with Hash::{hash_combine, hash}

///|
pub extend ProcessLifecycleInitializer with Show::{output, to_string}

///|
pub impl @debug.Debug for ProcessLifecycleInitializer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProcessLifecycleInitializer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProcessLifecycleInitializer with @debug.Debug::{to_repr}

///|
pub(open) trait IsProcessLifecycleInitializer {
  fn as_process_lifecycle_initializer(Self) -> ProcessLifecycleInitializer
}

///|
pub impl IsProcessLifecycleInitializer for ProcessLifecycleInitializer with fn as_process_lifecycle_initializer(
  self,
) {
  self
}

///|
pub extend ProcessLifecycleInitializer with IsProcessLifecycleInitializer::{
  as_process_lifecycle_initializer,
}

///|
pub impl @AndroidxStartup.IsInitializer for ProcessLifecycleInitializer with fn as_initializer(
  self,
) {
  @AndroidxStartup.Initializer::from_jobject(self.0)
}

///|
pub extend ProcessLifecycleInitializer with @AndroidxStartup.IsInitializer::{
  as_initializer,
}

///|
pub impl @JavaLang.IsObject for ProcessLifecycleInitializer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProcessLifecycleInitializer with @JavaLang.IsObject::{as_object}

///|
let m_process_lifecycle_initializer__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ProcessLifecycleInitializer", b"create", b"(Landroid/content/Context;)Landroidx/lifecycle/LifecycleOwner;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ProcessLifecycleInitializer#create(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ProcessLifecycleInitializer::create(
  self : ProcessLifecycleInitializer,
  context : T,
) -> LifecycleOwner {
  let value = m_process_lifecycle_initializer__create.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LifecycleOwner::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleOwner::from_jobject(obj)
  }
}

///|
let m_process_lifecycle_initializer__dependencies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ProcessLifecycleInitializer", b"dependencies", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/Class<+Landroidx/startup/Initializer<*>;>;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ProcessLifecycleInitializer#dependencies()>
pub fn ProcessLifecycleInitializer::dependencies(
  self : ProcessLifecycleInitializer,
) -> @JavaUtil.List[
  @JavaLang.Class[@AndroidxStartup.Initializer[@JniRuntime.JObject]],
] {
  let value = m_process_lifecycle_initializer__dependencies.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_process_lifecycle_initializer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ProcessLifecycleInitializer", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ProcessLifecycleInitializer#ProcessLifecycleInitializer()>
pub fn ProcessLifecycleInitializer::new() -> ProcessLifecycleInitializer {
  let made = m_process_lifecycle_initializer__new.invoke_new_0()
  match made {
    Some(obj) => ProcessLifecycleInitializer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProcessLifecycleInitializer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProcessLifecycleInitializer::cast(
  obj : T,
) -> ProcessLifecycleInitializer? {
  @JniRuntime.cast(obj.as_jobject())
}
