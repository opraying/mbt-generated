/// A PowerMonitor represents either an ODPM rail (on-device power rail monitor) or a modeled energy consumer.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitor>
/// java: android.os.PowerMonitor
pub struct PowerMonitor(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for PowerMonitor with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for PowerMonitor with from_jobject(obj) {
  PowerMonitor(obj)
}

pub impl @JniRuntime.JavaObject for PowerMonitor with static_class_name() {
  Some(b"android/os/PowerMonitor")
}

pub impl Eq for PowerMonitor with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for PowerMonitor with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for PowerMonitor with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend PowerMonitor with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend PowerMonitor with Eq::{equal, not_equal}

pub extend PowerMonitor with Hash::{hash_combine, hash}

pub extend PowerMonitor with Show::{output, to_string}

pub impl @debug.Debug for PowerMonitor with to_repr(self) {
  @debug.Repr::opaque_("PowerMonitor", @debug.Repr::literal(self.0.to_string()))
}

pub extend PowerMonitor with @debug.Debug::{to_repr}

pub(open) trait IsPowerMonitor {
  as_power_monitor(Self) -> PowerMonitor
}

pub impl IsPowerMonitor for PowerMonitor with as_power_monitor(self) {
  self
}

pub extend PowerMonitor with IsPowerMonitor::{as_power_monitor}

pub impl IsParcelable for PowerMonitor with as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

pub extend PowerMonitor with IsParcelable::{as_parcelable}

pub impl @JavaLang.IsObject for PowerMonitor with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend PowerMonitor with @JavaLang.IsObject::{as_object}

let f_power_monitor__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/os/PowerMonitor", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/PowerMonitor;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitor#CREATOR>
pub fn PowerMonitor::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_power_monitor__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

pub fn PowerMonitor::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

/// Docs: <https://developer.android.com/reference/android/os/PowerMonitor#POWER_MONITOR_TYPE_CONSUMER>
pub const PowerMonitor_POWER_MONITOR_TYPE_CONSUMER : Int = 0

/// Docs: <https://developer.android.com/reference/android/os/PowerMonitor#POWER_MONITOR_TYPE_MEASUREMENT>
pub const PowerMonitor_POWER_MONITOR_TYPE_MEASUREMENT : Int = 1

let m_power_monitor__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PowerMonitor", b"describeContents", b"()I", false)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitor#describeContents()>
pub fn PowerMonitor::describe_contents(self : PowerMonitor) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_power_monitor__describe_contents.invoke_i32_0(self.0)
  value
}
pub fn PowerMonitor::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_power_monitor__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PowerMonitor", b"getType", b"()I", false)
/// Returns the type of the power monitor.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitor#getType()>
pub fn PowerMonitor::get_type(self : PowerMonitor) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_power_monitor__get_type.invoke_i32_0(self.0)
  value
}
pub fn PowerMonitor::get_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_power_monitor__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PowerMonitor", b"getName", b"()Ljava/lang/String;", false)
/// Returns the name of the power monitor, either a power rail or an energy consumer.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitor#getName()>
pub fn PowerMonitor::name(self : PowerMonitor) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_power_monitor__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}
pub fn PowerMonitor::name_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_power_monitor__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/os/PowerMonitor", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitor#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] PowerMonitor::write_to_parcel(self : PowerMonitor, dest : T, flags : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_power_monitor__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_power_monitor__write_to_parcel.invoke_void(self.0, args)
  m_power_monitor__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn PowerMonitor::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

pub fn[T : @JniRuntime.JavaObject] PowerMonitor::cast(obj : T) -> PowerMonitor? {
  @JniRuntime.cast(obj.as_jobject())
}

