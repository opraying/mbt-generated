///|
/// Sorts dates into the following groups: Today Yesterday seven days ago one month ago older than a month ago
/// Docs: <https://developer.android.com/reference/android/webkit/DateSorter>
/// java: android.webkit.DateSorter
pub struct DateSorter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateSorter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateSorter with fn from_jobject(obj) {
  DateSorter(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateSorter with fn static_class_name() {
  Some(b"android/webkit/DateSorter")
}

///|
pub impl Eq for DateSorter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateSorter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateSorter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateSorter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateSorter with Eq::{equal, not_equal}

///|
pub extend DateSorter with Hash::{hash_combine, hash}

///|
pub extend DateSorter with Show::{output, to_string}

///|
pub impl @debug.Debug for DateSorter with fn to_repr(self) {
  @debug.Repr::opaque_("DateSorter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DateSorter with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateSorter {
  fn as_date_sorter(Self) -> DateSorter
}

///|
pub impl IsDateSorter for DateSorter with fn as_date_sorter(self) {
  self
}

///|
pub extend DateSorter with IsDateSorter::{as_date_sorter}

///|
pub impl @JavaLang.IsObject for DateSorter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateSorter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/webkit/DateSorter#DAY_COUNT>
pub const DateSorter_DAY_COUNT : Int32 = 5

///|
let m_date_sorter__get_boundary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/DateSorter", b"getBoundary", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/DateSorter#getBoundary(int)>
pub fn DateSorter::get_boundary(self : DateSorter, index : Int32) -> Int64 {
  let value = m_date_sorter__get_boundary.invoke_i64_i32(self.0, index)
  value
}

///|
let m_date_sorter__get_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/DateSorter", b"getIndex", b"(J)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/DateSorter#getIndex(long)>
pub fn DateSorter::get_index(self : DateSorter, time : Int64) -> Int32 {
  let args = m_date_sorter__get_index.borrow_args(1)
  args.set_i64(0, time)
  let value = m_date_sorter__get_index.invoke_i32(self.0, args)
  m_date_sorter__get_index.release_args()
  value
}

///|
let m_date_sorter__get_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/DateSorter", b"getLabel", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/DateSorter#getLabel(int)>
pub fn DateSorter::get_label(self : DateSorter, index : Int32) -> String? {
  let value = m_date_sorter__get_label.invoke_string_i32(self.0, index)
  value
}

///|
let m_date_sorter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/DateSorter", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/DateSorter#DateSorter(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] DateSorter::new(
  context : T,
) -> DateSorter {
  let made = m_date_sorter__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => DateSorter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateSorter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DateSorter::cast(obj : T) -> DateSorter? {
  @JniRuntime.cast(obj.as_jobject())
}
