///|
/// Common base for tables of name/value settings.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.NameValueTable>
/// java: android.provider.Settings$NameValueTable
pub struct Settings_NameValueTable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Settings_NameValueTable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Settings_NameValueTable with fn from_jobject(
  obj,
) {
  Settings_NameValueTable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Settings_NameValueTable with fn static_class_name() {
  Some(b"android/provider/Settings$NameValueTable")
}

///|
pub impl Eq for Settings_NameValueTable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Settings_NameValueTable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Settings_NameValueTable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Settings_NameValueTable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Settings_NameValueTable with Eq::{equal, not_equal}

///|
pub extend Settings_NameValueTable with Hash::{hash_combine, hash}

///|
pub extend Settings_NameValueTable with Show::{output, to_string}

///|
pub impl @debug.Debug for Settings_NameValueTable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Settings_NameValueTable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Settings_NameValueTable with @debug.Debug::{to_repr}

///|
pub(open) trait IsSettings_NameValueTable {
  fn as_settings_name_value_table(Self) -> Settings_NameValueTable
}

///|
pub impl IsSettings_NameValueTable for Settings_NameValueTable with fn as_settings_name_value_table(
  self,
) {
  self
}

///|
pub extend Settings_NameValueTable with IsSettings_NameValueTable::{
  as_settings_name_value_table,
}

///|
pub impl IsBaseColumns for Settings_NameValueTable with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Settings_NameValueTable with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for Settings_NameValueTable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Settings_NameValueTable with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.NameValueTable#NAME>
pub const Settings_NameValueTable_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.NameValueTable#VALUE>
pub const Settings_NameValueTable_VALUE : String = "value"

///|
let m_settings_name_value_table__get_uri_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$NameValueTable", b"getUriFor", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.NameValueTable#getUriFor(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Settings_NameValueTable::get_uri_for(
  uri : T,
  name : String,
) -> @AndroidNet.Uri? {
  let args = m_settings_name_value_table__get_uri_for.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_name_value_table__get_uri_for.invoke_static_obj(args)
  args.drop_locals()
  m_settings_name_value_table__get_uri_for.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_settings_name_value_table__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$NameValueTable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.NameValueTable#NameValueTable()>
pub fn Settings_NameValueTable::new() -> Settings_NameValueTable {
  let made = m_settings_name_value_table__new.invoke_new_0()
  match made {
    Some(obj) => Settings_NameValueTable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Settings_NameValueTable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_settings_name_value_table__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$NameValueTable", b"putString", b"(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.NameValueTable#putString(android.content.ContentResolver,%20android.net.Uri,%20java.lang.String,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] Settings_NameValueTable::put_string(
  resolver : T0,
  uri : T1,
  name : String,
  value : String,
) -> Bool {
  let args = m_settings_name_value_table__put_string.borrow_args(4)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, name)
  args.set_string(3, value)
  let value = m_settings_name_value_table__put_string.invoke_static_bool(args)
  args.drop_locals()
  m_settings_name_value_table__put_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Settings_NameValueTable::cast(
  obj : T,
) -> Settings_NameValueTable? {
  @JniRuntime.cast(obj.as_jobject())
}
