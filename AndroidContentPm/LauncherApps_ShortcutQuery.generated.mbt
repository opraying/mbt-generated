///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery>
/// java: android.content.pm.LauncherApps$ShortcutQuery
pub struct LauncherApps_ShortcutQuery(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LauncherApps_ShortcutQuery with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LauncherApps_ShortcutQuery with fn from_jobject(
  obj,
) {
  LauncherApps_ShortcutQuery(obj)
}

///|
pub impl @JniRuntime.JavaObject for LauncherApps_ShortcutQuery with fn static_class_name() {
  Some(b"android/content/pm/LauncherApps$ShortcutQuery")
}

///|
pub impl Eq for LauncherApps_ShortcutQuery with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LauncherApps_ShortcutQuery with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LauncherApps_ShortcutQuery with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LauncherApps_ShortcutQuery with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LauncherApps_ShortcutQuery with Eq::{equal, not_equal}

///|
pub extend LauncherApps_ShortcutQuery with Hash::{hash_combine, hash}

///|
pub extend LauncherApps_ShortcutQuery with Show::{output, to_string}

///|
pub impl @debug.Debug for LauncherApps_ShortcutQuery with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LauncherApps_ShortcutQuery",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LauncherApps_ShortcutQuery with @debug.Debug::{to_repr}

///|
pub(open) trait IsLauncherApps_ShortcutQuery {
  fn as_launcher_apps_shortcut_query(Self) -> LauncherApps_ShortcutQuery
}

///|
pub impl IsLauncherApps_ShortcutQuery for LauncherApps_ShortcutQuery with fn as_launcher_apps_shortcut_query(
  self,
) {
  self
}

///|
pub extend LauncherApps_ShortcutQuery with IsLauncherApps_ShortcutQuery::{
  as_launcher_apps_shortcut_query,
}

///|
pub impl @JavaLang.IsObject for LauncherApps_ShortcutQuery with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LauncherApps_ShortcutQuery with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#FLAG_GET_KEY_FIELDS_ONLY>
pub const LauncherApps_ShortcutQuery_FLAG_GET_KEY_FIELDS_ONLY : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#FLAG_MATCH_CACHED>
pub const LauncherApps_ShortcutQuery_FLAG_MATCH_CACHED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#FLAG_MATCH_DYNAMIC>
pub const LauncherApps_ShortcutQuery_FLAG_MATCH_DYNAMIC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#FLAG_MATCH_MANIFEST>
pub const LauncherApps_ShortcutQuery_FLAG_MATCH_MANIFEST : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#FLAG_MATCH_PINNED>
pub const LauncherApps_ShortcutQuery_FLAG_MATCH_PINNED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#FLAG_MATCH_PINNED_BY_ANY_LAUNCHER>
pub const LauncherApps_ShortcutQuery_FLAG_MATCH_PINNED_BY_ANY_LAUNCHER : Int32 = 1024

///|
let m_launcher_apps_shortcut_query__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$ShortcutQuery", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#ShortcutQuery()>
pub fn LauncherApps_ShortcutQuery::new() -> LauncherApps_ShortcutQuery {
  let made = m_launcher_apps_shortcut_query__new.invoke_new_0()
  match made {
    Some(obj) => LauncherApps_ShortcutQuery::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LauncherApps_ShortcutQuery::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_launcher_apps_shortcut_query__set_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$ShortcutQuery", b"setActivity", b"(Landroid/content/ComponentName;)Landroid/content/pm/LauncherApps$ShortcutQuery;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#setActivity(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] LauncherApps_ShortcutQuery::set_activity(
  self : LauncherApps_ShortcutQuery,
  activity : T?,
) -> LauncherApps_ShortcutQuery? {
  let held0 = match activity {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  let value = m_launcher_apps_shortcut_query__set_activity.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(LauncherApps_ShortcutQuery::from_jobject(obj))
  }
}

///|
let m_launcher_apps_shortcut_query__set_changed_since : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$ShortcutQuery", b"setChangedSince", b"(J)Landroid/content/pm/LauncherApps$ShortcutQuery;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#setChangedSince(long)>
pub fn LauncherApps_ShortcutQuery::set_changed_since(
  self : LauncherApps_ShortcutQuery,
  changed_since : Int64,
) -> LauncherApps_ShortcutQuery? {
  let value = m_launcher_apps_shortcut_query__set_changed_since.invoke_obj_i64(
    self.0,
    changed_since,
  )
  match value {
    None => None
    Some(obj) => Some(LauncherApps_ShortcutQuery::from_jobject(obj))
  }
}

///|
let m_launcher_apps_shortcut_query__set_locus_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$ShortcutQuery", b"setLocusIds", b"(Ljava/util/List;)Landroid/content/pm/LauncherApps$ShortcutQuery;",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/content/LocusId;>;)Landroid/content/pm/LauncherApps$ShortcutQuery;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#setLocusIds(java.util.List)>
pub fn[T : @JavaUtil.IsList] LauncherApps_ShortcutQuery::set_locus_ids(
  self : LauncherApps_ShortcutQuery,
  locus_ids : T?,
) -> LauncherApps_ShortcutQuery raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match locus_ids {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  let value = m_launcher_apps_shortcut_query__set_locus_ids.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LauncherApps_ShortcutQuery::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LauncherApps_ShortcutQuery::from_jobject(obj)
  }
}

///|
pub fn LauncherApps_ShortcutQuery::set_locus_ids_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_launcher_apps_shortcut_query__set_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$ShortcutQuery", b"setPackage", b"(Ljava/lang/String;)Landroid/content/pm/LauncherApps$ShortcutQuery;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#setPackage(java.lang.String)>
pub fn LauncherApps_ShortcutQuery::set_package(
  self : LauncherApps_ShortcutQuery,
  package_name : String?,
) -> LauncherApps_ShortcutQuery? {
  let args = m_launcher_apps_shortcut_query__set_package.borrow_args(1)
  args.set_string_opt(0, package_name)
  let value = m_launcher_apps_shortcut_query__set_package.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_launcher_apps_shortcut_query__set_package.release_args()
  match value {
    None => None
    Some(obj) => Some(LauncherApps_ShortcutQuery::from_jobject(obj))
  }
}

///|
let m_launcher_apps_shortcut_query__set_query_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$ShortcutQuery", b"setQueryFlags", b"(I)Landroid/content/pm/LauncherApps$ShortcutQuery;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#setQueryFlags(int)>
pub fn LauncherApps_ShortcutQuery::set_query_flags(
  self : LauncherApps_ShortcutQuery,
  query_flags : Int32,
) -> LauncherApps_ShortcutQuery? {
  let value = m_launcher_apps_shortcut_query__set_query_flags.invoke_obj_i32(
    self.0,
    query_flags,
  )
  match value {
    None => None
    Some(obj) => Some(LauncherApps_ShortcutQuery::from_jobject(obj))
  }
}

///|
let m_launcher_apps_shortcut_query__set_shortcut_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$ShortcutQuery", b"setShortcutIds", b"(Ljava/util/List;)Landroid/content/pm/LauncherApps$ShortcutQuery;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroid/content/pm/LauncherApps$ShortcutQuery;
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ShortcutQuery#setShortcutIds(java.util.List)>
pub fn[T : @JavaUtil.IsList] LauncherApps_ShortcutQuery::set_shortcut_ids(
  self : LauncherApps_ShortcutQuery,
  shortcut_ids : T?,
) -> LauncherApps_ShortcutQuery? {
  let held0 = match shortcut_ids {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  let value = m_launcher_apps_shortcut_query__set_shortcut_ids.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(LauncherApps_ShortcutQuery::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LauncherApps_ShortcutQuery::cast(
  obj : T,
) -> LauncherApps_ShortcutQuery? {
  @JniRuntime.cast(obj.as_jobject())
}
