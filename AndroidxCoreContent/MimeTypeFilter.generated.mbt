///|
/// Provides utility methods for matching MIME type filters used in ContentProvider.
/// Docs: <https://developer.android.com/reference/androidx/core/content/MimeTypeFilter>
/// java: androidx.core.content.MimeTypeFilter
pub struct MimeTypeFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MimeTypeFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MimeTypeFilter with fn from_jobject(obj) {
  MimeTypeFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for MimeTypeFilter with fn static_class_name() {
  Some(b"androidx/core/content/MimeTypeFilter")
}

///|
pub impl Eq for MimeTypeFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MimeTypeFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MimeTypeFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MimeTypeFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MimeTypeFilter with Eq::{equal, not_equal}

///|
pub extend MimeTypeFilter with Hash::{hash_combine, hash}

///|
pub extend MimeTypeFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for MimeTypeFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MimeTypeFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MimeTypeFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsMimeTypeFilter {
  fn as_mime_type_filter(Self) -> MimeTypeFilter
}

///|
pub impl IsMimeTypeFilter for MimeTypeFilter with fn as_mime_type_filter(self) {
  self
}

///|
pub extend MimeTypeFilter with IsMimeTypeFilter::{as_mime_type_filter}

///|
pub impl @JavaLang.IsObject for MimeTypeFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MimeTypeFilter with @JavaLang.IsObject::{as_object}

///|
let m_mime_type_filter__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/MimeTypeFilter", b"matches", b"(Ljava/lang/String;Ljava/lang/String;)Z",
  true,
)

///|
/// Matches one nullable MIME type against one MIME type filter.
/// Docs: <https://developer.android.com/reference/androidx/core/content/MimeTypeFilter#matches(java.lang.String,%20java.lang.String)>
pub fn MimeTypeFilter::matches(mime_type : String?, filter : String) -> Bool {
  let args = m_mime_type_filter__matches.borrow_args(2)
  args.set_string_opt(0, mime_type)
  args.set_string(1, filter)
  let value = m_mime_type_filter__matches.invoke_static_bool(args)
  args.drop_locals()
  m_mime_type_filter__matches.release_args()
  value
}

///|
let m_mime_type_filter__matches_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/MimeTypeFilter", b"matches", b"(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Matches one nullable MIME type against an array of MIME type filters.
/// Docs: <https://developer.android.com/reference/androidx/core/content/MimeTypeFilter#matches(java.lang.String,%20java.lang.String[])>
pub fn MimeTypeFilter::matches_array_string(
  mime_type : String?,
  filters : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> String? {
  let args = m_mime_type_filter__matches_array_string.borrow_args(2)
  args.set_string_opt(0, mime_type)
  let held1 = filters.as_jobject()
  args.set_obj(1, held1)
  let value = m_mime_type_filter__matches_array_string.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_mime_type_filter__matches_array_string.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_mime_type_filter__matches_array_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/MimeTypeFilter", b"matches", b"([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Matches multiple MIME types against an array of MIME type filters.
/// Docs: <https://developer.android.com/reference/androidx/core/content/MimeTypeFilter#matches(java.lang.String[],%20java.lang.String)>
pub fn MimeTypeFilter::matches_array_string_string(
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  filter : String,
) -> String? {
  let args = m_mime_type_filter__matches_array_string_string.borrow_args(2)
  let held0 = match mime_types {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, filter)
  let value = m_mime_type_filter__matches_array_string_string.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_mime_type_filter__matches_array_string_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_mime_type_filter__matches_many : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/MimeTypeFilter", b"matchesMany", b"([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;",
  true,
)

///|
/// Matches multiple MIME types against an array of MIME type filters.
/// Docs: <https://developer.android.com/reference/androidx/core/content/MimeTypeFilter#matchesMany(java.lang.String[],%20java.lang.String)>
pub fn MimeTypeFilter::matches_many(
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  filter : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let args = m_mime_type_filter__matches_many.borrow_args(2)
  let held0 = match mime_types {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, filter)
  let value = m_mime_type_filter__matches_many.invoke_static_obj(args)
  args.drop_locals()
  m_mime_type_filter__matches_many.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MimeTypeFilter::cast(
  obj : T,
) -> MimeTypeFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
