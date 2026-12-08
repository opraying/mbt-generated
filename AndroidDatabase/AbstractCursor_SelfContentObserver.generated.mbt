///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor.SelfContentObserver>
/// java: android.database.AbstractCursor$SelfContentObserver
pub struct AbstractCursor_SelfContentObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbstractCursor_SelfContentObserver with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbstractCursor_SelfContentObserver with fn from_jobject(
  obj,
) {
  AbstractCursor_SelfContentObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbstractCursor_SelfContentObserver with fn static_class_name() {
  Some(b"android/database/AbstractCursor$SelfContentObserver")
}

///|
pub impl Eq for AbstractCursor_SelfContentObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbstractCursor_SelfContentObserver with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbstractCursor_SelfContentObserver with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractCursor_SelfContentObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractCursor_SelfContentObserver with Eq::{equal, not_equal}

///|
pub extend AbstractCursor_SelfContentObserver with Hash::{hash_combine, hash}

///|
pub extend AbstractCursor_SelfContentObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for AbstractCursor_SelfContentObserver with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AbstractCursor_SelfContentObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractCursor_SelfContentObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractCursor_SelfContentObserver {
  fn as_abstract_cursor_self_content_observer(Self) -> AbstractCursor_SelfContentObserver
}

///|
pub impl IsAbstractCursor_SelfContentObserver for AbstractCursor_SelfContentObserver with fn as_abstract_cursor_self_content_observer(
  self,
) {
  self
}

///|
pub extend AbstractCursor_SelfContentObserver with IsAbstractCursor_SelfContentObserver::{
  as_abstract_cursor_self_content_observer,
}

///|
pub impl IsContentObserver for AbstractCursor_SelfContentObserver with fn as_content_observer(
  self,
) {
  ContentObserver::from_jobject(self.0)
}

///|
pub extend AbstractCursor_SelfContentObserver with IsContentObserver::{
  as_content_observer,
}

///|
pub impl @JavaLang.IsObject for AbstractCursor_SelfContentObserver with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbstractCursor_SelfContentObserver with @JavaLang.IsObject::{
  as_object,
}

///|
let m_abstract_cursor_self_content_observer__deliver_self_notifications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor$SelfContentObserver", b"deliverSelfNotifications",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor.SelfContentObserver#deliverSelfNotifications()>
pub fn AbstractCursor_SelfContentObserver::deliver_self_notifications(
  self : AbstractCursor_SelfContentObserver,
) -> Bool {
  let value = m_abstract_cursor_self_content_observer__deliver_self_notifications.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_abstract_cursor_self_content_observer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor$SelfContentObserver", b"<init>", b"(Landroid/database/AbstractCursor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor.SelfContentObserver#SelfContentObserver(android.database.AbstractCursor)>
pub fn[T : IsAbstractCursor] AbstractCursor_SelfContentObserver::new(
  cursor : T,
) -> AbstractCursor_SelfContentObserver {
  let made = m_abstract_cursor_self_content_observer__new.invoke_new_obj(
    cursor.as_abstract_cursor().as_jobject(),
  )
  match made {
    Some(obj) => AbstractCursor_SelfContentObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractCursor_SelfContentObserver::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_abstract_cursor_self_content_observer__on_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/AbstractCursor$SelfContentObserver", b"onChange", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/AbstractCursor.SelfContentObserver#onChange(boolean)>
pub fn AbstractCursor_SelfContentObserver::on_change(
  self : AbstractCursor_SelfContentObserver,
  self_change : Bool,
) -> Unit {
  m_abstract_cursor_self_content_observer__on_change.invoke_void_bool(
    self.0,
    self_change,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AbstractCursor_SelfContentObserver::cast(
  obj : T,
) -> AbstractCursor_SelfContentObserver? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#onChange(boolean,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] AbstractCursor_SelfContentObserver::on_change_uri(
  self : AbstractCursor_SelfContentObserver,
  self_change : Bool,
  uri : T?,
) -> Unit {
  self.as_content_observer().on_change_uri(self_change, uri)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#onChange(boolean,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] AbstractCursor_SelfContentObserver::on_change_uri_int(
  self : AbstractCursor_SelfContentObserver,
  self_change : Bool,
  uri : T?,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_observer().on_change_uri_int(self_change, uri, flags)
}

///|
/// signature: (ZLjava/util/Collection<Landroid/net/Uri;>;I)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#onChange(boolean,%20java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] AbstractCursor_SelfContentObserver::on_change_collection_int(
  self : AbstractCursor_SelfContentObserver,
  self_change : Bool,
  uris : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_observer().on_change_collection_int(self_change, uris, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#dispatchChange(boolean)>
pub fn AbstractCursor_SelfContentObserver::dispatch_change(
  self : AbstractCursor_SelfContentObserver,
  self_change : Bool,
) -> Unit {
  self.as_content_observer().dispatch_change(self_change)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#dispatchChange(boolean,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] AbstractCursor_SelfContentObserver::dispatch_change_uri(
  self : AbstractCursor_SelfContentObserver,
  self_change : Bool,
  uri : T?,
) -> Unit {
  self.as_content_observer().dispatch_change_uri(self_change, uri)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#dispatchChange(boolean,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] AbstractCursor_SelfContentObserver::dispatch_change_uri_int(
  self : AbstractCursor_SelfContentObserver,
  self_change : Bool,
  uri : T?,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_content_observer().dispatch_change_uri_int(self_change, uri, flags)
}

///|
/// signature: (ZLjava/util/Collection<Landroid/net/Uri;>;I)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/ContentObserver#dispatchChange(boolean,%20java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] AbstractCursor_SelfContentObserver::dispatch_change_collection_int(
  self : AbstractCursor_SelfContentObserver,
  self_change : Bool,
  uris : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_content_observer()
  .dispatch_change_collection_int(self_change, uris, flags)
}
