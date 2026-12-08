///|
/// Docs: <https://developer.android.com/reference/androidx/work/OverwritingInputMerger>
/// java: androidx.work.OverwritingInputMerger
pub struct OverwritingInputMerger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OverwritingInputMerger with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OverwritingInputMerger with fn from_jobject(
  obj,
) {
  OverwritingInputMerger(obj)
}

///|
pub impl @JniRuntime.JavaObject for OverwritingInputMerger with fn static_class_name() {
  Some(b"androidx/work/OverwritingInputMerger")
}

///|
pub impl Eq for OverwritingInputMerger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OverwritingInputMerger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OverwritingInputMerger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OverwritingInputMerger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OverwritingInputMerger with Eq::{equal, not_equal}

///|
pub extend OverwritingInputMerger with Hash::{hash_combine, hash}

///|
pub extend OverwritingInputMerger with Show::{output, to_string}

///|
pub impl @debug.Debug for OverwritingInputMerger with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OverwritingInputMerger",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OverwritingInputMerger with @debug.Debug::{to_repr}

///|
pub(open) trait IsOverwritingInputMerger {
  fn as_overwriting_input_merger(Self) -> OverwritingInputMerger
}

///|
pub impl IsOverwritingInputMerger for OverwritingInputMerger with fn as_overwriting_input_merger(
  self,
) {
  self
}

///|
pub extend OverwritingInputMerger with IsOverwritingInputMerger::{
  as_overwriting_input_merger,
}

///|
pub impl IsInputMerger for OverwritingInputMerger with fn as_input_merger(self) {
  InputMerger::from_jobject(self.0)
}

///|
pub extend OverwritingInputMerger with IsInputMerger::{as_input_merger}

///|
pub impl @JavaLang.IsObject for OverwritingInputMerger with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OverwritingInputMerger with @JavaLang.IsObject::{as_object}

///|
let m_overwriting_input_merger__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OverwritingInputMerger", b"merge", b"(Ljava/util/List;)Landroidx/work/Data;",
  false,
)

///|
/// signature: (Ljava/util/List<Landroidx/work/Data;>;)Landroidx/work/Data;
/// Docs: <https://developer.android.com/reference/androidx/work/OverwritingInputMerger#merge(java.util.List)>
pub fn[T : @JavaUtil.IsList] OverwritingInputMerger::merge(
  self : OverwritingInputMerger,
  inputs : T,
) -> Data {
  let value = m_overwriting_input_merger__merge.invoke_obj_obj(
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
let m_overwriting_input_merger__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OverwritingInputMerger", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/OverwritingInputMerger#OverwritingInputMerger()>
pub fn OverwritingInputMerger::new() -> OverwritingInputMerger {
  let made = m_overwriting_input_merger__new.invoke_new_0()
  match made {
    Some(obj) => OverwritingInputMerger::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OverwritingInputMerger::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OverwritingInputMerger::cast(
  obj : T,
) -> OverwritingInputMerger? {
  @JniRuntime.cast(obj.as_jobject())
}
