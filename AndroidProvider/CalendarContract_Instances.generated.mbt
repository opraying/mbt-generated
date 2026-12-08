///|
/// Fields and helpers for interacting with Instances.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances>
/// java: android.provider.CalendarContract$Instances
pub struct CalendarContract_Instances(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Instances with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Instances with fn from_jobject(
  obj,
) {
  CalendarContract_Instances(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Instances with fn static_class_name() {
  Some(b"android/provider/CalendarContract$Instances")
}

///|
pub impl Eq for CalendarContract_Instances with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_Instances with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_Instances with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_Instances with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_Instances with Eq::{equal, not_equal}

///|
pub extend CalendarContract_Instances with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_Instances with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_Instances with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_Instances",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_Instances with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_Instances {
  fn as_calendar_contract_instances(Self) -> CalendarContract_Instances
}

///|
pub impl IsCalendarContract_Instances for CalendarContract_Instances with fn as_calendar_contract_instances(
  self,
) {
  self
}

///|
pub extend CalendarContract_Instances with IsCalendarContract_Instances::{
  as_calendar_contract_instances,
}

///|
pub impl IsBaseColumns for CalendarContract_Instances with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Instances with IsBaseColumns::{as_base_columns}

///|
pub impl IsCalendarContract_CalendarColumns for CalendarContract_Instances with fn as_calendar_contract_calendar_columns(
  self,
) {
  CalendarContract_CalendarColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Instances with IsCalendarContract_CalendarColumns::{
  as_calendar_contract_calendar_columns,
}

///|
pub impl IsCalendarContract_EventsColumns for CalendarContract_Instances with fn as_calendar_contract_events_columns(
  self,
) {
  CalendarContract_EventsColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Instances with IsCalendarContract_EventsColumns::{
  as_calendar_contract_events_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_Instances with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_Instances with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#BEGIN>
pub const CalendarContract_Instances_BEGIN : String = "begin"

///|
let f_calendar_contract_instances__content_by_day_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Instances", b"CONTENT_BY_DAY_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#CONTENT_BY_DAY_URI>
pub fn CalendarContract_Instances::get_content_by_day_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_instances__content_by_day_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_calendar_contract_instances__content_search_by_day_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Instances", b"CONTENT_SEARCH_BY_DAY_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#CONTENT_SEARCH_BY_DAY_URI>
pub fn CalendarContract_Instances::get_content_search_by_day_uri() -> @AndroidNet.Uri? {
  match
    f_calendar_contract_instances__content_search_by_day_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_calendar_contract_instances__content_search_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Instances", b"CONTENT_SEARCH_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#CONTENT_SEARCH_URI>
pub fn CalendarContract_Instances::get_content_search_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_instances__content_search_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_calendar_contract_instances__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Instances", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#CONTENT_URI>
pub fn CalendarContract_Instances::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_instances__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#END>
pub const CalendarContract_Instances_END : String = "end"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#END_DAY>
pub const CalendarContract_Instances_END_DAY : String = "endDay"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#END_MINUTE>
pub const CalendarContract_Instances_END_MINUTE : String = "endMinute"

///|
let f_calendar_contract_instances__enterprise_content_by_day_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Instances", b"ENTERPRISE_CONTENT_BY_DAY_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#ENTERPRISE_CONTENT_BY_DAY_URI>
pub fn CalendarContract_Instances::get_enterprise_content_by_day_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_calendar_contract_instances__enterprise_content_by_day_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn CalendarContract_Instances::enterprise_content_by_day_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_calendar_contract_instances__enterprise_content_search_by_day_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Instances", b"ENTERPRISE_CONTENT_SEARCH_BY_DAY_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#ENTERPRISE_CONTENT_SEARCH_BY_DAY_URI>
pub fn CalendarContract_Instances::get_enterprise_content_search_by_day_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_calendar_contract_instances__enterprise_content_search_by_day_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn CalendarContract_Instances::enterprise_content_search_by_day_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_calendar_contract_instances__enterprise_content_search_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Instances", b"ENTERPRISE_CONTENT_SEARCH_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#ENTERPRISE_CONTENT_SEARCH_URI>
pub fn CalendarContract_Instances::get_enterprise_content_search_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_calendar_contract_instances__enterprise_content_search_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn CalendarContract_Instances::enterprise_content_search_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_calendar_contract_instances__enterprise_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Instances", b"ENTERPRISE_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#ENTERPRISE_CONTENT_URI>
pub fn CalendarContract_Instances::get_enterprise_content_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_calendar_contract_instances__enterprise_content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn CalendarContract_Instances::enterprise_content_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#EVENT_ID>
pub const CalendarContract_Instances_EVENT_ID : String = "event_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#START_DAY>
pub const CalendarContract_Instances_START_DAY : String = "startDay"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#START_MINUTE>
pub const CalendarContract_Instances_START_MINUTE : String = "startMinute"

///|
let m_calendar_contract_instances__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CalendarContract$Instances", b"query", b"(Landroid/content/ContentResolver;[Ljava/lang/String;JJ)Landroid/database/Cursor;",
  true,
)

///|
/// Performs a query to return all visible instances in the given range.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#query(android.content.ContentResolver,%20java.lang.String[],%20long,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] CalendarContract_Instances::query(
  cr : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  begin : Int64,
  end : Int64,
) -> @AndroidDatabase.Cursor? {
  let args = m_calendar_contract_instances__query.borrow_args(4)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = projection.as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, begin)
  args.set_i64(3, end)
  let value = m_calendar_contract_instances__query.invoke_static_obj(args)
  m_calendar_contract_instances__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_calendar_contract_instances__query_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CalendarContract$Instances", b"query", b"(Landroid/content/ContentResolver;[Ljava/lang/String;JJLjava/lang/String;)Landroid/database/Cursor;",
  true,
)

///|
/// Performs a query to return all visible instances in the given range that match the given query.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Instances#query(android.content.ContentResolver,%20java.lang.String[],%20long,%20long,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] CalendarContract_Instances::query_string(
  cr : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  begin : Int64,
  end : Int64,
  search_query : String,
) -> @AndroidDatabase.Cursor? {
  let args = m_calendar_contract_instances__query_string.borrow_args(5)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = projection.as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, begin)
  args.set_i64(3, end)
  args.set_string(4, search_query)
  let value = m_calendar_contract_instances__query_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_calendar_contract_instances__query_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_Instances::cast(
  obj : T,
) -> CalendarContract_Instances? {
  @JniRuntime.cast(obj.as_jobject())
}
