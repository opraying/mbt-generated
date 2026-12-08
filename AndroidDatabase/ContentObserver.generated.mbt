///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver>
/// java: android.database.ContentObserver
pub struct ContentObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentObserver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentObserver with fn from_jobject(obj) {
  ContentObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentObserver with fn static_class_name() {
  Some(b"android/database/ContentObserver")
}

///|
pub impl Eq for ContentObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentObserver with Eq::{equal, not_equal}

///|
pub extend ContentObserver with Hash::{hash_combine, hash}

///|
pub extend ContentObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentObserver {
  fn as_content_observer(Self) -> ContentObserver
}

///|
pub impl IsContentObserver for ContentObserver with fn as_content_observer(self) {
  self
}

///|
pub extend ContentObserver with IsContentObserver::{as_content_observer}

///|
pub impl @JavaLang.IsObject for ContentObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentObserver with @JavaLang.IsObject::{as_object}

///|
let m_content_observer__deliver_self_notifications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObserver", b"deliverSelfNotifications", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#deliverSelfNotifications()>
pub fn ContentObserver::deliver_self_notifications(
  self : ContentObserver,
) -> Bool {
  let value = m_content_observer__deliver_self_notifications.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_content_observer__dispatch_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObserver", b"dispatchChange", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#dispatchChange(boolean)>
pub fn ContentObserver::dispatch_change(
  self : ContentObserver,
  self_change : Bool,
) -> Unit {
  m_content_observer__dispatch_change.invoke_void_bool(self.0, self_change)
}

///|
let m_content_observer__dispatch_change_collection_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObserver", b"dispatchChange", b"(ZLjava/util/Collection;I)V",
  false,
)

///|
/// signature: (ZLjava/util/Collection<Landroid/net/Uri;>;I)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#dispatchChange(boolean,%20java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] ContentObserver::dispatch_change_collection_int(
  self : ContentObserver,
  self_change : Bool,
  uris : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_observer__dispatch_change_collection_int.borrow_args(3)
  args.set_bool(0, self_change)
  let held1 = uris.as_collection().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_content_observer__dispatch_change_collection_int.invoke_void(self.0, args)
  m_content_observer__dispatch_change_collection_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn ContentObserver::dispatch_change_collection_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_observer__dispatch_change_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObserver", b"dispatchChange", b"(ZLandroid/net/Uri;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#dispatchChange(boolean,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentObserver::dispatch_change_uri(
  self : ContentObserver,
  self_change : Bool,
  uri : T?,
) -> Unit {
  let args = m_content_observer__dispatch_change_uri.borrow_args(2)
  args.set_bool(0, self_change)
  let held1 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  m_content_observer__dispatch_change_uri.invoke_void(self.0, args)
  m_content_observer__dispatch_change_uri.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_observer__dispatch_change_uri_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObserver", b"dispatchChange", b"(ZLandroid/net/Uri;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#dispatchChange(boolean,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ContentObserver::dispatch_change_uri_int(
  self : ContentObserver,
  self_change : Bool,
  uri : T?,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_observer__dispatch_change_uri_int.borrow_args(3)
  args.set_bool(0, self_change)
  let held1 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_content_observer__dispatch_change_uri_int.invoke_void(self.0, args)
  m_content_observer__dispatch_change_uri_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn ContentObserver::dispatch_change_uri_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_observer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObserver", b"<init>", b"(Landroid/os/Handler;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#ContentObserver(android.os.Handler)>
pub fn[T : @AndroidOs.IsHandler] ContentObserver::new(
  handler : T,
) -> ContentObserver {
  let made = m_content_observer__new.invoke_new_obj(
    handler.as_handler().as_jobject(),
  )
  match made {
    Some(obj) => ContentObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_observer__on_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObserver", b"onChange", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#onChange(boolean)>
pub fn ContentObserver::on_change(
  self : ContentObserver,
  self_change : Bool,
) -> Unit {
  m_content_observer__on_change.invoke_void_bool(self.0, self_change)
}

///|
let m_content_observer__on_change_collection_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObserver", b"onChange", b"(ZLjava/util/Collection;I)V",
  false,
)

///|
/// signature: (ZLjava/util/Collection<Landroid/net/Uri;>;I)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#onChange(boolean,%20java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] ContentObserver::on_change_collection_int(
  self : ContentObserver,
  self_change : Bool,
  uris : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_observer__on_change_collection_int.borrow_args(3)
  args.set_bool(0, self_change)
  let held1 = uris.as_collection().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_content_observer__on_change_collection_int.invoke_void(self.0, args)
  m_content_observer__on_change_collection_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn ContentObserver::on_change_collection_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_observer__on_change_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObserver", b"onChange", b"(ZLandroid/net/Uri;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#onChange(boolean,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentObserver::on_change_uri(
  self : ContentObserver,
  self_change : Bool,
  uri : T?,
) -> Unit {
  let args = m_content_observer__on_change_uri.borrow_args(2)
  args.set_bool(0, self_change)
  let held1 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  m_content_observer__on_change_uri.invoke_void(self.0, args)
  m_content_observer__on_change_uri.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_observer__on_change_uri_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObserver", b"onChange", b"(ZLandroid/net/Uri;I)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#onChange(boolean,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ContentObserver::on_change_uri_int(
  self : ContentObserver,
  self_change : Bool,
  uri : T?,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_content_observer__on_change_uri_int.borrow_args(3)
  args.set_bool(0, self_change)
  let held1 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_content_observer__on_change_uri_int.invoke_void(self.0, args)
  m_content_observer__on_change_uri_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn ContentObserver::on_change_uri_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentObserver::cast(
  obj : T,
) -> ContentObserver? {
  @JniRuntime.cast(obj.as_jobject())
}
