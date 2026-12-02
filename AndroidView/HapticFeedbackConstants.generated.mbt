/// Constants to be used to perform haptic feedback effects via `View#performHapticFeedback(int)`
/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants>
/// java: android.view.HapticFeedbackConstants
pub struct HapticFeedbackConstants(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for HapticFeedbackConstants with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for HapticFeedbackConstants with from_jobject(obj) {
  HapticFeedbackConstants(obj)
}

pub impl @JniRuntime.JavaObject for HapticFeedbackConstants with static_class_name() {
  Some(b"android/view/HapticFeedbackConstants")
}

pub impl Eq for HapticFeedbackConstants with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for HapticFeedbackConstants with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for HapticFeedbackConstants with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend HapticFeedbackConstants with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend HapticFeedbackConstants with Eq::{equal, not_equal}

pub extend HapticFeedbackConstants with Hash::{hash_combine, hash}

pub extend HapticFeedbackConstants with Show::{output, to_string}

pub impl @debug.Debug for HapticFeedbackConstants with to_repr(self) {
  @debug.Repr::opaque_("HapticFeedbackConstants", @debug.Repr::literal(self.0.to_string()))
}

pub extend HapticFeedbackConstants with @debug.Debug::{to_repr}

pub(open) trait IsHapticFeedbackConstants {
  as_haptic_feedback_constants(Self) -> HapticFeedbackConstants
}

pub impl IsHapticFeedbackConstants for HapticFeedbackConstants with as_haptic_feedback_constants(self) {
  self
}

pub extend HapticFeedbackConstants with IsHapticFeedbackConstants::{as_haptic_feedback_constants}

pub impl @JavaLang.IsObject for HapticFeedbackConstants with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend HapticFeedbackConstants with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#CLOCK_TICK>
pub const HapticFeedbackConstants_CLOCK_TICK : Int = 4

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#CONFIRM>
pub const HapticFeedbackConstants_CONFIRM : Int = 16

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#CONTEXT_CLICK>
pub const HapticFeedbackConstants_CONTEXT_CLICK : Int = 6

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#DRAG_START>
pub const HapticFeedbackConstants_DRAG_START : Int = 25

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#FLAG_IGNORE_GLOBAL_SETTING>
pub const HapticFeedbackConstants_FLAG_IGNORE_GLOBAL_SETTING : Int = 2

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#FLAG_IGNORE_VIEW_SETTING>
pub const HapticFeedbackConstants_FLAG_IGNORE_VIEW_SETTING : Int = 1

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#GESTURE_END>
pub const HapticFeedbackConstants_GESTURE_END : Int = 13

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#GESTURE_START>
pub const HapticFeedbackConstants_GESTURE_START : Int = 12

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#GESTURE_THRESHOLD_ACTIVATE>
pub const HapticFeedbackConstants_GESTURE_THRESHOLD_ACTIVATE : Int = 23

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#GESTURE_THRESHOLD_DEACTIVATE>
pub const HapticFeedbackConstants_GESTURE_THRESHOLD_DEACTIVATE : Int = 24

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#KEYBOARD_PRESS>
pub const HapticFeedbackConstants_KEYBOARD_PRESS : Int = 3

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#KEYBOARD_RELEASE>
pub const HapticFeedbackConstants_KEYBOARD_RELEASE : Int = 7

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#KEYBOARD_TAP>
pub const HapticFeedbackConstants_KEYBOARD_TAP : Int = 3

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#LONG_PRESS>
pub const HapticFeedbackConstants_LONG_PRESS : Int = 0

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#NO_HAPTICS>
pub const HapticFeedbackConstants_NO_HAPTICS : Int = -1

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#REJECT>
pub const HapticFeedbackConstants_REJECT : Int = 17

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#SEGMENT_FREQUENT_TICK>
pub const HapticFeedbackConstants_SEGMENT_FREQUENT_TICK : Int = 27

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#SEGMENT_TICK>
pub const HapticFeedbackConstants_SEGMENT_TICK : Int = 26

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#TEXT_HANDLE_MOVE>
pub const HapticFeedbackConstants_TEXT_HANDLE_MOVE : Int = 9

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#TOGGLE_OFF>
pub const HapticFeedbackConstants_TOGGLE_OFF : Int = 22

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#TOGGLE_ON>
pub const HapticFeedbackConstants_TOGGLE_ON : Int = 21

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#VIRTUAL_KEY>
pub const HapticFeedbackConstants_VIRTUAL_KEY : Int = 1

/// Docs: <https://developer.android.com/reference/android/view/HapticFeedbackConstants#VIRTUAL_KEY_RELEASE>
pub const HapticFeedbackConstants_VIRTUAL_KEY_RELEASE : Int = 8

pub fn[T : @JniRuntime.JavaObject] HapticFeedbackConstants::cast(obj : T) -> HapticFeedbackConstants? {
  @JniRuntime.cast(obj.as_jobject())
}

