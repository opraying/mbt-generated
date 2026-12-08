///|
/// Docs: <https://developer.android.com/reference/androidx/work/TracerKt>
/// java: androidx.work.TracerKt
pub struct TracerKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TracerKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TracerKt with fn from_jobject(obj) {
  TracerKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for TracerKt with fn static_class_name() {
  Some(b"androidx/work/TracerKt")
}

///|
pub impl Eq for TracerKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TracerKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TracerKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TracerKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TracerKt with Eq::{equal, not_equal}

///|
pub extend TracerKt with Hash::{hash_combine, hash}

///|
pub extend TracerKt with Show::{output, to_string}

///|
pub impl @debug.Debug for TracerKt with fn to_repr(self) {
  @debug.Repr::opaque_("TracerKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TracerKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsTracerKt {
  fn as_tracer_kt(Self) -> TracerKt
}

///|
pub impl IsTracerKt for TracerKt with fn as_tracer_kt(self) {
  self
}

///|
pub extend TracerKt with IsTracerKt::{as_tracer_kt}

///|
pub impl @JavaLang.IsObject for TracerKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TracerKt with @JavaLang.IsObject::{as_object}

///|
let m_tracer_kt__traced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/TracerKt", b"traced", b"(Landroidx/work/Tracer;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroidx/work/Tracer;Ljava/lang/String;Lkotlin/jvm/functions/Function0<+TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/work/TracerKt#traced(androidx.work.Tracer,%20java.lang.String,%20kotlin.jvm.functions.Function0)>
pub fn[T0 : IsTracer, T2 : @KotlinJvmFunctions.IsFunction0] TracerKt::traced(
  receiver : T0,
  label : String,
  block : T2,
) -> @JavaLang.Object? {
  let args = m_tracer_kt__traced.borrow_args(3)
  let held0 = receiver.as_tracer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, label)
  let held2 = block.as_function0().as_jobject()
  args.set_obj(2, held2)
  let value = m_tracer_kt__traced.invoke_static_obj(args)
  args.drop_locals()
  m_tracer_kt__traced.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TracerKt::cast(obj : T) -> TracerKt? {
  @JniRuntime.cast(obj.as_jobject())
}
