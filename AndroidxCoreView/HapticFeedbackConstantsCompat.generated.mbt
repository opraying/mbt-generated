/// Helper class for accessing values in `android.view.HapticFeedbackConstants`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat>
/// java: androidx.core.view.HapticFeedbackConstantsCompat
pub struct HapticFeedbackConstantsCompat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for HapticFeedbackConstantsCompat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for HapticFeedbackConstantsCompat with from_jobject(obj) {
  HapticFeedbackConstantsCompat(obj)
}

pub impl @JniRuntime.JavaObject for HapticFeedbackConstantsCompat with static_class_name() {
  Some(b"androidx/core/view/HapticFeedbackConstantsCompat")
}

pub impl Eq for HapticFeedbackConstantsCompat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for HapticFeedbackConstantsCompat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for HapticFeedbackConstantsCompat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend HapticFeedbackConstantsCompat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend HapticFeedbackConstantsCompat with Eq::{equal, not_equal}

pub extend HapticFeedbackConstantsCompat with Hash::{hash_combine, hash}

pub extend HapticFeedbackConstantsCompat with Show::{output, to_string}

pub impl @debug.Debug for HapticFeedbackConstantsCompat with to_repr(self) {
  @debug.Repr::opaque_("HapticFeedbackConstantsCompat", @debug.Repr::literal(self.0.to_string()))
}

pub extend HapticFeedbackConstantsCompat with @debug.Debug::{to_repr}

pub(open) trait IsHapticFeedbackConstantsCompat {
  as_haptic_feedback_constants_compat(Self) -> HapticFeedbackConstantsCompat
}

pub impl IsHapticFeedbackConstantsCompat for HapticFeedbackConstantsCompat with as_haptic_feedback_constants_compat(self) {
  self
}

pub extend HapticFeedbackConstantsCompat with IsHapticFeedbackConstantsCompat::{as_haptic_feedback_constants_compat}

pub impl @JavaLang.IsObject for HapticFeedbackConstantsCompat with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend HapticFeedbackConstantsCompat with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#CLOCK_TICK>
pub const HapticFeedbackConstantsCompat_CLOCK_TICK : Int = 4

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#CONFIRM>
pub const HapticFeedbackConstantsCompat_CONFIRM : Int = 16

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#CONTEXT_CLICK>
pub const HapticFeedbackConstantsCompat_CONTEXT_CLICK : Int = 6

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#DRAG_START>
pub const HapticFeedbackConstantsCompat_DRAG_START : Int = 25

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#FLAG_IGNORE_VIEW_SETTING>
pub const HapticFeedbackConstantsCompat_FLAG_IGNORE_VIEW_SETTING : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#GESTURE_END>
pub const HapticFeedbackConstantsCompat_GESTURE_END : Int = 13

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#GESTURE_START>
pub const HapticFeedbackConstantsCompat_GESTURE_START : Int = 12

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#GESTURE_THRESHOLD_ACTIVATE>
pub const HapticFeedbackConstantsCompat_GESTURE_THRESHOLD_ACTIVATE : Int = 23

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#GESTURE_THRESHOLD_DEACTIVATE>
pub const HapticFeedbackConstantsCompat_GESTURE_THRESHOLD_DEACTIVATE : Int = 24

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#KEYBOARD_PRESS>
pub const HapticFeedbackConstantsCompat_KEYBOARD_PRESS : Int = 3

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#KEYBOARD_RELEASE>
pub const HapticFeedbackConstantsCompat_KEYBOARD_RELEASE : Int = 7

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#KEYBOARD_TAP>
pub const HapticFeedbackConstantsCompat_KEYBOARD_TAP : Int = 3

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#LONG_PRESS>
pub const HapticFeedbackConstantsCompat_LONG_PRESS : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#NO_HAPTICS>
pub const HapticFeedbackConstantsCompat_NO_HAPTICS : Int = -1

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#REJECT>
pub const HapticFeedbackConstantsCompat_REJECT : Int = 17

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#SEGMENT_FREQUENT_TICK>
pub const HapticFeedbackConstantsCompat_SEGMENT_FREQUENT_TICK : Int = 27

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#SEGMENT_TICK>
pub const HapticFeedbackConstantsCompat_SEGMENT_TICK : Int = 26

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#TEXT_HANDLE_MOVE>
pub const HapticFeedbackConstantsCompat_TEXT_HANDLE_MOVE : Int = 9

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#TOGGLE_OFF>
pub const HapticFeedbackConstantsCompat_TOGGLE_OFF : Int = 22

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#TOGGLE_ON>
pub const HapticFeedbackConstantsCompat_TOGGLE_ON : Int = 21

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#VIRTUAL_KEY>
pub const HapticFeedbackConstantsCompat_VIRTUAL_KEY : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat#VIRTUAL_KEY_RELEASE>
pub const HapticFeedbackConstantsCompat_VIRTUAL_KEY_RELEASE : Int = 8

pub fn[T : @JniRuntime.JavaObject] HapticFeedbackConstantsCompat::cast(obj : T) -> HapticFeedbackConstantsCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

