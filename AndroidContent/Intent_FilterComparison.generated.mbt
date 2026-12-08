///|
/// Wrapper class holding an Intent and implementing comparisons on it for the purpose of filtering.
/// Docs: <https://developer.android.com/reference/android/content/Intent.FilterComparison>
/// java: android.content.Intent$FilterComparison
pub struct Intent_FilterComparison(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Intent_FilterComparison with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Intent_FilterComparison with fn from_jobject(
  obj,
) {
  Intent_FilterComparison(obj)
}

///|
pub impl @JniRuntime.JavaObject for Intent_FilterComparison with fn static_class_name() {
  Some(b"android/content/Intent$FilterComparison")
}

///|
pub impl Eq for Intent_FilterComparison with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Intent_FilterComparison with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Intent_FilterComparison with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Intent_FilterComparison with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Intent_FilterComparison with Eq::{equal, not_equal}

///|
pub extend Intent_FilterComparison with Hash::{hash_combine, hash}

///|
pub extend Intent_FilterComparison with Show::{output, to_string}

///|
pub impl @debug.Debug for Intent_FilterComparison with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Intent_FilterComparison",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Intent_FilterComparison with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntent_FilterComparison {
  fn as_intent_filter_comparison(Self) -> Intent_FilterComparison
}

///|
pub impl IsIntent_FilterComparison for Intent_FilterComparison with fn as_intent_filter_comparison(
  self,
) {
  self
}

///|
pub extend Intent_FilterComparison with IsIntent_FilterComparison::{
  as_intent_filter_comparison,
}

///|
pub impl @JavaLang.IsObject for Intent_FilterComparison with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Intent_FilterComparison with @JavaLang.IsObject::{as_object}

///|
let m_intent_filter_comparison__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent$FilterComparison", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent.FilterComparison#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Intent_FilterComparison::equals(
  self : Intent_FilterComparison,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_intent_filter_comparison__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_intent_filter_comparison__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent$FilterComparison", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent.FilterComparison#hashCode()>
pub fn Intent_FilterComparison::hash_code(
  self : Intent_FilterComparison,
) -> Int32 {
  let value = m_intent_filter_comparison__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_intent_filter_comparison__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent$FilterComparison", b"getIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Return the Intent that this FilterComparison represents.
/// Docs: <https://developer.android.com/reference/android/content/Intent.FilterComparison#getIntent()>
pub fn Intent_FilterComparison::intent(
  self : Intent_FilterComparison,
) -> Intent? {
  let value = m_intent_filter_comparison__intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_intent_filter_comparison__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent$FilterComparison", b"<init>", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent.FilterComparison#FilterComparison(android.content.Intent)>
pub fn[T : IsIntent] Intent_FilterComparison::new(
  intent : T,
) -> Intent_FilterComparison {
  let made = m_intent_filter_comparison__new.invoke_new_obj(
    intent.as_intent().as_jobject(),
  )
  match made {
    Some(obj) => Intent_FilterComparison::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Intent_FilterComparison::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Intent_FilterComparison::cast(
  obj : T,
) -> Intent_FilterComparison? {
  @JniRuntime.cast(obj.as_jobject())
}
