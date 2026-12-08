///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder>
/// java: android.bluetooth.le.AdvertisingSetParameters$Builder
pub struct AdvertisingSetParameters_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdvertisingSetParameters_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdvertisingSetParameters_Builder with fn from_jobject(
  obj,
) {
  AdvertisingSetParameters_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdvertisingSetParameters_Builder with fn static_class_name() {
  Some(b"android/bluetooth/le/AdvertisingSetParameters$Builder")
}

///|
pub impl Eq for AdvertisingSetParameters_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdvertisingSetParameters_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdvertisingSetParameters_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdvertisingSetParameters_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdvertisingSetParameters_Builder with Eq::{equal, not_equal}

///|
pub extend AdvertisingSetParameters_Builder with Hash::{hash_combine, hash}

///|
pub extend AdvertisingSetParameters_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AdvertisingSetParameters_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdvertisingSetParameters_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdvertisingSetParameters_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdvertisingSetParameters_Builder {
  fn as_advertising_set_parameters_builder(Self) -> AdvertisingSetParameters_Builder
}

///|
pub impl IsAdvertisingSetParameters_Builder for AdvertisingSetParameters_Builder with fn as_advertising_set_parameters_builder(
  self,
) {
  self
}

///|
pub extend AdvertisingSetParameters_Builder with IsAdvertisingSetParameters_Builder::{
  as_advertising_set_parameters_builder,
}

///|
pub impl @JavaLang.IsObject for AdvertisingSetParameters_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdvertisingSetParameters_Builder with @JavaLang.IsObject::{as_object}

///|
let m_advertising_set_parameters_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"build", b"()Landroid/bluetooth/le/AdvertisingSetParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#build()>
pub fn AdvertisingSetParameters_Builder::build(
  self : AdvertisingSetParameters_Builder,
) -> AdvertisingSetParameters? {
  let value = m_advertising_set_parameters_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AdvertisingSetParameters::from_jobject(obj))
  }
}

///|
let m_advertising_set_parameters_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#Builder()>
pub fn AdvertisingSetParameters_Builder::new() -> AdvertisingSetParameters_Builder {
  let made = m_advertising_set_parameters_builder__new.invoke_new_0()
  match made {
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_advertising_set_parameters_builder__set_anonymous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"setAnonymous", b"(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#setAnonymous(boolean)>
pub fn AdvertisingSetParameters_Builder::set_anonymous(
  self : AdvertisingSetParameters_Builder,
  is_anonymous : Bool,
) -> AdvertisingSetParameters_Builder {
  let args = m_advertising_set_parameters_builder__set_anonymous.borrow_args(1)
  args.set_bool(0, is_anonymous)
  let value = m_advertising_set_parameters_builder__set_anonymous.invoke_obj(
    self.0,
    args,
  )
  m_advertising_set_parameters_builder__set_anonymous.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
  }
}

///|
let m_advertising_set_parameters_builder__set_connectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"setConnectable", b"(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#setConnectable(boolean)>
pub fn AdvertisingSetParameters_Builder::set_connectable(
  self : AdvertisingSetParameters_Builder,
  connectable : Bool,
) -> AdvertisingSetParameters_Builder {
  let args = m_advertising_set_parameters_builder__set_connectable.borrow_args(
    1,
  )
  args.set_bool(0, connectable)
  let value = m_advertising_set_parameters_builder__set_connectable.invoke_obj(
    self.0,
    args,
  )
  m_advertising_set_parameters_builder__set_connectable.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
  }
}

///|
let m_advertising_set_parameters_builder__set_discoverable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"setDiscoverable", b"(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#setDiscoverable(boolean)>
pub fn AdvertisingSetParameters_Builder::set_discoverable(
  self : AdvertisingSetParameters_Builder,
  discoverable : Bool,
) -> AdvertisingSetParameters_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_advertising_set_parameters_builder__set_discoverable.borrow_args(
    1,
  )
  args.set_bool(0, discoverable)
  let value = m_advertising_set_parameters_builder__set_discoverable.invoke_obj(
    self.0,
    args,
  )
  m_advertising_set_parameters_builder__set_discoverable.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
  }
}

///|
pub fn AdvertisingSetParameters_Builder::set_discoverable_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_advertising_set_parameters_builder__set_include_tx_power : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"setIncludeTxPower",
  b"(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#setIncludeTxPower(boolean)>
pub fn AdvertisingSetParameters_Builder::set_include_tx_power(
  self : AdvertisingSetParameters_Builder,
  include_tx_power : Bool,
) -> AdvertisingSetParameters_Builder {
  let args = m_advertising_set_parameters_builder__set_include_tx_power.borrow_args(
    1,
  )
  args.set_bool(0, include_tx_power)
  let value = m_advertising_set_parameters_builder__set_include_tx_power.invoke_obj(
    self.0,
    args,
  )
  m_advertising_set_parameters_builder__set_include_tx_power.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
  }
}

///|
let m_advertising_set_parameters_builder__set_interval : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"setInterval", b"(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#setInterval(int)>
pub fn AdvertisingSetParameters_Builder::set_interval(
  self : AdvertisingSetParameters_Builder,
  interval : Int32,
) -> AdvertisingSetParameters_Builder {
  let value = m_advertising_set_parameters_builder__set_interval.invoke_obj_i32(
    self.0,
    interval,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
  }
}

///|
let m_advertising_set_parameters_builder__set_legacy_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"setLegacyMode", b"(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#setLegacyMode(boolean)>
pub fn AdvertisingSetParameters_Builder::set_legacy_mode(
  self : AdvertisingSetParameters_Builder,
  is_legacy : Bool,
) -> AdvertisingSetParameters_Builder {
  let args = m_advertising_set_parameters_builder__set_legacy_mode.borrow_args(
    1,
  )
  args.set_bool(0, is_legacy)
  let value = m_advertising_set_parameters_builder__set_legacy_mode.invoke_obj(
    self.0,
    args,
  )
  m_advertising_set_parameters_builder__set_legacy_mode.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
  }
}

///|
let m_advertising_set_parameters_builder__set_primary_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"setPrimaryPhy", b"(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#setPrimaryPhy(int)>
pub fn AdvertisingSetParameters_Builder::set_primary_phy(
  self : AdvertisingSetParameters_Builder,
  primary_phy : Int32,
) -> AdvertisingSetParameters_Builder {
  let value = m_advertising_set_parameters_builder__set_primary_phy.invoke_obj_i32(
    self.0,
    primary_phy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
  }
}

///|
let m_advertising_set_parameters_builder__set_scannable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"setScannable", b"(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#setScannable(boolean)>
pub fn AdvertisingSetParameters_Builder::set_scannable(
  self : AdvertisingSetParameters_Builder,
  scannable : Bool,
) -> AdvertisingSetParameters_Builder {
  let args = m_advertising_set_parameters_builder__set_scannable.borrow_args(1)
  args.set_bool(0, scannable)
  let value = m_advertising_set_parameters_builder__set_scannable.invoke_obj(
    self.0,
    args,
  )
  m_advertising_set_parameters_builder__set_scannable.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
  }
}

///|
let m_advertising_set_parameters_builder__set_secondary_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"setSecondaryPhy", b"(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#setSecondaryPhy(int)>
pub fn AdvertisingSetParameters_Builder::set_secondary_phy(
  self : AdvertisingSetParameters_Builder,
  secondary_phy : Int32,
) -> AdvertisingSetParameters_Builder {
  let value = m_advertising_set_parameters_builder__set_secondary_phy.invoke_obj_i32(
    self.0,
    secondary_phy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
  }
}

///|
let m_advertising_set_parameters_builder__set_tx_power_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters$Builder", b"setTxPowerLevel", b"(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters.Builder#setTxPowerLevel(int)>
pub fn AdvertisingSetParameters_Builder::set_tx_power_level(
  self : AdvertisingSetParameters_Builder,
  tx_power_level : Int32,
) -> AdvertisingSetParameters_Builder {
  let value = m_advertising_set_parameters_builder__set_tx_power_level.invoke_obj_i32(
    self.0,
    tx_power_level,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AdvertisingSetParameters_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AdvertisingSetParameters_Builder::cast(
  obj : T,
) -> AdvertisingSetParameters_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
