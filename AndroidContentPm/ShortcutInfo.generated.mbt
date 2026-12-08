///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo>
/// java: android.content.pm.ShortcutInfo
pub struct ShortcutInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShortcutInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShortcutInfo with fn from_jobject(obj) {
  ShortcutInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShortcutInfo with fn static_class_name() {
  Some(b"android/content/pm/ShortcutInfo")
}

///|
pub impl Eq for ShortcutInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShortcutInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShortcutInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShortcutInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShortcutInfo with Eq::{equal, not_equal}

///|
pub extend ShortcutInfo with Hash::{hash_combine, hash}

///|
pub extend ShortcutInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ShortcutInfo with fn to_repr(self) {
  @debug.Repr::opaque_("ShortcutInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ShortcutInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsShortcutInfo {
  fn as_shortcut_info(Self) -> ShortcutInfo
}

///|
pub impl IsShortcutInfo for ShortcutInfo with fn as_shortcut_info(self) {
  self
}

///|
pub extend ShortcutInfo with IsShortcutInfo::{as_shortcut_info}

///|
pub impl @AndroidOs.IsParcelable for ShortcutInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ShortcutInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ShortcutInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShortcutInfo with @JavaLang.IsObject::{as_object}

///|
let f_shortcut_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ShortcutInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/ShortcutInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#CREATOR>
pub fn ShortcutInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_shortcut_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#DISABLED_REASON_APP_CHANGED>
pub const ShortcutInfo_DISABLED_REASON_APP_CHANGED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#DISABLED_REASON_BACKUP_NOT_SUPPORTED>
pub const ShortcutInfo_DISABLED_REASON_BACKUP_NOT_SUPPORTED : Int32 = 101

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#DISABLED_REASON_BY_APP>
pub const ShortcutInfo_DISABLED_REASON_BY_APP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#DISABLED_REASON_NOT_DISABLED>
pub const ShortcutInfo_DISABLED_REASON_NOT_DISABLED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#DISABLED_REASON_OTHER_RESTORE_ISSUE>
pub const ShortcutInfo_DISABLED_REASON_OTHER_RESTORE_ISSUE : Int32 = 103

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#DISABLED_REASON_SIGNATURE_MISMATCH>
pub const ShortcutInfo_DISABLED_REASON_SIGNATURE_MISMATCH : Int32 = 102

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#DISABLED_REASON_UNKNOWN>
pub const ShortcutInfo_DISABLED_REASON_UNKNOWN : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#DISABLED_REASON_VERSION_LOWER>
pub const ShortcutInfo_DISABLED_REASON_VERSION_LOWER : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#SHORTCUT_CATEGORY_CONVERSATION>
pub const ShortcutInfo_SHORTCUT_CATEGORY_CONVERSATION : String = "android.shortcut.conversation"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#SURFACE_LAUNCHER>
pub const ShortcutInfo_SURFACE_LAUNCHER : Int32 = 1

///|
let m_shortcut_info__activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getActivity", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getActivity()>
pub fn ShortcutInfo::activity(
  self : ShortcutInfo,
) -> @AndroidContent.ComponentName? {
  let value = m_shortcut_info__activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_shortcut_info__capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getCapabilities", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/Capability;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getCapabilities()>
pub fn ShortcutInfo::capabilities(
  self : ShortcutInfo,
) -> @JavaUtil.List[Capability] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_shortcut_info__capabilities.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ShortcutInfo::capabilities_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_shortcut_info__categories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getCategories", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getCategories()>
pub fn ShortcutInfo::categories(
  self : ShortcutInfo,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_shortcut_info__categories.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_shortcut_info__create_from_generic_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"createFromGenericDocument", b"(Landroid/content/Context;Landroid/app/appsearch/GenericDocument;)Landroid/content/pm/ShortcutInfo;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#createFromGenericDocument(android.content.Context,%20android.app.appsearch.GenericDocument)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidAppAppsearch.IsGenericDocument,
] ShortcutInfo::create_from_generic_document(
  context : T0,
  document : T1,
) -> ShortcutInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_shortcut_info__create_from_generic_document.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = document.as_generic_document().as_jobject()
  args.set_obj(1, held1)
  let value = m_shortcut_info__create_from_generic_document.invoke_static_obj(
    args,
  )
  m_shortcut_info__create_from_generic_document.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo::from_jobject(obj)
  }
}

///|
pub fn ShortcutInfo::create_from_generic_document_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_shortcut_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#describeContents()>
pub fn ShortcutInfo::describe_contents(self : ShortcutInfo) -> Int32 {
  let value = m_shortcut_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_shortcut_info__disabled_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getDisabledMessage", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getDisabledMessage()>
pub fn ShortcutInfo::disabled_message(
  self : ShortcutInfo,
) -> @JavaLang.CharSequence? {
  let value = m_shortcut_info__disabled_message.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_shortcut_info__disabled_reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getDisabledReason", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getDisabledReason()>
pub fn ShortcutInfo::disabled_reason(
  self : ShortcutInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_shortcut_info__disabled_reason.invoke_i32_0(self.0)
  value
}

///|
pub fn ShortcutInfo::disabled_reason_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_shortcut_info__excluded_from_surfaces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getExcludedFromSurfaces", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getExcludedFromSurfaces()>
pub fn ShortcutInfo::excluded_from_surfaces(
  self : ShortcutInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_shortcut_info__excluded_from_surfaces.invoke_i32_0(self.0)
  value
}

///|
pub fn ShortcutInfo::excluded_from_surfaces_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_shortcut_info__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getExtras", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getExtras()>
pub fn ShortcutInfo::extras(
  self : ShortcutInfo,
) -> @AndroidOs.PersistableBundle? {
  let value = m_shortcut_info__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
  }
}

///|
let m_shortcut_info__get_capability_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getCapabilityParams", b"(Landroid/content/pm/Capability;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/pm/Capability;)Ljava/util/List<Landroid/content/pm/CapabilityParams;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getCapabilityParams(android.content.pm.Capability)>
pub fn[T : IsCapability] ShortcutInfo::get_capability_params(
  self : ShortcutInfo,
  capability : T,
) -> @JavaUtil.List[CapabilityParams] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_shortcut_info__get_capability_params.invoke_obj_obj(
    self.0,
    capability.as_capability().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ShortcutInfo::get_capability_params_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_shortcut_info__get_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getPackage", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getPackage()>
pub fn ShortcutInfo::get_package(self : ShortcutInfo) -> String {
  let value = m_shortcut_info__get_package.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_shortcut_info__has_key_fields_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"hasKeyFieldsOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#hasKeyFieldsOnly()>
pub fn ShortcutInfo::has_key_fields_only(self : ShortcutInfo) -> Bool {
  let value = m_shortcut_info__has_key_fields_only.invoke_bool_0(self.0)
  value
}

///|
let m_shortcut_info__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getId", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getId()>
pub fn ShortcutInfo::id(self : ShortcutInfo) -> String {
  let value = m_shortcut_info__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_shortcut_info__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getIntent()>
pub fn ShortcutInfo::intent(self : ShortcutInfo) -> @AndroidContent.Intent? {
  let value = m_shortcut_info__intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_shortcut_info__intents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getIntents", b"()[Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getIntents()>
pub fn ShortcutInfo::intents(
  self : ShortcutInfo,
) -> @JniRuntime.JObjectArray[@AndroidContent.Intent]? {
  let value = m_shortcut_info__intents.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_shortcut_info__is_cached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"isCached", b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#isCached()>
pub fn ShortcutInfo::is_cached(
  self : ShortcutInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_shortcut_info__is_cached.invoke_bool_0(self.0)
  value
}

///|
pub fn ShortcutInfo::is_cached_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_shortcut_info__is_declared_in_manifest : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"isDeclaredInManifest", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#isDeclaredInManifest()>
pub fn ShortcutInfo::is_declared_in_manifest(self : ShortcutInfo) -> Bool {
  let value = m_shortcut_info__is_declared_in_manifest.invoke_bool_0(self.0)
  value
}

///|
let m_shortcut_info__is_dynamic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"isDynamic", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#isDynamic()>
pub fn ShortcutInfo::is_dynamic(self : ShortcutInfo) -> Bool {
  let value = m_shortcut_info__is_dynamic.invoke_bool_0(self.0)
  value
}

///|
let m_shortcut_info__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#isEnabled()>
pub fn ShortcutInfo::is_enabled(self : ShortcutInfo) -> Bool {
  let value = m_shortcut_info__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_shortcut_info__is_excluded_from_surfaces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"isExcludedFromSurfaces", b"(I)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#isExcludedFromSurfaces(int)>
pub fn ShortcutInfo::is_excluded_from_surfaces(
  self : ShortcutInfo,
  surface : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_shortcut_info__is_excluded_from_surfaces.invoke_bool_i32(
    self.0,
    surface,
  )
  value
}

///|
pub fn ShortcutInfo::is_excluded_from_surfaces_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_shortcut_info__is_immutable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"isImmutable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#isImmutable()>
pub fn ShortcutInfo::is_immutable(self : ShortcutInfo) -> Bool {
  let value = m_shortcut_info__is_immutable.invoke_bool_0(self.0)
  value
}

///|
let m_shortcut_info__is_pinned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"isPinned", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#isPinned()>
pub fn ShortcutInfo::is_pinned(self : ShortcutInfo) -> Bool {
  let value = m_shortcut_info__is_pinned.invoke_bool_0(self.0)
  value
}

///|
let m_shortcut_info__last_changed_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getLastChangedTimestamp", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getLastChangedTimestamp()>
pub fn ShortcutInfo::last_changed_timestamp(self : ShortcutInfo) -> Int64 {
  let value = m_shortcut_info__last_changed_timestamp.invoke_i64_0(self.0)
  value
}

///|
let m_shortcut_info__locus_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getLocusId", b"()Landroid/content/LocusId;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getLocusId()>
pub fn ShortcutInfo::locus_id(
  self : ShortcutInfo,
) -> @AndroidContent.LocusId? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_shortcut_info__locus_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.LocusId::from_jobject(obj))
  }
}

///|
pub fn ShortcutInfo::locus_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_shortcut_info__long_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getLongLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getLongLabel()>
pub fn ShortcutInfo::long_label(self : ShortcutInfo) -> @JavaLang.CharSequence? {
  let value = m_shortcut_info__long_label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_shortcut_info__rank : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getRank", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getRank()>
pub fn ShortcutInfo::rank(self : ShortcutInfo) -> Int32 {
  let value = m_shortcut_info__rank.invoke_i32_0(self.0)
  value
}

///|
let m_shortcut_info__short_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getShortLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getShortLabel()>
pub fn ShortcutInfo::short_label(
  self : ShortcutInfo,
) -> @JavaLang.CharSequence? {
  let value = m_shortcut_info__short_label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_shortcut_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#toString()>
pub fn ShortcutInfo::to_string_(self : ShortcutInfo) -> String? {
  let value = m_shortcut_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_shortcut_info__user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"getUserHandle", b"()Landroid/os/UserHandle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#getUserHandle()>
pub fn ShortcutInfo::user_handle(self : ShortcutInfo) -> @AndroidOs.UserHandle? {
  let value = m_shortcut_info__user_handle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.UserHandle::from_jobject(obj))
  }
}

///|
let m_shortcut_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ShortcutInfo::write_to_parcel(
  self : ShortcutInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_shortcut_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ShortcutInfo::cast(obj : T) -> ShortcutInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
