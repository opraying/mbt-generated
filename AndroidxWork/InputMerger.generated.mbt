///|
/// Docs: <https://developer.android.com/reference/androidx/work/InputMerger>
/// java: androidx.work.InputMerger
pub struct InputMerger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMerger with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMerger with fn from_jobject(obj) {
  InputMerger(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMerger with fn static_class_name() {
  Some(b"androidx/work/InputMerger")
}

///|
pub impl Eq for InputMerger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMerger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMerger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMerger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMerger with Eq::{equal, not_equal}

///|
pub extend InputMerger with Hash::{hash_combine, hash}

///|
pub extend InputMerger with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMerger with fn to_repr(self) {
  @debug.Repr::opaque_("InputMerger", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend InputMerger with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMerger {
  fn as_input_merger(Self) -> InputMerger
}

///|
pub impl IsInputMerger for InputMerger with fn as_input_merger(self) {
  self
}

///|
pub extend InputMerger with IsInputMerger::{as_input_merger}

///|
pub impl @JavaLang.IsObject for InputMerger with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMerger with @JavaLang.IsObject::{as_object}

///|
let m_input_merger__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/InputMerger", b"merge", b"(Ljava/util/List;)Landroidx/work/Data;",
  false,
)

///|
/// signature: (Ljava/util/List<Landroidx/work/Data;>;)Landroidx/work/Data;
/// Docs: <https://developer.android.com/reference/androidx/work/InputMerger#merge(java.util.List)>
pub fn[T : @JavaUtil.IsList] InputMerger::merge(
  self : InputMerger,
  inputs : T,
) -> Data {
  let value = m_input_merger__merge.invoke_obj_obj(
    self.0,
    inputs.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_input_merger__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/InputMerger", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/InputMerger#InputMerger()>
pub fn InputMerger::new() -> InputMerger {
  let made = m_input_merger__new.invoke_new_0()
  match made {
    Some(obj) => InputMerger::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputMerger::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMerger::cast(obj : T) -> InputMerger? {
  @JniRuntime.cast(obj.as_jobject())
}
