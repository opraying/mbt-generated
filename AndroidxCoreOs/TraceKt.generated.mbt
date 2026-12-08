///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/TraceKt>
/// java: androidx.core.os.TraceKt
pub struct TraceKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TraceKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TraceKt with fn from_jobject(obj) {
  TraceKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for TraceKt with fn static_class_name() {
  Some(b"androidx/core/os/TraceKt")
}

///|
pub impl Eq for TraceKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TraceKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TraceKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TraceKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TraceKt with Eq::{equal, not_equal}

///|
pub extend TraceKt with Hash::{hash_combine, hash}

///|
pub extend TraceKt with Show::{output, to_string}

///|
pub impl @debug.Debug for TraceKt with fn to_repr(self) {
  @debug.Repr::opaque_("TraceKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TraceKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsTraceKt {
  fn as_trace_kt(Self) -> TraceKt
}

///|
pub impl IsTraceKt for TraceKt with fn as_trace_kt(self) {
  self
}

///|
pub extend TraceKt with IsTraceKt::{as_trace_kt}

///|
pub impl @JavaLang.IsObject for TraceKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TraceKt with @JavaLang.IsObject::{as_object}

///|
let m_trace_kt__trace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/TraceKt", b"trace", b"(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Lkotlin/jvm/functions/Function0<+TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/TraceKt#trace(java.lang.String,%20kotlin.jvm.functions.Function0)>
pub fn[W : @KotlinJvmFunctions.IsFunction0] TraceKt::trace(
  section_name : String,
  block : W,
) -> @JavaLang.Object? {
  let args = m_trace_kt__trace.borrow_args(2)
  args.set_string(0, section_name)
  let held1 = block.as_function0().as_jobject()
  args.set_obj(1, held1)
  let value = m_trace_kt__trace.invoke_static_obj(args)
  args.drop_locals()
  m_trace_kt__trace.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TraceKt::cast(obj : T) -> TraceKt? {
  @JniRuntime.cast(obj.as_jobject())
}
