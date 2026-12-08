///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/GeneratedAdapter>
/// java: androidx.lifecycle.GeneratedAdapter
pub struct GeneratedAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GeneratedAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GeneratedAdapter with fn from_jobject(obj) {
  GeneratedAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for GeneratedAdapter with fn static_class_name() {
  Some(b"androidx/lifecycle/GeneratedAdapter")
}

///|
pub impl Eq for GeneratedAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GeneratedAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GeneratedAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GeneratedAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GeneratedAdapter with Eq::{equal, not_equal}

///|
pub extend GeneratedAdapter with Hash::{hash_combine, hash}

///|
pub extend GeneratedAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for GeneratedAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GeneratedAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GeneratedAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsGeneratedAdapter {
  fn as_generated_adapter(Self) -> GeneratedAdapter
}

///|
pub impl IsGeneratedAdapter for GeneratedAdapter with fn as_generated_adapter(
  self,
) {
  self
}

///|
pub extend GeneratedAdapter with IsGeneratedAdapter::{as_generated_adapter}

///|
pub impl @JavaLang.IsObject for GeneratedAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GeneratedAdapter with @JavaLang.IsObject::{as_object}

///|
let m_generated_adapter__call_methods : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/GeneratedAdapter", b"callMethods", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;ZLandroidx/lifecycle/MethodCallsLogger;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/GeneratedAdapter#callMethods(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event,%20boolean,%20androidx.lifecycle.MethodCallsLogger)>
pub fn[T0 : IsLifecycleOwner, T1 : IsLifecycle_Event, T3 : IsMethodCallsLogger] GeneratedAdapter::call_methods(
  self : GeneratedAdapter,
  arg0 : T0,
  arg1 : T1,
  arg2 : Bool,
  arg3 : T3?,
) -> Unit {
  let args = m_generated_adapter__call_methods.borrow_args(4)
  let held0 = arg0.as_lifecycle_owner().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_lifecycle_event().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, arg2)
  let held3 = match arg3 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_method_calls_logger().as_jobject()
  }
  args.set_obj(3, held3)
  m_generated_adapter__call_methods.invoke_void(self.0, args)
  m_generated_adapter__call_methods.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject] GeneratedAdapter::cast(
  obj : T,
) -> GeneratedAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.lifecycle.GeneratedAdapter.callMethods`.
pub fn GeneratedAdapter::implement(
  call_methods : (LifecycleOwner, Lifecycle_Event, Bool, MethodCallsLogger?) -> Unit raise?,
) -> GeneratedAdapter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/lifecycle/GeneratedAdapter"],
    (__sig, __args) => {
      if __sig ==
        "callMethods(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;ZLandroidx/lifecycle/MethodCallsLogger;)V" &&
        __args.length() >= 4 {
        let __a0 : LifecycleOwner = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            LifecycleOwner::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => LifecycleOwner::from_jobject(obj)
        }
        let __a1 : Lifecycle_Event = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            Lifecycle_Event::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Lifecycle_Event::from_jobject(obj)
        }
        let __a2 = @JniRuntime.unbox_bool(__args[2])
        let __a3 : MethodCallsLogger? = match __args[3] {
          None => None
          Some(obj) => Some(MethodCallsLogger::from_jobject(obj))
        }
        call_methods(__a0, __a1, __a2, __a3)
        None
      } else {
        None
      }
    },
  )
  GeneratedAdapter::from_jobject(__proxy)
}
