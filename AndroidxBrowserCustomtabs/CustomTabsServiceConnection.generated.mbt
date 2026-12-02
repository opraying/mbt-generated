/// Abstract `ServiceConnection` to use while binding to a `CustomTabsService`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsServiceConnection>
/// java: androidx.browser.customtabs.CustomTabsServiceConnection
pub struct CustomTabsServiceConnection(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for CustomTabsServiceConnection with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for CustomTabsServiceConnection with from_jobject(obj) {
  CustomTabsServiceConnection(obj)
}

pub impl @JniRuntime.JavaObject for CustomTabsServiceConnection with static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsServiceConnection")
}

pub impl Eq for CustomTabsServiceConnection with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for CustomTabsServiceConnection with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for CustomTabsServiceConnection with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CustomTabsServiceConnection with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CustomTabsServiceConnection with Eq::{equal, not_equal}

pub extend CustomTabsServiceConnection with Hash::{hash_combine, hash}

pub extend CustomTabsServiceConnection with Show::{output, to_string}

pub impl @debug.Debug for CustomTabsServiceConnection with to_repr(self) {
  @debug.Repr::opaque_("CustomTabsServiceConnection", @debug.Repr::literal(self.0.to_string()))
}

pub extend CustomTabsServiceConnection with @debug.Debug::{to_repr}

pub(open) trait IsCustomTabsServiceConnection {
  as_custom_tabs_service_connection(Self) -> CustomTabsServiceConnection
}

pub impl IsCustomTabsServiceConnection for CustomTabsServiceConnection with as_custom_tabs_service_connection(self) {
  self
}

pub extend CustomTabsServiceConnection with IsCustomTabsServiceConnection::{as_custom_tabs_service_connection}

pub impl @AndroidContent.IsServiceConnection for CustomTabsServiceConnection with as_service_connection(self) {
  @AndroidContent.ServiceConnection::from_jobject(self.0)
}

pub extend CustomTabsServiceConnection with @AndroidContent.IsServiceConnection::{as_service_connection}

pub impl @JavaLang.IsObject for CustomTabsServiceConnection with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend CustomTabsServiceConnection with @JavaLang.IsObject::{as_object}

let m_custom_tabs_service_connection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/browser/customtabs/CustomTabsServiceConnection", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsServiceConnection#CustomTabsServiceConnection()>
pub fn CustomTabsServiceConnection::new() -> CustomTabsServiceConnection {
  let made = m_custom_tabs_service_connection__new.invoke_new_0()
  match made {
    Some(obj) => CustomTabsServiceConnection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CustomTabsServiceConnection::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_custom_tabs_service_connection__on_custom_tabs_service_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/browser/customtabs/CustomTabsServiceConnection", b"onCustomTabsServiceConnected", b"(Landroid/content/ComponentName;Landroidx/browser/customtabs/CustomTabsClient;)V", false)
/// Called when a connection to the `CustomTabsService` has been established.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsServiceConnection#onCustomTabsServiceConnected(android.content.ComponentName,%20androidx.browser.customtabs.CustomTabsClient)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : IsCustomTabsClient] CustomTabsServiceConnection::on_custom_tabs_service_connected(self : CustomTabsServiceConnection, name : T0, client : T1) -> Unit {
  let args = m_custom_tabs_service_connection__on_custom_tabs_service_connected.borrow_args(2)
  let held0 = name.as_component_name().as_jobject()
  args.set_obj(0, held0)
  let held1 = client.as_custom_tabs_client().as_jobject()
  args.set_obj(1, held1)
  m_custom_tabs_service_connection__on_custom_tabs_service_connected.invoke_void(self.0, args)
  m_custom_tabs_service_connection__on_custom_tabs_service_connected.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_custom_tabs_service_connection__on_service_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/browser/customtabs/CustomTabsServiceConnection", b"onServiceConnected", b"(Landroid/content/ComponentName;Landroid/os/IBinder;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsServiceConnection#onServiceConnected(android.content.ComponentName,%20android.os.IBinder)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : @AndroidOs.IsIBinder] CustomTabsServiceConnection::on_service_connected(self : CustomTabsServiceConnection, name : T0, service : T1) -> Unit {
  let args = m_custom_tabs_service_connection__on_service_connected.borrow_args(2)
  let held0 = name.as_component_name().as_jobject()
  args.set_obj(0, held0)
  let held1 = service.as_i_binder().as_jobject()
  args.set_obj(1, held1)
  m_custom_tabs_service_connection__on_service_connected.invoke_void(self.0, args)
  m_custom_tabs_service_connection__on_service_connected.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] CustomTabsServiceConnection::cast(obj : T) -> CustomTabsServiceConnection? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Called when a connection to the Service has been lost.
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onServiceDisconnected(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] CustomTabsServiceConnection::on_service_disconnected(self : CustomTabsServiceConnection, name : T) -> Unit {
  self.as_service_connection().on_service_disconnected(name)
}

/// Called when the binding to this connection is dead.
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onBindingDied(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] CustomTabsServiceConnection::on_binding_died(self : CustomTabsServiceConnection, name : T) -> Unit {
  self.as_service_connection().on_binding_died(name)
}

/// Called when the service being bound has returned `null` from its `android.app.Service#onBind(Intent) onBind()` method.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onNullBinding(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] CustomTabsServiceConnection::on_null_binding(self : CustomTabsServiceConnection, name : T) -> Unit raise @JniRuntime.JniError {
  self.as_service_connection().on_null_binding(name)
}

