///|
/// An intent is an abstract description of an operation to be performed.
/// Docs: <https://developer.android.com/reference/android/content/Intent>
/// java: android.content.Intent
pub struct Intent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Intent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Intent with fn from_jobject(obj) {
  Intent(obj)
}

///|
pub impl @JniRuntime.JavaObject for Intent with fn static_class_name() {
  Some(b"android/content/Intent")
}

///|
pub impl Eq for Intent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Intent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Intent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Intent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Intent with Eq::{equal, not_equal}

///|
pub extend Intent with Hash::{hash_combine, hash}

///|
pub extend Intent with Show::{output, to_string}

///|
pub impl @debug.Debug for Intent with fn to_repr(self) {
  @debug.Repr::opaque_("Intent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Intent with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntent {
  fn as_intent(Self) -> Intent
}

///|
pub impl IsIntent for Intent with fn as_intent(self) {
  self
}

///|
pub extend Intent with IsIntent::{as_intent}

///|
pub impl @AndroidOs.IsParcelable for Intent with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Intent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsCloneable for Intent with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Intent with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for Intent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Intent with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_AIRPLANE_MODE_CHANGED>
pub const Intent_ACTION_AIRPLANE_MODE_CHANGED : String = "android.intent.action.AIRPLANE_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_ALL_APPS>
pub const Intent_ACTION_ALL_APPS : String = "android.intent.action.ALL_APPS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_ANSWER>
pub const Intent_ACTION_ANSWER : String = "android.intent.action.ANSWER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_APPLICATION_LOCALE_CHANGED>
pub const Intent_ACTION_APPLICATION_LOCALE_CHANGED : String = "android.intent.action.APPLICATION_LOCALE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_APPLICATION_PREFERENCES>
pub const Intent_ACTION_APPLICATION_PREFERENCES : String = "android.intent.action.APPLICATION_PREFERENCES"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_APPLICATION_RESTRICTIONS_CHANGED>
pub const Intent_ACTION_APPLICATION_RESTRICTIONS_CHANGED : String = "android.intent.action.APPLICATION_RESTRICTIONS_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_APP_ERROR>
pub const Intent_ACTION_APP_ERROR : String = "android.intent.action.APP_ERROR"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_ASSIST>
pub const Intent_ACTION_ASSIST : String = "android.intent.action.ASSIST"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_ATTACH_DATA>
pub const Intent_ACTION_ATTACH_DATA : String = "android.intent.action.ATTACH_DATA"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_AUTO_REVOKE_PERMISSIONS>
pub const Intent_ACTION_AUTO_REVOKE_PERMISSIONS : String = "android.intent.action.AUTO_REVOKE_PERMISSIONS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_BATTERY_CHANGED>
pub const Intent_ACTION_BATTERY_CHANGED : String = "android.intent.action.BATTERY_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_BATTERY_LOW>
pub const Intent_ACTION_BATTERY_LOW : String = "android.intent.action.BATTERY_LOW"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_BATTERY_OKAY>
pub const Intent_ACTION_BATTERY_OKAY : String = "android.intent.action.BATTERY_OKAY"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_BOOT_COMPLETED>
pub const Intent_ACTION_BOOT_COMPLETED : String = "android.intent.action.BOOT_COMPLETED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_BUG_REPORT>
pub const Intent_ACTION_BUG_REPORT : String = "android.intent.action.BUG_REPORT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CALL>
pub const Intent_ACTION_CALL : String = "android.intent.action.CALL"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CALL_BUTTON>
pub const Intent_ACTION_CALL_BUTTON : String = "android.intent.action.CALL_BUTTON"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CAMERA_BUTTON>
pub const Intent_ACTION_CAMERA_BUTTON : String = "android.intent.action.CAMERA_BUTTON"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CARRIER_SETUP>
pub const Intent_ACTION_CARRIER_SETUP : String = "android.intent.action.CARRIER_SETUP"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CHOOSER>
pub const Intent_ACTION_CHOOSER : String = "android.intent.action.CHOOSER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CLOSE_SYSTEM_DIALOGS>
pub const Intent_ACTION_CLOSE_SYSTEM_DIALOGS : String = "android.intent.action.CLOSE_SYSTEM_DIALOGS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CONFIGURATION_CHANGED>
pub const Intent_ACTION_CONFIGURATION_CHANGED : String = "android.intent.action.CONFIGURATION_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CREATE_DOCUMENT>
pub const Intent_ACTION_CREATE_DOCUMENT : String = "android.intent.action.CREATE_DOCUMENT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CREATE_NOTE>
pub const Intent_ACTION_CREATE_NOTE : String = "android.intent.action.CREATE_NOTE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CREATE_REMINDER>
pub const Intent_ACTION_CREATE_REMINDER : String = "android.intent.action.CREATE_REMINDER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_CREATE_SHORTCUT>
pub const Intent_ACTION_CREATE_SHORTCUT : String = "android.intent.action.CREATE_SHORTCUT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_DATE_CHANGED>
pub const Intent_ACTION_DATE_CHANGED : String = "android.intent.action.DATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_DEFAULT>
pub const Intent_ACTION_DEFAULT : String = "android.intent.action.VIEW"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_DEFINE>
pub const Intent_ACTION_DEFINE : String = "android.intent.action.DEFINE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_DELETE>
pub const Intent_ACTION_DELETE : String = "android.intent.action.DELETE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_DEVICE_STORAGE_LOW>
pub const Intent_ACTION_DEVICE_STORAGE_LOW : String = "android.intent.action.DEVICE_STORAGE_LOW"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_DEVICE_STORAGE_OK>
pub const Intent_ACTION_DEVICE_STORAGE_OK : String = "android.intent.action.DEVICE_STORAGE_OK"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_DIAL>
pub const Intent_ACTION_DIAL : String = "android.intent.action.DIAL"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_DOCK_EVENT>
pub const Intent_ACTION_DOCK_EVENT : String = "android.intent.action.DOCK_EVENT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_DREAMING_STARTED>
pub const Intent_ACTION_DREAMING_STARTED : String = "android.intent.action.DREAMING_STARTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_DREAMING_STOPPED>
pub const Intent_ACTION_DREAMING_STOPPED : String = "android.intent.action.DREAMING_STOPPED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_EDIT>
pub const Intent_ACTION_EDIT : String = "android.intent.action.EDIT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_EXTERNAL_APPLICATIONS_AVAILABLE>
pub const Intent_ACTION_EXTERNAL_APPLICATIONS_AVAILABLE : String = "android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_EXTERNAL_APPLICATIONS_UNAVAILABLE>
pub const Intent_ACTION_EXTERNAL_APPLICATIONS_UNAVAILABLE : String = "android.intent.action.EXTERNAL_APPLICATIONS_UNAVAILABLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_FACTORY_TEST>
pub const Intent_ACTION_FACTORY_TEST : String = "android.intent.action.FACTORY_TEST"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_GET_CONTENT>
pub const Intent_ACTION_GET_CONTENT : String = "android.intent.action.GET_CONTENT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_GET_RESTRICTION_ENTRIES>
pub const Intent_ACTION_GET_RESTRICTION_ENTRIES : String = "android.intent.action.GET_RESTRICTION_ENTRIES"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_GTALK_SERVICE_CONNECTED>
pub const Intent_ACTION_GTALK_SERVICE_CONNECTED : String = "android.intent.action.GTALK_CONNECTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_GTALK_SERVICE_DISCONNECTED>
pub const Intent_ACTION_GTALK_SERVICE_DISCONNECTED : String = "android.intent.action.GTALK_DISCONNECTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_HEADSET_PLUG>
pub const Intent_ACTION_HEADSET_PLUG : String = "android.intent.action.HEADSET_PLUG"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_INPUT_METHOD_CHANGED>
pub const Intent_ACTION_INPUT_METHOD_CHANGED : String = "android.intent.action.INPUT_METHOD_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_INSERT>
pub const Intent_ACTION_INSERT : String = "android.intent.action.INSERT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_INSERT_OR_EDIT>
pub const Intent_ACTION_INSERT_OR_EDIT : String = "android.intent.action.INSERT_OR_EDIT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_INSTALL_FAILURE>
pub const Intent_ACTION_INSTALL_FAILURE : String = "android.intent.action.INSTALL_FAILURE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_INSTALL_PACKAGE>
pub const Intent_ACTION_INSTALL_PACKAGE : String = "android.intent.action.INSTALL_PACKAGE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_LAUNCH_CAPTURE_CONTENT_ACTIVITY_FOR_NOTE>
pub const Intent_ACTION_LAUNCH_CAPTURE_CONTENT_ACTIVITY_FOR_NOTE : String = "android.intent.action.LAUNCH_CAPTURE_CONTENT_ACTIVITY_FOR_NOTE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_LOCALE_CHANGED>
pub const Intent_ACTION_LOCALE_CHANGED : String = "android.intent.action.LOCALE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_LOCKED_BOOT_COMPLETED>
pub const Intent_ACTION_LOCKED_BOOT_COMPLETED : String = "android.intent.action.LOCKED_BOOT_COMPLETED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MAIN>
pub const Intent_ACTION_MAIN : String = "android.intent.action.MAIN"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MANAGED_PROFILE_ADDED>
pub const Intent_ACTION_MANAGED_PROFILE_ADDED : String = "android.intent.action.MANAGED_PROFILE_ADDED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MANAGED_PROFILE_AVAILABLE>
pub const Intent_ACTION_MANAGED_PROFILE_AVAILABLE : String = "android.intent.action.MANAGED_PROFILE_AVAILABLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MANAGED_PROFILE_REMOVED>
pub const Intent_ACTION_MANAGED_PROFILE_REMOVED : String = "android.intent.action.MANAGED_PROFILE_REMOVED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MANAGED_PROFILE_UNAVAILABLE>
pub const Intent_ACTION_MANAGED_PROFILE_UNAVAILABLE : String = "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MANAGED_PROFILE_UNLOCKED>
pub const Intent_ACTION_MANAGED_PROFILE_UNLOCKED : String = "android.intent.action.MANAGED_PROFILE_UNLOCKED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MANAGE_NETWORK_USAGE>
pub const Intent_ACTION_MANAGE_NETWORK_USAGE : String = "android.intent.action.MANAGE_NETWORK_USAGE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MANAGE_PACKAGE_STORAGE>
pub const Intent_ACTION_MANAGE_PACKAGE_STORAGE : String = "android.intent.action.MANAGE_PACKAGE_STORAGE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MANAGE_UNUSED_APPS>
pub const Intent_ACTION_MANAGE_UNUSED_APPS : String = "android.intent.action.MANAGE_UNUSED_APPS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_BAD_REMOVAL>
pub const Intent_ACTION_MEDIA_BAD_REMOVAL : String = "android.intent.action.MEDIA_BAD_REMOVAL"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_BUTTON>
pub const Intent_ACTION_MEDIA_BUTTON : String = "android.intent.action.MEDIA_BUTTON"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_CHECKING>
pub const Intent_ACTION_MEDIA_CHECKING : String = "android.intent.action.MEDIA_CHECKING"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_EJECT>
pub const Intent_ACTION_MEDIA_EJECT : String = "android.intent.action.MEDIA_EJECT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_MOUNTED>
pub const Intent_ACTION_MEDIA_MOUNTED : String = "android.intent.action.MEDIA_MOUNTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_NOFS>
pub const Intent_ACTION_MEDIA_NOFS : String = "android.intent.action.MEDIA_NOFS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_REMOVED>
pub const Intent_ACTION_MEDIA_REMOVED : String = "android.intent.action.MEDIA_REMOVED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_SCANNER_FINISHED>
pub const Intent_ACTION_MEDIA_SCANNER_FINISHED : String = "android.intent.action.MEDIA_SCANNER_FINISHED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_SCANNER_SCAN_FILE>
pub const Intent_ACTION_MEDIA_SCANNER_SCAN_FILE : String = "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_SCANNER_STARTED>
pub const Intent_ACTION_MEDIA_SCANNER_STARTED : String = "android.intent.action.MEDIA_SCANNER_STARTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_SHARED>
pub const Intent_ACTION_MEDIA_SHARED : String = "android.intent.action.MEDIA_SHARED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_UNMOUNTABLE>
pub const Intent_ACTION_MEDIA_UNMOUNTABLE : String = "android.intent.action.MEDIA_UNMOUNTABLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MEDIA_UNMOUNTED>
pub const Intent_ACTION_MEDIA_UNMOUNTED : String = "android.intent.action.MEDIA_UNMOUNTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MY_PACKAGE_REPLACED>
pub const Intent_ACTION_MY_PACKAGE_REPLACED : String = "android.intent.action.MY_PACKAGE_REPLACED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MY_PACKAGE_SUSPENDED>
pub const Intent_ACTION_MY_PACKAGE_SUSPENDED : String = "android.intent.action.MY_PACKAGE_SUSPENDED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_MY_PACKAGE_UNSUSPENDED>
pub const Intent_ACTION_MY_PACKAGE_UNSUSPENDED : String = "android.intent.action.MY_PACKAGE_UNSUSPENDED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_NEW_OUTGOING_CALL>
pub const Intent_ACTION_NEW_OUTGOING_CALL : String = "android.intent.action.NEW_OUTGOING_CALL"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_OPEN_DOCUMENT>
pub const Intent_ACTION_OPEN_DOCUMENT : String = "android.intent.action.OPEN_DOCUMENT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_OPEN_DOCUMENT_TREE>
pub const Intent_ACTION_OPEN_DOCUMENT_TREE : String = "android.intent.action.OPEN_DOCUMENT_TREE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGES_SUSPENDED>
pub const Intent_ACTION_PACKAGES_SUSPENDED : String = "android.intent.action.PACKAGES_SUSPENDED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGES_UNSUSPENDED>
pub const Intent_ACTION_PACKAGES_UNSUSPENDED : String = "android.intent.action.PACKAGES_UNSUSPENDED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_ADDED>
pub const Intent_ACTION_PACKAGE_ADDED : String = "android.intent.action.PACKAGE_ADDED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_CHANGED>
pub const Intent_ACTION_PACKAGE_CHANGED : String = "android.intent.action.PACKAGE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_DATA_CLEARED>
pub const Intent_ACTION_PACKAGE_DATA_CLEARED : String = "android.intent.action.PACKAGE_DATA_CLEARED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_FIRST_LAUNCH>
pub const Intent_ACTION_PACKAGE_FIRST_LAUNCH : String = "android.intent.action.PACKAGE_FIRST_LAUNCH"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_FULLY_REMOVED>
pub const Intent_ACTION_PACKAGE_FULLY_REMOVED : String = "android.intent.action.PACKAGE_FULLY_REMOVED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_INSTALL>
pub const Intent_ACTION_PACKAGE_INSTALL : String = "android.intent.action.PACKAGE_INSTALL"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_NEEDS_VERIFICATION>
pub const Intent_ACTION_PACKAGE_NEEDS_VERIFICATION : String = "android.intent.action.PACKAGE_NEEDS_VERIFICATION"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_REMOVED>
pub const Intent_ACTION_PACKAGE_REMOVED : String = "android.intent.action.PACKAGE_REMOVED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_REPLACED>
pub const Intent_ACTION_PACKAGE_REPLACED : String = "android.intent.action.PACKAGE_REPLACED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_RESTARTED>
pub const Intent_ACTION_PACKAGE_RESTARTED : String = "android.intent.action.PACKAGE_RESTARTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_UNSTOPPED>
pub const Intent_ACTION_PACKAGE_UNSTOPPED : String = "android.intent.action.PACKAGE_UNSTOPPED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PACKAGE_VERIFIED>
pub const Intent_ACTION_PACKAGE_VERIFIED : String = "android.intent.action.PACKAGE_VERIFIED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PASTE>
pub const Intent_ACTION_PASTE : String = "android.intent.action.PASTE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PICK>
pub const Intent_ACTION_PICK : String = "android.intent.action.PICK"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PICK_ACTIVITY>
pub const Intent_ACTION_PICK_ACTIVITY : String = "android.intent.action.PICK_ACTIVITY"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_POWER_CONNECTED>
pub const Intent_ACTION_POWER_CONNECTED : String = "android.intent.action.ACTION_POWER_CONNECTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_POWER_DISCONNECTED>
pub const Intent_ACTION_POWER_DISCONNECTED : String = "android.intent.action.ACTION_POWER_DISCONNECTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_POWER_USAGE_SUMMARY>
pub const Intent_ACTION_POWER_USAGE_SUMMARY : String = "android.intent.action.POWER_USAGE_SUMMARY"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PROCESS_TEXT>
pub const Intent_ACTION_PROCESS_TEXT : String = "android.intent.action.PROCESS_TEXT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PROFILE_ACCESSIBLE>
pub const Intent_ACTION_PROFILE_ACCESSIBLE : String = "android.intent.action.PROFILE_ACCESSIBLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PROFILE_ADDED>
pub const Intent_ACTION_PROFILE_ADDED : String = "android.intent.action.PROFILE_ADDED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PROFILE_AVAILABLE>
pub const Intent_ACTION_PROFILE_AVAILABLE : String = "android.intent.action.PROFILE_AVAILABLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PROFILE_INACCESSIBLE>
pub const Intent_ACTION_PROFILE_INACCESSIBLE : String = "android.intent.action.PROFILE_INACCESSIBLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PROFILE_REMOVED>
pub const Intent_ACTION_PROFILE_REMOVED : String = "android.intent.action.PROFILE_REMOVED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PROFILE_UNAVAILABLE>
pub const Intent_ACTION_PROFILE_UNAVAILABLE : String = "android.intent.action.PROFILE_UNAVAILABLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_PROVIDER_CHANGED>
pub const Intent_ACTION_PROVIDER_CHANGED : String = "android.intent.action.PROVIDER_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_QUICK_CLOCK>
pub const Intent_ACTION_QUICK_CLOCK : String = "android.intent.action.QUICK_CLOCK"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_QUICK_VIEW>
pub const Intent_ACTION_QUICK_VIEW : String = "android.intent.action.QUICK_VIEW"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_REBOOT>
pub const Intent_ACTION_REBOOT : String = "android.intent.action.REBOOT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_RUN>
pub const Intent_ACTION_RUN : String = "android.intent.action.RUN"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SAFETY_CENTER>
pub const Intent_ACTION_SAFETY_CENTER : String = "android.intent.action.SAFETY_CENTER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SCREEN_OFF>
pub const Intent_ACTION_SCREEN_OFF : String = "android.intent.action.SCREEN_OFF"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SCREEN_ON>
pub const Intent_ACTION_SCREEN_ON : String = "android.intent.action.SCREEN_ON"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SEARCH>
pub const Intent_ACTION_SEARCH : String = "android.intent.action.SEARCH"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SEARCH_LONG_PRESS>
pub const Intent_ACTION_SEARCH_LONG_PRESS : String = "android.intent.action.SEARCH_LONG_PRESS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SEND>
pub const Intent_ACTION_SEND : String = "android.intent.action.SEND"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SENDTO>
pub const Intent_ACTION_SENDTO : String = "android.intent.action.SENDTO"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SEND_MULTIPLE>
pub const Intent_ACTION_SEND_MULTIPLE : String = "android.intent.action.SEND_MULTIPLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SET_WALLPAPER>
pub const Intent_ACTION_SET_WALLPAPER : String = "android.intent.action.SET_WALLPAPER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SHOW_APP_INFO>
pub const Intent_ACTION_SHOW_APP_INFO : String = "android.intent.action.SHOW_APP_INFO"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SHOW_WORK_APPS>
pub const Intent_ACTION_SHOW_WORK_APPS : String = "android.intent.action.SHOW_WORK_APPS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SHUTDOWN>
pub const Intent_ACTION_SHUTDOWN : String = "android.intent.action.ACTION_SHUTDOWN"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SYNC>
pub const Intent_ACTION_SYNC : String = "android.intent.action.SYNC"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_SYSTEM_TUTORIAL>
pub const Intent_ACTION_SYSTEM_TUTORIAL : String = "android.intent.action.SYSTEM_TUTORIAL"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_TIMEZONE_CHANGED>
pub const Intent_ACTION_TIMEZONE_CHANGED : String = "android.intent.action.TIMEZONE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_TIME_CHANGED>
pub const Intent_ACTION_TIME_CHANGED : String = "android.intent.action.TIME_SET"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_TIME_TICK>
pub const Intent_ACTION_TIME_TICK : String = "android.intent.action.TIME_TICK"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_TRANSLATE>
pub const Intent_ACTION_TRANSLATE : String = "android.intent.action.TRANSLATE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_UID_REMOVED>
pub const Intent_ACTION_UID_REMOVED : String = "android.intent.action.UID_REMOVED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_UMS_CONNECTED>
pub const Intent_ACTION_UMS_CONNECTED : String = "android.intent.action.UMS_CONNECTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_UMS_DISCONNECTED>
pub const Intent_ACTION_UMS_DISCONNECTED : String = "android.intent.action.UMS_DISCONNECTED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_UNARCHIVE_PACKAGE>
pub const Intent_ACTION_UNARCHIVE_PACKAGE : String = "android.intent.action.UNARCHIVE_PACKAGE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_UNINSTALL_PACKAGE>
pub const Intent_ACTION_UNINSTALL_PACKAGE : String = "android.intent.action.UNINSTALL_PACKAGE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_USER_BACKGROUND>
pub const Intent_ACTION_USER_BACKGROUND : String = "android.intent.action.USER_BACKGROUND"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_USER_FOREGROUND>
pub const Intent_ACTION_USER_FOREGROUND : String = "android.intent.action.USER_FOREGROUND"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_USER_INITIALIZE>
pub const Intent_ACTION_USER_INITIALIZE : String = "android.intent.action.USER_INITIALIZE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_USER_PRESENT>
pub const Intent_ACTION_USER_PRESENT : String = "android.intent.action.USER_PRESENT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_USER_UNLOCKED>
pub const Intent_ACTION_USER_UNLOCKED : String = "android.intent.action.USER_UNLOCKED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_VIEW>
pub const Intent_ACTION_VIEW : String = "android.intent.action.VIEW"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_VIEW_LOCUS>
pub const Intent_ACTION_VIEW_LOCUS : String = "android.intent.action.VIEW_LOCUS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_VIEW_PERMISSION_USAGE>
pub const Intent_ACTION_VIEW_PERMISSION_USAGE : String = "android.intent.action.VIEW_PERMISSION_USAGE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_VIEW_PERMISSION_USAGE_FOR_PERIOD>
pub const Intent_ACTION_VIEW_PERMISSION_USAGE_FOR_PERIOD : String = "android.intent.action.VIEW_PERMISSION_USAGE_FOR_PERIOD"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_VOICE_COMMAND>
pub const Intent_ACTION_VOICE_COMMAND : String = "android.intent.action.VOICE_COMMAND"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_WALLPAPER_CHANGED>
pub const Intent_ACTION_WALLPAPER_CHANGED : String = "android.intent.action.WALLPAPER_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#ACTION_WEB_SEARCH>
pub const Intent_ACTION_WEB_SEARCH : String = "android.intent.action.WEB_SEARCH"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CAPTURE_CONTENT_FOR_NOTE_BLOCKED_BY_ADMIN>
pub const Intent_CAPTURE_CONTENT_FOR_NOTE_BLOCKED_BY_ADMIN : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CAPTURE_CONTENT_FOR_NOTE_FAILED>
pub const Intent_CAPTURE_CONTENT_FOR_NOTE_FAILED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CAPTURE_CONTENT_FOR_NOTE_SUCCESS>
pub const Intent_CAPTURE_CONTENT_FOR_NOTE_SUCCESS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CAPTURE_CONTENT_FOR_NOTE_USER_CANCELED>
pub const Intent_CAPTURE_CONTENT_FOR_NOTE_USER_CANCELED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CAPTURE_CONTENT_FOR_NOTE_WINDOW_MODE_UNSUPPORTED>
pub const Intent_CAPTURE_CONTENT_FOR_NOTE_WINDOW_MODE_UNSUPPORTED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_ACCESSIBILITY_SHORTCUT_TARGET>
pub const Intent_CATEGORY_ACCESSIBILITY_SHORTCUT_TARGET : String = "android.intent.category.ACCESSIBILITY_SHORTCUT_TARGET"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_ALTERNATIVE>
pub const Intent_CATEGORY_ALTERNATIVE : String = "android.intent.category.ALTERNATIVE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_BROWSER>
pub const Intent_CATEGORY_APP_BROWSER : String = "android.intent.category.APP_BROWSER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_CALCULATOR>
pub const Intent_CATEGORY_APP_CALCULATOR : String = "android.intent.category.APP_CALCULATOR"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_CALENDAR>
pub const Intent_CATEGORY_APP_CALENDAR : String = "android.intent.category.APP_CALENDAR"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_CONTACTS>
pub const Intent_CATEGORY_APP_CONTACTS : String = "android.intent.category.APP_CONTACTS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_EMAIL>
pub const Intent_CATEGORY_APP_EMAIL : String = "android.intent.category.APP_EMAIL"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_FILES>
pub const Intent_CATEGORY_APP_FILES : String = "android.intent.category.APP_FILES"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_FITNESS>
pub const Intent_CATEGORY_APP_FITNESS : String = "android.intent.category.APP_FITNESS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_GALLERY>
pub const Intent_CATEGORY_APP_GALLERY : String = "android.intent.category.APP_GALLERY"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_MAPS>
pub const Intent_CATEGORY_APP_MAPS : String = "android.intent.category.APP_MAPS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_MARKET>
pub const Intent_CATEGORY_APP_MARKET : String = "android.intent.category.APP_MARKET"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_MESSAGING>
pub const Intent_CATEGORY_APP_MESSAGING : String = "android.intent.category.APP_MESSAGING"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_MUSIC>
pub const Intent_CATEGORY_APP_MUSIC : String = "android.intent.category.APP_MUSIC"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_APP_WEATHER>
pub const Intent_CATEGORY_APP_WEATHER : String = "android.intent.category.APP_WEATHER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_BROWSABLE>
pub const Intent_CATEGORY_BROWSABLE : String = "android.intent.category.BROWSABLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_CAR_DOCK>
pub const Intent_CATEGORY_CAR_DOCK : String = "android.intent.category.CAR_DOCK"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_CAR_MODE>
pub const Intent_CATEGORY_CAR_MODE : String = "android.intent.category.CAR_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_DEFAULT>
pub const Intent_CATEGORY_DEFAULT : String = "android.intent.category.DEFAULT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_DESK_DOCK>
pub const Intent_CATEGORY_DESK_DOCK : String = "android.intent.category.DESK_DOCK"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_DEVELOPMENT_PREFERENCE>
pub const Intent_CATEGORY_DEVELOPMENT_PREFERENCE : String = "android.intent.category.DEVELOPMENT_PREFERENCE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_EMBED>
pub const Intent_CATEGORY_EMBED : String = "android.intent.category.EMBED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_FRAMEWORK_INSTRUMENTATION_TEST>
pub const Intent_CATEGORY_FRAMEWORK_INSTRUMENTATION_TEST : String = "android.intent.category.FRAMEWORK_INSTRUMENTATION_TEST"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_HE_DESK_DOCK>
pub const Intent_CATEGORY_HE_DESK_DOCK : String = "android.intent.category.HE_DESK_DOCK"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_HOME>
pub const Intent_CATEGORY_HOME : String = "android.intent.category.HOME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_INFO>
pub const Intent_CATEGORY_INFO : String = "android.intent.category.INFO"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_LAUNCHER>
pub const Intent_CATEGORY_LAUNCHER : String = "android.intent.category.LAUNCHER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_LEANBACK_LAUNCHER>
pub const Intent_CATEGORY_LEANBACK_LAUNCHER : String = "android.intent.category.LEANBACK_LAUNCHER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_LE_DESK_DOCK>
pub const Intent_CATEGORY_LE_DESK_DOCK : String = "android.intent.category.LE_DESK_DOCK"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_MONKEY>
pub const Intent_CATEGORY_MONKEY : String = "android.intent.category.MONKEY"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_OPENABLE>
pub const Intent_CATEGORY_OPENABLE : String = "android.intent.category.OPENABLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_PREFERENCE>
pub const Intent_CATEGORY_PREFERENCE : String = "android.intent.category.PREFERENCE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_SAMPLE_CODE>
pub const Intent_CATEGORY_SAMPLE_CODE : String = "android.intent.category.SAMPLE_CODE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_SECONDARY_HOME>
pub const Intent_CATEGORY_SECONDARY_HOME : String = "android.intent.category.SECONDARY_HOME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_SELECTED_ALTERNATIVE>
pub const Intent_CATEGORY_SELECTED_ALTERNATIVE : String = "android.intent.category.SELECTED_ALTERNATIVE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_TAB>
pub const Intent_CATEGORY_TAB : String = "android.intent.category.TAB"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_TEST>
pub const Intent_CATEGORY_TEST : String = "android.intent.category.TEST"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_TYPED_OPENABLE>
pub const Intent_CATEGORY_TYPED_OPENABLE : String = "android.intent.category.TYPED_OPENABLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_UNIT_TEST>
pub const Intent_CATEGORY_UNIT_TEST : String = "android.intent.category.UNIT_TEST"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_VOICE>
pub const Intent_CATEGORY_VOICE : String = "android.intent.category.VOICE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CATEGORY_VR_HOME>
pub const Intent_CATEGORY_VR_HOME : String = "android.intent.category.VR_HOME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#CHOOSER_CONTENT_TYPE_ALBUM>
pub const Intent_CHOOSER_CONTENT_TYPE_ALBUM : Int32 = 1

///|
let f_intent__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/Intent", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/Intent;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#CREATOR>
pub fn Intent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_intent__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ALARM_COUNT>
pub const Intent_EXTRA_ALARM_COUNT : String = "android.intent.extra.ALARM_COUNT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ALLOW_MULTIPLE>
pub const Intent_EXTRA_ALLOW_MULTIPLE : String = "android.intent.extra.ALLOW_MULTIPLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ALLOW_REPLACE>
pub const Intent_EXTRA_ALLOW_REPLACE : String = "android.intent.extra.ALLOW_REPLACE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ALTERNATE_INTENTS>
pub const Intent_EXTRA_ALTERNATE_INTENTS : String = "android.intent.extra.ALTERNATE_INTENTS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ARCHIVAL>
pub const Intent_EXTRA_ARCHIVAL : String = "android.intent.extra.ARCHIVAL"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ASSIST_CONTEXT>
pub const Intent_EXTRA_ASSIST_CONTEXT : String = "android.intent.extra.ASSIST_CONTEXT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ASSIST_INPUT_DEVICE_ID>
pub const Intent_EXTRA_ASSIST_INPUT_DEVICE_ID : String = "android.intent.extra.ASSIST_INPUT_DEVICE_ID"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ASSIST_INPUT_HINT_KEYBOARD>
pub const Intent_EXTRA_ASSIST_INPUT_HINT_KEYBOARD : String = "android.intent.extra.ASSIST_INPUT_HINT_KEYBOARD"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ASSIST_PACKAGE>
pub const Intent_EXTRA_ASSIST_PACKAGE : String = "android.intent.extra.ASSIST_PACKAGE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ASSIST_UID>
pub const Intent_EXTRA_ASSIST_UID : String = "android.intent.extra.ASSIST_UID"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ATTRIBUTION_TAGS>
pub const Intent_EXTRA_ATTRIBUTION_TAGS : String = "android.intent.extra.ATTRIBUTION_TAGS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_AUTO_LAUNCH_SINGLE_CHOICE>
pub const Intent_EXTRA_AUTO_LAUNCH_SINGLE_CHOICE : String = "android.intent.extra.AUTO_LAUNCH_SINGLE_CHOICE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_BCC>
pub const Intent_EXTRA_BCC : String = "android.intent.extra.BCC"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_BUG_REPORT>
pub const Intent_EXTRA_BUG_REPORT : String = "android.intent.extra.BUG_REPORT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CAPTURE_CONTENT_FOR_NOTE_STATUS_CODE>
pub const Intent_EXTRA_CAPTURE_CONTENT_FOR_NOTE_STATUS_CODE : String = "android.intent.extra.CAPTURE_CONTENT_FOR_NOTE_STATUS_CODE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CC>
pub const Intent_EXTRA_CC : String = "android.intent.extra.CC"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHANGED_COMPONENT_NAME>
pub const Intent_EXTRA_CHANGED_COMPONENT_NAME : String = "android.intent.extra.changed_component_name"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHANGED_COMPONENT_NAME_LIST>
pub const Intent_EXTRA_CHANGED_COMPONENT_NAME_LIST : String = "android.intent.extra.changed_component_name_list"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHANGED_PACKAGE_LIST>
pub const Intent_EXTRA_CHANGED_PACKAGE_LIST : String = "android.intent.extra.changed_package_list"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHANGED_UID_LIST>
pub const Intent_EXTRA_CHANGED_UID_LIST : String = "android.intent.extra.changed_uid_list"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOOSER_ADDITIONAL_CONTENT_URI>
pub const Intent_EXTRA_CHOOSER_ADDITIONAL_CONTENT_URI : String = "android.intent.extra.CHOOSER_ADDITIONAL_CONTENT_URI"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOOSER_CONTENT_TYPE_HINT>
pub const Intent_EXTRA_CHOOSER_CONTENT_TYPE_HINT : String = "android.intent.extra.CHOOSER_CONTENT_TYPE_HINT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOOSER_CUSTOM_ACTIONS>
pub const Intent_EXTRA_CHOOSER_CUSTOM_ACTIONS : String = "android.intent.extra.CHOOSER_CUSTOM_ACTIONS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOOSER_FOCUSED_ITEM_POSITION>
pub const Intent_EXTRA_CHOOSER_FOCUSED_ITEM_POSITION : String = "android.intent.extra.CHOOSER_FOCUSED_ITEM_POSITION"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOOSER_MODIFY_SHARE_ACTION>
pub const Intent_EXTRA_CHOOSER_MODIFY_SHARE_ACTION : String = "android.intent.extra.CHOOSER_MODIFY_SHARE_ACTION"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOOSER_REFINEMENT_INTENT_SENDER>
pub const Intent_EXTRA_CHOOSER_REFINEMENT_INTENT_SENDER : String = "android.intent.extra.CHOOSER_REFINEMENT_INTENT_SENDER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOOSER_RESULT>
pub const Intent_EXTRA_CHOOSER_RESULT : String = "android.intent.extra.CHOOSER_RESULT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOOSER_RESULT_INTENT_SENDER>
pub const Intent_EXTRA_CHOOSER_RESULT_INTENT_SENDER : String = "android.intent.extra.CHOOSER_RESULT_INTENT_SENDER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOOSER_TARGETS>
pub const Intent_EXTRA_CHOOSER_TARGETS : String = "android.intent.extra.CHOOSER_TARGETS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOSEN_COMPONENT>
pub const Intent_EXTRA_CHOSEN_COMPONENT : String = "android.intent.extra.CHOSEN_COMPONENT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CHOSEN_COMPONENT_INTENT_SENDER>
pub const Intent_EXTRA_CHOSEN_COMPONENT_INTENT_SENDER : String = "android.intent.extra.CHOSEN_COMPONENT_INTENT_SENDER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_COMPONENT_NAME>
pub const Intent_EXTRA_COMPONENT_NAME : String = "android.intent.extra.COMPONENT_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CONTENT_ANNOTATIONS>
pub const Intent_EXTRA_CONTENT_ANNOTATIONS : String = "android.intent.extra.CONTENT_ANNOTATIONS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_CONTENT_QUERY>
pub const Intent_EXTRA_CONTENT_QUERY : String = "android.intent.extra.CONTENT_QUERY"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_DATA_REMOVED>
pub const Intent_EXTRA_DATA_REMOVED : String = "android.intent.extra.DATA_REMOVED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_DOCK_STATE>
pub const Intent_EXTRA_DOCK_STATE : String = "android.intent.extra.DOCK_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_DOCK_STATE_CAR>
pub const Intent_EXTRA_DOCK_STATE_CAR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_DOCK_STATE_DESK>
pub const Intent_EXTRA_DOCK_STATE_DESK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_DOCK_STATE_HE_DESK>
pub const Intent_EXTRA_DOCK_STATE_HE_DESK : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_DOCK_STATE_LE_DESK>
pub const Intent_EXTRA_DOCK_STATE_LE_DESK : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_DOCK_STATE_UNDOCKED>
pub const Intent_EXTRA_DOCK_STATE_UNDOCKED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_DONT_KILL_APP>
pub const Intent_EXTRA_DONT_KILL_APP : String = "android.intent.extra.DONT_KILL_APP"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_DURATION_MILLIS>
pub const Intent_EXTRA_DURATION_MILLIS : String = "android.intent.extra.DURATION_MILLIS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_EMAIL>
pub const Intent_EXTRA_EMAIL : String = "android.intent.extra.EMAIL"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_END_TIME>
pub const Intent_EXTRA_END_TIME : String = "android.intent.extra.END_TIME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_EXCLUDE_COMPONENTS>
pub const Intent_EXTRA_EXCLUDE_COMPONENTS : String = "android.intent.extra.EXCLUDE_COMPONENTS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_FROM_STORAGE>
pub const Intent_EXTRA_FROM_STORAGE : String = "android.intent.extra.FROM_STORAGE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_HTML_TEXT>
pub const Intent_EXTRA_HTML_TEXT : String = "android.intent.extra.HTML_TEXT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_INDEX>
pub const Intent_EXTRA_INDEX : String = "android.intent.extra.INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_INITIAL_INTENTS>
pub const Intent_EXTRA_INITIAL_INTENTS : String = "android.intent.extra.INITIAL_INTENTS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_INSTALLER_PACKAGE_NAME>
pub const Intent_EXTRA_INSTALLER_PACKAGE_NAME : String = "android.intent.extra.INSTALLER_PACKAGE_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_INTENT>
pub const Intent_EXTRA_INTENT : String = "android.intent.extra.INTENT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_KEY_EVENT>
pub const Intent_EXTRA_KEY_EVENT : String = "android.intent.extra.KEY_EVENT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_LOCALE_LIST>
pub const Intent_EXTRA_LOCALE_LIST : String = "android.intent.extra.LOCALE_LIST"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_LOCAL_ONLY>
pub const Intent_EXTRA_LOCAL_ONLY : String = "android.intent.extra.LOCAL_ONLY"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_LOCUS_ID>
pub const Intent_EXTRA_LOCUS_ID : String = "android.intent.extra.LOCUS_ID"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_METADATA_TEXT>
pub const Intent_EXTRA_METADATA_TEXT : String = "android.intent.extra.METADATA_TEXT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_MIME_TYPES>
pub const Intent_EXTRA_MIME_TYPES : String = "android.intent.extra.MIME_TYPES"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_NOT_UNKNOWN_SOURCE>
pub const Intent_EXTRA_NOT_UNKNOWN_SOURCE : String = "android.intent.extra.NOT_UNKNOWN_SOURCE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_ORIGINATING_URI>
pub const Intent_EXTRA_ORIGINATING_URI : String = "android.intent.extra.ORIGINATING_URI"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_PACKAGES>
pub const Intent_EXTRA_PACKAGES : String = "android.intent.extra.PACKAGES"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_PACKAGE_NAME>
pub const Intent_EXTRA_PACKAGE_NAME : String = "android.intent.extra.PACKAGE_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_PERMISSION_GROUP_NAME>
pub const Intent_EXTRA_PERMISSION_GROUP_NAME : String = "android.intent.extra.PERMISSION_GROUP_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_PHONE_NUMBER>
pub const Intent_EXTRA_PHONE_NUMBER : String = "android.intent.extra.PHONE_NUMBER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_PROCESS_TEXT>
pub const Intent_EXTRA_PROCESS_TEXT : String = "android.intent.extra.PROCESS_TEXT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_PROCESS_TEXT_READONLY>
pub const Intent_EXTRA_PROCESS_TEXT_READONLY : String = "android.intent.extra.PROCESS_TEXT_READONLY"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_QUICK_VIEW_FEATURES>
pub const Intent_EXTRA_QUICK_VIEW_FEATURES : String = "android.intent.extra.QUICK_VIEW_FEATURES"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_QUIET_MODE>
pub const Intent_EXTRA_QUIET_MODE : String = "android.intent.extra.QUIET_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_REFERRER>
pub const Intent_EXTRA_REFERRER : String = "android.intent.extra.REFERRER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_REFERRER_NAME>
pub const Intent_EXTRA_REFERRER_NAME : String = "android.intent.extra.REFERRER_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_REMOTE_INTENT_TOKEN>
pub const Intent_EXTRA_REMOTE_INTENT_TOKEN : String = "android.intent.extra.remote_intent_token"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_REPLACEMENT_EXTRAS>
pub const Intent_EXTRA_REPLACEMENT_EXTRAS : String = "android.intent.extra.REPLACEMENT_EXTRAS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_REPLACING>
pub const Intent_EXTRA_REPLACING : String = "android.intent.extra.REPLACING"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_RESTRICTIONS_BUNDLE>
pub const Intent_EXTRA_RESTRICTIONS_BUNDLE : String = "android.intent.extra.restrictions_bundle"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_RESTRICTIONS_INTENT>
pub const Intent_EXTRA_RESTRICTIONS_INTENT : String = "android.intent.extra.restrictions_intent"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_RESTRICTIONS_LIST>
pub const Intent_EXTRA_RESTRICTIONS_LIST : String = "android.intent.extra.restrictions_list"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_RESULT_RECEIVER>
pub const Intent_EXTRA_RESULT_RECEIVER : String = "android.intent.extra.RESULT_RECEIVER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_RETURN_RESULT>
pub const Intent_EXTRA_RETURN_RESULT : String = "android.intent.extra.RETURN_RESULT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_SHORTCUT_ICON>
pub const Intent_EXTRA_SHORTCUT_ICON : String = "android.intent.extra.shortcut.ICON"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_SHORTCUT_ICON_RESOURCE>
pub const Intent_EXTRA_SHORTCUT_ICON_RESOURCE : String = "android.intent.extra.shortcut.ICON_RESOURCE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_SHORTCUT_ID>
pub const Intent_EXTRA_SHORTCUT_ID : String = "android.intent.extra.shortcut.ID"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_SHORTCUT_INTENT>
pub const Intent_EXTRA_SHORTCUT_INTENT : String = "android.intent.extra.shortcut.INTENT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_SHORTCUT_NAME>
pub const Intent_EXTRA_SHORTCUT_NAME : String = "android.intent.extra.shortcut.NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_SHUTDOWN_USERSPACE_ONLY>
pub const Intent_EXTRA_SHUTDOWN_USERSPACE_ONLY : String = "android.intent.extra.SHUTDOWN_USERSPACE_ONLY"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_SPLIT_NAME>
pub const Intent_EXTRA_SPLIT_NAME : String = "android.intent.extra.SPLIT_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_START_TIME>
pub const Intent_EXTRA_START_TIME : String = "android.intent.extra.START_TIME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_STREAM>
pub const Intent_EXTRA_STREAM : String = "android.intent.extra.STREAM"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_SUBJECT>
pub const Intent_EXTRA_SUBJECT : String = "android.intent.extra.SUBJECT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_SUSPENDED_PACKAGE_EXTRAS>
pub const Intent_EXTRA_SUSPENDED_PACKAGE_EXTRAS : String = "android.intent.extra.SUSPENDED_PACKAGE_EXTRAS"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_TEMPLATE>
pub const Intent_EXTRA_TEMPLATE : String = "android.intent.extra.TEMPLATE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_TEXT>
pub const Intent_EXTRA_TEXT : String = "android.intent.extra.TEXT"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_TIME>
pub const Intent_EXTRA_TIME : String = "android.intent.extra.TIME"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_TIMEZONE>
pub const Intent_EXTRA_TIMEZONE : String = "time-zone"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_TITLE>
pub const Intent_EXTRA_TITLE : String = "android.intent.extra.TITLE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_UID>
pub const Intent_EXTRA_UID : String = "android.intent.extra.UID"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_USER>
pub const Intent_EXTRA_USER : String = "android.intent.extra.USER"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_USER_INITIATED>
pub const Intent_EXTRA_USER_INITIATED : String = "android.intent.extra.USER_INITIATED"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#EXTRA_USE_STYLUS_MODE>
pub const Intent_EXTRA_USE_STYLUS_MODE : String = "android.intent.extra.USE_STYLUS_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FILL_IN_ACTION>
pub const Intent_FILL_IN_ACTION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FILL_IN_CATEGORIES>
pub const Intent_FILL_IN_CATEGORIES : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FILL_IN_CLIP_DATA>
pub const Intent_FILL_IN_CLIP_DATA : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FILL_IN_COMPONENT>
pub const Intent_FILL_IN_COMPONENT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FILL_IN_DATA>
pub const Intent_FILL_IN_DATA : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FILL_IN_IDENTIFIER>
pub const Intent_FILL_IN_IDENTIFIER : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FILL_IN_PACKAGE>
pub const Intent_FILL_IN_PACKAGE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FILL_IN_SELECTOR>
pub const Intent_FILL_IN_SELECTOR : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FILL_IN_SOURCE_BOUNDS>
pub const Intent_FILL_IN_SOURCE_BOUNDS : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_BROUGHT_TO_FRONT>
pub const Intent_FLAG_ACTIVITY_BROUGHT_TO_FRONT : Int32 = 4194304

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_CLEAR_TASK>
pub const Intent_FLAG_ACTIVITY_CLEAR_TASK : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_CLEAR_TOP>
pub const Intent_FLAG_ACTIVITY_CLEAR_TOP : Int32 = 67108864

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_CLEAR_WHEN_TASK_RESET>
pub const Intent_FLAG_ACTIVITY_CLEAR_WHEN_TASK_RESET : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS>
pub const Intent_FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS : Int32 = 8388608

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_FORWARD_RESULT>
pub const Intent_FLAG_ACTIVITY_FORWARD_RESULT : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY>
pub const Intent_FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_LAUNCH_ADJACENT>
pub const Intent_FLAG_ACTIVITY_LAUNCH_ADJACENT : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_MATCH_EXTERNAL>
pub const Intent_FLAG_ACTIVITY_MATCH_EXTERNAL : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_MULTIPLE_TASK>
pub const Intent_FLAG_ACTIVITY_MULTIPLE_TASK : Int32 = 134217728

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_NEW_DOCUMENT>
pub const Intent_FLAG_ACTIVITY_NEW_DOCUMENT : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_NEW_TASK>
pub const Intent_FLAG_ACTIVITY_NEW_TASK : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_NO_ANIMATION>
pub const Intent_FLAG_ACTIVITY_NO_ANIMATION : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_NO_HISTORY>
pub const Intent_FLAG_ACTIVITY_NO_HISTORY : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_NO_USER_ACTION>
pub const Intent_FLAG_ACTIVITY_NO_USER_ACTION : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_PREVIOUS_IS_TOP>
pub const Intent_FLAG_ACTIVITY_PREVIOUS_IS_TOP : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_REORDER_TO_FRONT>
pub const Intent_FLAG_ACTIVITY_REORDER_TO_FRONT : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_REQUIRE_DEFAULT>
pub const Intent_FLAG_ACTIVITY_REQUIRE_DEFAULT : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_REQUIRE_NON_BROWSER>
pub const Intent_FLAG_ACTIVITY_REQUIRE_NON_BROWSER : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_RESET_TASK_IF_NEEDED>
pub const Intent_FLAG_ACTIVITY_RESET_TASK_IF_NEEDED : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_RETAIN_IN_RECENTS>
pub const Intent_FLAG_ACTIVITY_RETAIN_IN_RECENTS : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_SINGLE_TOP>
pub const Intent_FLAG_ACTIVITY_SINGLE_TOP : Int32 = 536870912

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_ACTIVITY_TASK_ON_HOME>
pub const Intent_FLAG_ACTIVITY_TASK_ON_HOME : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_DEBUG_LOG_RESOLUTION>
pub const Intent_FLAG_DEBUG_LOG_RESOLUTION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_DIRECT_BOOT_AUTO>
pub const Intent_FLAG_DIRECT_BOOT_AUTO : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_EXCLUDE_STOPPED_PACKAGES>
pub const Intent_FLAG_EXCLUDE_STOPPED_PACKAGES : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_FROM_BACKGROUND>
pub const Intent_FLAG_FROM_BACKGROUND : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_GRANT_PERSISTABLE_URI_PERMISSION>
pub const Intent_FLAG_GRANT_PERSISTABLE_URI_PERMISSION : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_GRANT_PREFIX_URI_PERMISSION>
pub const Intent_FLAG_GRANT_PREFIX_URI_PERMISSION : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_GRANT_READ_URI_PERMISSION>
pub const Intent_FLAG_GRANT_READ_URI_PERMISSION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_GRANT_WRITE_URI_PERMISSION>
pub const Intent_FLAG_GRANT_WRITE_URI_PERMISSION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_INCLUDE_STOPPED_PACKAGES>
pub const Intent_FLAG_INCLUDE_STOPPED_PACKAGES : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_RECEIVER_FOREGROUND>
pub const Intent_FLAG_RECEIVER_FOREGROUND : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_RECEIVER_NO_ABORT>
pub const Intent_FLAG_RECEIVER_NO_ABORT : Int32 = 134217728

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_RECEIVER_REGISTERED_ONLY>
pub const Intent_FLAG_RECEIVER_REGISTERED_ONLY : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_RECEIVER_REPLACE_PENDING>
pub const Intent_FLAG_RECEIVER_REPLACE_PENDING : Int32 = 536870912

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#FLAG_RECEIVER_VISIBLE_TO_INSTANT_APPS>
pub const Intent_FLAG_RECEIVER_VISIBLE_TO_INSTANT_APPS : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#METADATA_DOCK_HOME>
pub const Intent_METADATA_DOCK_HOME : String = "android.dock_home"

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#URI_ALLOW_UNSAFE>
pub const Intent_URI_ALLOW_UNSAFE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#URI_ANDROID_APP_SCHEME>
pub const Intent_URI_ANDROID_APP_SCHEME : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#URI_INTENT_SCHEME>
pub const Intent_URI_INTENT_SCHEME : Int32 = 1

///|
let m_intent__action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getAction", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the general action to be performed, such as `#ACTION_VIEW`.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getAction()>
pub fn Intent::action(self : Intent) -> String? {
  let value = m_intent__action.invoke_string_0(self.0)
  value
}

///|
let m_intent__add_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"addCategory", b"(Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Add a new category to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#addCategory(java.lang.String)>
pub fn Intent::add_category(self : Intent, category : String) -> Intent {
  let args = m_intent__add_category.borrow_args(1)
  args.set_string(0, category)
  let value = m_intent__add_category.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__add_category.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__add_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"addFlags", b"(I)Landroid/content/Intent;", false,
)

///|
/// Add additional flags to the intent (or with existing flags value).
/// Docs: <https://developer.android.com/reference/android/content/Intent#addFlags(int)>
pub fn Intent::add_flags(self : Intent, flags : Int32) -> Intent {
  let value = m_intent__add_flags.invoke_obj_i32(self.0, flags)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__categories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getCategories", b"()Ljava/util/Set;", false,
)

///|
/// Return the set of all categories in the intent.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCategories()>
pub fn Intent::categories(self : Intent) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_intent__categories.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_intent__clip_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getClipData", b"()Landroid/content/ClipData;", false,
)

///|
/// Return the `ClipData` associated with this Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getClipData()>
pub fn Intent::clip_data(self : Intent) -> ClipData? {
  let value = m_intent__clip_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ClipData::from_jobject(obj))
  }
}

///|
let m_intent__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#clone()>
pub fn Intent::clone(self : Intent) -> @JavaLang.Object? {
  let value = m_intent__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_intent__clone_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"cloneFilter", b"()Landroid/content/Intent;", false,
)

///|
/// Make a clone of only the parts of the Intent that are relevant for filter matching: the action, data, type, component, and categories.
/// Docs: <https://developer.android.com/reference/android/content/Intent#cloneFilter()>
pub fn Intent::clone_filter(self : Intent) -> Intent {
  let value = m_intent__clone_filter.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getComponent", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Retrieve the concrete component associated with the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getComponent()>
pub fn Intent::component(self : Intent) -> ComponentName? {
  let value = m_intent__component.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComponentName::from_jobject(obj))
  }
}

///|
let m_intent__create_chooser : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"createChooser", b"(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;",
  true,
)

///|
/// Convenience function for creating a `#ACTION_CHOOSER` Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#createChooser(android.content.Intent,%20java.lang.CharSequence)>
pub fn[T0 : IsIntent, T1 : @JavaLang.ToCharSequence] Intent::create_chooser(
  target : T0,
  title : T1,
) -> Intent? {
  let args = m_intent__create_chooser.borrow_args(2)
  let held0 = target.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_intent__create_chooser.invoke_static_obj(args)
  m_intent__create_chooser.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_intent__create_chooser_intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"createChooser", b"(Landroid/content/Intent;Ljava/lang/CharSequence;Landroid/content/IntentSender;)Landroid/content/Intent;",
  true,
)

///|
/// Convenience function for creating a `#ACTION_CHOOSER` Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#createChooser(android.content.Intent,%20java.lang.CharSequence,%20android.content.IntentSender)>
pub fn[T0 : IsIntent, T1 : @JavaLang.ToCharSequence, T2 : IsIntentSender] Intent::create_chooser_intent_sender(
  target : T0,
  title : T1,
  sender : T2,
) -> Intent? {
  let args = m_intent__create_chooser_intent_sender.borrow_args(3)
  let held0 = target.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = sender.as_intent_sender().as_jobject()
  args.set_obj(2, held2)
  let value = m_intent__create_chooser_intent_sender.invoke_static_obj(args)
  m_intent__create_chooser_intent_sender.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_intent__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getData", b"()Landroid/net/Uri;", false,
)

///|
/// Retrieve data this intent is operating on.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getData()>
pub fn Intent::data(self : Intent) -> @AndroidNet.Uri? {
  let value = m_intent__data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_intent__data_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getDataString", b"()Ljava/lang/String;", false,
)

///|
/// The same as `#getData()`, but returns the URI as an encoded String.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getDataString()>
pub fn Intent::data_string(self : Intent) -> String? {
  let value = m_intent__data_string.invoke_string_0(self.0)
  value
}

///|
let m_intent__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#describeContents()>
pub fn Intent::describe_contents(self : Intent) -> Int32 {
  let value = m_intent__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_intent__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Retrieves a map of extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getExtras()>
pub fn Intent::extras(self : Intent) -> @AndroidOs.Bundle? {
  let value = m_intent__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_intent__fill_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"fillIn", b"(Landroid/content/Intent;I)I", false,
)

///|
/// Copy the contents of other in to this object, but only where fields are not defined by this object.
/// Docs: <https://developer.android.com/reference/android/content/Intent#fillIn(android.content.Intent,%20int)>
pub fn[T : IsIntent] Intent::fill_in(
  self : Intent,
  other : T,
  flags : Int32,
) -> Int32 {
  let value = m_intent__fill_in.invoke_i32_obj_i32(
    self.0,
    other.as_intent().as_jobject(),
    flags,
  )
  value
}

///|
let m_intent__filter_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"filterEquals", b"(Landroid/content/Intent;)Z", false,
)

///|
/// Determine if two intents are the same for the purposes of intent resolution (filtering).
/// Docs: <https://developer.android.com/reference/android/content/Intent#filterEquals(android.content.Intent)>
pub fn[T : IsIntent] Intent::filter_equals(self : Intent, other : T) -> Bool {
  let value = m_intent__filter_equals.invoke_bool_obj(
    self.0,
    other.as_intent().as_jobject(),
  )
  value
}

///|
let m_intent__filter_hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"filterHashCode", b"()I", false,
)

///|
/// Generate hash code that matches semantics of filterEquals().
/// Docs: <https://developer.android.com/reference/android/content/Intent#filterHashCode()>
pub fn Intent::filter_hash_code(self : Intent) -> Int32 {
  let value = m_intent__filter_hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_intent__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getFlags", b"()I", false,
)

///|
/// Retrieve any special flags associated with this intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getFlags()>
pub fn Intent::flags(self : Intent) -> Int32 {
  let value = m_intent__flags.invoke_i32_0(self.0)
  value
}

///|
let m_intent__get_boolean_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getBooleanArrayExtra", b"(Ljava/lang/String;)[Z",
  false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getBooleanArrayExtra(java.lang.String)>
pub fn Intent::get_boolean_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JBooleanArray? {
  let args = m_intent__get_boolean_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_boolean_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_boolean_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JBooleanArray::from_jobject(obj))
  }
}

///|
let m_intent__get_boolean_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getBooleanExtra", b"(Ljava/lang/String;Z)Z", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getBooleanExtra(java.lang.String,%20boolean)>
pub fn Intent::get_boolean_extra(
  self : Intent,
  name : String,
  default_value : Bool,
) -> Bool {
  let args = m_intent__get_boolean_extra.borrow_args(2)
  args.set_string(0, name)
  args.set_bool(1, default_value)
  let value = m_intent__get_boolean_extra.invoke_bool(self.0, args)
  args.drop_locals()
  m_intent__get_boolean_extra.release_args()
  value
}

///|
let m_intent__get_bundle_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getBundleExtra", b"(Ljava/lang/String;)Landroid/os/Bundle;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getBundleExtra(java.lang.String)>
pub fn Intent::get_bundle_extra(
  self : Intent,
  name : String,
) -> @AndroidOs.Bundle? {
  let args = m_intent__get_bundle_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_bundle_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_bundle_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_intent__get_byte_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getByteArrayExtra", b"(Ljava/lang/String;)[B", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getByteArrayExtra(java.lang.String)>
pub fn Intent::get_byte_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JByteArray? {
  let args = m_intent__get_byte_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_byte_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_byte_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_intent__get_byte_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getByteExtra", b"(Ljava/lang/String;B)B", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getByteExtra(java.lang.String,%20byte)>
pub fn Intent::get_byte_extra(
  self : Intent,
  name : String,
  default_value : Byte,
) -> Byte {
  let args = m_intent__get_byte_extra.borrow_args(2)
  args.set_string(0, name)
  args.set_byte(1, default_value)
  let value = m_intent__get_byte_extra.invoke_byte(self.0, args)
  args.drop_locals()
  m_intent__get_byte_extra.release_args()
  value
}

///|
let m_intent__get_char_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getCharArrayExtra", b"(Ljava/lang/String;)[C", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCharArrayExtra(java.lang.String)>
pub fn Intent::get_char_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JCharArray? {
  let args = m_intent__get_char_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_char_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_char_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_intent__get_char_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getCharExtra", b"(Ljava/lang/String;C)C", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCharExtra(java.lang.String,%20char)>
pub fn Intent::get_char_extra(
  self : Intent,
  name : String,
  default_value : UInt16,
) -> UInt16 {
  let args = m_intent__get_char_extra.borrow_args(2)
  args.set_string(0, name)
  args.set_u16(1, default_value)
  let value = m_intent__get_char_extra.invoke_char(self.0, args)
  args.drop_locals()
  m_intent__get_char_extra.release_args()
  value
}

///|
let m_intent__get_char_sequence_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getCharSequenceArrayExtra", b"(Ljava/lang/String;)[Ljava/lang/CharSequence;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCharSequenceArrayExtra(java.lang.String)>
pub fn Intent::get_char_sequence_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  let args = m_intent__get_char_sequence_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_char_sequence_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_char_sequence_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_intent__get_char_sequence_array_list_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getCharSequenceArrayListExtra", b"(Ljava/lang/String;)Ljava/util/ArrayList;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// signature: (Ljava/lang/String;)Ljava/util/ArrayList<Ljava/lang/CharSequence;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCharSequenceArrayListExtra(java.lang.String)>
pub fn Intent::get_char_sequence_array_list_extra(
  self : Intent,
  name : String,
) -> @JavaUtil.ArrayList[@JavaLang.CharSequence]? {
  let args = m_intent__get_char_sequence_array_list_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_char_sequence_array_list_extra.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent__get_char_sequence_array_list_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_intent__get_char_sequence_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getCharSequenceExtra", b"(Ljava/lang/String;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getCharSequenceExtra(java.lang.String)>
pub fn Intent::get_char_sequence_extra(
  self : Intent,
  name : String,
) -> @JavaLang.CharSequence? {
  let args = m_intent__get_char_sequence_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_char_sequence_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_char_sequence_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_intent__get_double_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getDoubleArrayExtra", b"(Ljava/lang/String;)[D", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getDoubleArrayExtra(java.lang.String)>
pub fn Intent::get_double_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JDoubleArray? {
  let args = m_intent__get_double_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_double_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_double_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JDoubleArray::from_jobject(obj))
  }
}

///|
let m_intent__get_double_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getDoubleExtra", b"(Ljava/lang/String;D)D", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getDoubleExtra(java.lang.String,%20double)>
pub fn Intent::get_double_extra(
  self : Intent,
  name : String,
  default_value : Double,
) -> Double {
  let args = m_intent__get_double_extra.borrow_args(2)
  args.set_string(0, name)
  args.set_f64(1, default_value)
  let value = m_intent__get_double_extra.invoke_f64(self.0, args)
  args.drop_locals()
  m_intent__get_double_extra.release_args()
  value
}

///|
let m_intent__get_float_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getFloatArrayExtra", b"(Ljava/lang/String;)[F", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getFloatArrayExtra(java.lang.String)>
pub fn Intent::get_float_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JFloatArray? {
  let args = m_intent__get_float_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_float_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_float_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let m_intent__get_float_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getFloatExtra", b"(Ljava/lang/String;F)F", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getFloatExtra(java.lang.String,%20float)>
pub fn Intent::get_float_extra(
  self : Intent,
  name : String,
  default_value : Float,
) -> Float {
  let args = m_intent__get_float_extra.borrow_args(2)
  args.set_string(0, name)
  args.set_f32(1, default_value)
  let value = m_intent__get_float_extra.invoke_f32(self.0, args)
  args.drop_locals()
  m_intent__get_float_extra.release_args()
  value
}

///|
let m_intent__get_int_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getIntArrayExtra", b"(Ljava/lang/String;)[I", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getIntArrayExtra(java.lang.String)>
pub fn Intent::get_int_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JIntArray? {
  let args = m_intent__get_int_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_int_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_int_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_intent__get_int_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getIntExtra", b"(Ljava/lang/String;I)I", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getIntExtra(java.lang.String,%20int)>
pub fn Intent::get_int_extra(
  self : Intent,
  name : String,
  default_value : Int32,
) -> Int32 {
  let args = m_intent__get_int_extra.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, default_value)
  let value = m_intent__get_int_extra.invoke_i32(self.0, args)
  args.drop_locals()
  m_intent__get_int_extra.release_args()
  value
}

///|
let m_intent__get_integer_array_list_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getIntegerArrayListExtra", b"(Ljava/lang/String;)Ljava/util/ArrayList;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// signature: (Ljava/lang/String;)Ljava/util/ArrayList<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getIntegerArrayListExtra(java.lang.String)>
pub fn Intent::get_integer_array_list_extra(
  self : Intent,
  name : String,
) -> @JavaUtil.ArrayList[@JavaLang.Integer]? {
  let args = m_intent__get_integer_array_list_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_integer_array_list_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_integer_array_list_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_intent__get_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getIntent", b"(Ljava/lang/String;)Landroid/content/Intent;",
  true,
)

///|
/// Call `#parseUri` with 0 flags.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getIntent(java.lang.String)>
pub fn Intent::get_intent(uri : String) -> Intent? raise @JniRuntime.JniError {
  let args = m_intent__get_intent.borrow_args(1)
  args.set_string(0, uri)
  let value = m_intent__get_intent.invoke_static_obj(args)
  args.drop_locals()
  m_intent__get_intent.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_intent__get_intent_old : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getIntentOld", b"(Ljava/lang/String;)Landroid/content/Intent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#getIntentOld(java.lang.String)>
pub fn Intent::get_intent_old(
  uri : String,
) -> Intent? raise @JniRuntime.JniError {
  let args = m_intent__get_intent_old.borrow_args(1)
  args.set_string(0, uri)
  let value = m_intent__get_intent_old.invoke_static_obj(args)
  args.drop_locals()
  m_intent__get_intent_old.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_intent__get_long_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getLongArrayExtra", b"(Ljava/lang/String;)[J", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getLongArrayExtra(java.lang.String)>
pub fn Intent::get_long_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JLongArray? {
  let args = m_intent__get_long_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_long_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_long_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

///|
let m_intent__get_long_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getLongExtra", b"(Ljava/lang/String;J)J", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getLongExtra(java.lang.String,%20long)>
pub fn Intent::get_long_extra(
  self : Intent,
  name : String,
  default_value : Int64,
) -> Int64 {
  let args = m_intent__get_long_extra.borrow_args(2)
  args.set_string(0, name)
  args.set_i64(1, default_value)
  let value = m_intent__get_long_extra.invoke_i64(self.0, args)
  args.drop_locals()
  m_intent__get_long_extra.release_args()
  value
}

///|
let m_intent__get_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getPackage", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the application package name this Intent is limited to.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getPackage()>
pub fn Intent::get_package(self : Intent) -> String? {
  let value = m_intent__get_package.invoke_string_0(self.0)
  value
}

///|
let m_intent__get_parcelable_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getParcelableArrayExtra", b"(Ljava/lang/String;)[Landroid/os/Parcelable;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableArrayExtra(java.lang.String)>
pub fn Intent::get_parcelable_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JObjectArray[@AndroidOs.Parcelable]? {
  let args = m_intent__get_parcelable_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_parcelable_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_parcelable_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_intent__get_parcelable_array_extra_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getParcelableArrayExtra", b"(Ljava/lang/String;Ljava/lang/Class;)[Ljava/lang/Object;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)[TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableArrayExtra(java.lang.String,%20java.lang.Class)>
pub fn[T] Intent::get_parcelable_array_extra_class(
  self : Intent,
  name : String?,
  clazz : @JavaLang.Class[T],
) -> @JniRuntime.JObjectArray[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_intent__get_parcelable_array_extra_class.borrow_args(2)
  args.set_string_opt(0, name)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_intent__get_parcelable_array_extra_class.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent__get_parcelable_array_extra_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn Intent::get_parcelable_array_extra_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_intent__get_parcelable_array_list_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getParcelableArrayListExtra", b"(Ljava/lang/String;)Ljava/util/ArrayList;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/lang/String;)Ljava/util/ArrayList<TT;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableArrayListExtra(java.lang.String)>
pub fn Intent::get_parcelable_array_list_extra(
  self : Intent,
  name : String,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? {
  let args = m_intent__get_parcelable_array_list_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_parcelable_array_list_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_parcelable_array_list_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_intent__get_parcelable_array_list_extra_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getParcelableArrayListExtra", b"(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<+TT;>;)Ljava/util/ArrayList<TT;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableArrayListExtra(java.lang.String,%20java.lang.Class)>
pub fn[W : @JavaLang.IsClass] Intent::get_parcelable_array_list_extra_class(
  self : Intent,
  name : String?,
  clazz : W,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_intent__get_parcelable_array_list_extra_class.borrow_args(2)
  args.set_string_opt(0, name)
  let held1 = clazz.as_class().as_jobject()
  args.set_obj(1, held1)
  let value = m_intent__get_parcelable_array_list_extra_class.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent__get_parcelable_array_list_extra_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
pub fn Intent::get_parcelable_array_list_extra_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_intent__get_parcelable_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getParcelableExtra", b"(Ljava/lang/String;)Landroid/os/Parcelable;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// signature: <T::Landroid/os/Parcelable;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableExtra(java.lang.String)>
pub fn Intent::get_parcelable_extra(
  self : Intent,
  name : String,
) -> @AndroidOs.Parcelable? {
  let args = m_intent__get_parcelable_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_parcelable_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_parcelable_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_intent__get_parcelable_extra_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getParcelableExtra", b"(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#getParcelableExtra(java.lang.String,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] Intent::get_parcelable_extra_class(
  self : Intent,
  name : String?,
  clazz : @JavaLang.Class[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_intent__get_parcelable_extra_class.borrow_args(2)
  args.set_string_opt(0, name)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_intent__get_parcelable_extra_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_parcelable_extra_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn Intent::get_parcelable_extra_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_intent__get_serializable_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getSerializableExtra", b"(Ljava/lang/String;)Ljava/io/Serializable;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getSerializableExtra(java.lang.String)>
pub fn Intent::get_serializable_extra(
  self : Intent,
  name : String,
) -> @JavaIo.Serializable? {
  let args = m_intent__get_serializable_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_serializable_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_serializable_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.Serializable::from_jobject(obj))
  }
}

///|
let m_intent__get_serializable_extra_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getSerializableExtra", b"(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// signature: <T::Ljava/io/Serializable;>(Ljava/lang/String;Ljava/lang/Class<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#getSerializableExtra(java.lang.String,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] Intent::get_serializable_extra_class(
  self : Intent,
  name : String?,
  clazz : @JavaLang.Class[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_intent__get_serializable_extra_class.borrow_args(2)
  args.set_string_opt(0, name)
  let held1 = clazz.as_jobject()
  args.set_obj(1, held1)
  let value = m_intent__get_serializable_extra_class.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_serializable_extra_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn Intent::get_serializable_extra_class_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_intent__get_short_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getShortArrayExtra", b"(Ljava/lang/String;)[S", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getShortArrayExtra(java.lang.String)>
pub fn Intent::get_short_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JShortArray? {
  let args = m_intent__get_short_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_short_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_short_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JShortArray::from_jobject(obj))
  }
}

///|
let m_intent__get_short_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getShortExtra", b"(Ljava/lang/String;S)S", false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getShortExtra(java.lang.String,%20short)>
pub fn Intent::get_short_extra(
  self : Intent,
  name : String,
  default_value : Int16,
) -> Int16 {
  let args = m_intent__get_short_extra.borrow_args(2)
  args.set_string(0, name)
  args.set_i16(1, default_value)
  let value = m_intent__get_short_extra.invoke_i16(self.0, args)
  args.drop_locals()
  m_intent__get_short_extra.release_args()
  value
}

///|
let m_intent__get_string_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getStringArrayExtra", b"(Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getStringArrayExtra(java.lang.String)>
pub fn Intent::get_string_array_extra(
  self : Intent,
  name : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_intent__get_string_array_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_string_array_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_string_array_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_intent__get_string_array_list_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getStringArrayListExtra", b"(Ljava/lang/String;)Ljava/util/ArrayList;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// signature: (Ljava/lang/String;)Ljava/util/ArrayList<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/Intent#getStringArrayListExtra(java.lang.String)>
pub fn Intent::get_string_array_list_extra(
  self : Intent,
  name : String,
) -> @JavaUtil.ArrayList[@JavaLang.JString]? {
  let args = m_intent__get_string_array_list_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_string_array_list_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__get_string_array_list_extra.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_intent__get_string_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getStringExtra", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Retrieve extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getStringExtra(java.lang.String)>
pub fn Intent::get_string_extra(self : Intent, name : String) -> String? {
  let args = m_intent__get_string_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__get_string_extra.invoke_string(self.0, args)
  args.drop_locals()
  m_intent__get_string_extra.release_args()
  value
}

///|
let m_intent__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getType", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve any explicit MIME type included in the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getType()>
pub fn Intent::get_type(self : Intent) -> String? {
  let value = m_intent__get_type.invoke_string_0(self.0)
  value
}

///|
let m_intent__has_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"hasCategory", b"(Ljava/lang/String;)Z", false,
)

///|
/// Check if a category exists in the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#hasCategory(java.lang.String)>
pub fn Intent::has_category(self : Intent, category : String) -> Bool {
  let args = m_intent__has_category.borrow_args(1)
  args.set_string(0, category)
  let value = m_intent__has_category.invoke_bool(self.0, args)
  args.drop_locals()
  m_intent__has_category.release_args()
  value
}

///|
let m_intent__has_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"hasExtra", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns true if an extra value is associated with the given name.
/// Docs: <https://developer.android.com/reference/android/content/Intent#hasExtra(java.lang.String)>
pub fn Intent::has_extra(self : Intent, name : String) -> Bool {
  let args = m_intent__has_extra.borrow_args(1)
  args.set_string(0, name)
  let value = m_intent__has_extra.invoke_bool(self.0, args)
  args.drop_locals()
  m_intent__has_extra.release_args()
  value
}

///|
let m_intent__has_file_descriptors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"hasFileDescriptors", b"()Z", false,
)

///|
/// Returns true if the Intent's extras contain a parcelled file descriptor.
/// Docs: <https://developer.android.com/reference/android/content/Intent#hasFileDescriptors()>
pub fn Intent::has_file_descriptors(self : Intent) -> Bool {
  let value = m_intent__has_file_descriptors.invoke_bool_0(self.0)
  value
}

///|
let m_intent__identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getIdentifier", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the identifier for this Intent.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#getIdentifier()>
pub fn Intent::identifier(self : Intent) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_intent__identifier.invoke_string_0(self.0)
  value
}

///|
pub fn Intent::identifier_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_intent__is_mismatching_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"isMismatchingFilter", b"()Z", false,
)

///|
/// Whether the intent mismatches all intent filters declared in the receiving component.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#isMismatchingFilter()>
pub fn Intent::is_mismatching_filter(
  self : Intent,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_intent__is_mismatching_filter.invoke_bool_0(self.0)
  value
}

///|
pub fn Intent::is_mismatching_filter_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_intent__make_main_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"makeMainActivity", b"(Landroid/content/ComponentName;)Landroid/content/Intent;",
  true,
)

///|
/// Create an intent to launch the main (root) activity of a task.
/// Docs: <https://developer.android.com/reference/android/content/Intent#makeMainActivity(android.content.ComponentName)>
pub fn[T : IsComponentName] Intent::make_main_activity(
  main_activity : T,
) -> Intent? {
  let value = m_intent__make_main_activity.invoke_static_obj_obj(
    main_activity.as_component_name().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_intent__make_main_selector_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"makeMainSelectorActivity", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;",
  true,
)

///|
/// Make an Intent for the main activity of an application, without specifying a specific activity to run but giving a selector to find the activity.
/// Docs: <https://developer.android.com/reference/android/content/Intent#makeMainSelectorActivity(java.lang.String,%20java.lang.String)>
pub fn Intent::make_main_selector_activity(
  selector_action : String,
  selector_category : String,
) -> Intent? {
  let args = m_intent__make_main_selector_activity.borrow_args(2)
  args.set_string(0, selector_action)
  args.set_string(1, selector_category)
  let value = m_intent__make_main_selector_activity.invoke_static_obj(args)
  args.drop_locals()
  m_intent__make_main_selector_activity.release_args()
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_intent__make_restart_activity_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"makeRestartActivityTask", b"(Landroid/content/ComponentName;)Landroid/content/Intent;",
  true,
)

///|
/// Make an Intent that can be used to re-launch an application's task in its base state.
/// Docs: <https://developer.android.com/reference/android/content/Intent#makeRestartActivityTask(android.content.ComponentName)>
pub fn[T : IsComponentName] Intent::make_restart_activity_task(
  main_activity : T,
) -> Intent? {
  let value = m_intent__make_restart_activity_task.invoke_static_obj_obj(
    main_activity.as_component_name().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_intent__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"<init>", b"()V", false,
)

///|
/// Create an empty intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#Intent()>
pub fn Intent::new() -> Intent {
  let made = m_intent__new.invoke_new_0()
  match made {
    Some(obj) => Intent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent__new_context_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"<init>", b"(Landroid/content/Context;Ljava/lang/Class;)V",
  false,
)

///|
/// Create an intent for a specific component.
/// signature: (Landroid/content/Context;Ljava/lang/Class<*>;)V
/// Docs: <https://developer.android.com/reference/android/content/Intent#Intent(android.content.Context,%20java.lang.Class)>
pub fn[T0 : IsContext, T1 : @JavaLang.IsClass] Intent::new_context_class(
  package_context : T0,
  cls : T1,
) -> Intent {
  let args = m_intent__new_context_class.borrow_args(2)
  let held0 = package_context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cls.as_class().as_jobject()
  args.set_obj(1, held1)
  let made = m_intent__new_context_class.invoke_new(args)
  m_intent__new_context_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Intent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent__new_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"<init>", b"(Landroid/content/Intent;)V", false,
)

///|
/// Copy constructor.
/// Docs: <https://developer.android.com/reference/android/content/Intent#Intent(android.content.Intent)>
pub fn[T : IsIntent] Intent::new_intent(o : T) -> Intent {
  let made = m_intent__new_intent.invoke_new_obj(o.as_intent().as_jobject())
  match made {
    Some(obj) => Intent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Create an intent with a given action.
/// Docs: <https://developer.android.com/reference/android/content/Intent#Intent(java.lang.String)>
pub fn Intent::new_string(action : String) -> Intent {
  let args = m_intent__new_string.borrow_args(1)
  args.set_string(0, action)
  let made = m_intent__new_string.invoke_new(args)
  args.drop_locals()
  m_intent__new_string.release_args()
  match made {
    Some(obj) => Intent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent__new_string_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"<init>", b"(Ljava/lang/String;Landroid/net/Uri;)V",
  false,
)

///|
/// Create an intent with a given action and for a given data url.
/// Docs: <https://developer.android.com/reference/android/content/Intent#Intent(java.lang.String,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Intent::new_string_uri(
  action : String,
  uri : T,
) -> Intent {
  let args = m_intent__new_string_uri.borrow_args(2)
  args.set_string(0, action)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let made = m_intent__new_string_uri.invoke_new(args)
  args.drop_locals()
  m_intent__new_string_uri.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Intent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent__new_string_uri_context_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"<init>", b"(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V",
  false,
)

///|
/// Create an intent for a specific component with a specified action and data.
/// signature: (Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class<*>;)V
/// Docs: <https://developer.android.com/reference/android/content/Intent#Intent(java.lang.String,%20android.net.Uri,%20android.content.Context,%20java.lang.Class)>
pub fn[T1 : @AndroidNet.IsUri, T2 : IsContext, T3 : @JavaLang.IsClass] Intent::new_string_uri_context_class(
  action : String,
  uri : T1,
  package_context : T2,
  cls : T3,
) -> Intent {
  let args = m_intent__new_string_uri_context_class.borrow_args(4)
  args.set_string(0, action)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = package_context.as_context().as_jobject()
  args.set_obj(2, held2)
  let held3 = cls.as_class().as_jobject()
  args.set_obj(3, held3)
  let made = m_intent__new_string_uri_context_class.invoke_new(args)
  args.drop_locals()
  m_intent__new_string_uri_context_class.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => Intent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent__normalize_mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"normalizeMimeType", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Normalize a MIME data type.
/// Docs: <https://developer.android.com/reference/android/content/Intent#normalizeMimeType(java.lang.String)>
pub fn Intent::normalize_mime_type(type_ : String?) -> String? {
  let args = m_intent__normalize_mime_type.borrow_args(1)
  args.set_string_opt(0, type_)
  let value = m_intent__normalize_mime_type.invoke_static_string(args)
  args.drop_locals()
  m_intent__normalize_mime_type.release_args()
  value
}

///|
let m_intent__parse_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"parseIntent", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)Landroid/content/Intent;",
  true,
)

///|
/// Parses the "intent" element (and its children) from XML and instantiates an Intent object.
/// Docs: <https://developer.android.com/reference/android/content/Intent#parseIntent(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] Intent::parse_intent(
  resources : T0,
  parser : T1,
  attrs : T2,
) -> Intent raise @JniRuntime.JniError {
  let args = m_intent__parse_intent.borrow_args(3)
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let value = m_intent__parse_intent.invoke_static_obj(args)
  m_intent__parse_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__parse_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"parseUri", b"(Ljava/lang/String;I)Landroid/content/Intent;",
  true,
)

///|
/// Create an intent from a URI.
/// Docs: <https://developer.android.com/reference/android/content/Intent#parseUri(java.lang.String,%20int)>
pub fn Intent::parse_uri(
  uri : String,
  flags : Int32,
) -> Intent? raise @JniRuntime.JniError {
  let args = m_intent__parse_uri.borrow_args(2)
  args.set_string(0, uri)
  args.set_i32(1, flags)
  let value = m_intent__parse_uri.invoke_static_obj(args)
  args.drop_locals()
  m_intent__parse_uri.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_intent__put_char_sequence_array_list_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putCharSequenceArrayListExtra", b"(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/CharSequence;>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/android/content/Intent#putCharSequenceArrayListExtra(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] Intent::put_char_sequence_array_list_extra(
  self : Intent,
  name : String,
  value : T?,
) -> Intent {
  let args = m_intent__put_char_sequence_array_list_extra.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_char_sequence_array_list_extra.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent__put_char_sequence_array_list_extra.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20java.lang.String)>
pub fn Intent::put_extra(
  self : Intent,
  name : String,
  value : String?,
) -> Intent {
  let args = m_intent__put_extra.borrow_args(2)
  args.set_string(0, name)
  args.set_string_opt(1, value)
  let value = m_intent__put_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[Z)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20boolean[])>
pub fn Intent::put_extra_array_bool(
  self : Intent,
  name : String,
  value : @JniRuntime.JBooleanArray?,
) -> Intent {
  let args = m_intent__put_extra_array_bool.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_bool.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_bool.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[B)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20byte[])>
pub fn Intent::put_extra_array_byte(
  self : Intent,
  name : String,
  value : @JniRuntime.JByteArray?,
) -> Intent {
  let args = m_intent__put_extra_array_byte.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_byte.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_byte.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[C)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20char[])>
pub fn Intent::put_extra_array_char(
  self : Intent,
  name : String,
  value : @JniRuntime.JCharArray?,
) -> Intent {
  let args = m_intent__put_extra_array_char.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_char.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_char.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[Ljava/lang/CharSequence;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20java.lang.CharSequence[])>
pub fn Intent::put_extra_array_char_sequence(
  self : Intent,
  name : String,
  value : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> Intent {
  let args = m_intent__put_extra_array_char_sequence.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_char_sequence.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_char_sequence.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[D)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20double[])>
pub fn Intent::put_extra_array_double(
  self : Intent,
  name : String,
  value : @JniRuntime.JDoubleArray?,
) -> Intent {
  let args = m_intent__put_extra_array_double.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_double.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_double.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[F)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20float[])>
pub fn Intent::put_extra_array_float(
  self : Intent,
  name : String,
  value : @JniRuntime.JFloatArray?,
) -> Intent {
  let args = m_intent__put_extra_array_float.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_float.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_float.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[I)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20int[])>
pub fn Intent::put_extra_array_int(
  self : Intent,
  name : String,
  value : @JniRuntime.JIntArray?,
) -> Intent {
  let args = m_intent__put_extra_array_int.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_int.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[J)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20long[])>
pub fn Intent::put_extra_array_long(
  self : Intent,
  name : String,
  value : @JniRuntime.JLongArray?,
) -> Intent {
  let args = m_intent__put_extra_array_long.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_long.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_long.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[Landroid/os/Parcelable;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20android.os.Parcelable[])>
pub fn Intent::put_extra_array_parcelable(
  self : Intent,
  name : String,
  value : @JniRuntime.JObjectArray[@AndroidOs.Parcelable]?,
) -> Intent {
  let args = m_intent__put_extra_array_parcelable.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_parcelable.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_parcelable.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[S)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20short[])>
pub fn Intent::put_extra_array_short(
  self : Intent,
  name : String,
  value : @JniRuntime.JShortArray?,
) -> Intent {
  let args = m_intent__put_extra_array_short.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_short.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_short.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20java.lang.String[])>
pub fn Intent::put_extra_array_string(
  self : Intent,
  name : String,
  value : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Intent {
  let args = m_intent__put_extra_array_string.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_array_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_array_string.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;Z)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20boolean)>
pub fn Intent::put_extra_bool(
  self : Intent,
  name : String,
  value : Bool,
) -> Intent {
  let args = m_intent__put_extra_bool.borrow_args(2)
  args.set_string(0, name)
  args.set_bool(1, value)
  let value = m_intent__put_extra_bool.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Intent::put_extra_bundle(
  self : Intent,
  name : String,
  value : T?,
) -> Intent {
  let args = m_intent__put_extra_bundle.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_bundle.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_bundle.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;B)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20byte)>
pub fn Intent::put_extra_byte(
  self : Intent,
  name : String,
  value : Byte,
) -> Intent {
  let args = m_intent__put_extra_byte.borrow_args(2)
  args.set_string(0, name)
  args.set_byte(1, value)
  let value = m_intent__put_extra_byte.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_byte.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;C)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20char)>
pub fn Intent::put_extra_char(
  self : Intent,
  name : String,
  value : UInt16,
) -> Intent {
  let args = m_intent__put_extra_char.borrow_args(2)
  args.set_string(0, name)
  args.set_u16(1, value)
  let value = m_intent__put_extra_char.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Intent::put_extra_char_sequence(
  self : Intent,
  name : String,
  value : T,
) -> Intent {
  let args = m_intent__put_extra_char_sequence.borrow_args(2)
  args.set_string(0, name)
  let held1 = value.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_intent__put_extra_char_sequence.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_char_sequence.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;D)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20double)>
pub fn Intent::put_extra_double(
  self : Intent,
  name : String,
  value : Double,
) -> Intent {
  let args = m_intent__put_extra_double.borrow_args(2)
  args.set_string(0, name)
  args.set_f64(1, value)
  let value = m_intent__put_extra_double.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;F)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20float)>
pub fn Intent::put_extra_float(
  self : Intent,
  name : String,
  value : Float,
) -> Intent {
  let args = m_intent__put_extra_float.borrow_args(2)
  args.set_string(0, name)
  args.set_f32(1, value)
  let value = m_intent__put_extra_float.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;I)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20int)>
pub fn Intent::put_extra_int(
  self : Intent,
  name : String,
  value : Int32,
) -> Intent {
  let args = m_intent__put_extra_int.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, value)
  let value = m_intent__put_extra_int.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;J)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20long)>
pub fn Intent::put_extra_long(
  self : Intent,
  name : String,
  value : Int64,
) -> Intent {
  let args = m_intent__put_extra_long.borrow_args(2)
  args.set_string(0, name)
  args.set_i64(1, value)
  let value = m_intent__put_extra_long.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] Intent::put_extra_parcelable(
  self : Intent,
  name : String,
  value : T?,
) -> Intent {
  let args = m_intent__put_extra_parcelable.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_parcelable.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_parcelable.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_serializable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20java.io.Serializable)>
pub fn[T : @JavaIo.IsSerializable] Intent::put_extra_serializable(
  self : Intent,
  name : String,
  value : T?,
) -> Intent {
  let args = m_intent__put_extra_serializable.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_serializable().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_extra_serializable.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_serializable.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extra_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtra", b"(Ljava/lang/String;S)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtra(java.lang.String,%20short)>
pub fn Intent::put_extra_short(
  self : Intent,
  name : String,
  value : Int16,
) -> Intent {
  let args = m_intent__put_extra_short.borrow_args(2)
  args.set_string(0, name)
  args.set_i16(1, value)
  let value = m_intent__put_extra_short.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_extra_short.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtras", b"(Landroid/content/Intent;)Landroid/content/Intent;",
  false,
)

///|
/// Copy all extras in 'src' in to this intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtras(android.content.Intent)>
pub fn[T : IsIntent] Intent::put_extras(self : Intent, src : T) -> Intent {
  let value = m_intent__put_extras.invoke_obj_obj(
    self.0,
    src.as_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_extras_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putExtras", b"(Landroid/os/Bundle;)Landroid/content/Intent;",
  false,
)

///|
/// Add a set of extended data to the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#putExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Intent::put_extras_bundle(
  self : Intent,
  extras : T,
) -> Intent {
  let value = m_intent__put_extras_bundle.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_integer_array_list_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putIntegerArrayListExtra", b"(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/Integer;>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/android/content/Intent#putIntegerArrayListExtra(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] Intent::put_integer_array_list_extra(
  self : Intent,
  name : String,
  value : T?,
) -> Intent {
  let args = m_intent__put_integer_array_list_extra.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_integer_array_list_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_integer_array_list_extra.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_parcelable_array_list_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putParcelableArrayListExtra", b"(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<+Landroid/os/Parcelable;>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/android/content/Intent#putParcelableArrayListExtra(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] Intent::put_parcelable_array_list_extra(
  self : Intent,
  name : String,
  value : T?,
) -> Intent {
  let args = m_intent__put_parcelable_array_list_extra.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_parcelable_array_list_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_parcelable_array_list_extra.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__put_string_array_list_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"putStringArrayListExtra", b"(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;",
  false,
)

///|
/// Add extended data to the intent.
/// signature: (Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/String;>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/android/content/Intent#putStringArrayListExtra(java.lang.String,%20java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] Intent::put_string_array_list_extra(
  self : Intent,
  name : String,
  value : T?,
) -> Intent {
  let args = m_intent__put_string_array_list_extra.borrow_args(2)
  args.set_string(0, name)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_array_list().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_intent__put_string_array_list_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__put_string_array_list_extra.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"readFromParcel", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] Intent::read_from_parcel(
  self : Intent,
  in_ : T,
) -> Unit {
  m_intent__read_from_parcel.invoke_void_obj(
    self.0,
    in_.as_parcel().as_jobject(),
  )
}

///|
let m_intent__remove_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"removeCategory", b"(Ljava/lang/String;)V", false,
)

///|
/// Remove a category from an intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#removeCategory(java.lang.String)>
pub fn Intent::remove_category(self : Intent, category : String) -> Unit {
  let args = m_intent__remove_category.borrow_args(1)
  args.set_string(0, category)
  m_intent__remove_category.invoke_void(self.0, args)
  args.drop_locals()
  m_intent__remove_category.release_args()
}

///|
let m_intent__remove_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"removeExtra", b"(Ljava/lang/String;)V", false,
)

///|
/// Remove extended data from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#removeExtra(java.lang.String)>
pub fn Intent::remove_extra(self : Intent, name : String) -> Unit {
  let args = m_intent__remove_extra.borrow_args(1)
  args.set_string(0, name)
  m_intent__remove_extra.invoke_void(self.0, args)
  args.drop_locals()
  m_intent__remove_extra.release_args()
}

///|
let m_intent__remove_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"removeFlags", b"(I)V", false,
)

///|
/// Remove these flags from the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#removeFlags(int)>
pub fn Intent::remove_flags(self : Intent, flags : Int32) -> Unit {
  m_intent__remove_flags.invoke_void_i32(self.0, flags)
}

///|
let m_intent__replace_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"replaceExtras", b"(Landroid/content/Intent;)Landroid/content/Intent;",
  false,
)

///|
/// Completely replace the extras in the Intent with the extras in the given Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#replaceExtras(android.content.Intent)>
pub fn[T : IsIntent] Intent::replace_extras(self : Intent, src : T) -> Intent {
  let value = m_intent__replace_extras.invoke_obj_obj(
    self.0,
    src.as_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__replace_extras_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"replaceExtras", b"(Landroid/os/Bundle;)Landroid/content/Intent;",
  false,
)

///|
/// Completely replace the extras in the Intent with the given Bundle of extras.
/// Docs: <https://developer.android.com/reference/android/content/Intent#replaceExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Intent::replace_extras_bundle(
  self : Intent,
  extras : T?,
) -> Intent {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_intent__replace_extras_bundle.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__resolve_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"resolveActivity", b"(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;",
  false,
)

///|
/// Return the Activity component that should be used to handle this intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#resolveActivity(android.content.pm.PackageManager)>
pub fn Intent::resolve_activity(
  self : Intent,
  pm : @JniRuntime.JObject,
) -> ComponentName? {
  let value = m_intent__resolve_activity.invoke_obj_obj(self.0, pm.as_jobject())
  match value {
    None => None
    Some(obj) => Some(ComponentName::from_jobject(obj))
  }
}

///|
let m_intent__resolve_activity_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"resolveActivityInfo", b"(Landroid/content/pm/PackageManager;I)Landroid/content/pm/ActivityInfo;",
  false,
)

///|
/// Resolve the Intent into an `ActivityInfo` describing the activity that should execute the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#resolveActivityInfo(android.content.pm.PackageManager,%20int)>
pub fn Intent::resolve_activity_info(
  self : Intent,
  pm : @JniRuntime.JObject,
  flags : Int32,
) -> @JniRuntime.JObject? {
  let args = m_intent__resolve_activity_info.borrow_args(2)
  let held0 = pm.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_intent__resolve_activity_info.invoke_obj(self.0, args)
  m_intent__resolve_activity_info.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_intent__resolve_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"resolveType", b"(Landroid/content/ContentResolver;)Ljava/lang/String;",
  false,
)

///|
/// Return the MIME data type of this intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#resolveType(android.content.ContentResolver)>
pub fn[T : IsContentResolver] Intent::resolve_type(
  self : Intent,
  resolver : T,
) -> String? {
  let value = m_intent__resolve_type.invoke_string_obj(
    self.0,
    resolver.as_content_resolver().as_jobject(),
  )
  value
}

///|
let m_intent__resolve_type_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"resolveType", b"(Landroid/content/Context;)Ljava/lang/String;",
  false,
)

///|
/// Return the MIME data type of this intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#resolveType(android.content.Context)>
pub fn[T : IsContext] Intent::resolve_type_context(
  self : Intent,
  context : T,
) -> String? {
  let value = m_intent__resolve_type_context.invoke_string_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_intent__resolve_type_if_needed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"resolveTypeIfNeeded", b"(Landroid/content/ContentResolver;)Ljava/lang/String;",
  false,
)

///|
/// Return the MIME data type of this intent, only if it will be needed for intent resolution.
/// Docs: <https://developer.android.com/reference/android/content/Intent#resolveTypeIfNeeded(android.content.ContentResolver)>
pub fn[T : IsContentResolver] Intent::resolve_type_if_needed(
  self : Intent,
  resolver : T,
) -> String? {
  let value = m_intent__resolve_type_if_needed.invoke_string_obj(
    self.0,
    resolver.as_content_resolver().as_jobject(),
  )
  value
}

///|
let m_intent__scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getScheme", b"()Ljava/lang/String;", false,
)

///|
/// Return the scheme portion of the intent's data.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getScheme()>
pub fn Intent::scheme(self : Intent) -> String? {
  let value = m_intent__scheme.invoke_string_0(self.0)
  value
}

///|
let m_intent__selector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getSelector", b"()Landroid/content/Intent;", false,
)

///|
/// Return the specific selector associated with this Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getSelector()>
pub fn Intent::selector(self : Intent) -> Intent? {
  let value = m_intent__selector.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_intent__set_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setAction", b"(Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Set the general action to be performed.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setAction(java.lang.String)>
pub fn Intent::set_action(self : Intent, action : String?) -> Intent {
  let args = m_intent__set_action.borrow_args(1)
  args.set_string_opt(0, action)
  let value = m_intent__set_action.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__set_action.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setClass", b"(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;",
  false,
)

///|
/// Convenience for calling `#setComponent(ComponentName)` with the name returned by a `Class` object.
/// signature: (Landroid/content/Context;Ljava/lang/Class<*>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/android/content/Intent#setClass(android.content.Context,%20java.lang.Class)>
pub fn[T0 : IsContext, T1 : @JavaLang.IsClass] Intent::set_class(
  self : Intent,
  package_context : T0,
  cls : T1,
) -> Intent {
  let value = m_intent__set_class.invoke_obj_obj_obj(
    self.0,
    package_context.as_context().as_jobject(),
    cls.as_class().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setClassName", b"(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Convenience for calling `#setComponent` with an explicit class name.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setClassName(android.content.Context,%20java.lang.String)>
pub fn[T : IsContext] Intent::set_class_name(
  self : Intent,
  package_context : T,
  class_name : String,
) -> Intent {
  let args = m_intent__set_class_name.borrow_args(2)
  let held0 = package_context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_intent__set_class_name.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__set_class_name.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_class_name_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setClassName", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Convenience for calling `#setComponent` with an explicit application package name and class name.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setClassName(java.lang.String,%20java.lang.String)>
pub fn Intent::set_class_name_string_string(
  self : Intent,
  package_name : String,
  class_name : String,
) -> Intent {
  let args = m_intent__set_class_name_string_string.borrow_args(2)
  args.set_string(0, package_name)
  args.set_string(1, class_name)
  let value = m_intent__set_class_name_string_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__set_class_name_string_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_clip_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setClipData", b"(Landroid/content/ClipData;)V", false,
)

///|
/// Set a `ClipData` associated with this Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setClipData(android.content.ClipData)>
pub fn[T : IsClipData] Intent::set_clip_data(self : Intent, clip : T?) -> Unit {
  let held0 = match clip {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_clip_data().as_jobject()
  }
  m_intent__set_clip_data.invoke_void_obj(self.0, held0)
}

///|
let m_intent__set_component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setComponent", b"(Landroid/content/ComponentName;)Landroid/content/Intent;",
  false,
)

///|
/// (Usually optional) Explicitly set the component to handle the intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setComponent(android.content.ComponentName)>
pub fn[T : IsComponentName] Intent::set_component(
  self : Intent,
  component : T?,
) -> Intent {
  let held0 = match component {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  let value = m_intent__set_component.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setData", b"(Landroid/net/Uri;)Landroid/content/Intent;",
  false,
)

///|
/// Set the data this intent is operating on.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setData(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Intent::set_data(
  self : Intent,
  data : T?,
) -> Intent {
  let held0 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  let value = m_intent__set_data.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_data_and_normalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setDataAndNormalize", b"(Landroid/net/Uri;)Landroid/content/Intent;",
  false,
)

///|
/// Normalize and set the data this intent is operating on.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setDataAndNormalize(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Intent::set_data_and_normalize(
  self : Intent,
  data : T,
) -> Intent {
  let value = m_intent__set_data_and_normalize.invoke_obj_obj(
    self.0,
    data.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_data_and_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setDataAndType", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// (Usually optional) Set the data for the intent along with an explicit MIME data type.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setDataAndType(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Intent::set_data_and_type(
  self : Intent,
  data : T?,
  type_ : String?,
) -> Intent {
  let args = m_intent__set_data_and_type.borrow_args(2)
  let held0 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, type_)
  let value = m_intent__set_data_and_type.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__set_data_and_type.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_data_and_type_and_normalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setDataAndTypeAndNormalize", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// (Usually optional) Normalize and set both the data Uri and an explicit MIME data type.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setDataAndTypeAndNormalize(android.net.Uri,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Intent::set_data_and_type_and_normalize(
  self : Intent,
  data : T,
  type_ : String?,
) -> Intent {
  let args = m_intent__set_data_and_type_and_normalize.borrow_args(2)
  let held0 = data.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, type_)
  let value = m_intent__set_data_and_type_and_normalize.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__set_data_and_type_and_normalize.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_extras_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setExtrasClassLoader", b"(Ljava/lang/ClassLoader;)V",
  false,
)

///|
/// Sets the ClassLoader that will be used when unmarshalling any Parcelable values from the extras of this Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setExtrasClassLoader(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Intent::set_extras_class_loader(
  self : Intent,
  loader : T?,
) -> Unit {
  let held0 = match loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  m_intent__set_extras_class_loader.invoke_void_obj(self.0, held0)
}

///|
let m_intent__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setFlags", b"(I)Landroid/content/Intent;", false,
)

///|
/// Set special flags controlling how this intent is handled.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setFlags(int)>
pub fn Intent::set_flags(self : Intent, flags : Int32) -> Intent {
  let value = m_intent__set_flags.invoke_obj_i32(self.0, flags)
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setIdentifier", b"(Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Set an identifier for this Intent.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Intent#setIdentifier(java.lang.String)>
pub fn Intent::set_identifier(
  self : Intent,
  identifier : String?,
) -> Intent raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_intent__set_identifier.borrow_args(1)
  args.set_string_opt(0, identifier)
  let value = m_intent__set_identifier.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__set_identifier.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
pub fn Intent::set_identifier_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_intent__set_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setPackage", b"(Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// (Usually optional) Set an explicit application package name that limits the components this Intent will resolve to.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setPackage(java.lang.String)>
pub fn Intent::set_package(self : Intent, package_name : String?) -> Intent {
  let args = m_intent__set_package.borrow_args(1)
  args.set_string_opt(0, package_name)
  let value = m_intent__set_package.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__set_package.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_selector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setSelector", b"(Landroid/content/Intent;)V", false,
)

///|
/// Set a selector for this Intent.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setSelector(android.content.Intent)>
pub fn[T : IsIntent] Intent::set_selector(self : Intent, selector : T?) -> Unit {
  let held0 = match selector {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  m_intent__set_selector.invoke_void_obj(self.0, held0)
}

///|
let m_intent__set_source_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setSourceBounds", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Set the bounds of the sender of this intent, in screen coordinates.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setSourceBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Intent::set_source_bounds(
  self : Intent,
  r : T?,
) -> Unit {
  let held0 = match r {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  m_intent__set_source_bounds.invoke_void_obj(self.0, held0)
}

///|
let m_intent__set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setType", b"(Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Set an explicit MIME data type.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setType(java.lang.String)>
pub fn Intent::set_type(self : Intent, type_ : String?) -> Intent {
  let args = m_intent__set_type.borrow_args(1)
  args.set_string_opt(0, type_)
  let value = m_intent__set_type.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__set_type.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__set_type_and_normalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"setTypeAndNormalize", b"(Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Normalize and set an explicit MIME data type.
/// Docs: <https://developer.android.com/reference/android/content/Intent#setTypeAndNormalize(java.lang.String)>
pub fn Intent::set_type_and_normalize(self : Intent, type_ : String?) -> Intent {
  let args = m_intent__set_type_and_normalize.borrow_args(1)
  args.set_string_opt(0, type_)
  let value = m_intent__set_type_and_normalize.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent__set_type_and_normalize.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Intent::from_jobject(obj)
  }
}

///|
let m_intent__source_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"getSourceBounds", b"()Landroid/graphics/Rect;", false,
)

///|
/// Get the bounds of the sender of this intent, in screen coordinates.
/// Docs: <https://developer.android.com/reference/android/content/Intent#getSourceBounds()>
pub fn Intent::source_bounds(self : Intent) -> @AndroidGraphics.Rect? {
  let value = m_intent__source_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_intent__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#toString()>
pub fn Intent::to_string_(self : Intent) -> String? {
  let value = m_intent__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_intent__to_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"toURI", b"()Ljava/lang/String;", false,
)

///|
/// Call `#toUri` with 0 flags.
/// Docs: <https://developer.android.com/reference/android/content/Intent#toURI()>
pub fn Intent::to_uri(self : Intent) -> String? {
  let value = m_intent__to_uri.invoke_string_0(self.0)
  value
}

///|
let m_intent__to_uri_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"toUri", b"(I)Ljava/lang/String;", false,
)

///|
/// Convert this Intent into a String holding a URI representation of it.
/// Docs: <https://developer.android.com/reference/android/content/Intent#toUri(int)>
pub fn Intent::to_uri_string(self : Intent, flags : Int32) -> String? {
  let value = m_intent__to_uri_string.invoke_string_i32(self.0, flags)
  value
}

///|
let m_intent__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Intent", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Intent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Intent::write_to_parcel(
  self : Intent,
  out : T,
  flags : Int32,
) -> Unit {
  m_intent__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Intent::cast(obj : T) -> Intent? {
  @JniRuntime.cast(obj.as_jobject())
}
