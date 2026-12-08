///|
/// Provides a mechanism for apps to query restrictions imposed by an entity that manages the user.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager>
/// java: android.content.RestrictionsManager
pub struct RestrictionsManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RestrictionsManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RestrictionsManager with fn from_jobject(
  obj,
) {
  RestrictionsManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for RestrictionsManager with fn static_class_name() {
  Some(b"android/content/RestrictionsManager")
}

///|
pub impl Eq for RestrictionsManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RestrictionsManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RestrictionsManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RestrictionsManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RestrictionsManager with Eq::{equal, not_equal}

///|
pub extend RestrictionsManager with Hash::{hash_combine, hash}

///|
pub extend RestrictionsManager with Show::{output, to_string}

///|
pub impl @debug.Debug for RestrictionsManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RestrictionsManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RestrictionsManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsRestrictionsManager {
  fn as_restrictions_manager(Self) -> RestrictionsManager
}

///|
pub impl IsRestrictionsManager for RestrictionsManager with fn as_restrictions_manager(
  self,
) {
  self
}

///|
pub extend RestrictionsManager with IsRestrictionsManager::{
  as_restrictions_manager,
}

///|
pub impl @JavaLang.IsObject for RestrictionsManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RestrictionsManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#ACTION_PERMISSION_RESPONSE_RECEIVED>
pub const RestrictionsManager_ACTION_PERMISSION_RESPONSE_RECEIVED : String = "android.content.action.PERMISSION_RESPONSE_RECEIVED"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#ACTION_REQUEST_LOCAL_APPROVAL>
pub const RestrictionsManager_ACTION_REQUEST_LOCAL_APPROVAL : String = "android.content.action.REQUEST_LOCAL_APPROVAL"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#ACTION_REQUEST_PERMISSION>
pub const RestrictionsManager_ACTION_REQUEST_PERMISSION : String = "android.content.action.REQUEST_PERMISSION"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#EXTRA_PACKAGE_NAME>
pub const RestrictionsManager_EXTRA_PACKAGE_NAME : String = "android.content.extra.PACKAGE_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#EXTRA_REQUEST_BUNDLE>
pub const RestrictionsManager_EXTRA_REQUEST_BUNDLE : String = "android.content.extra.REQUEST_BUNDLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#EXTRA_REQUEST_ID>
pub const RestrictionsManager_EXTRA_REQUEST_ID : String = "android.content.extra.REQUEST_ID"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#EXTRA_REQUEST_TYPE>
pub const RestrictionsManager_EXTRA_REQUEST_TYPE : String = "android.content.extra.REQUEST_TYPE"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#EXTRA_RESPONSE_BUNDLE>
pub const RestrictionsManager_EXTRA_RESPONSE_BUNDLE : String = "android.content.extra.RESPONSE_BUNDLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#META_DATA_APP_RESTRICTIONS>
pub const RestrictionsManager_META_DATA_APP_RESTRICTIONS : String = "android.content.APP_RESTRICTIONS"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#REQUEST_KEY_APPROVE_LABEL>
pub const RestrictionsManager_REQUEST_KEY_APPROVE_LABEL : String = "android.request.approve_label"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#REQUEST_KEY_DATA>
pub const RestrictionsManager_REQUEST_KEY_DATA : String = "android.request.data"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#REQUEST_KEY_DENY_LABEL>
pub const RestrictionsManager_REQUEST_KEY_DENY_LABEL : String = "android.request.deny_label"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#REQUEST_KEY_ICON>
pub const RestrictionsManager_REQUEST_KEY_ICON : String = "android.request.icon"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#REQUEST_KEY_ID>
pub const RestrictionsManager_REQUEST_KEY_ID : String = "android.request.id"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#REQUEST_KEY_MESSAGE>
pub const RestrictionsManager_REQUEST_KEY_MESSAGE : String = "android.request.mesg"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#REQUEST_KEY_NEW_REQUEST>
pub const RestrictionsManager_REQUEST_KEY_NEW_REQUEST : String = "android.request.new_request"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#REQUEST_KEY_TITLE>
pub const RestrictionsManager_REQUEST_KEY_TITLE : String = "android.request.title"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#REQUEST_TYPE_APPROVAL>
pub const RestrictionsManager_REQUEST_TYPE_APPROVAL : String = "android.request.type.approval"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESPONSE_KEY_ERROR_CODE>
pub const RestrictionsManager_RESPONSE_KEY_ERROR_CODE : String = "android.response.errorcode"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESPONSE_KEY_MESSAGE>
pub const RestrictionsManager_RESPONSE_KEY_MESSAGE : String = "android.response.msg"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESPONSE_KEY_RESPONSE_TIMESTAMP>
pub const RestrictionsManager_RESPONSE_KEY_RESPONSE_TIMESTAMP : String = "android.response.timestamp"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESPONSE_KEY_RESULT>
pub const RestrictionsManager_RESPONSE_KEY_RESULT : String = "android.response.result"

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESULT_APPROVED>
pub const RestrictionsManager_RESULT_APPROVED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESULT_DENIED>
pub const RestrictionsManager_RESULT_DENIED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESULT_ERROR>
pub const RestrictionsManager_RESULT_ERROR : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESULT_ERROR_BAD_REQUEST>
pub const RestrictionsManager_RESULT_ERROR_BAD_REQUEST : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESULT_ERROR_INTERNAL>
pub const RestrictionsManager_RESULT_ERROR_INTERNAL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESULT_ERROR_NETWORK>
pub const RestrictionsManager_RESULT_ERROR_NETWORK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESULT_NO_RESPONSE>
pub const RestrictionsManager_RESULT_NO_RESPONSE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#RESULT_UNKNOWN_REQUEST>
pub const RestrictionsManager_RESULT_UNKNOWN_REQUEST : Int32 = 4

///|
let m_restrictions_manager__application_restrictions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionsManager", b"getApplicationRestrictions", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Returns any available set of application-specific restrictions applicable to this application.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#getApplicationRestrictions()>
pub fn RestrictionsManager::application_restrictions(
  self : RestrictionsManager,
) -> @AndroidOs.Bundle? {
  let value = m_restrictions_manager__application_restrictions.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_restrictions_manager__application_restrictions_per_admin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionsManager", b"getApplicationRestrictionsPerAdmin",
  b"()Ljava/util/List;", false,
)

///|
/// Returns a `List` containing a `Bundle` for each managing agent that has set restrictions for the current application, the bundle contains any application restrictions set for the current
/// signature: ()Ljava/util/List<Landroid/os/Bundle;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#getApplicationRestrictionsPerAdmin()>
pub fn RestrictionsManager::application_restrictions_per_admin(
  self : RestrictionsManager,
) -> @JavaUtil.List[@AndroidOs.Bundle] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_restrictions_manager__application_restrictions_per_admin.invoke_obj_0(
    self.0,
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
pub fn RestrictionsManager::application_restrictions_per_admin_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_restrictions_manager__convert_restrictions_to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionsManager", b"convertRestrictionsToBundle", b"(Ljava/util/List;)Landroid/os/Bundle;",
  true,
)

///|
/// Converts a list of restrictions to the corresponding bundle, using the following mapping: RestrictionEntryBundle `RestrictionEntry#TYPE_BOOLEAN``Bundle#putBoolean` `RestrictionEntry#TYPE_CHOICE`, `RestrictionEntry#TYPE_M` `` ```` ```` ```` `` ``
/// signature: (Ljava/util/List<Landroid/content/RestrictionEntry;>;)Landroid/os/Bundle;
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#convertRestrictionsToBundle(java.util.List)>
pub fn[T : @JavaUtil.IsList] RestrictionsManager::convert_restrictions_to_bundle(
  entries : T,
) -> @AndroidOs.Bundle? {
  let value = m_restrictions_manager__convert_restrictions_to_bundle.invoke_static_obj_obj(
    entries.as_list().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_restrictions_manager__create_local_approval_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionsManager", b"createLocalApprovalIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#createLocalApprovalIntent()>
pub fn RestrictionsManager::create_local_approval_intent(
  self : RestrictionsManager,
) -> Intent? {
  let value = m_restrictions_manager__create_local_approval_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_restrictions_manager__get_manifest_restrictions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionsManager", b"getManifestRestrictions", b"(Ljava/lang/String;)Ljava/util/List;",
  false,
)

///|
/// Parse and return the list of restrictions defined in the manifest for the specified package, if any.
/// signature: (Ljava/lang/String;)Ljava/util/List<Landroid/content/RestrictionEntry;>;
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#getManifestRestrictions(java.lang.String)>
pub fn RestrictionsManager::get_manifest_restrictions(
  self : RestrictionsManager,
  package_name : String,
) -> @JavaUtil.List[RestrictionEntry]? {
  let args = m_restrictions_manager__get_manifest_restrictions.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_restrictions_manager__get_manifest_restrictions.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_restrictions_manager__get_manifest_restrictions.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_restrictions_manager__has_restrictions_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionsManager", b"hasRestrictionsProvider", b"()Z", false,
)

///|
/// Called by an application to check if there is an active Restrictions Provider.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#hasRestrictionsProvider()>
pub fn RestrictionsManager::has_restrictions_provider(
  self : RestrictionsManager,
) -> Bool {
  let value = m_restrictions_manager__has_restrictions_provider.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_restrictions_manager__notify_permission_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionsManager", b"notifyPermissionResponse", b"(Ljava/lang/String;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Called by the Restrictions Provider to deliver a response to an application.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#notifyPermissionResponse(java.lang.String,%20android.os.PersistableBundle)>
pub fn[T : @AndroidOs.IsPersistableBundle] RestrictionsManager::notify_permission_response(
  self : RestrictionsManager,
  package_name : String,
  response : T,
) -> Unit {
  let args = m_restrictions_manager__notify_permission_response.borrow_args(2)
  args.set_string(0, package_name)
  let held1 = response.as_persistable_bundle().as_jobject()
  args.set_obj(1, held1)
  m_restrictions_manager__notify_permission_response.invoke_void(self.0, args)
  args.drop_locals()
  m_restrictions_manager__notify_permission_response.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_restrictions_manager__request_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionsManager", b"requestPermission", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Called by an application to request permission for an operation.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionsManager#requestPermission(java.lang.String,%20java.lang.String,%20android.os.PersistableBundle)>
pub fn[T : @AndroidOs.IsPersistableBundle] RestrictionsManager::request_permission(
  self : RestrictionsManager,
  request_type : String,
  request_id : String,
  request : T,
) -> Unit {
  let args = m_restrictions_manager__request_permission.borrow_args(3)
  args.set_string(0, request_type)
  args.set_string(1, request_id)
  let held2 = request.as_persistable_bundle().as_jobject()
  args.set_obj(2, held2)
  m_restrictions_manager__request_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_restrictions_manager__request_permission.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] RestrictionsManager::cast(
  obj : T,
) -> RestrictionsManager? {
  @JniRuntime.cast(obj.as_jobject())
}
