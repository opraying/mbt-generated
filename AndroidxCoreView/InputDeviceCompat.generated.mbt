/// Helper class for accessing values in `android.view.InputDevice`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat>
/// java: androidx.core.view.InputDeviceCompat
pub struct InputDeviceCompat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for InputDeviceCompat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for InputDeviceCompat with from_jobject(obj) {
  InputDeviceCompat(obj)
}

pub impl @JniRuntime.JavaObject for InputDeviceCompat with static_class_name() {
  Some(b"androidx/core/view/InputDeviceCompat")
}

pub impl Eq for InputDeviceCompat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for InputDeviceCompat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for InputDeviceCompat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend InputDeviceCompat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend InputDeviceCompat with Eq::{equal, not_equal}

pub extend InputDeviceCompat with Hash::{hash_combine, hash}

pub extend InputDeviceCompat with Show::{output, to_string}

pub impl @debug.Debug for InputDeviceCompat with to_repr(self) {
  @debug.Repr::opaque_("InputDeviceCompat", @debug.Repr::literal(self.0.to_string()))
}

pub extend InputDeviceCompat with @debug.Debug::{to_repr}

pub(open) trait IsInputDeviceCompat {
  as_input_device_compat(Self) -> InputDeviceCompat
}

pub impl IsInputDeviceCompat for InputDeviceCompat with as_input_device_compat(self) {
  self
}

pub extend InputDeviceCompat with IsInputDeviceCompat::{as_input_device_compat}

pub impl @JavaLang.IsObject for InputDeviceCompat with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend InputDeviceCompat with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_ANY>
pub const InputDeviceCompat_SOURCE_ANY : Int = -256

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_CLASS_BUTTON>
pub const InputDeviceCompat_SOURCE_CLASS_BUTTON : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_CLASS_JOYSTICK>
pub const InputDeviceCompat_SOURCE_CLASS_JOYSTICK : Int = 16

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_CLASS_MASK>
pub const InputDeviceCompat_SOURCE_CLASS_MASK : Int = 255

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_CLASS_NONE>
pub const InputDeviceCompat_SOURCE_CLASS_NONE : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_CLASS_POINTER>
pub const InputDeviceCompat_SOURCE_CLASS_POINTER : Int = 2

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_CLASS_POSITION>
pub const InputDeviceCompat_SOURCE_CLASS_POSITION : Int = 8

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_CLASS_TRACKBALL>
pub const InputDeviceCompat_SOURCE_CLASS_TRACKBALL : Int = 4

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_DPAD>
pub const InputDeviceCompat_SOURCE_DPAD : Int = 513

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_GAMEPAD>
pub const InputDeviceCompat_SOURCE_GAMEPAD : Int = 1025

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_HDMI>
pub const InputDeviceCompat_SOURCE_HDMI : Int = 33554433

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_JOYSTICK>
pub const InputDeviceCompat_SOURCE_JOYSTICK : Int = 16777232

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_KEYBOARD>
pub const InputDeviceCompat_SOURCE_KEYBOARD : Int = 257

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_MOUSE>
pub const InputDeviceCompat_SOURCE_MOUSE : Int = 8194

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_ROTARY_ENCODER>
pub const InputDeviceCompat_SOURCE_ROTARY_ENCODER : Int = 4194304

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_STYLUS>
pub const InputDeviceCompat_SOURCE_STYLUS : Int = 16386

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_TOUCHPAD>
pub const InputDeviceCompat_SOURCE_TOUCHPAD : Int = 1048584

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_TOUCHSCREEN>
pub const InputDeviceCompat_SOURCE_TOUCHSCREEN : Int = 4098

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_TOUCH_NAVIGATION>
pub const InputDeviceCompat_SOURCE_TOUCH_NAVIGATION : Int = 2097152

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_TRACKBALL>
pub const InputDeviceCompat_SOURCE_TRACKBALL : Int = 65540

/// Docs: <https://developer.android.com/reference/androidx/core/view/InputDeviceCompat#SOURCE_UNKNOWN>
pub const InputDeviceCompat_SOURCE_UNKNOWN : Int = 0

pub fn[T : @JniRuntime.JavaObject] InputDeviceCompat::cast(obj : T) -> InputDeviceCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

