///|
/// Docs: <https://developer.android.com/reference/androidx/work/NoOpInputMergerFactory>
/// java: androidx.work.NoOpInputMergerFactory
pub struct NoOpInputMergerFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoOpInputMergerFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoOpInputMergerFactory with fn from_jobject(
  obj,
) {
  NoOpInputMergerFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoOpInputMergerFactory with fn static_class_name() {
  Some(b"androidx/work/NoOpInputMergerFactory")
}

///|
pub impl Eq for NoOpInputMergerFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoOpInputMergerFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoOpInputMergerFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoOpInputMergerFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoOpInputMergerFactory with Eq::{equal, not_equal}

///|
pub extend NoOpInputMergerFactory with Hash::{hash_combine, hash}

///|
pub extend NoOpInputMergerFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for NoOpInputMergerFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoOpInputMergerFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoOpInputMergerFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoOpInputMergerFactory {
  fn as_no_op_input_merger_factory(Self) -> NoOpInputMergerFactory
}

///|
pub impl IsNoOpInputMergerFactory for NoOpInputMergerFactory with fn as_no_op_input_merger_factory(
  self,
) {
  self
}

///|
pub extend NoOpInputMergerFactory with IsNoOpInputMergerFactory::{
  as_no_op_input_merger_factory,
}

///|
pub impl IsInputMergerFactory for NoOpInputMergerFactory with fn as_input_merger_factory(
  self,
) {
  InputMergerFactory::from_jobject(self.0)
}

///|
pub extend NoOpInputMergerFactory with IsInputMergerFactory::{
  as_input_merger_factory,
}

///|
pub impl @JavaLang.IsObject for NoOpInputMergerFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoOpInputMergerFactory with @JavaLang.IsObject::{as_object}

///|
let f_no_op_input_merger_factory__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/NoOpInputMergerFactory", b"INSTANCE", b"Landroidx/work/NoOpInputMergerFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/NoOpInputMergerFactory#INSTANCE>
pub fn NoOpInputMergerFactory::get_instance() -> NoOpInputMergerFactory {
  match f_no_op_input_merger_factory__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NoOpInputMergerFactory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NoOpInputMergerFactory::from_jobject(obj)
  }
}

///|
let m_no_op_input_merger_factory__create_input_merger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/NoOpInputMergerFactory", b"createInputMerger", b"(Ljava/lang/String;)Ljava/lang/Void;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/NoOpInputMergerFactory#createInputMerger(java.lang.String)>
pub fn NoOpInputMergerFactory::create_input_merger(
  self : NoOpInputMergerFactory,
  class_name : String,
) -> @JavaLang.Void? {
  let args = m_no_op_input_merger_factory__create_input_merger.borrow_args(1)
  args.set_string(0, class_name)
  let value = m_no_op_input_merger_factory__create_input_merger.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_no_op_input_merger_factory__create_input_merger.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Void::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoOpInputMergerFactory::cast(
  obj : T,
) -> NoOpInputMergerFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/InputMergerFactory#createInputMergerWithDefaultFallback(java.lang.String)>
pub fn NoOpInputMergerFactory::create_input_merger_with_default_fallback(
  self : NoOpInputMergerFactory,
  class_name : String,
) -> InputMerger? {
  self
  .as_input_merger_factory()
  .create_input_merger_with_default_fallback(class_name)
}
