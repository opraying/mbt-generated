///|
/// Utility methods useful for working with `android.net.Uri` objects that use the &quot;content&quot; (content://) scheme.
/// Docs: <https://developer.android.com/reference/android/content/ContentUris>
/// java: android.content.ContentUris
pub struct ContentUris(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentUris with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentUris with fn from_jobject(obj) {
  ContentUris(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentUris with fn static_class_name() {
  Some(b"android/content/ContentUris")
}

///|
pub impl Eq for ContentUris with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentUris with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentUris with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentUris with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentUris with Eq::{equal, not_equal}

///|
pub extend ContentUris with Hash::{hash_combine, hash}

///|
pub extend ContentUris with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentUris with fn to_repr(self) {
  @debug.Repr::opaque_("ContentUris", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ContentUris with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentUris {
  fn as_content_uris(Self) -> ContentUris
}

///|
pub impl IsContentUris for ContentUris with fn as_content_uris(self) {
  self
}

///|
pub extend ContentUris with IsContentUris::{as_content_uris}

///|
pub impl @JavaLang.IsObject for ContentUris with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentUris with @JavaLang.IsObject::{as_object}

///|
let m_content_uris__append_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentUris", b"appendId", b"(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;",
  true,
)

///|
/// Appends the given ID to the end of the path.
/// Docs: <https://developer.android.com/reference/android/content/ContentUris#appendId(android.net.Uri.Builder,%20long)>
pub fn[T : @AndroidNet.IsUri_Builder] ContentUris::append_id(
  builder : T,
  id : Int64,
) -> @AndroidNet.Uri_Builder {
  let args = m_content_uris__append_id.borrow_args(2)
  let held0 = builder.as_uri_builder().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, id)
  let value = m_content_uris__append_id.invoke_static_obj(args)
  m_content_uris__append_id.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri_Builder::from_jobject(obj)
  }
}

///|
let m_content_uris__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentUris", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentUris#ContentUris()>
pub fn ContentUris::new() -> ContentUris {
  let made = m_content_uris__new.invoke_new_0()
  match made {
    Some(obj) => ContentUris::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentUris::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_uris__parse_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentUris", b"parseId", b"(Landroid/net/Uri;)J", true,
)

///|
/// Converts the last path segment to a long.
/// Docs: <https://developer.android.com/reference/android/content/ContentUris#parseId(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentUris::parse_id(content_uri : T) -> Int64 {
  let args = m_content_uris__parse_id.borrow_args(1)
  let held0 = content_uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let value = m_content_uris__parse_id.invoke_static_i64(args)
  m_content_uris__parse_id.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_content_uris__remove_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentUris", b"removeId", b"(Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Removes any ID from the end of the path.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentUris#removeId(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentUris::remove_id(
  content_uri : T,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_content_uris__remove_id.invoke_static_obj_obj(
    content_uri.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn ContentUris::remove_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_content_uris__with_appended_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentUris", b"withAppendedId", b"(Landroid/net/Uri;J)Landroid/net/Uri;",
  true,
)

///|
/// Appends the given ID to the end of the path.
/// Docs: <https://developer.android.com/reference/android/content/ContentUris#withAppendedId(android.net.Uri,%20long)>
pub fn[T : @AndroidNet.IsUri] ContentUris::with_appended_id(
  content_uri : T,
  id : Int64,
) -> @AndroidNet.Uri {
  let args = m_content_uris__with_appended_id.borrow_args(2)
  let held0 = content_uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, id)
  let value = m_content_uris__with_appended_id.invoke_static_obj(args)
  m_content_uris__with_appended_id.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentUris::cast(obj : T) -> ContentUris? {
  @JniRuntime.cast(obj.as_jobject())
}
