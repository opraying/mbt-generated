///|
/// Holds the results of a filtering operation.
/// Docs: <https://developer.android.com/reference/android/widget/Filter.FilterResults>
/// java: android.widget.Filter$FilterResults
pub struct Filter_FilterResults(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Filter_FilterResults with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Filter_FilterResults with fn from_jobject(
  obj,
) {
  Filter_FilterResults(obj)
}

///|
pub impl @JniRuntime.JavaObject for Filter_FilterResults with fn static_class_name() {
  Some(b"android/widget/Filter$FilterResults")
}

///|
pub impl Eq for Filter_FilterResults with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Filter_FilterResults with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Filter_FilterResults with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Filter_FilterResults with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Filter_FilterResults with Eq::{equal, not_equal}

///|
pub extend Filter_FilterResults with Hash::{hash_combine, hash}

///|
pub extend Filter_FilterResults with Show::{output, to_string}

///|
pub impl @debug.Debug for Filter_FilterResults with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Filter_FilterResults",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Filter_FilterResults with @debug.Debug::{to_repr}

///|
pub(open) trait IsFilter_FilterResults {
  fn as_filter_filter_results(Self) -> Filter_FilterResults
}

///|
pub impl IsFilter_FilterResults for Filter_FilterResults with fn as_filter_filter_results(
  self,
) {
  self
}

///|
pub extend Filter_FilterResults with IsFilter_FilterResults::{
  as_filter_filter_results,
}

///|
pub impl @JavaLang.IsObject for Filter_FilterResults with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Filter_FilterResults with @JavaLang.IsObject::{as_object}

///|
let f_filter_filter_results__count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/Filter$FilterResults", b"count", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/Filter.FilterResults#count>
pub fn Filter_FilterResults::get_count(self : Filter_FilterResults) -> Int32 {
  f_filter_filter_results__count.get_i32(self.0)
}

///|
pub fn Filter_FilterResults::set_count(
  self : Filter_FilterResults,
  value : Int32,
) -> Unit {
  f_filter_filter_results__count.set_i32(self.0, value)
}

///|
let f_filter_filter_results__values : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/Filter$FilterResults", b"values", b"Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/Filter.FilterResults#values>
pub fn Filter_FilterResults::get_values(
  self : Filter_FilterResults,
) -> @JavaLang.Object? {
  match f_filter_filter_results__values.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn Filter_FilterResults::set_values(
  self : Filter_FilterResults,
  value : @JavaLang.Object,
) -> Unit {
  f_filter_filter_results__values.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_filter_filter_results__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Filter$FilterResults", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/Filter.FilterResults#FilterResults()>
pub fn Filter_FilterResults::new() -> Filter_FilterResults {
  let made = m_filter_filter_results__new.invoke_new_0()
  match made {
    Some(obj) => Filter_FilterResults::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Filter_FilterResults::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Filter_FilterResults::cast(
  obj : T,
) -> Filter_FilterResults? {
  @JniRuntime.cast(obj.as_jobject())
}
