///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings.Builder>
/// java: android.bluetooth.le.AdvertiseSettings$Builder
pub struct AdvertiseSettings_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdvertiseSettings_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdvertiseSettings_Builder with fn from_jobject(
  obj,
) {
  AdvertiseSettings_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdvertiseSettings_Builder with fn static_class_name() {
  Some(b"android/bluetooth/le/AdvertiseSettings$Builder")
}

///|
pub impl Eq for AdvertiseSettings_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdvertiseSettings_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdvertiseSettings_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdvertiseSettings_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdvertiseSettings_Builder with Eq::{equal, not_equal}

///|
pub extend AdvertiseSettings_Builder with Hash::{hash_combine, hash}

///|
pub extend AdvertiseSettings_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AdvertiseSettings_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdvertiseSettings_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdvertiseSettings_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdvertiseSettings_Builder {
  fn as_advertise_settings_builder(Self) -> AdvertiseSettings_Builder
}

///|
pub impl IsAdvertiseSettings_Builder for AdvertiseSettings_Builder with fn as_advertise_settings_builder(
  self,
) {
  self
}

///|
pub extend AdvertiseSettings_Builder with IsAdvertiseSettings_Builder::{
  as_advertise_settings_builder,
}

///|
pub impl @JavaLang.IsObject for AdvertiseSettings_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdvertiseSettings_Builder with @JavaLang.IsObject::{as_object}

///|
let m_advertise_settings_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings$Builder", b"build", b"()Landroid/bluetooth/le/AdvertiseSettings;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings.Builder#build()>
pub fn AdvertiseSettings_Builder::build(
  self : AdvertiseSettings_Builder,
) -> AdvertiseSettings? {
  let value = m_advertise_settings_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AdvertiseSettings::from_jobject(obj))
  }
}

///|
let m_advertise_settings_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings.Builder#Builder()>
pub fn AdvertiseSettings_Builder::new() -> AdvertiseSettings_Builder {
  let made = m_advertise_settings_builder__new.invoke_new_0()
  match made {
    Some(obj) => AdvertiseSettings_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AdvertiseSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_advertise_settings_builder__set_advertise_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings$Builder", b"setAdvertiseMode", b"(I)Landroid/bluetooth/le/AdvertiseSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings.Builder#setAdvertiseMode(int)>
pub fn AdvertiseSettings_Builder::set_advertise_mode(
  self : AdvertiseSettings_Builder,
  advertise_mode : Int32,
) -> AdvertiseSettings_Builder {
  let value = m_advertise_settings_builder__set_advertise_mode.invoke_obj_i32(
    self.0,
    advertise_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseSettings_Builder::from_jobject(obj)
  }
}

///|
let m_advertise_settings_builder__set_connectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings$Builder", b"setConnectable", b"(Z)Landroid/bluetooth/le/AdvertiseSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings.Builder#setConnectable(boolean)>
pub fn AdvertiseSettings_Builder::set_connectable(
  self : AdvertiseSettings_Builder,
  connectable : Bool,
) -> AdvertiseSettings_Builder {
  let args = m_advertise_settings_builder__set_connectable.borrow_args(1)
  args.set_bool(0, connectable)
  let value = m_advertise_settings_builder__set_connectable.invoke_obj(
    self.0,
    args,
  )
  m_advertise_settings_builder__set_connectable.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseSettings_Builder::from_jobject(obj)
  }
}

///|
let m_advertise_settings_builder__set_discoverable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings$Builder", b"setDiscoverable", b"(Z)Landroid/bluetooth/le/AdvertiseSettings$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings.Builder#setDiscoverable(boolean)>
pub fn AdvertiseSettings_Builder::set_discoverable(
  self : AdvertiseSettings_Builder,
  discoverable : Bool,
) -> AdvertiseSettings_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_advertise_settings_builder__set_discoverable.borrow_args(1)
  args.set_bool(0, discoverable)
  let value = m_advertise_settings_builder__set_discoverable.invoke_obj(
    self.0,
    args,
  )
  m_advertise_settings_builder__set_discoverable.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseSettings_Builder::from_jobject(obj)
  }
}

///|
pub fn AdvertiseSettings_Builder::set_discoverable_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_advertise_settings_builder__set_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings$Builder", b"setTimeout", b"(I)Landroid/bluetooth/le/AdvertiseSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings.Builder#setTimeout(int)>
pub fn AdvertiseSettings_Builder::set_timeout(
  self : AdvertiseSettings_Builder,
  timeout_millis : Int32,
) -> AdvertiseSettings_Builder {
  let value = m_advertise_settings_builder__set_timeout.invoke_obj_i32(
    self.0,
    timeout_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseSettings_Builder::from_jobject(obj)
  }
}

///|
let m_advertise_settings_builder__set_tx_power_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings$Builder", b"setTxPowerLevel", b"(I)Landroid/bluetooth/le/AdvertiseSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings.Builder#setTxPowerLevel(int)>
pub fn AdvertiseSettings_Builder::set_tx_power_level(
  self : AdvertiseSettings_Builder,
  tx_power_level : Int32,
) -> AdvertiseSettings_Builder {
  let value = m_advertise_settings_builder__set_tx_power_level.invoke_obj_i32(
    self.0,
    tx_power_level,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertiseSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertiseSettings_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AdvertiseSettings_Builder::cast(
  obj : T,
) -> AdvertiseSettings_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
