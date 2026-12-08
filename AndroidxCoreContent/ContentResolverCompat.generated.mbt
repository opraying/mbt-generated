///|
/// Helper for accessing features in `ContentResolver` in a backwards compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContentResolverCompat>
/// java: androidx.core.content.ContentResolverCompat
pub struct ContentResolverCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentResolverCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentResolverCompat with fn from_jobject(
  obj,
) {
  ContentResolverCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentResolverCompat with fn static_class_name() {
  Some(b"androidx/core/content/ContentResolverCompat")
}

///|
pub impl Eq for ContentResolverCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentResolverCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentResolverCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentResolverCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentResolverCompat with Eq::{equal, not_equal}

///|
pub extend ContentResolverCompat with Hash::{hash_combine, hash}

///|
pub extend ContentResolverCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentResolverCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentResolverCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentResolverCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentResolverCompat {
  fn as_content_resolver_compat(Self) -> ContentResolverCompat
}

///|
pub impl IsContentResolverCompat for ContentResolverCompat with fn as_content_resolver_compat(
  self,
) {
  self
}

///|
pub extend ContentResolverCompat with IsContentResolverCompat::{
  as_content_resolver_compat,
}

///|
pub impl @JavaLang.IsObject for ContentResolverCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentResolverCompat with @JavaLang.IsObject::{as_object}

///|
let m_content_resolver_compat__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContentResolverCompat", b"query", b"(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  true,
)

///|
/// Query the given URI, returning a `Cursor` over the result set with optional support for cancellation.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContentResolverCompat#query(android.content.ContentResolver,%20android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidNet.IsUri,
  T6 : @AndroidOs.IsCancellationSignal,
] ContentResolverCompat::query(
  resolver : T0,
  uri : T1,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
  cancellation_signal : T6?,
) -> @AndroidDatabase.Cursor? {
  let args = m_content_resolver_compat__query.borrow_args(7)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  args.set_string_opt(3, selection)
  let held4 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  args.set_string_opt(5, sort_order)
  let held6 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(6, held6)
  let value = m_content_resolver_compat__query.invoke_static_obj(args)
  args.drop_locals()
  m_content_resolver_compat__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_content_resolver_compat__query_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContentResolverCompat", b"query", b"(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;",
  true,
)

///|
/// Query the given URI, returning a `Cursor` over the result set with optional support for cancellation.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContentResolverCompat#query(android.content.ContentResolver,%20android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20androidx.core.os.CancellationSignal)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidNet.IsUri,
  T6 : @AndroidxCoreOs.IsCancellationSignal,
] ContentResolverCompat::query_cancellation_signal(
  resolver : T0,
  uri : T1,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  sort_order : String?,
  cancellation_signal : T6?,
) -> @AndroidDatabase.Cursor? {
  let args = m_content_resolver_compat__query_cancellation_signal.borrow_args(7)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = match projection {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  args.set_string_opt(3, selection)
  let held4 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  args.set_string_opt(5, sort_order)
  let held6 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(6, held6)
  let value = m_content_resolver_compat__query_cancellation_signal.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_content_resolver_compat__query_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentResolverCompat::cast(
  obj : T,
) -> ContentResolverCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
