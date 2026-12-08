///|
/// Docs: <https://developer.android.com/reference/androidx/work/InputMergerFactory>
/// java: androidx.work.InputMergerFactory
pub struct InputMergerFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMergerFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMergerFactory with fn from_jobject(obj) {
  InputMergerFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMergerFactory with fn static_class_name() {
  Some(b"androidx/work/InputMergerFactory")
}

///|
pub impl Eq for InputMergerFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMergerFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMergerFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMergerFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMergerFactory with Eq::{equal, not_equal}

///|
pub extend InputMergerFactory with Hash::{hash_combine, hash}

///|
pub extend InputMergerFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMergerFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputMergerFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputMergerFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMergerFactory {
  fn as_input_merger_factory(Self) -> InputMergerFactory
}

///|
pub impl IsInputMergerFactory for InputMergerFactory with fn as_input_merger_factory(
  self,
) {
  self
}

///|
pub extend InputMergerFactory with IsInputMergerFactory::{
  as_input_merger_factory,
}

///|
pub impl @JavaLang.IsObject for InputMergerFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMergerFactory with @JavaLang.IsObject::{as_object}

///|
let m_input_merger_factory__create_input_merger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/InputMergerFactory", b"createInputMerger", b"(Ljava/lang/String;)Landroidx/work/InputMerger;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/InputMergerFactory#createInputMerger(java.lang.String)>
pub fn InputMergerFactory::create_input_merger(
  self : InputMergerFactory,
  className : String,
) -> InputMerger? {
  let args = m_input_merger_factory__create_input_merger.borrow_args(1)
  args.set_string(0, className)
  let value = m_input_merger_factory__create_input_merger.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_merger_factory__create_input_merger.release_args()
  match value {
    None => None
    Some(obj) => Some(InputMerger::from_jobject(obj))
  }
}

///|
let m_input_merger_factory__create_input_merger_with_default_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/InputMergerFactory", b"createInputMergerWithDefaultFallback", b"(Ljava/lang/String;)Landroidx/work/InputMerger;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/InputMergerFactory#createInputMergerWithDefaultFallback(java.lang.String)>
pub fn InputMergerFactory::create_input_merger_with_default_fallback(
  self : InputMergerFactory,
  class_name : String,
) -> InputMerger? {
  let args = m_input_merger_factory__create_input_merger_with_default_fallback.borrow_args(
    1,
  )
  args.set_string(0, class_name)
  let value = m_input_merger_factory__create_input_merger_with_default_fallback.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_input_merger_factory__create_input_merger_with_default_fallback.release_args()
  match value {
    None => None
    Some(obj) => Some(InputMerger::from_jobject(obj))
  }
}

///|
let m_input_merger_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/InputMergerFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/InputMergerFactory#InputMergerFactory()>
pub fn InputMergerFactory::new() -> InputMergerFactory {
  let made = m_input_merger_factory__new.invoke_new_0()
  match made {
    Some(obj) => InputMergerFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputMergerFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMergerFactory::cast(
  obj : T,
) -> InputMergerFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
