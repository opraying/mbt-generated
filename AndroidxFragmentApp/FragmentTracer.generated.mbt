///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTracer>
/// java: androidx.fragment.app.FragmentTracer
pub struct FragmentTracer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentTracer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentTracer with fn from_jobject(obj) {
  FragmentTracer(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentTracer with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentTracer")
}

///|
pub impl Eq for FragmentTracer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentTracer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentTracer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentTracer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentTracer with Eq::{equal, not_equal}

///|
pub extend FragmentTracer with Hash::{hash_combine, hash}

///|
pub extend FragmentTracer with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentTracer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentTracer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentTracer with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentTracer {
  fn as_fragment_tracer(Self) -> FragmentTracer
}

///|
pub impl IsFragmentTracer for FragmentTracer with fn as_fragment_tracer(self) {
  self
}

///|
pub extend FragmentTracer with IsFragmentTracer::{as_fragment_tracer}

///|
pub impl @JavaLang.IsObject for FragmentTracer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentTracer with @JavaLang.IsObject::{as_object}

///|
let m_fragment_tracer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentTracer", b"<init>", b"(Landroidx/fragment/app/Fragment;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTracer#FragmentTracer(androidx.fragment.app.Fragment)>
pub fn[T : IsFragment] FragmentTracer::new(fragment : T) -> FragmentTracer {
  let made = m_fragment_tracer__new.invoke_new_obj(
    fragment.as_fragment().as_jobject(),
  )
  match made {
    Some(obj) => FragmentTracer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentTracer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_tracer__trace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentTracer", b"trace", b"(Ljava/lang/String;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTracer#trace(java.lang.String,%20java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] FragmentTracer::trace(
  self : FragmentTracer,
  name : String,
  block : T,
) -> Unit {
  let args = m_fragment_tracer__trace.borrow_args(2)
  args.set_string(0, name)
  let held1 = block.as_runnable().as_jobject()
  args.set_obj(1, held1)
  m_fragment_tracer__trace.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_tracer__trace.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentTracer::cast(
  obj : T,
) -> FragmentTracer? {
  @JniRuntime.cast(obj.as_jobject())
}
