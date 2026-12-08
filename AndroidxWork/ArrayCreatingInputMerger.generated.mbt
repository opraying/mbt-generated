///|
/// Docs: <https://developer.android.com/reference/androidx/work/ArrayCreatingInputMerger>
/// java: androidx.work.ArrayCreatingInputMerger
pub struct ArrayCreatingInputMerger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArrayCreatingInputMerger with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArrayCreatingInputMerger with fn from_jobject(
  obj,
) {
  ArrayCreatingInputMerger(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArrayCreatingInputMerger with fn static_class_name() {
  Some(b"androidx/work/ArrayCreatingInputMerger")
}

///|
pub impl Eq for ArrayCreatingInputMerger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArrayCreatingInputMerger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArrayCreatingInputMerger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArrayCreatingInputMerger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArrayCreatingInputMerger with Eq::{equal, not_equal}

///|
pub extend ArrayCreatingInputMerger with Hash::{hash_combine, hash}

///|
pub extend ArrayCreatingInputMerger with Show::{output, to_string}

///|
pub impl @debug.Debug for ArrayCreatingInputMerger with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArrayCreatingInputMerger",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArrayCreatingInputMerger with @debug.Debug::{to_repr}

///|
pub(open) trait IsArrayCreatingInputMerger {
  fn as_array_creating_input_merger(Self) -> ArrayCreatingInputMerger
}

///|
pub impl IsArrayCreatingInputMerger for ArrayCreatingInputMerger with fn as_array_creating_input_merger(
  self,
) {
  self
}

///|
pub extend ArrayCreatingInputMerger with IsArrayCreatingInputMerger::{
  as_array_creating_input_merger,
}

///|
pub impl IsInputMerger for ArrayCreatingInputMerger with fn as_input_merger(
  self,
) {
  InputMerger::from_jobject(self.0)
}

///|
pub extend ArrayCreatingInputMerger with IsInputMerger::{as_input_merger}

///|
pub impl @JavaLang.IsObject for ArrayCreatingInputMerger with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArrayCreatingInputMerger with @JavaLang.IsObject::{as_object}

///|
let m_array_creating_input_merger__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ArrayCreatingInputMerger", b"merge", b"(Ljava/util/List;)Landroidx/work/Data;",
  false,
)

///|
/// signature: (Ljava/util/List<Landroidx/work/Data;>;)Landroidx/work/Data;
/// Docs: <https://developer.android.com/reference/androidx/work/ArrayCreatingInputMerger#merge(java.util.List)>
pub fn[T : @JavaUtil.IsList] ArrayCreatingInputMerger::merge(
  self : ArrayCreatingInputMerger,
  inputs : T,
) -> Data {
  let value = m_array_creating_input_merger__merge.invoke_obj_obj(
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
let m_array_creating_input_merger__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ArrayCreatingInputMerger", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ArrayCreatingInputMerger#ArrayCreatingInputMerger()>
pub fn ArrayCreatingInputMerger::new() -> ArrayCreatingInputMerger {
  let made = m_array_creating_input_merger__new.invoke_new_0()
  match made {
    Some(obj) => ArrayCreatingInputMerger::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayCreatingInputMerger::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ArrayCreatingInputMerger::cast(
  obj : T,
) -> ArrayCreatingInputMerger? {
  @JniRuntime.cast(obj.as_jobject())
}
