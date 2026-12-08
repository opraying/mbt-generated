///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FlowExtKt>
/// java: androidx.lifecycle.FlowExtKt
pub struct FlowExtKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FlowExtKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FlowExtKt with fn from_jobject(obj) {
  FlowExtKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for FlowExtKt with fn static_class_name() {
  Some(b"androidx/lifecycle/FlowExtKt")
}

///|
pub impl Eq for FlowExtKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FlowExtKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FlowExtKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FlowExtKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FlowExtKt with Eq::{equal, not_equal}

///|
pub extend FlowExtKt with Hash::{hash_combine, hash}

///|
pub extend FlowExtKt with Show::{output, to_string}

///|
pub impl @debug.Debug for FlowExtKt with fn to_repr(self) {
  @debug.Repr::opaque_("FlowExtKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FlowExtKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsFlowExtKt {
  fn as_flow_ext_kt(Self) -> FlowExtKt
}

///|
pub impl IsFlowExtKt for FlowExtKt with fn as_flow_ext_kt(self) {
  self
}

///|
pub extend FlowExtKt with IsFlowExtKt::{as_flow_ext_kt}

///|
pub impl @JavaLang.IsObject for FlowExtKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FlowExtKt with @JavaLang.IsObject::{as_object}

///|
let m_flow_ext_kt__flow_with_lifecycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/FlowExtKt", b"flowWithLifecycle", b"(Lkotlinx/coroutines/flow/Flow;Landroidx/lifecycle/Lifecycle;Landroidx/lifecycle/Lifecycle$State;)Lkotlinx/coroutines/flow/Flow;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Lkotlinx/coroutines/flow/Flow<+TT;>;Landroidx/lifecycle/Lifecycle;Landroidx/lifecycle/Lifecycle$State;)Lkotlinx/coroutines/flow/Flow<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/FlowExtKt#flowWithLifecycle(kotlinx.coroutines.flow.Flow,%20androidx.lifecycle.Lifecycle,%20androidx.lifecycle.Lifecycle.State)>
pub fn[
  T0 : @KotlinxCoroutinesFlow.IsFlow,
  T1 : IsLifecycle,
  T2 : IsLifecycle_State,
] FlowExtKt::flow_with_lifecycle(
  receiver : T0,
  lifecycle : T1,
  min_active_state : T2,
) -> @KotlinxCoroutinesFlow.Flow[@JniRuntime.JObject] {
  let args = m_flow_ext_kt__flow_with_lifecycle.borrow_args(3)
  let held0 = receiver.as_flow().as_jobject()
  args.set_obj(0, held0)
  let held1 = lifecycle.as_lifecycle().as_jobject()
  args.set_obj(1, held1)
  let held2 = min_active_state.as_lifecycle_state().as_jobject()
  args.set_obj(2, held2)
  let value = m_flow_ext_kt__flow_with_lifecycle.invoke_static_obj(args)
  m_flow_ext_kt__flow_with_lifecycle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.Flow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.Flow::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FlowExtKt::cast(obj : T) -> FlowExtKt? {
  @JniRuntime.cast(obj.as_jobject())
}
