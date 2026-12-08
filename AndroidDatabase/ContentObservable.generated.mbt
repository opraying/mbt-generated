///|
/// signature: Landroid/database/Observable<Landroid/database/ContentObserver;>;
/// Docs: <https://developer.android.com/reference/android/database/ContentObservable>
/// java: android.database.ContentObservable
pub struct ContentObservable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentObservable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentObservable with fn from_jobject(obj) {
  ContentObservable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentObservable with fn static_class_name() {
  Some(b"android/database/ContentObservable")
}

///|
pub impl Eq for ContentObservable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentObservable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentObservable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentObservable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentObservable with Eq::{equal, not_equal}

///|
pub extend ContentObservable with Hash::{hash_combine, hash}

///|
pub extend ContentObservable with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentObservable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentObservable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentObservable with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentObservable {
  fn as_content_observable(Self) -> ContentObservable
}

///|
pub impl IsContentObservable for ContentObservable with fn as_content_observable(
  self,
) {
  self
}

///|
pub extend ContentObservable with IsContentObservable::{as_content_observable}

///|
pub impl IsObservable for ContentObservable with fn as_observable(self) {
  Observable::from_jobject(self.0)
}

///|
pub extend ContentObservable with IsObservable::{as_observable}

///|
pub impl @JavaLang.IsObject for ContentObservable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentObservable with @JavaLang.IsObject::{as_object}

///|
let m_content_observable__dispatch_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObservable", b"dispatchChange", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObservable#dispatchChange(boolean)>
pub fn ContentObservable::dispatch_change(
  self : ContentObservable,
  self_change : Bool,
) -> Unit {
  m_content_observable__dispatch_change.invoke_void_bool(self.0, self_change)
}

///|
let m_content_observable__dispatch_change_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObservable", b"dispatchChange", b"(ZLandroid/net/Uri;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObservable#dispatchChange(boolean,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentObservable::dispatch_change_uri(
  self : ContentObservable,
  self_change : Bool,
  uri : T,
) -> Unit {
  let args = m_content_observable__dispatch_change_uri.borrow_args(2)
  args.set_bool(0, self_change)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  m_content_observable__dispatch_change_uri.invoke_void(self.0, args)
  m_content_observable__dispatch_change_uri.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_content_observable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObservable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObservable#ContentObservable()>
pub fn ContentObservable::new() -> ContentObservable {
  let made = m_content_observable__new.invoke_new_0()
  match made {
    Some(obj) => ContentObservable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentObservable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_observable__notify_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObservable", b"notifyChange", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObservable#notifyChange(boolean)>
pub fn ContentObservable::notify_change(
  self : ContentObservable,
  self_change : Bool,
) -> Unit {
  m_content_observable__notify_change.invoke_void_bool(self.0, self_change)
}

///|
let m_content_observable__register_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/ContentObservable", b"registerObserver", b"(Landroid/database/ContentObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/ContentObservable#registerObserver(android.database.ContentObserver)>
pub fn[T : IsContentObserver] ContentObservable::register_observer(
  self : ContentObservable,
  observer : T,
) -> Unit {
  m_content_observable__register_observer.invoke_void_obj(
    self.0,
    observer.as_content_observer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentObservable::cast(
  obj : T,
) -> ContentObservable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/android/database/Observable#unregisterObserver(java.lang.Object)>
pub fn[T : IsContentObserver] ContentObservable::unregister_observer(
  self : ContentObservable,
  observer : T,
) -> Unit {
  let super_ : Observable[ContentObserver] = Observable::from_jobject(self.0)
  super_.unregister_observer(observer.as_content_observer())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/Observable#unregisterAll()>
pub fn ContentObservable::unregister_all(self : ContentObservable) -> Unit {
  let super_ : Observable[ContentObserver] = Observable::from_jobject(self.0)
  super_.unregister_all()
}
