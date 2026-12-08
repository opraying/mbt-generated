///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames>
/// java: android.icu.text.TimeZoneNames
pub struct TimeZoneNames(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeZoneNames with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneNames with fn from_jobject(obj) {
  TimeZoneNames(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneNames with fn static_class_name() {
  Some(b"android/icu/text/TimeZoneNames")
}

///|
pub impl Eq for TimeZoneNames with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeZoneNames with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeZoneNames with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeZoneNames with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeZoneNames with Eq::{equal, not_equal}

///|
pub extend TimeZoneNames with Hash::{hash_combine, hash}

///|
pub extend TimeZoneNames with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeZoneNames with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeZoneNames",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeZoneNames with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeZoneNames {
  fn as_time_zone_names(Self) -> TimeZoneNames
}

///|
pub impl IsTimeZoneNames for TimeZoneNames with fn as_time_zone_names(self) {
  self
}

///|
pub extend TimeZoneNames with IsTimeZoneNames::{as_time_zone_names}

///|
pub impl @JavaIo.IsSerializable for TimeZoneNames with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeZoneNames with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for TimeZoneNames with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeZoneNames with @JavaLang.IsObject::{as_object}

///|
let m_time_zone_names__available_meta_zone_i_ds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getAvailableMetaZoneIDs", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getAvailableMetaZoneIDs()>
pub fn TimeZoneNames::available_meta_zone_i_ds(
  self : TimeZoneNames,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_time_zone_names__available_meta_zone_i_ds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_time_zone_names__get_available_meta_zone_i_ds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getAvailableMetaZoneIDs", b"(Ljava/lang/String;)Ljava/util/Set;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getAvailableMetaZoneIDs(java.lang.String)>
pub fn TimeZoneNames::get_available_meta_zone_i_ds(
  self : TimeZoneNames,
  arg0 : String,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let args = m_time_zone_names__get_available_meta_zone_i_ds.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_time_zone_names__get_available_meta_zone_i_ds.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_names__get_available_meta_zone_i_ds.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_time_zone_names__get_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getDisplayName", b"(Ljava/lang/String;Landroid/icu/text/TimeZoneNames$NameType;J)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getDisplayName(java.lang.String,%20android.icu.text.TimeZoneNames.NameType,%20long)>
pub fn[T : IsTimeZoneNames_NameType] TimeZoneNames::get_display_name(
  self : TimeZoneNames,
  tz_id : String,
  type_ : T,
  date : Int64,
) -> String? {
  let args = m_time_zone_names__get_display_name.borrow_args(3)
  args.set_string(0, tz_id)
  let held1 = type_.as_time_zone_names_name_type().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, date)
  let value = m_time_zone_names__get_display_name.invoke_string(self.0, args)
  args.drop_locals()
  m_time_zone_names__get_display_name.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_time_zone_names__get_exemplar_location_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getExemplarLocationName", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getExemplarLocationName(java.lang.String)>
pub fn TimeZoneNames::get_exemplar_location_name(
  self : TimeZoneNames,
  tz_id : String,
) -> String? {
  let args = m_time_zone_names__get_exemplar_location_name.borrow_args(1)
  args.set_string(0, tz_id)
  let value = m_time_zone_names__get_exemplar_location_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_names__get_exemplar_location_name.release_args()
  value
}

///|
let m_time_zone_names__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/TimeZoneNames;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] TimeZoneNames::get_instance(
  locale : T,
) -> TimeZoneNames? {
  let value = m_time_zone_names__get_instance.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TimeZoneNames::from_jobject(obj))
  }
}

///|
let m_time_zone_names__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/TimeZoneNames;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] TimeZoneNames::get_instance_locale(
  locale : T,
) -> TimeZoneNames? {
  let value = m_time_zone_names__get_instance_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TimeZoneNames::from_jobject(obj))
  }
}

///|
let m_time_zone_names__get_meta_zone_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getMetaZoneDisplayName", b"(Ljava/lang/String;Landroid/icu/text/TimeZoneNames$NameType;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getMetaZoneDisplayName(java.lang.String,%20android.icu.text.TimeZoneNames.NameType)>
pub fn[T : IsTimeZoneNames_NameType] TimeZoneNames::get_meta_zone_display_name(
  self : TimeZoneNames,
  arg0 : String,
  arg1 : T,
) -> String? {
  let args = m_time_zone_names__get_meta_zone_display_name.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_time_zone_names_name_type().as_jobject()
  args.set_obj(1, held1)
  let value = m_time_zone_names__get_meta_zone_display_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_names__get_meta_zone_display_name.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_time_zone_names__get_meta_zone_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getMetaZoneID", b"(Ljava/lang/String;J)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getMetaZoneID(java.lang.String,%20long)>
pub fn TimeZoneNames::get_meta_zone_id(
  self : TimeZoneNames,
  arg0 : String,
  arg1 : Int64,
) -> String? {
  let args = m_time_zone_names__get_meta_zone_id.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i64(1, arg1)
  let value = m_time_zone_names__get_meta_zone_id.invoke_string(self.0, args)
  args.drop_locals()
  m_time_zone_names__get_meta_zone_id.release_args()
  value
}

///|
let m_time_zone_names__get_reference_zone_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getReferenceZoneID", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getReferenceZoneID(java.lang.String,%20java.lang.String)>
pub fn TimeZoneNames::get_reference_zone_id(
  self : TimeZoneNames,
  arg0 : String,
  arg1 : String,
) -> String? {
  let args = m_time_zone_names__get_reference_zone_id.borrow_args(2)
  args.set_string(0, arg0)
  args.set_string(1, arg1)
  let value = m_time_zone_names__get_reference_zone_id.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_names__get_reference_zone_id.release_args()
  value
}

///|
let m_time_zone_names__get_time_zone_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getTimeZoneDisplayName", b"(Ljava/lang/String;Landroid/icu/text/TimeZoneNames$NameType;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getTimeZoneDisplayName(java.lang.String,%20android.icu.text.TimeZoneNames.NameType)>
pub fn[T : IsTimeZoneNames_NameType] TimeZoneNames::get_time_zone_display_name(
  self : TimeZoneNames,
  arg0 : String,
  arg1 : T,
) -> String? {
  let args = m_time_zone_names__get_time_zone_display_name.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_time_zone_names_name_type().as_jobject()
  args.set_obj(1, held1)
  let value = m_time_zone_names__get_time_zone_display_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_time_zone_names__get_time_zone_display_name.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_time_zone_names__get_tzdb_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames", b"getTZDBInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/TimeZoneNames;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames#getTZDBInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] TimeZoneNames::get_tzdb_instance(
  locale : T,
) -> TimeZoneNames? {
  let value = m_time_zone_names__get_tzdb_instance.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TimeZoneNames::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeZoneNames::cast(
  obj : T,
) -> TimeZoneNames? {
  @JniRuntime.cast(obj.as_jobject())
}
