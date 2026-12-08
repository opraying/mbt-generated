///|
/// This class may be used to filter download manager queries.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Query>
/// java: android.app.DownloadManager$Query
pub struct DownloadManager_Query(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DownloadManager_Query with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DownloadManager_Query with fn from_jobject(
  obj,
) {
  DownloadManager_Query(obj)
}

///|
pub impl @JniRuntime.JavaObject for DownloadManager_Query with fn static_class_name() {
  Some(b"android/app/DownloadManager$Query")
}

///|
pub impl Eq for DownloadManager_Query with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DownloadManager_Query with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DownloadManager_Query with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DownloadManager_Query with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DownloadManager_Query with Eq::{equal, not_equal}

///|
pub extend DownloadManager_Query with Hash::{hash_combine, hash}

///|
pub extend DownloadManager_Query with Show::{output, to_string}

///|
pub impl @debug.Debug for DownloadManager_Query with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DownloadManager_Query",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DownloadManager_Query with @debug.Debug::{to_repr}

///|
pub(open) trait IsDownloadManager_Query {
  fn as_download_manager_query(Self) -> DownloadManager_Query
}

///|
pub impl IsDownloadManager_Query for DownloadManager_Query with fn as_download_manager_query(
  self,
) {
  self
}

///|
pub extend DownloadManager_Query with IsDownloadManager_Query::{
  as_download_manager_query,
}

///|
pub impl @JavaLang.IsObject for DownloadManager_Query with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DownloadManager_Query with @JavaLang.IsObject::{as_object}

///|
let m_download_manager_query__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Query", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Query#Query()>
pub fn DownloadManager_Query::new() -> DownloadManager_Query {
  let made = m_download_manager_query__new.invoke_new_0()
  match made {
    Some(obj) => DownloadManager_Query::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DownloadManager_Query::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_download_manager_query__set_filter_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Query", b"setFilterById", b"([J)Landroid/app/DownloadManager$Query;",
  false,
)

///|
/// Include only the downloads with the given IDs.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Query#setFilterById(long[])>
pub fn DownloadManager_Query::set_filter_by_id(
  self : DownloadManager_Query,
  ids : @JniRuntime.JLongArray,
) -> DownloadManager_Query? {
  let value = m_download_manager_query__set_filter_by_id.invoke_obj_obj(
    self.0,
    ids.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Query::from_jobject(obj))
  }
}

///|
let m_download_manager_query__set_filter_by_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DownloadManager$Query", b"setFilterByStatus", b"(I)Landroid/app/DownloadManager$Query;",
  false,
)

///|
/// Include only downloads with status matching any the given status flags.
/// Docs: <https://developer.android.com/reference/android/app/DownloadManager.Query#setFilterByStatus(int)>
pub fn DownloadManager_Query::set_filter_by_status(
  self : DownloadManager_Query,
  flags : Int32,
) -> DownloadManager_Query? {
  let value = m_download_manager_query__set_filter_by_status.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(DownloadManager_Query::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DownloadManager_Query::cast(
  obj : T,
) -> DownloadManager_Query? {
  @JniRuntime.cast(obj.as_jobject())
}
