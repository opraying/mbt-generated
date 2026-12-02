/// A filter constrains data with a filtering pattern.
/// Docs: <https://developer.android.com/reference/android/widget/Filter>
/// java: android.widget.Filter
pub struct Filter(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Filter with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Filter with from_jobject(obj) {
  Filter(obj)
}

pub impl @JniRuntime.JavaObject for Filter with static_class_name() {
  Some(b"android/widget/Filter")
}

pub impl Eq for Filter with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Filter with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Filter with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Filter with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Filter with Eq::{equal, not_equal}

pub extend Filter with Hash::{hash_combine, hash}

pub extend Filter with Show::{output, to_string}

pub impl @debug.Debug for Filter with to_repr(self) {
  @debug.Repr::opaque_("Filter", @debug.Repr::literal(self.0.to_string()))
}

pub extend Filter with @debug.Debug::{to_repr}

pub(open) trait IsFilter {
  as_filter(Self) -> Filter
}

pub impl IsFilter for Filter with as_filter(self) {
  self
}

pub extend Filter with IsFilter::{as_filter}

pub impl @JavaLang.IsObject for Filter with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Filter with @JavaLang.IsObject::{as_object}

let m_filter__convert_result_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/Filter", b"convertResultToString", b"(Ljava/lang/Object;)Ljava/lang/CharSequence;", false)
/// Converts a value from the filtered set into a CharSequence.
/// Docs: <https://developer.android.com/reference/android/widget/Filter#convertResultToString(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Filter::convert_result_to_string(self : Filter, result_value : T) -> @JavaLang.CharSequence? {
  let value = m_filter__convert_result_to_string.invoke_obj_obj(self.0, result_value.as_object().as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

let m_filter__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/Filter", b"filter", b"(Ljava/lang/CharSequence;)V", false)
/// Starts an asynchronous filtering operation.
/// Docs: <https://developer.android.com/reference/android/widget/Filter#filter(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Filter::filter(self : Filter, constraint : T) -> Unit {
  m_filter__filter.invoke_void_obj(self.0, constraint.to_char_sequence())
}

let m_filter__filter_filter_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/Filter", b"filter", b"(Ljava/lang/CharSequence;Landroid/widget/Filter$FilterListener;)V", false)
/// Starts an asynchronous filtering operation.
/// Docs: <https://developer.android.com/reference/android/widget/Filter#filter(java.lang.CharSequence,%20android.widget.Filter.FilterListener)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsFilter_FilterListener] Filter::filter_filter_listener(self : Filter, constraint : T0, listener : T1) -> Unit {
  let args = m_filter__filter_filter_listener.borrow_args(2)
  let held0 = constraint.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = listener.as_filter_filter_listener().as_jobject()
  args.set_obj(1, held1)
  m_filter__filter_filter_listener.invoke_void(self.0, args)
  m_filter__filter_filter_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/Filter", b"<init>", b"()V", false)
/// Creates a new asynchronous filter.
/// Docs: <https://developer.android.com/reference/android/widget/Filter#Filter()>
pub fn Filter::new() -> Filter {
  let made = m_filter__new.invoke_new_0()
  match made {
    Some(obj) => Filter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Filter::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_filter__perform_filtering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/Filter", b"performFiltering", b"(Ljava/lang/CharSequence;)Landroid/widget/Filter$FilterResults;", false)
/// Invoked in a worker thread to filter the data according to the constraint.
/// Docs: <https://developer.android.com/reference/android/widget/Filter#performFiltering(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Filter::perform_filtering(self : Filter, constraint : T) -> Filter_FilterResults? {
  let value = m_filter__perform_filtering.invoke_obj_obj(self.0, constraint.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(Filter_FilterResults::from_jobject(obj))
  }
}

let m_filter__publish_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/Filter", b"publishResults", b"(Ljava/lang/CharSequence;Landroid/widget/Filter$FilterResults;)V", false)
/// Invoked in the UI thread to publish the filtering results in the user interface.
/// Docs: <https://developer.android.com/reference/android/widget/Filter#publishResults(java.lang.CharSequence,%20android.widget.Filter.FilterResults)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsFilter_FilterResults] Filter::publish_results(self : Filter, constraint : T0, results : T1) -> Unit {
  let args = m_filter__publish_results.borrow_args(2)
  let held0 = constraint.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = results.as_filter_filter_results().as_jobject()
  args.set_obj(1, held1)
  m_filter__publish_results.invoke_void(self.0, args)
  m_filter__publish_results.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] Filter::cast(obj : T) -> Filter? {
  @JniRuntime.cast(obj.as_jobject())
}

