///|
/// A stack walker.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker>
/// java: java.lang.StackWalker
pub struct StackWalker(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StackWalker with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StackWalker with fn from_jobject(obj) {
  StackWalker(obj)
}

///|
pub impl @JniRuntime.JavaObject for StackWalker with fn static_class_name() {
  Some(b"java/lang/StackWalker")
}

///|
pub impl Eq for StackWalker with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StackWalker with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StackWalker with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StackWalker with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StackWalker with Eq::{equal, not_equal}

///|
pub extend StackWalker with Hash::{hash_combine, hash}

///|
pub extend StackWalker with Show::{output, to_string}

///|
pub impl @debug.Debug for StackWalker with fn to_repr(self) {
  @debug.Repr::opaque_("StackWalker", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StackWalker with @debug.Debug::{to_repr}

///|
pub(open) trait IsStackWalker {
  fn as_stack_walker(Self) -> StackWalker
}

///|
pub impl IsStackWalker for StackWalker with fn as_stack_walker(self) {
  self
}

///|
pub extend StackWalker with IsStackWalker::{as_stack_walker}

///|
pub impl IsObject for StackWalker with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend StackWalker with IsObject::{as_object}

///|
let m_stack_walker__caller_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker", b"getCallerClass", b"()Ljava/lang/Class;", false,
)

///|
/// Gets the `Class` object of the caller who invoked the method that invoked `getCallerClass`.
/// signature: ()Ljava/lang/Class<*>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker#getCallerClass()>
pub fn StackWalker::caller_class(
  self : StackWalker,
) -> Class[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker__caller_class.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
pub fn StackWalker::caller_class_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker", b"forEach", b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// Performs the given action on each element of `StackFrame` stream of the current thread, traversing from the top frame of the stack, which is the method calling this `forEach` method.
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/StackWalker$StackFrame;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker#forEach(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] StackWalker::for_each(
  self : StackWalker,
  action : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_stack_walker__for_each.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
pub fn StackWalker::for_each_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker", b"getInstance", b"(Ljava/lang/StackWalker$Option;)Ljava/lang/StackWalker;",
  true,
)

///|
/// Returns a `StackWalker` instance with the given option specifying the stack frame information it can access.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker#getInstance(java.lang.StackWalker.Option)>
pub fn[T : IsStackWalker_Option] StackWalker::get_instance(
  option : T,
) -> StackWalker? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker__get_instance.invoke_static_obj_obj(
    option.as_stack_walker_option().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(StackWalker::from_jobject(obj))
  }
}

///|
pub fn StackWalker::get_instance_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker__get_instance_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker", b"getInstance", b"(Ljava/util/Set;)Ljava/lang/StackWalker;",
  true,
)

///|
/// Returns a `StackWalker` instance with the given `options` specifying the stack frame information it can access.
/// signature: (Ljava/util/Set<Ljava/lang/StackWalker$Option;>;)Ljava/lang/StackWalker;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker#getInstance(java.util.Set)>
pub fn StackWalker::get_instance_set(
  options : @JniRuntime.JObject,
) -> StackWalker? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker__get_instance_set.invoke_static_obj_obj(
    options.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(StackWalker::from_jobject(obj))
  }
}

///|
pub fn StackWalker::get_instance_set_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker__get_instance_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker", b"getInstance", b"(Ljava/util/Set;I)Ljava/lang/StackWalker;",
  true,
)

///|
/// Returns a `StackWalker` instance with the given `options` specifying the stack frame information it can access.
/// signature: (Ljava/util/Set<Ljava/lang/StackWalker$Option;>;I)Ljava/lang/StackWalker;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker#getInstance(java.util.Set,%20int)>
pub fn StackWalker::get_instance_set_int(
  options : @JniRuntime.JObject,
  estimate_depth : Int32,
) -> StackWalker? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_stack_walker__get_instance_set_int.borrow_args(2)
  let held0 = options.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, estimate_depth)
  let value = m_stack_walker__get_instance_set_int.invoke_static_obj(args)
  m_stack_walker__get_instance_set_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(StackWalker::from_jobject(obj))
  }
}

///|
pub fn StackWalker::get_instance_set_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker", b"getInstance", b"()Ljava/lang/StackWalker;", true,
)

///|
/// Returns a `StackWalker` instance.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker#getInstance()>
pub fn StackWalker::instance() -> StackWalker? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(StackWalker::from_jobject(obj))
  }
}

///|
pub fn StackWalker::instance_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_stack_walker__walk : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackWalker", b"walk", b"(Ljava/util/function/Function;)Ljava/lang/Object;",
  false,
)

///|
/// Applies the given function to the stream of `StackFrame`s for the current thread, traversing from the top frame of the stack, which is the method calling this `walk` method.
/// signature: <T:Ljava/lang/Object;>(Ljava/util/function/Function<-Ljava/util/stream/Stream<Ljava/lang/StackWalker$StackFrame;>;+TT;>;)TT;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StackWalker#walk(java.util.function.Function)>
pub fn[W : @JavaUtilFunction.IsFunction] StackWalker::walk(
  self : StackWalker,
  function : W,
) -> Object? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_stack_walker__walk.invoke_obj_obj(
    self.0,
    function.as_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Object::from_jobject(obj))
  }
}

///|
pub fn StackWalker::walk_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] StackWalker::cast(obj : T) -> StackWalker? {
  @JniRuntime.cast(obj.as_jobject())
}
