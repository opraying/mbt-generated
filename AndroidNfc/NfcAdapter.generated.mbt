///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter>
/// java: android.nfc.NfcAdapter
pub struct NfcAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NfcAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter with fn from_jobject(obj) {
  NfcAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for NfcAdapter with fn static_class_name() {
  Some(b"android/nfc/NfcAdapter")
}

///|
pub impl Eq for NfcAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NfcAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NfcAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NfcAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NfcAdapter with Eq::{equal, not_equal}

///|
pub extend NfcAdapter with Hash::{hash_combine, hash}

///|
pub extend NfcAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for NfcAdapter with fn to_repr(self) {
  @debug.Repr::opaque_("NfcAdapter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NfcAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsNfcAdapter {
  fn as_nfc_adapter(Self) -> NfcAdapter
}

///|
pub impl IsNfcAdapter for NfcAdapter with fn as_nfc_adapter(self) {
  self
}

///|
pub extend NfcAdapter with IsNfcAdapter::{as_nfc_adapter}

///|
pub impl @JavaLang.IsObject for NfcAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NfcAdapter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#ACTION_ADAPTER_STATE_CHANGED>
pub const NfcAdapter_ACTION_ADAPTER_STATE_CHANGED : String = "android.nfc.action.ADAPTER_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#ACTION_NDEF_DISCOVERED>
pub const NfcAdapter_ACTION_NDEF_DISCOVERED : String = "android.nfc.action.NDEF_DISCOVERED"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#ACTION_PREFERRED_PAYMENT_CHANGED>
pub const NfcAdapter_ACTION_PREFERRED_PAYMENT_CHANGED : String = "android.nfc.action.PREFERRED_PAYMENT_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#ACTION_TAG_DISCOVERED>
pub const NfcAdapter_ACTION_TAG_DISCOVERED : String = "android.nfc.action.TAG_DISCOVERED"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#ACTION_TECH_DISCOVERED>
pub const NfcAdapter_ACTION_TECH_DISCOVERED : String = "android.nfc.action.TECH_DISCOVERED"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#ACTION_TRANSACTION_DETECTED>
pub const NfcAdapter_ACTION_TRANSACTION_DETECTED : String = "android.nfc.action.TRANSACTION_DETECTED"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#EXTRA_ADAPTER_STATE>
pub const NfcAdapter_EXTRA_ADAPTER_STATE : String = "android.nfc.extra.ADAPTER_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#EXTRA_AID>
pub const NfcAdapter_EXTRA_AID : String = "android.nfc.extra.AID"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#EXTRA_DATA>
pub const NfcAdapter_EXTRA_DATA : String = "android.nfc.extra.DATA"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#EXTRA_ID>
pub const NfcAdapter_EXTRA_ID : String = "android.nfc.extra.ID"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#EXTRA_NDEF_MESSAGES>
pub const NfcAdapter_EXTRA_NDEF_MESSAGES : String = "android.nfc.extra.NDEF_MESSAGES"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#EXTRA_PREFERRED_PAYMENT_CHANGED_REASON>
pub const NfcAdapter_EXTRA_PREFERRED_PAYMENT_CHANGED_REASON : String = "android.nfc.extra.PREFERRED_PAYMENT_CHANGED_REASON"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#EXTRA_READER_PRESENCE_CHECK_DELAY>
pub const NfcAdapter_EXTRA_READER_PRESENCE_CHECK_DELAY : String = "presence"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#EXTRA_SECURE_ELEMENT_NAME>
pub const NfcAdapter_EXTRA_SECURE_ELEMENT_NAME : String = "android.nfc.extra.SECURE_ELEMENT_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#EXTRA_TAG>
pub const NfcAdapter_EXTRA_TAG : String = "android.nfc.extra.TAG"

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_LISTEN_DISABLE>
pub const NfcAdapter_FLAG_LISTEN_DISABLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_LISTEN_KEEP>
pub const NfcAdapter_FLAG_LISTEN_KEEP : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_LISTEN_NFC_PASSIVE_A>
pub const NfcAdapter_FLAG_LISTEN_NFC_PASSIVE_A : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_LISTEN_NFC_PASSIVE_B>
pub const NfcAdapter_FLAG_LISTEN_NFC_PASSIVE_B : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_LISTEN_NFC_PASSIVE_F>
pub const NfcAdapter_FLAG_LISTEN_NFC_PASSIVE_F : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_READER_DISABLE>
pub const NfcAdapter_FLAG_READER_DISABLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_READER_KEEP>
pub const NfcAdapter_FLAG_READER_KEEP : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_READER_NFC_A>
pub const NfcAdapter_FLAG_READER_NFC_A : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_READER_NFC_B>
pub const NfcAdapter_FLAG_READER_NFC_B : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_READER_NFC_BARCODE>
pub const NfcAdapter_FLAG_READER_NFC_BARCODE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_READER_NFC_F>
pub const NfcAdapter_FLAG_READER_NFC_F : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_READER_NFC_V>
pub const NfcAdapter_FLAG_READER_NFC_V : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_READER_NO_PLATFORM_SOUNDS>
pub const NfcAdapter_FLAG_READER_NO_PLATFORM_SOUNDS : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#FLAG_READER_SKIP_NDEF_CHECK>
pub const NfcAdapter_FLAG_READER_SKIP_NDEF_CHECK : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#PREFERRED_PAYMENT_CHANGED>
pub const NfcAdapter_PREFERRED_PAYMENT_CHANGED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#PREFERRED_PAYMENT_LOADED>
pub const NfcAdapter_PREFERRED_PAYMENT_LOADED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#PREFERRED_PAYMENT_UPDATED>
pub const NfcAdapter_PREFERRED_PAYMENT_UPDATED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#STATE_OFF>
pub const NfcAdapter_STATE_OFF : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#STATE_ON>
pub const NfcAdapter_STATE_ON : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#STATE_TURNING_OFF>
pub const NfcAdapter_STATE_TURNING_OFF : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#STATE_TURNING_ON>
pub const NfcAdapter_STATE_TURNING_ON : Int32 = 2

///|
let m_nfc_adapter__disable_foreground_dispatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"disableForegroundDispatch", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#disableForegroundDispatch(android.app.Activity)>
pub fn NfcAdapter::disable_foreground_dispatch(
  self : NfcAdapter,
  activity : @JniRuntime.JObject,
) -> Unit {
  m_nfc_adapter__disable_foreground_dispatch.invoke_void_obj(
    self.0,
    activity.as_jobject(),
  )
}

///|
let m_nfc_adapter__disable_reader_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"disableReaderMode", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#disableReaderMode(android.app.Activity)>
pub fn NfcAdapter::disable_reader_mode(
  self : NfcAdapter,
  activity : @JniRuntime.JObject,
) -> Unit {
  m_nfc_adapter__disable_reader_mode.invoke_void_obj(
    self.0,
    activity.as_jobject(),
  )
}

///|
let m_nfc_adapter__enable_foreground_dispatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"enableForegroundDispatch", b"(Landroid/app/Activity;Landroid/app/PendingIntent;[Landroid/content/IntentFilter;[[Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#enableForegroundDispatch(android.app.Activity,%20android.app.PendingIntent,%20android.content.IntentFilter[],%20java.lang.String[][])>
pub fn NfcAdapter::enable_foreground_dispatch(
  self : NfcAdapter,
  activity : @JniRuntime.JObject,
  intent : @JniRuntime.JObject,
  filters : @JniRuntime.JObjectArray[@AndroidContent.IntentFilter],
  tech_lists : @JniRuntime.JObjectArray[
    @JniRuntime.JObjectArray[@JavaLang.JString],
  ],
) -> Unit {
  let args = m_nfc_adapter__enable_foreground_dispatch.borrow_args(4)
  let held0 = activity.as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_jobject()
  args.set_obj(1, held1)
  let held2 = filters.as_jobject()
  args.set_obj(2, held2)
  let held3 = tech_lists.as_jobject()
  args.set_obj(3, held3)
  m_nfc_adapter__enable_foreground_dispatch.invoke_void(self.0, args)
  m_nfc_adapter__enable_foreground_dispatch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_nfc_adapter__enable_reader_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"enableReaderMode", b"(Landroid/app/Activity;Landroid/nfc/NfcAdapter$ReaderCallback;ILandroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#enableReaderMode(android.app.Activity,%20android.nfc.NfcAdapter.ReaderCallback,%20int,%20android.os.Bundle)>
pub fn[T1 : IsNfcAdapter_ReaderCallback, T3 : @AndroidOs.IsBundle] NfcAdapter::enable_reader_mode(
  self : NfcAdapter,
  activity : @JniRuntime.JObject,
  callback : T1,
  flags : Int32,
  extras : T3,
) -> Unit {
  let args = m_nfc_adapter__enable_reader_mode.borrow_args(4)
  let held0 = activity.as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_nfc_adapter_reader_callback().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let held3 = extras.as_bundle().as_jobject()
  args.set_obj(3, held3)
  m_nfc_adapter__enable_reader_mode.invoke_void(self.0, args)
  m_nfc_adapter__enable_reader_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_nfc_adapter__get_default_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"getDefaultAdapter", b"(Landroid/content/Context;)Landroid/nfc/NfcAdapter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#getDefaultAdapter(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] NfcAdapter::get_default_adapter(
  context : T,
) -> NfcAdapter? {
  let value = m_nfc_adapter__get_default_adapter.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NfcAdapter::from_jobject(obj))
  }
}

///|
let m_nfc_adapter__ignore : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"ignore", b"(Landroid/nfc/Tag;ILandroid/nfc/NfcAdapter$OnTagRemovedListener;Landroid/os/Handler;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#ignore(android.nfc.Tag,%20int,%20android.nfc.NfcAdapter.OnTagRemovedListener,%20android.os.Handler)>
pub fn[
  T0 : IsTag,
  T2 : IsNfcAdapter_OnTagRemovedListener,
  T3 : @AndroidOs.IsHandler,
] NfcAdapter::ignore(
  self : NfcAdapter,
  tag : T0,
  debounce_ms : Int32,
  tag_removed_listener : T2,
  handler : T3,
) -> Bool {
  let args = m_nfc_adapter__ignore.borrow_args(4)
  let held0 = tag.as_tag().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, debounce_ms)
  let held2 = tag_removed_listener
    .as_nfc_adapter_on_tag_removed_listener()
    .as_jobject()
  args.set_obj(2, held2)
  let held3 = handler.as_handler().as_jobject()
  args.set_obj(3, held3)
  let value = m_nfc_adapter__ignore.invoke_bool(self.0, args)
  m_nfc_adapter__ignore.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_nfc_adapter__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#isEnabled()>
pub fn NfcAdapter::is_enabled(self : NfcAdapter) -> Bool {
  let value = m_nfc_adapter__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_nfc_adapter__is_observe_mode_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"isObserveModeEnabled", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#isObserveModeEnabled()>
pub fn NfcAdapter::is_observe_mode_enabled(
  self : NfcAdapter,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_nfc_adapter__is_observe_mode_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn NfcAdapter::is_observe_mode_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_nfc_adapter__is_observe_mode_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"isObserveModeSupported", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#isObserveModeSupported()>
pub fn NfcAdapter::is_observe_mode_supported(
  self : NfcAdapter,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_nfc_adapter__is_observe_mode_supported.invoke_bool_0(self.0)
  value
}

///|
pub fn NfcAdapter::is_observe_mode_supported_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_nfc_adapter__is_reader_option_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"isReaderOptionEnabled", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#isReaderOptionEnabled()>
pub fn NfcAdapter::is_reader_option_enabled(
  self : NfcAdapter,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_nfc_adapter__is_reader_option_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn NfcAdapter::is_reader_option_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_nfc_adapter__is_reader_option_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"isReaderOptionSupported", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#isReaderOptionSupported()>
pub fn NfcAdapter::is_reader_option_supported(
  self : NfcAdapter,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_nfc_adapter__is_reader_option_supported.invoke_bool_0(self.0)
  value
}

///|
pub fn NfcAdapter::is_reader_option_supported_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_nfc_adapter__is_secure_nfc_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"isSecureNfcEnabled", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#isSecureNfcEnabled()>
pub fn NfcAdapter::is_secure_nfc_enabled(
  self : NfcAdapter,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_nfc_adapter__is_secure_nfc_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn NfcAdapter::is_secure_nfc_enabled_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_nfc_adapter__is_secure_nfc_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"isSecureNfcSupported", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#isSecureNfcSupported()>
pub fn NfcAdapter::is_secure_nfc_supported(
  self : NfcAdapter,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_nfc_adapter__is_secure_nfc_supported.invoke_bool_0(self.0)
  value
}

///|
pub fn NfcAdapter::is_secure_nfc_supported_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_nfc_adapter__nfc_antenna_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"getNfcAntennaInfo", b"()Landroid/nfc/NfcAntennaInfo;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#getNfcAntennaInfo()>
pub fn NfcAdapter::nfc_antenna_info(
  self : NfcAdapter,
) -> NfcAntennaInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_nfc_adapter__nfc_antenna_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NfcAntennaInfo::from_jobject(obj))
  }
}

///|
pub fn NfcAdapter::nfc_antenna_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nfc_adapter__reset_discovery_technology : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"resetDiscoveryTechnology", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#resetDiscoveryTechnology(android.app.Activity)>
pub fn NfcAdapter::reset_discovery_technology(
  self : NfcAdapter,
  activity : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_nfc_adapter__reset_discovery_technology.invoke_void_obj(
    self.0,
    activity.as_jobject(),
  )
}

///|
pub fn NfcAdapter::reset_discovery_technology_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_nfc_adapter__set_discovery_technology : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"setDiscoveryTechnology", b"(Landroid/app/Activity;II)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#setDiscoveryTechnology(android.app.Activity,%20int,%20int)>
pub fn NfcAdapter::set_discovery_technology(
  self : NfcAdapter,
  activity : @JniRuntime.JObject,
  poll_technology : Int32,
  listen_technology : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_nfc_adapter__set_discovery_technology.invoke_void_obj_i32_i32(
    self.0,
    activity.as_jobject(),
    poll_technology,
    listen_technology,
  )
}

///|
pub fn NfcAdapter::set_discovery_technology_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_nfc_adapter__set_observe_mode_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/NfcAdapter", b"setObserveModeEnabled", b"(Z)Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/nfc/NfcAdapter#setObserveModeEnabled(boolean)>
pub fn NfcAdapter::set_observe_mode_enabled(
  self : NfcAdapter,
  enabled : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_nfc_adapter__set_observe_mode_enabled.borrow_args(1)
  args.set_bool(0, enabled)
  let value = m_nfc_adapter__set_observe_mode_enabled.invoke_bool(self.0, args)
  m_nfc_adapter__set_observe_mode_enabled.release_args()
  value
}

///|
pub fn NfcAdapter::set_observe_mode_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] NfcAdapter::cast(obj : T) -> NfcAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}
