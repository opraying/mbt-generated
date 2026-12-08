///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters.Builder>
/// java: android.bluetooth.le.PeriodicAdvertisingParameters$Builder
pub struct PeriodicAdvertisingParameters_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PeriodicAdvertisingParameters_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PeriodicAdvertisingParameters_Builder with fn from_jobject(
  obj,
) {
  PeriodicAdvertisingParameters_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PeriodicAdvertisingParameters_Builder with fn static_class_name() {
  Some(b"android/bluetooth/le/PeriodicAdvertisingParameters$Builder")
}

///|
pub impl Eq for PeriodicAdvertisingParameters_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PeriodicAdvertisingParameters_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PeriodicAdvertisingParameters_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PeriodicAdvertisingParameters_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PeriodicAdvertisingParameters_Builder with Eq::{equal, not_equal}

///|
pub extend PeriodicAdvertisingParameters_Builder with Hash::{hash_combine, hash}

///|
pub extend PeriodicAdvertisingParameters_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PeriodicAdvertisingParameters_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PeriodicAdvertisingParameters_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PeriodicAdvertisingParameters_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPeriodicAdvertisingParameters_Builder {
  fn as_periodic_advertising_parameters_builder(Self) -> PeriodicAdvertisingParameters_Builder
}

///|
pub impl IsPeriodicAdvertisingParameters_Builder for PeriodicAdvertisingParameters_Builder with fn as_periodic_advertising_parameters_builder(
  self,
) {
  self
}

///|
pub extend PeriodicAdvertisingParameters_Builder with IsPeriodicAdvertisingParameters_Builder::{
  as_periodic_advertising_parameters_builder,
}

///|
pub impl @JavaLang.IsObject for PeriodicAdvertisingParameters_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PeriodicAdvertisingParameters_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_periodic_advertising_parameters_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/PeriodicAdvertisingParameters$Builder", b"build", b"()Landroid/bluetooth/le/PeriodicAdvertisingParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters.Builder#build()>
pub fn PeriodicAdvertisingParameters_Builder::build(
  self : PeriodicAdvertisingParameters_Builder,
) -> PeriodicAdvertisingParameters? {
  let value = m_periodic_advertising_parameters_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(PeriodicAdvertisingParameters::from_jobject(obj))
  }
}

///|
let m_periodic_advertising_parameters_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/PeriodicAdvertisingParameters$Builder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters.Builder#Builder()>
pub fn PeriodicAdvertisingParameters_Builder::new() -> PeriodicAdvertisingParameters_Builder {
  let made = m_periodic_advertising_parameters_builder__new.invoke_new_0()
  match made {
    Some(obj) => PeriodicAdvertisingParameters_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicAdvertisingParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_periodic_advertising_parameters_builder__set_include_tx_power : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/PeriodicAdvertisingParameters$Builder", b"setIncludeTxPower",
  b"(Z)Landroid/bluetooth/le/PeriodicAdvertisingParameters$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters.Builder#setIncludeTxPower(boolean)>
pub fn PeriodicAdvertisingParameters_Builder::set_include_tx_power(
  self : PeriodicAdvertisingParameters_Builder,
  include_tx_power : Bool,
) -> PeriodicAdvertisingParameters_Builder {
  let args = m_periodic_advertising_parameters_builder__set_include_tx_power.borrow_args(
    1,
  )
  args.set_bool(0, include_tx_power)
  let value = m_periodic_advertising_parameters_builder__set_include_tx_power.invoke_obj(
    self.0,
    args,
  )
  m_periodic_advertising_parameters_builder__set_include_tx_power.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PeriodicAdvertisingParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PeriodicAdvertisingParameters_Builder::from_jobject(obj)
  }
}

///|
let m_periodic_advertising_parameters_builder__set_interval : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/PeriodicAdvertisingParameters$Builder", b"setInterval",
  b"(I)Landroid/bluetooth/le/PeriodicAdvertisingParameters$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters.Builder#setInterval(int)>
pub fn PeriodicAdvertisingParameters_Builder::set_interval(
  self : PeriodicAdvertisingParameters_Builder,
  interval : Int32,
) -> PeriodicAdvertisingParameters_Builder {
  let value = m_periodic_advertising_parameters_builder__set_interval.invoke_obj_i32(
    self.0,
    interval,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PeriodicAdvertisingParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PeriodicAdvertisingParameters_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PeriodicAdvertisingParameters_Builder::cast(
  obj : T,
) -> PeriodicAdvertisingParameters_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
