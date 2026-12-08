///|
/// Caches the contents of a cursor into a Map of String->ContentValues and optionally keeps the cache fresh by registering for updates on the content backing the cursor.
/// Docs: <https://developer.android.com/reference/android/content/ContentQueryMap>
/// java: android.content.ContentQueryMap
pub struct ContentQueryMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentQueryMap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentQueryMap with fn from_jobject(obj) {
  ContentQueryMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentQueryMap with fn static_class_name() {
  Some(b"android/content/ContentQueryMap")
}

///|
pub impl Eq for ContentQueryMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentQueryMap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentQueryMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentQueryMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentQueryMap with Eq::{equal, not_equal}

///|
pub extend ContentQueryMap with Hash::{hash_combine, hash}

///|
pub extend ContentQueryMap with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentQueryMap with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentQueryMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentQueryMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentQueryMap {
  fn as_content_query_map(Self) -> ContentQueryMap
}

///|
pub impl IsContentQueryMap for ContentQueryMap with fn as_content_query_map(
  self,
) {
  self
}

///|
pub extend ContentQueryMap with IsContentQueryMap::{as_content_query_map}

///|
pub impl @JavaLang.IsObject for ContentQueryMap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentQueryMap with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsObservable for ContentQueryMap with fn as_observable(self) {
  @JavaUtil.Observable::from_jobject(self.0)
}

///|
pub extend ContentQueryMap with @JavaUtil.IsObservable::{as_observable}

///|
let m_content_query_map__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentQueryMap", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentQueryMap#close()>
pub fn ContentQueryMap::close(self : ContentQueryMap) -> Unit {
  m_content_query_map__close.invoke_void_0(self.0)
}

///|
let m_content_query_map__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentQueryMap", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentQueryMap#finalize()>
pub fn ContentQueryMap::finalize(
  self : ContentQueryMap,
) -> Unit raise @JniRuntime.JniError {
  m_content_query_map__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_content_query_map__get_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentQueryMap", b"getValues", b"(Ljava/lang/String;)Landroid/content/ContentValues;",
  false,
)

///|
/// Access the ContentValues for the row specified by rowName
/// Docs: <https://developer.android.com/reference/android/content/ContentQueryMap#getValues(java.lang.String)>
pub fn ContentQueryMap::get_values(
  self : ContentQueryMap,
  row_name : String,
) -> ContentValues? {
  let args = m_content_query_map__get_values.borrow_args(1)
  args.set_string(0, row_name)
  let value = m_content_query_map__get_values.invoke_obj(self.0, args)
  args.drop_locals()
  m_content_query_map__get_values.release_args()
  match value {
    None => None
    Some(obj) => Some(ContentValues::from_jobject(obj))
  }
}

///|
let m_content_query_map__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentQueryMap", b"<init>", b"(Landroid/database/Cursor;Ljava/lang/String;ZLandroid/os/Handler;)V",
  false,
)

///|
/// Creates a ContentQueryMap that caches the content backing the cursor
/// Docs: <https://developer.android.com/reference/android/content/ContentQueryMap#ContentQueryMap(android.database.Cursor,%20java.lang.String,%20boolean,%20android.os.Handler)>
pub fn[T : @AndroidOs.IsHandler] ContentQueryMap::new(
  cursor : @JniRuntime.JObject,
  column_name_of_key : String,
  keep_updated : Bool,
  handler_for_update_notifications : T,
) -> ContentQueryMap {
  let args = m_content_query_map__new.borrow_args(4)
  let held0 = cursor.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, column_name_of_key)
  args.set_bool(2, keep_updated)
  let held3 = handler_for_update_notifications.as_handler().as_jobject()
  args.set_obj(3, held3)
  let made = m_content_query_map__new.invoke_new(args)
  args.drop_locals()
  m_content_query_map__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ContentQueryMap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentQueryMap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_query_map__requery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentQueryMap", b"requery", b"()V", false,
)

///|
/// Requeries the cursor and reads the contents into the cache
/// Docs: <https://developer.android.com/reference/android/content/ContentQueryMap#requery()>
pub fn ContentQueryMap::requery(self : ContentQueryMap) -> Unit {
  m_content_query_map__requery.invoke_void_0(self.0)
}

///|
let m_content_query_map__rows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentQueryMap", b"getRows", b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Landroid/content/ContentValues;>;
/// Docs: <https://developer.android.com/reference/android/content/ContentQueryMap#getRows()>
pub fn ContentQueryMap::rows(
  self : ContentQueryMap,
) -> @JavaUtil.Map[@JavaLang.JString, ContentValues]? {
  let value = m_content_query_map__rows.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_content_query_map__set_keep_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentQueryMap", b"setKeepUpdated", b"(Z)V", false,
)

///|
/// Change whether or not the ContentQueryMap will register with the cursor's ContentProvider for change notifications.
/// Docs: <https://developer.android.com/reference/android/content/ContentQueryMap#setKeepUpdated(boolean)>
pub fn ContentQueryMap::set_keep_updated(
  self : ContentQueryMap,
  keep_updated : Bool,
) -> Unit {
  m_content_query_map__set_keep_updated.invoke_void_bool(self.0, keep_updated)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentQueryMap::cast(
  obj : T,
) -> ContentQueryMap? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Adds an observer to the set of observers for this object, provided that it is not the same as some observer already in the set.
/// Docs: <https://developer.android.com/reference/java/util/Observable#addObserver(java.util.Observer)>
pub fn[T : @JavaUtil.IsObserver] ContentQueryMap::add_observer(
  self : ContentQueryMap,
  o : T,
) -> Unit {
  self.as_observable().add_observer(o)
}

///|
/// Deletes an observer from the set of observers of this object.
/// Docs: <https://developer.android.com/reference/java/util/Observable#deleteObserver(java.util.Observer)>
pub fn[T : @JavaUtil.IsObserver] ContentQueryMap::delete_observer(
  self : ContentQueryMap,
  o : T,
) -> Unit {
  self.as_observable().delete_observer(o)
}

///|
/// If this object has changed, as indicated by the `hasChanged` method, then notify all of its observers and then call the `clearChanged` method to indicate that this object has no longer
/// Docs: <https://developer.android.com/reference/java/util/Observable#notifyObservers()>
pub fn ContentQueryMap::notify_observers(self : ContentQueryMap) -> Unit {
  self.as_observable().notify_observers()
}

///|
/// If this object has changed, as indicated by the `hasChanged` method, then notify all of its observers and then call the `clearChanged` method to indicate that this object has no longer
/// Docs: <https://developer.android.com/reference/java/util/Observable#notifyObservers(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ContentQueryMap::notify_observers_object(
  self : ContentQueryMap,
  arg : T,
) -> Unit {
  self.as_observable().notify_observers_object(arg)
}

///|
/// Clears the observer list so that this object no longer has any observers.
/// Docs: <https://developer.android.com/reference/java/util/Observable#deleteObservers()>
pub fn ContentQueryMap::delete_observers(self : ContentQueryMap) -> Unit {
  self.as_observable().delete_observers()
}

///|
/// Marks this `Observable` object as having been changed; the `hasChanged` method will now return `true`.
/// Docs: <https://developer.android.com/reference/java/util/Observable#setChanged()>
pub fn ContentQueryMap::set_changed(self : ContentQueryMap) -> Unit {
  self.as_observable().set_changed()
}

///|
/// Indicates that this object has no longer changed, or that it has already notified all of its observers of its most recent change, so that the `hasChanged` method will now return `false`.
/// Docs: <https://developer.android.com/reference/java/util/Observable#clearChanged()>
pub fn ContentQueryMap::clear_changed(self : ContentQueryMap) -> Unit {
  self.as_observable().clear_changed()
}

///|
/// Tests if this object has changed.
/// Docs: <https://developer.android.com/reference/java/util/Observable#hasChanged()>
pub fn ContentQueryMap::has_changed(self : ContentQueryMap) -> Bool {
  self.as_observable().has_changed()
}

///|
/// Returns the number of observers of this `Observable` object.
/// Docs: <https://developer.android.com/reference/java/util/Observable#countObservers()>
pub fn ContentQueryMap::count_observers(self : ContentQueryMap) -> Int32 {
  self.as_observable().count_observers()
}
