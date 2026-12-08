///|
/// A mode supported by a given display.
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode>
/// java: android.view.Display$Mode
pub struct Display_Mode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Display_Mode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Display_Mode with fn from_jobject(obj) {
  Display_Mode(obj)
}

///|
pub impl @JniRuntime.JavaObject for Display_Mode with fn static_class_name() {
  Some(b"android/view/Display$Mode")
}

///|
pub impl Eq for Display_Mode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Display_Mode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Display_Mode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Display_Mode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Display_Mode with Eq::{equal, not_equal}

///|
pub extend Display_Mode with Hash::{hash_combine, hash}

///|
pub extend Display_Mode with Show::{output, to_string}

///|
pub impl @debug.Debug for Display_Mode with fn to_repr(self) {
  @debug.Repr::opaque_("Display_Mode", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Display_Mode with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplay_Mode {
  fn as_display_mode(Self) -> Display_Mode
}

///|
pub impl IsDisplay_Mode for Display_Mode with fn as_display_mode(self) {
  self
}

///|
pub extend Display_Mode with IsDisplay_Mode::{as_display_mode}

///|
pub impl @AndroidOs.IsParcelable for Display_Mode with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Display_Mode with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Display_Mode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Display_Mode with @JavaLang.IsObject::{as_object}

///|
let f_display_mode__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/Display$Mode", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/Display$Mode;>;
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#CREATOR>
pub fn Display_Mode::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_display_mode__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_display_mode__alternative_refresh_rates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"getAlternativeRefreshRates", b"()[F", false,
)

///|
/// Returns an array of refresh rates which can be switched to seamlessly.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#getAlternativeRefreshRates()>
pub fn Display_Mode::alternative_refresh_rates(
  self : Display_Mode,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_display_mode__alternative_refresh_rates.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn Display_Mode::alternative_refresh_rates_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_display_mode__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#describeContents()>
pub fn Display_Mode::describe_contents(self : Display_Mode) -> Int32 {
  let value = m_display_mode__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_display_mode__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Display_Mode::equals(
  self : Display_Mode,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_display_mode__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_display_mode__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#hashCode()>
pub fn Display_Mode::hash_code(self : Display_Mode) -> Int32 {
  let value = m_display_mode__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_display_mode__mode_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"getModeId", b"()I", false,
)

///|
/// Returns this mode's id.
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#getModeId()>
pub fn Display_Mode::mode_id(self : Display_Mode) -> Int32 {
  let value = m_display_mode__mode_id.invoke_i32_0(self.0)
  value
}

///|
let m_display_mode__physical_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"getPhysicalHeight", b"()I", false,
)

///|
/// Returns the physical height of the display in pixels when configured in this mode's resolution.
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#getPhysicalHeight()>
pub fn Display_Mode::physical_height(self : Display_Mode) -> Int32 {
  let value = m_display_mode__physical_height.invoke_i32_0(self.0)
  value
}

///|
let m_display_mode__physical_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"getPhysicalWidth", b"()I", false,
)

///|
/// Returns the physical width of the display in pixels when configured in this mode's resolution.
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#getPhysicalWidth()>
pub fn Display_Mode::physical_width(self : Display_Mode) -> Int32 {
  let value = m_display_mode__physical_width.invoke_i32_0(self.0)
  value
}

///|
let m_display_mode__refresh_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"getRefreshRate", b"()F", false,
)

///|
/// Returns the refresh rate in frames per second.
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#getRefreshRate()>
pub fn Display_Mode::refresh_rate(self : Display_Mode) -> Float {
  let value = m_display_mode__refresh_rate.invoke_f32_0(self.0)
  value
}

///|
let m_display_mode__supported_hdr_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"getSupportedHdrTypes", b"()[I", false,
)

///|
/// Returns the supported `HdrCapabilities` HDR_TYPE_* for this specific mode
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#getSupportedHdrTypes()>
pub fn Display_Mode::supported_hdr_types(
  self : Display_Mode,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_display_mode__supported_hdr_types.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn Display_Mode::supported_hdr_types_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display_mode__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#toString()>
pub fn Display_Mode::to_string_(self : Display_Mode) -> String? {
  let value = m_display_mode__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_display_mode__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display$Mode", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display.Mode#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Display_Mode::write_to_parcel(
  self : Display_Mode,
  out : T,
  parcelable_flags : Int32,
) -> Unit {
  m_display_mode__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Display_Mode::cast(obj : T) -> Display_Mode? {
  @JniRuntime.cast(obj.as_jobject())
}
