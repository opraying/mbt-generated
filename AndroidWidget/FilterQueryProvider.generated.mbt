///|
/// This class can be used by external clients of CursorAdapter and CursorTreeAdapter to define how the content of the adapter should be filtered.
/// Docs: <https://developer.android.com/reference/android/widget/FilterQueryProvider>
/// java: android.widget.FilterQueryProvider
pub struct FilterQueryProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FilterQueryProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FilterQueryProvider with fn from_jobject(
  obj,
) {
  FilterQueryProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for FilterQueryProvider with fn static_class_name() {
  Some(b"android/widget/FilterQueryProvider")
}

///|
pub impl Eq for FilterQueryProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FilterQueryProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FilterQueryProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FilterQueryProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FilterQueryProvider with Eq::{equal, not_equal}

///|
pub extend FilterQueryProvider with Hash::{hash_combine, hash}

///|
pub extend FilterQueryProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for FilterQueryProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FilterQueryProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FilterQueryProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsFilterQueryProvider {
  fn as_filter_query_provider(Self) -> FilterQueryProvider
}

///|
pub impl IsFilterQueryProvider for FilterQueryProvider with fn as_filter_query_provider(
  self,
) {
  self
}

///|
pub extend FilterQueryProvider with IsFilterQueryProvider::{
  as_filter_query_provider,
}

///|
pub impl @JavaLang.IsObject for FilterQueryProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FilterQueryProvider with @JavaLang.IsObject::{as_object}

///|
let m_filter_query_provider__run_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/FilterQueryProvider", b"runQuery", b"(Ljava/lang/CharSequence;)Landroid/database/Cursor;",
  false,
)

///|
/// Runs a query with the specified constraint.
/// Docs: <https://developer.android.com/reference/android/widget/FilterQueryProvider#runQuery(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] FilterQueryProvider::run_query(
  self : FilterQueryProvider,
  constraint : T,
) -> @AndroidDatabase.Cursor? {
  let value = m_filter_query_provider__run_query.invoke_obj_obj(
    self.0,
    constraint.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FilterQueryProvider::cast(
  obj : T,
) -> FilterQueryProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.FilterQueryProvider.runQuery`.
pub fn FilterQueryProvider::implement(
  run_query : (@JavaLang.CharSequence?) -> @AndroidDatabase.Cursor? raise?,
) -> FilterQueryProvider raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/FilterQueryProvider"],
    (__sig, __args) => {
      if __sig == "runQuery(Ljava/lang/CharSequence;)Landroid/database/Cursor;" &&
        __args.length() >= 1 {
        let __a0 : @JavaLang.CharSequence? = match __args[0] {
          None => None
          Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
        }
        match run_query(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  FilterQueryProvider::from_jobject(__proxy)
}
