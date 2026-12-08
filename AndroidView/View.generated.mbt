///|
/// This class represents the basic building block for user interface components.
/// Docs: <https://developer.android.com/reference/android/view/View>
/// java: android.view.View
pub struct View(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View with fn from_jobject(obj) {
  View(obj)
}

///|
pub impl @JniRuntime.JavaObject for View with fn static_class_name() {
  Some(b"android/view/View")
}

///|
pub impl Eq for View with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View with Eq::{equal, not_equal}

///|
pub extend View with Hash::{hash_combine, hash}

///|
pub extend View with Show::{output, to_string}

///|
pub impl @debug.Debug for View with fn to_repr(self) {
  @debug.Repr::opaque_("View", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend View with @debug.Debug::{to_repr}

///|
pub(open) trait IsView {
  fn as_view(Self) -> View
}

///|
pub impl IsView for View with fn as_view(self) {
  self
}

///|
pub extend View with IsView::{as_view}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for View with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend View with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl IsKeyEvent_Callback for View with fn as_key_event_callback(self) {
  KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend View with IsKeyEvent_Callback::{as_key_event_callback}

///|
pub fn View::as_accessibility_event_source(self : View) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsObject for View with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ACCESSIBILITY_DATA_SENSITIVE_AUTO>
pub const View_ACCESSIBILITY_DATA_SENSITIVE_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ACCESSIBILITY_DATA_SENSITIVE_NO>
pub const View_ACCESSIBILITY_DATA_SENSITIVE_NO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ACCESSIBILITY_DATA_SENSITIVE_YES>
pub const View_ACCESSIBILITY_DATA_SENSITIVE_YES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ACCESSIBILITY_LIVE_REGION_ASSERTIVE>
pub const View_ACCESSIBILITY_LIVE_REGION_ASSERTIVE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ACCESSIBILITY_LIVE_REGION_NONE>
pub const View_ACCESSIBILITY_LIVE_REGION_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ACCESSIBILITY_LIVE_REGION_POLITE>
pub const View_ACCESSIBILITY_LIVE_REGION_POLITE : Int32 = 1

///|
let f_view__alpha : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ALPHA", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#ALPHA>
pub fn View::get_alpha() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__alpha.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_FLAG_INCLUDE_NOT_IMPORTANT_VIEWS>
pub const View_AUTOFILL_FLAG_INCLUDE_NOT_IMPORTANT_VIEWS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_CREDIT_CARD_EXPIRATION_DATE>
pub const View_AUTOFILL_HINT_CREDIT_CARD_EXPIRATION_DATE : String = "creditCardExpirationDate"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_CREDIT_CARD_EXPIRATION_DAY>
pub const View_AUTOFILL_HINT_CREDIT_CARD_EXPIRATION_DAY : String = "creditCardExpirationDay"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_CREDIT_CARD_EXPIRATION_MONTH>
pub const View_AUTOFILL_HINT_CREDIT_CARD_EXPIRATION_MONTH : String = "creditCardExpirationMonth"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_CREDIT_CARD_EXPIRATION_YEAR>
pub const View_AUTOFILL_HINT_CREDIT_CARD_EXPIRATION_YEAR : String = "creditCardExpirationYear"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_CREDIT_CARD_NUMBER>
pub const View_AUTOFILL_HINT_CREDIT_CARD_NUMBER : String = "creditCardNumber"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_CREDIT_CARD_SECURITY_CODE>
pub const View_AUTOFILL_HINT_CREDIT_CARD_SECURITY_CODE : String = "creditCardSecurityCode"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_EMAIL_ADDRESS>
pub const View_AUTOFILL_HINT_EMAIL_ADDRESS : String = "emailAddress"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_NAME>
pub const View_AUTOFILL_HINT_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_PASSWORD>
pub const View_AUTOFILL_HINT_PASSWORD : String = "password"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_PHONE>
pub const View_AUTOFILL_HINT_PHONE : String = "phone"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_POSTAL_ADDRESS>
pub const View_AUTOFILL_HINT_POSTAL_ADDRESS : String = "postalAddress"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_POSTAL_CODE>
pub const View_AUTOFILL_HINT_POSTAL_CODE : String = "postalCode"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_HINT_USERNAME>
pub const View_AUTOFILL_HINT_USERNAME : String = "username"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_TYPE_DATE>
pub const View_AUTOFILL_TYPE_DATE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_TYPE_LIST>
pub const View_AUTOFILL_TYPE_LIST : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_TYPE_NONE>
pub const View_AUTOFILL_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_TYPE_TEXT>
pub const View_AUTOFILL_TYPE_TEXT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#AUTOFILL_TYPE_TOGGLE>
pub const View_AUTOFILL_TYPE_TOGGLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#CONTENT_SENSITIVITY_AUTO>
pub const View_CONTENT_SENSITIVITY_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#CONTENT_SENSITIVITY_NOT_SENSITIVE>
pub const View_CONTENT_SENSITIVITY_NOT_SENSITIVE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#CONTENT_SENSITIVITY_SENSITIVE>
pub const View_CONTENT_SENSITIVITY_SENSITIVE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAG_FLAG_ACCESSIBILITY_ACTION>
pub const View_DRAG_FLAG_ACCESSIBILITY_ACTION : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAG_FLAG_GLOBAL>
pub const View_DRAG_FLAG_GLOBAL : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAG_FLAG_GLOBAL_PERSISTABLE_URI_PERMISSION>
pub const View_DRAG_FLAG_GLOBAL_PERSISTABLE_URI_PERMISSION : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAG_FLAG_GLOBAL_PREFIX_URI_PERMISSION>
pub const View_DRAG_FLAG_GLOBAL_PREFIX_URI_PERMISSION : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAG_FLAG_GLOBAL_SAME_APPLICATION>
pub const View_DRAG_FLAG_GLOBAL_SAME_APPLICATION : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAG_FLAG_GLOBAL_URI_READ>
pub const View_DRAG_FLAG_GLOBAL_URI_READ : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAG_FLAG_GLOBAL_URI_WRITE>
pub const View_DRAG_FLAG_GLOBAL_URI_WRITE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAG_FLAG_OPAQUE>
pub const View_DRAG_FLAG_OPAQUE : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAG_FLAG_START_INTENT_SENDER_ON_UNHANDLED_DRAG>
pub const View_DRAG_FLAG_START_INTENT_SENDER_ON_UNHANDLED_DRAG : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAWING_CACHE_QUALITY_AUTO>
pub const View_DRAWING_CACHE_QUALITY_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAWING_CACHE_QUALITY_HIGH>
pub const View_DRAWING_CACHE_QUALITY_HIGH : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/view/View#DRAWING_CACHE_QUALITY_LOW>
pub const View_DRAWING_CACHE_QUALITY_LOW : Int32 = 524288

///|
let f_view__empty_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"EMPTY_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#EMPTY_STATE_SET>
pub fn View::get_empty_state_set() -> @JniRuntime.JIntArray? {
  match f_view__empty_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__enabled_focused_selected_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ENABLED_FOCUSED_SELECTED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ENABLED_FOCUSED_SELECTED_STATE_SET>
pub fn View::get_enabled_focused_selected_state_set() -> @JniRuntime.JIntArray? {
  match f_view__enabled_focused_selected_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__enabled_focused_selected_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ENABLED_FOCUSED_SELECTED_WINDOW_FOCUSED_STATE_SET", b"[I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ENABLED_FOCUSED_SELECTED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_enabled_focused_selected_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match
    f_view__enabled_focused_selected_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__enabled_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ENABLED_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ENABLED_FOCUSED_STATE_SET>
pub fn View::get_enabled_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__enabled_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__enabled_focused_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ENABLED_FOCUSED_WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ENABLED_FOCUSED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_enabled_focused_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__enabled_focused_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__enabled_selected_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ENABLED_SELECTED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ENABLED_SELECTED_STATE_SET>
pub fn View::get_enabled_selected_state_set() -> @JniRuntime.JIntArray? {
  match f_view__enabled_selected_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__enabled_selected_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ENABLED_SELECTED_WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ENABLED_SELECTED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_enabled_selected_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__enabled_selected_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__enabled_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ENABLED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ENABLED_STATE_SET>
pub fn View::get_enabled_state_set() -> @JniRuntime.JIntArray? {
  match f_view__enabled_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__enabled_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ENABLED_WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#ENABLED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_enabled_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__enabled_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FIND_VIEWS_WITH_CONTENT_DESCRIPTION>
pub const View_FIND_VIEWS_WITH_CONTENT_DESCRIPTION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FIND_VIEWS_WITH_TEXT>
pub const View_FIND_VIEWS_WITH_TEXT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUSABLE>
pub const View_FOCUSABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUSABLES_ALL>
pub const View_FOCUSABLES_ALL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUSABLES_TOUCH_MODE>
pub const View_FOCUSABLES_TOUCH_MODE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUSABLE_AUTO>
pub const View_FOCUSABLE_AUTO : Int32 = 16

///|
let f_view__focused_selected_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"FOCUSED_SELECTED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUSED_SELECTED_STATE_SET>
pub fn View::get_focused_selected_state_set() -> @JniRuntime.JIntArray? {
  match f_view__focused_selected_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__focused_selected_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"FOCUSED_SELECTED_WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUSED_SELECTED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_focused_selected_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__focused_selected_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUSED_STATE_SET>
pub fn View::get_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__focused_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"FOCUSED_WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUSED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_focused_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__focused_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUS_BACKWARD>
pub const View_FOCUS_BACKWARD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUS_DOWN>
pub const View_FOCUS_DOWN : Int32 = 130

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUS_FORWARD>
pub const View_FOCUS_FORWARD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUS_LEFT>
pub const View_FOCUS_LEFT : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUS_RIGHT>
pub const View_FOCUS_RIGHT : Int32 = 66

///|
/// Docs: <https://developer.android.com/reference/android/view/View#FOCUS_UP>
pub const View_FOCUS_UP : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/view/View#GONE>
pub const View_GONE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/View#HAPTIC_FEEDBACK_ENABLED>
pub const View_HAPTIC_FEEDBACK_ENABLED : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_ACCESSIBILITY_AUTO>
pub const View_IMPORTANT_FOR_ACCESSIBILITY_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_ACCESSIBILITY_NO>
pub const View_IMPORTANT_FOR_ACCESSIBILITY_NO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS>
pub const View_IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_ACCESSIBILITY_YES>
pub const View_IMPORTANT_FOR_ACCESSIBILITY_YES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_AUTOFILL_AUTO>
pub const View_IMPORTANT_FOR_AUTOFILL_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_AUTOFILL_NO>
pub const View_IMPORTANT_FOR_AUTOFILL_NO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS>
pub const View_IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_AUTOFILL_YES>
pub const View_IMPORTANT_FOR_AUTOFILL_YES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_AUTOFILL_YES_EXCLUDE_DESCENDANTS>
pub const View_IMPORTANT_FOR_AUTOFILL_YES_EXCLUDE_DESCENDANTS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_CONTENT_CAPTURE_AUTO>
pub const View_IMPORTANT_FOR_CONTENT_CAPTURE_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_CONTENT_CAPTURE_NO>
pub const View_IMPORTANT_FOR_CONTENT_CAPTURE_NO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_CONTENT_CAPTURE_NO_EXCLUDE_DESCENDANTS>
pub const View_IMPORTANT_FOR_CONTENT_CAPTURE_NO_EXCLUDE_DESCENDANTS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_CONTENT_CAPTURE_YES>
pub const View_IMPORTANT_FOR_CONTENT_CAPTURE_YES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#IMPORTANT_FOR_CONTENT_CAPTURE_YES_EXCLUDE_DESCENDANTS>
pub const View_IMPORTANT_FOR_CONTENT_CAPTURE_YES_EXCLUDE_DESCENDANTS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/View#INVISIBLE>
pub const View_INVISIBLE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/View#KEEP_SCREEN_ON>
pub const View_KEEP_SCREEN_ON : Int32 = 67108864

///|
/// Docs: <https://developer.android.com/reference/android/view/View#LAYER_TYPE_HARDWARE>
pub const View_LAYER_TYPE_HARDWARE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#LAYER_TYPE_NONE>
pub const View_LAYER_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#LAYER_TYPE_SOFTWARE>
pub const View_LAYER_TYPE_SOFTWARE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#LAYOUT_DIRECTION_INHERIT>
pub const View_LAYOUT_DIRECTION_INHERIT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#LAYOUT_DIRECTION_LOCALE>
pub const View_LAYOUT_DIRECTION_LOCALE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/View#LAYOUT_DIRECTION_LTR>
pub const View_LAYOUT_DIRECTION_LTR : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#LAYOUT_DIRECTION_RTL>
pub const View_LAYOUT_DIRECTION_RTL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#MEASURED_HEIGHT_STATE_SHIFT>
pub const View_MEASURED_HEIGHT_STATE_SHIFT : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/View#MEASURED_SIZE_MASK>
pub const View_MEASURED_SIZE_MASK : Int32 = 16777215

///|
/// Docs: <https://developer.android.com/reference/android/view/View#MEASURED_STATE_MASK>
pub const View_MEASURED_STATE_MASK : Int32 = -16777216

///|
/// Docs: <https://developer.android.com/reference/android/view/View#MEASURED_STATE_TOO_SMALL>
pub const View_MEASURED_STATE_TOO_SMALL : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/view/View#NOT_FOCUSABLE>
pub const View_NOT_FOCUSABLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#NO_ID>
pub const View_NO_ID : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#OVER_SCROLL_ALWAYS>
pub const View_OVER_SCROLL_ALWAYS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#OVER_SCROLL_IF_CONTENT_SCROLLS>
pub const View_OVER_SCROLL_IF_CONTENT_SCROLLS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#OVER_SCROLL_NEVER>
pub const View_OVER_SCROLL_NEVER : Int32 = 2

///|
let f_view__pressed_enabled_focused_selected_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_ENABLED_FOCUSED_SELECTED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_ENABLED_FOCUSED_SELECTED_STATE_SET>
pub fn View::get_pressed_enabled_focused_selected_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_enabled_focused_selected_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_enabled_focused_selected_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_ENABLED_FOCUSED_SELECTED_WINDOW_FOCUSED_STATE_SET",
  b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_ENABLED_FOCUSED_SELECTED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_pressed_enabled_focused_selected_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match
    f_view__pressed_enabled_focused_selected_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_enabled_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_ENABLED_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_ENABLED_FOCUSED_STATE_SET>
pub fn View::get_pressed_enabled_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_enabled_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_enabled_focused_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_ENABLED_FOCUSED_WINDOW_FOCUSED_STATE_SET", b"[I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_ENABLED_FOCUSED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_pressed_enabled_focused_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match
    f_view__pressed_enabled_focused_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_enabled_selected_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_ENABLED_SELECTED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_ENABLED_SELECTED_STATE_SET>
pub fn View::get_pressed_enabled_selected_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_enabled_selected_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_enabled_selected_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_ENABLED_SELECTED_WINDOW_FOCUSED_STATE_SET", b"[I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_ENABLED_SELECTED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_pressed_enabled_selected_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match
    f_view__pressed_enabled_selected_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_enabled_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_ENABLED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_ENABLED_STATE_SET>
pub fn View::get_pressed_enabled_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_enabled_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_enabled_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_ENABLED_WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_ENABLED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_pressed_enabled_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_enabled_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_focused_selected_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_FOCUSED_SELECTED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_FOCUSED_SELECTED_STATE_SET>
pub fn View::get_pressed_focused_selected_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_focused_selected_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_focused_selected_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_FOCUSED_SELECTED_WINDOW_FOCUSED_STATE_SET", b"[I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_FOCUSED_SELECTED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_pressed_focused_selected_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match
    f_view__pressed_focused_selected_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_FOCUSED_STATE_SET>
pub fn View::get_pressed_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_focused_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_FOCUSED_WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_FOCUSED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_pressed_focused_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_focused_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_selected_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_SELECTED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_SELECTED_STATE_SET>
pub fn View::get_pressed_selected_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_selected_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_selected_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_SELECTED_WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_SELECTED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_pressed_selected_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_selected_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_STATE_SET>
pub fn View::get_pressed_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__pressed_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"PRESSED_WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#PRESSED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_pressed_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__pressed_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__requested_frame_rate_category_default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"REQUESTED_FRAME_RATE_CATEGORY_DEFAULT", b"F", true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#REQUESTED_FRAME_RATE_CATEGORY_DEFAULT>
pub fn View::get_requested_frame_rate_category_default() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  f_view__requested_frame_rate_category_default.get_static_f32()
}

///|
pub fn View::requested_frame_rate_category_default_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_view__requested_frame_rate_category_high : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"REQUESTED_FRAME_RATE_CATEGORY_HIGH", b"F", true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#REQUESTED_FRAME_RATE_CATEGORY_HIGH>
pub fn View::get_requested_frame_rate_category_high() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  f_view__requested_frame_rate_category_high.get_static_f32()
}

///|
pub fn View::requested_frame_rate_category_high_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_view__requested_frame_rate_category_low : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"REQUESTED_FRAME_RATE_CATEGORY_LOW", b"F", true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#REQUESTED_FRAME_RATE_CATEGORY_LOW>
pub fn View::get_requested_frame_rate_category_low() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  f_view__requested_frame_rate_category_low.get_static_f32()
}

///|
pub fn View::requested_frame_rate_category_low_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_view__requested_frame_rate_category_normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"REQUESTED_FRAME_RATE_CATEGORY_NORMAL", b"F", true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#REQUESTED_FRAME_RATE_CATEGORY_NORMAL>
pub fn View::get_requested_frame_rate_category_normal() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  f_view__requested_frame_rate_category_normal.get_static_f32()
}

///|
pub fn View::requested_frame_rate_category_normal_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_view__requested_frame_rate_category_no_preference : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE", b"F", true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE>
pub fn View::get_requested_frame_rate_category_no_preference() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  f_view__requested_frame_rate_category_no_preference.get_static_f32()
}

///|
pub fn View::requested_frame_rate_category_no_preference_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_view__rotation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ROTATION", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#ROTATION>
pub fn View::get_rotation() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__rotation.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
let f_view__rotation_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ROTATION_X", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#ROTATION_X>
pub fn View::get_rotation_x() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__rotation_x.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
let f_view__rotation_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"ROTATION_Y", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#ROTATION_Y>
pub fn View::get_rotation_y() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__rotation_y.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
let f_view__scale_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"SCALE_X", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#SCALE_X>
pub fn View::get_scale_x() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__scale_x.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
let f_view__scale_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"SCALE_Y", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#SCALE_Y>
pub fn View::get_scale_y() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__scale_y.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCREEN_STATE_OFF>
pub const View_SCREEN_STATE_OFF : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCREEN_STATE_ON>
pub const View_SCREEN_STATE_ON : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLLBARS_INSIDE_INSET>
pub const View_SCROLLBARS_INSIDE_INSET : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLLBARS_INSIDE_OVERLAY>
pub const View_SCROLLBARS_INSIDE_OVERLAY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLLBARS_OUTSIDE_INSET>
pub const View_SCROLLBARS_OUTSIDE_INSET : Int32 = 50331648

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLLBARS_OUTSIDE_OVERLAY>
pub const View_SCROLLBARS_OUTSIDE_OVERLAY : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLLBAR_POSITION_DEFAULT>
pub const View_SCROLLBAR_POSITION_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLLBAR_POSITION_LEFT>
pub const View_SCROLLBAR_POSITION_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLLBAR_POSITION_RIGHT>
pub const View_SCROLLBAR_POSITION_RIGHT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_AXIS_HORIZONTAL>
pub const View_SCROLL_AXIS_HORIZONTAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_AXIS_NONE>
pub const View_SCROLL_AXIS_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_AXIS_VERTICAL>
pub const View_SCROLL_AXIS_VERTICAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_CAPTURE_HINT_AUTO>
pub const View_SCROLL_CAPTURE_HINT_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_CAPTURE_HINT_EXCLUDE>
pub const View_SCROLL_CAPTURE_HINT_EXCLUDE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_CAPTURE_HINT_EXCLUDE_DESCENDANTS>
pub const View_SCROLL_CAPTURE_HINT_EXCLUDE_DESCENDANTS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_CAPTURE_HINT_INCLUDE>
pub const View_SCROLL_CAPTURE_HINT_INCLUDE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_INDICATOR_BOTTOM>
pub const View_SCROLL_INDICATOR_BOTTOM : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_INDICATOR_END>
pub const View_SCROLL_INDICATOR_END : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_INDICATOR_LEFT>
pub const View_SCROLL_INDICATOR_LEFT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_INDICATOR_RIGHT>
pub const View_SCROLL_INDICATOR_RIGHT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_INDICATOR_START>
pub const View_SCROLL_INDICATOR_START : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SCROLL_INDICATOR_TOP>
pub const View_SCROLL_INDICATOR_TOP : Int32 = 1

///|
let f_view__selected_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"SELECTED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SELECTED_STATE_SET>
pub fn View::get_selected_state_set() -> @JniRuntime.JIntArray? {
  match f_view__selected_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__selected_window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"SELECTED_WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SELECTED_WINDOW_FOCUSED_STATE_SET>
pub fn View::get_selected_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__selected_window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SOUND_EFFECTS_ENABLED>
pub const View_SOUND_EFFECTS_ENABLED : Int32 = 134217728

///|
/// Docs: <https://developer.android.com/reference/android/view/View#STATUS_BAR_HIDDEN>
pub const View_STATUS_BAR_HIDDEN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#STATUS_BAR_VISIBLE>
pub const View_STATUS_BAR_VISIBLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_FULLSCREEN>
pub const View_SYSTEM_UI_FLAG_FULLSCREEN : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_HIDE_NAVIGATION>
pub const View_SYSTEM_UI_FLAG_HIDE_NAVIGATION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_IMMERSIVE>
pub const View_SYSTEM_UI_FLAG_IMMERSIVE : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_IMMERSIVE_STICKY>
pub const View_SYSTEM_UI_FLAG_IMMERSIVE_STICKY : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN>
pub const View_SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION>
pub const View_SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_LAYOUT_STABLE>
pub const View_SYSTEM_UI_FLAG_LAYOUT_STABLE : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR>
pub const View_SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_LIGHT_STATUS_BAR>
pub const View_SYSTEM_UI_FLAG_LIGHT_STATUS_BAR : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_LOW_PROFILE>
pub const View_SYSTEM_UI_FLAG_LOW_PROFILE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_FLAG_VISIBLE>
pub const View_SYSTEM_UI_FLAG_VISIBLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#SYSTEM_UI_LAYOUT_FLAGS>
pub const View_SYSTEM_UI_LAYOUT_FLAGS : Int32 = 1536

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_ALIGNMENT_CENTER>
pub const View_TEXT_ALIGNMENT_CENTER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_ALIGNMENT_GRAVITY>
pub const View_TEXT_ALIGNMENT_GRAVITY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_ALIGNMENT_INHERIT>
pub const View_TEXT_ALIGNMENT_INHERIT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_ALIGNMENT_TEXT_END>
pub const View_TEXT_ALIGNMENT_TEXT_END : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_ALIGNMENT_TEXT_START>
pub const View_TEXT_ALIGNMENT_TEXT_START : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_ALIGNMENT_VIEW_END>
pub const View_TEXT_ALIGNMENT_VIEW_END : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_ALIGNMENT_VIEW_START>
pub const View_TEXT_ALIGNMENT_VIEW_START : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_DIRECTION_ANY_RTL>
pub const View_TEXT_DIRECTION_ANY_RTL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_DIRECTION_FIRST_STRONG>
pub const View_TEXT_DIRECTION_FIRST_STRONG : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_DIRECTION_FIRST_STRONG_LTR>
pub const View_TEXT_DIRECTION_FIRST_STRONG_LTR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_DIRECTION_FIRST_STRONG_RTL>
pub const View_TEXT_DIRECTION_FIRST_STRONG_RTL : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_DIRECTION_INHERIT>
pub const View_TEXT_DIRECTION_INHERIT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_DIRECTION_LOCALE>
pub const View_TEXT_DIRECTION_LOCALE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_DIRECTION_LTR>
pub const View_TEXT_DIRECTION_LTR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/View#TEXT_DIRECTION_RTL>
pub const View_TEXT_DIRECTION_RTL : Int32 = 4

///|
let f_view__translation_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"TRANSLATION_X", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#TRANSLATION_X>
pub fn View::get_translation_x() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__translation_x.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
let f_view__translation_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"TRANSLATION_Y", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#TRANSLATION_Y>
pub fn View::get_translation_y() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__translation_y.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
let f_view__translation_z : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"TRANSLATION_Z", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#TRANSLATION_Z>
pub fn View::get_translation_z() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__translation_z.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#VIEW_LOG_TAG>
pub const View_VIEW_LOG_TAG : String = "View"

///|
/// Docs: <https://developer.android.com/reference/android/view/View#VISIBLE>
pub const View_VISIBLE : Int32 = 0

///|
let f_view__window_focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"WINDOW_FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#WINDOW_FOCUSED_STATE_SET>
pub fn View::get_window_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_view__window_focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_view__x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"X", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#X>
pub fn View::get_x() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__x.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
let f_view__y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"Y", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#Y>
pub fn View::get_y() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__y.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
let f_view__z : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/View", b"Z", b"Landroid/util/Property;", true,
)

///|
/// signature: Landroid/util/Property<Landroid/view/View;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/view/View#Z>
pub fn View::get_z() -> @AndroidUtil.Property[
  @JniRuntime.JObject,
  @JniRuntime.JObject,
]? {
  match f_view__z.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidUtil.Property::from_jobject(obj))
  }
}

///|
let m_view__accessibility_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAccessibilityClassName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return the class name of this object to be used for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityClassName()>
pub fn View::accessibility_class_name(self : View) -> @JavaLang.CharSequence? {
  let value = m_view__accessibility_class_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_view__accessibility_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAccessibilityDelegate", b"()Landroid/view/View$AccessibilityDelegate;",
  false,
)

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn View::accessibility_delegate(
  self : View,
) -> View_AccessibilityDelegate? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__accessibility_delegate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View_AccessibilityDelegate::from_jobject(obj))
  }
}

///|
pub fn View::accessibility_delegate_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__accessibility_live_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAccessibilityLiveRegion", b"()I", false,
)

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn View::accessibility_live_region(self : View) -> Int32 {
  let value = m_view__accessibility_live_region.invoke_i32_0(self.0)
  value
}

///|
let m_view__accessibility_node_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAccessibilityNodeProvider", b"()Landroid/view/accessibility/AccessibilityNodeProvider;",
  false,
)

///|
/// Gets the provider for managing a virtual view hierarchy rooted at this View and reported to `android.accessibilityservice.AccessibilityService`s that explore the window content.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityNodeProvider()>
pub fn View::accessibility_node_provider(self : View) -> @JniRuntime.JObject? {
  let value = m_view__accessibility_node_provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_view__accessibility_pane_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAccessibilityPaneTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn View::accessibility_pane_title(
  self : View,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_view__accessibility_pane_title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn View::accessibility_pane_title_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__accessibility_traversal_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAccessibilityTraversalAfter", b"()I", false,
)

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn View::accessibility_traversal_after(self : View) -> Int32 {
  let value = m_view__accessibility_traversal_after.invoke_i32_0(self.0)
  value
}

///|
let m_view__accessibility_traversal_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAccessibilityTraversalBefore", b"()I", false,
)

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn View::accessibility_traversal_before(self : View) -> Int32 {
  let value = m_view__accessibility_traversal_before.invoke_i32_0(self.0)
  value
}

///|
let m_view__add_children_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"addChildrenForAccessibility", b"(Ljava/util/ArrayList;)V",
  false,
)

///|
/// Adds the children of this View relevant for accessibility to the given list as output.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] View::add_children_for_accessibility(
  self : View,
  out_children : T,
) -> Unit {
  m_view__add_children_for_accessibility.invoke_void_obj(
    self.0,
    out_children.as_array_list().as_jobject(),
  )
}

///|
let m_view__add_extra_data_to_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"addExtraDataToAccessibilityNodeInfo", b"(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Adds extra data to an `AccessibilityNodeInfo` based on an explicit request for the additional data.
/// Docs: <https://developer.android.com/reference/android/view/View#addExtraDataToAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] View::add_extra_data_to_accessibility_node_info(
  self : View,
  info : @JniRuntime.JObject,
  extra_data_key : String,
  arguments : T?,
) -> Unit {
  let args = m_view__add_extra_data_to_accessibility_node_info.borrow_args(3)
  let held0 = info.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, extra_data_key)
  let held2 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_view__add_extra_data_to_accessibility_node_info.invoke_void(self.0, args)
  args.drop_locals()
  m_view__add_extra_data_to_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_view__add_focusables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"addFocusables", b"(Ljava/util/ArrayList;I)V", false,
)

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] View::add_focusables(
  self : View,
  views : T,
  direction : Int32,
) -> Unit {
  m_view__add_focusables.invoke_void_obj_i32(
    self.0,
    views.as_array_list().as_jobject(),
    direction,
  )
}

///|
let m_view__add_focusables_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"addFocusables", b"(Ljava/util/ArrayList;II)V", false,
)

///|
/// Adds any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] View::add_focusables_int(
  self : View,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  m_view__add_focusables_int.invoke_void_obj_i32_i32(
    self.0,
    views.as_array_list().as_jobject(),
    direction,
    focusable_mode,
  )
}

///|
let m_view__add_keyboard_navigation_clusters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"addKeyboardNavigationClusters", b"(Ljava/util/Collection;I)V",
  false,
)

///|
/// Adds any keyboard navigation cluster roots that are descendants of this view (possibly including this view if it is a cluster root itself) to views.
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] View::add_keyboard_navigation_clusters(
  self : View,
  views : T,
  direction : Int32,
) -> Unit {
  m_view__add_keyboard_navigation_clusters.invoke_void_obj_i32(
    self.0,
    views.as_collection().as_jobject(),
    direction,
  )
}

///|
let m_view__add_on_attach_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"addOnAttachStateChangeListener", b"(Landroid/view/View$OnAttachStateChangeListener;)V",
  false,
)

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : IsView_OnAttachStateChangeListener] View::add_on_attach_state_change_listener(
  self : View,
  listener : T,
) -> Unit {
  m_view__add_on_attach_state_change_listener.invoke_void_obj(
    self.0,
    listener.as_view_on_attach_state_change_listener().as_jobject(),
  )
}

///|
let m_view__add_on_layout_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"addOnLayoutChangeListener", b"(Landroid/view/View$OnLayoutChangeListener;)V",
  false,
)

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : IsView_OnLayoutChangeListener] View::add_on_layout_change_listener(
  self : View,
  listener : T,
) -> Unit {
  m_view__add_on_layout_change_listener.invoke_void_obj(
    self.0,
    listener.as_view_on_layout_change_listener().as_jobject(),
  )
}

///|
let m_view__add_on_unhandled_key_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"addOnUnhandledKeyEventListener", b"(Landroid/view/View$OnUnhandledKeyEventListener;)V",
  false,
)

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : IsView_OnUnhandledKeyEventListener] View::add_on_unhandled_key_event_listener(
  self : View,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_view__add_on_unhandled_key_event_listener.invoke_void_obj(
    self.0,
    listener.as_view_on_unhandled_key_event_listener().as_jobject(),
  )
}

///|
pub fn View::add_on_unhandled_key_event_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__add_touchables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"addTouchables", b"(Ljava/util/ArrayList;)V", false,
)

///|
/// Add any touchable views that are descendants of this view (possibly including this view if it is touchable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] View::add_touchables(
  self : View,
  views : T,
) -> Unit {
  m_view__add_touchables.invoke_void_obj(
    self.0,
    views.as_array_list().as_jobject(),
  )
}

///|
let m_view__allowed_handwriting_delegate_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAllowedHandwritingDelegatePackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn View::allowed_handwriting_delegate_package_name(
  self : View,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view__allowed_handwriting_delegate_package_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn View::allowed_handwriting_delegate_package_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__allowed_handwriting_delegator_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAllowedHandwritingDelegatorPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn View::allowed_handwriting_delegator_package_name(
  self : View,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view__allowed_handwriting_delegator_package_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn View::allowed_handwriting_delegator_package_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAlpha", b"()F", false,
)

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn View::alpha(self : View) -> Float {
  let value = m_view__alpha.invoke_f32_0(self.0)
  value
}

///|
let m_view__animate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"animate", b"()Landroid/view/ViewPropertyAnimator;", false,
)

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn View::animate(self : View) -> ViewPropertyAnimator? {
  let value = m_view__animate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewPropertyAnimator::from_jobject(obj))
  }
}

///|
let m_view__animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAnimation", b"()Landroid/view/animation/Animation;",
  false,
)

///|
/// Get the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimation()>
pub fn View::animation(self : View) -> @JniRuntime.JObject? {
  let value = m_view__animation.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_view__animation_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAnimationMatrix", b"()Landroid/graphics/Matrix;", false,
)

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn View::animation_matrix(
  self : View,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__animation_matrix.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Matrix::from_jobject(obj))
  }
}

///|
pub fn View::animation_matrix_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__announce_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"announceForAccessibility", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] View::announce_for_accessibility(
  self : View,
  text : T,
) -> Unit {
  m_view__announce_for_accessibility.invoke_void_obj(
    self.0,
    text.to_char_sequence(),
  )
}

///|
let m_view__application_window_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getApplicationWindowToken", b"()Landroid/os/IBinder;",
  false,
)

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn View::application_window_token(self : View) -> @AndroidOs.IBinder? {
  let value = m_view__application_window_token.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_view__attribute_source_resource_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAttributeSourceResourceMap", b"()Ljava/util/Map;", false,
)

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn View::attribute_source_resource_map(
  self : View,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__attribute_source_resource_map.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
pub fn View::attribute_source_resource_map_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__autofill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"autofill", b"(Landroid/util/SparseArray;)V", false,
)

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] View::autofill(
  self : View,
  values : T,
) -> Unit {
  m_view__autofill.invoke_void_obj(
    self.0,
    values.as_sparse_array().as_jobject(),
  )
}

///|
let m_view__autofill_autofill_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"autofill", b"(Landroid/view/autofill/AutofillValue;)V",
  false,
)

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] View::autofill_autofill_value(
  self : View,
  value : T,
) -> Unit {
  m_view__autofill_autofill_value.invoke_void_obj(
    self.0,
    value.as_autofill_value().as_jobject(),
  )
}

///|
let m_view__autofill_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAutofillHints", b"()[Ljava/lang/String;", false,
)

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn View::autofill_hints(
  self : View,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_view__autofill_hints.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_view__autofill_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAutofillId", b"()Landroid/view/autofill/AutofillId;",
  false,
)

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn View::autofill_id(self : View) -> @AndroidViewAutofill.AutofillId? {
  let value = m_view__autofill_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidViewAutofill.AutofillId::from_jobject(obj))
  }
}

///|
let m_view__autofill_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAutofillType", b"()I", false,
)

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn View::autofill_type(self : View) -> Int32 {
  let value = m_view__autofill_type.invoke_i32_0(self.0)
  value
}

///|
let m_view__autofill_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAutofillValue", b"()Landroid/view/autofill/AutofillValue;",
  false,
)

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn View::autofill_value(self : View) -> @AndroidViewAutofill.AutofillValue? {
  let value = m_view__autofill_value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidViewAutofill.AutofillValue::from_jobject(obj))
  }
}

///|
let m_view__awaken_scroll_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"awakenScrollBars", b"()Z", false,
)

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn View::awaken_scroll_bars(self : View) -> Bool {
  let value = m_view__awaken_scroll_bars.invoke_bool_0(self.0)
  value
}

///|
let m_view__awaken_scroll_bars_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"awakenScrollBars", b"(I)Z", false,
)

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn View::awaken_scroll_bars_int(self : View, start_delay : Int32) -> Bool {
  let value = m_view__awaken_scroll_bars_int.invoke_bool_i32(
    self.0,
    start_delay,
  )
  value
}

///|
let m_view__awaken_scroll_bars_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"awakenScrollBars", b"(IZ)Z", false,
)

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn View::awaken_scroll_bars_int_bool(
  self : View,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  let args = m_view__awaken_scroll_bars_int_bool.borrow_args(2)
  args.set_i32(0, start_delay)
  args.set_bool(1, invalidate)
  let value = m_view__awaken_scroll_bars_int_bool.invoke_bool(self.0, args)
  m_view__awaken_scroll_bars_int_bool.release_args()
  value
}

///|
let m_view__background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getBackground", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn View::background(self : View) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_view__background.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_view__background_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getBackgroundTintBlendMode", b"()Landroid/graphics/BlendMode;",
  false,
)

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn View::background_tint_blend_mode(
  self : View,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__background_tint_blend_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.BlendMode::from_jobject(obj))
  }
}

///|
pub fn View::background_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getBackgroundTintList", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn View::background_tint_list(
  self : View,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_view__background_tint_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_view__background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getBackgroundTintMode", b"()Landroid/graphics/PorterDuff$Mode;",
  false,
)

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn View::background_tint_mode(
  self : View,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_view__background_tint_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_view__baseline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getBaseline", b"()I", false,
)

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/view/View#getBaseline()>
pub fn View::baseline(self : View) -> Int32 {
  let value = m_view__baseline.invoke_i32_0(self.0)
  value
}

///|
let m_view__bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getBottom", b"()I", false,
)

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn View::bottom(self : View) -> Int32 {
  let value = m_view__bottom.invoke_i32_0(self.0)
  value
}

///|
let m_view__bottom_fading_edge_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getBottomFadingEdgeStrength", b"()F", false,
)

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn View::bottom_fading_edge_strength(self : View) -> Float {
  let value = m_view__bottom_fading_edge_strength.invoke_f32_0(self.0)
  value
}

///|
let m_view__bottom_padding_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getBottomPaddingOffset", b"()I", false,
)

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn View::bottom_padding_offset(self : View) -> Int32 {
  let value = m_view__bottom_padding_offset.invoke_i32_0(self.0)
  value
}

///|
let m_view__bring_to_front : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"bringToFront", b"()V", false,
)

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn View::bring_to_front(self : View) -> Unit {
  m_view__bring_to_front.invoke_void_0(self.0)
}

///|
let m_view__build_drawing_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"buildDrawingCache", b"()V", false,
)

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn View::build_drawing_cache(self : View) -> Unit {
  m_view__build_drawing_cache.invoke_void_0(self.0)
}

///|
let m_view__build_drawing_cache_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"buildDrawingCache", b"(Z)V", false,
)

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn View::build_drawing_cache_bool(self : View, auto_scale : Bool) -> Unit {
  m_view__build_drawing_cache_bool.invoke_void_bool(self.0, auto_scale)
}

///|
let m_view__build_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"buildLayer", b"()V", false,
)

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn View::build_layer(self : View) -> Unit {
  m_view__build_layer.invoke_void_0(self.0)
}

///|
let m_view__call_on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"callOnClick", b"()Z", false,
)

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn View::call_on_click(self : View) -> Bool {
  let value = m_view__call_on_click.invoke_bool_0(self.0)
  value
}

///|
let m_view__camera_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getCameraDistance", b"()F", false,
)

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn View::camera_distance(self : View) -> Float {
  let value = m_view__camera_distance.invoke_f32_0(self.0)
  value
}

///|
let m_view__can_resolve_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"canResolveLayoutDirection", b"()Z", false,
)

///|
/// Check if layout direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveLayoutDirection()>
pub fn View::can_resolve_layout_direction(self : View) -> Bool {
  let value = m_view__can_resolve_layout_direction.invoke_bool_0(self.0)
  value
}

///|
let m_view__can_resolve_text_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"canResolveTextAlignment", b"()Z", false,
)

///|
/// Check if text alignment resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextAlignment()>
pub fn View::can_resolve_text_alignment(self : View) -> Bool {
  let value = m_view__can_resolve_text_alignment.invoke_bool_0(self.0)
  value
}

///|
let m_view__can_resolve_text_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"canResolveTextDirection", b"()Z", false,
)

///|
/// Check if text direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextDirection()>
pub fn View::can_resolve_text_direction(self : View) -> Bool {
  let value = m_view__can_resolve_text_direction.invoke_bool_0(self.0)
  value
}

///|
let m_view__can_scroll_horizontally : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"canScrollHorizontally", b"(I)Z", false,
)

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn View::can_scroll_horizontally(self : View, direction : Int32) -> Bool {
  let value = m_view__can_scroll_horizontally.invoke_bool_i32(self.0, direction)
  value
}

///|
let m_view__can_scroll_vertically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"canScrollVertically", b"(I)Z", false,
)

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn View::can_scroll_vertically(self : View, direction : Int32) -> Bool {
  let value = m_view__can_scroll_vertically.invoke_bool_i32(self.0, direction)
  value
}

///|
let m_view__cancel_drag_and_drop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"cancelDragAndDrop", b"()V", false,
)

///|
/// Cancels an ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelDragAndDrop()>
pub fn View::cancel_drag_and_drop(self : View) -> Unit {
  m_view__cancel_drag_and_drop.invoke_void_0(self.0)
}

///|
let m_view__cancel_long_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"cancelLongPress", b"()V", false,
)

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn View::cancel_long_press(self : View) -> Unit {
  m_view__cancel_long_press.invoke_void_0(self.0)
}

///|
let m_view__cancel_pending_input_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"cancelPendingInputEvents", b"()V", false,
)

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn View::cancel_pending_input_events(self : View) -> Unit {
  m_view__cancel_pending_input_events.invoke_void_0(self.0)
}

///|
let m_view__check_input_connection_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"checkInputConnectionProxy", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : IsView] View::check_input_connection_proxy(
  self : View,
  view : T,
) -> Bool {
  let value = m_view__check_input_connection_proxy.invoke_bool_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_view__clear_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"clearAnimation", b"()V", false,
)

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn View::clear_animation(self : View) -> Unit {
  m_view__clear_animation.invoke_void_0(self.0)
}

///|
let m_view__clear_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"clearFocus", b"()V", false,
)

///|
/// Called when this view wants to give up focus.
/// Docs: <https://developer.android.com/reference/android/view/View#clearFocus()>
pub fn View::clear_focus(self : View) -> Unit {
  m_view__clear_focus.invoke_void_0(self.0)
}

///|
let m_view__clear_pending_credential_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"clearPendingCredentialRequest", b"()V", false,
)

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn View::clear_pending_credential_request(
  self : View,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_view__clear_pending_credential_request.invoke_void_0(self.0)
}

///|
pub fn View::clear_pending_credential_request_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__clear_view_translation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"clearViewTranslationCallback", b"()V", false,
)

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn View::clear_view_translation_callback(
  self : View,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_view__clear_view_translation_callback.invoke_void_0(self.0)
}

///|
pub fn View::clear_view_translation_callback_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__clip_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getClipBounds", b"()Landroid/graphics/Rect;", false,
)

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn View::clip_bounds(self : View) -> @AndroidGraphics.Rect? {
  let value = m_view__clip_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_view__clip_to_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getClipToOutline", b"()Z", false,
)

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn View::clip_to_outline(self : View) -> Bool {
  let value = m_view__clip_to_outline.invoke_bool_0(self.0)
  value
}

///|
let m_view__combine_measured_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"combineMeasuredStates", b"(II)I", true,
)

///|
/// Merge two states as returned by `#getMeasuredState()`.
/// Docs: <https://developer.android.com/reference/android/view/View#combineMeasuredStates(int,%20int)>
pub fn View::combine_measured_states(
  cur_state : Int32,
  new_state : Int32,
) -> Int32 {
  let args = m_view__combine_measured_states.borrow_args(2)
  args.set_i32(0, cur_state)
  args.set_i32(1, new_state)
  let value = m_view__combine_measured_states.invoke_static_i32(args)
  m_view__combine_measured_states.release_args()
  value
}

///|
let m_view__compute_horizontal_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"computeHorizontalScrollExtent", b"()I", false,
)

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn View::compute_horizontal_scroll_extent(self : View) -> Int32 {
  let value = m_view__compute_horizontal_scroll_extent.invoke_i32_0(self.0)
  value
}

///|
let m_view__compute_horizontal_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"computeHorizontalScrollOffset", b"()I", false,
)

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn View::compute_horizontal_scroll_offset(self : View) -> Int32 {
  let value = m_view__compute_horizontal_scroll_offset.invoke_i32_0(self.0)
  value
}

///|
let m_view__compute_horizontal_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"computeHorizontalScrollRange", b"()I", false,
)

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollRange()>
pub fn View::compute_horizontal_scroll_range(self : View) -> Int32 {
  let value = m_view__compute_horizontal_scroll_range.invoke_i32_0(self.0)
  value
}

///|
let m_view__compute_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"computeScroll", b"()V", false,
)

///|
/// Called by a parent to request that a child update its values for mScrollX and mScrollY if necessary.
/// Docs: <https://developer.android.com/reference/android/view/View#computeScroll()>
pub fn View::compute_scroll(self : View) -> Unit {
  m_view__compute_scroll.invoke_void_0(self.0)
}

///|
let m_view__compute_system_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"computeSystemWindowInsets", b"(Landroid/view/WindowInsets;Landroid/graphics/Rect;)Landroid/view/WindowInsets;",
  false,
)

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : IsWindowInsets, T1 : @AndroidGraphics.IsRect] View::compute_system_window_insets(
  self : View,
  in_ : T0,
  out_local_insets : T1,
) -> WindowInsets? {
  let value = m_view__compute_system_window_insets.invoke_obj_obj_obj(
    self.0,
    in_.as_window_insets().as_jobject(),
    out_local_insets.as_rect().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WindowInsets::from_jobject(obj))
  }
}

///|
let m_view__compute_vertical_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"computeVerticalScrollExtent", b"()I", false,
)

///|
/// Compute the vertical extent of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollExtent()>
pub fn View::compute_vertical_scroll_extent(self : View) -> Int32 {
  let value = m_view__compute_vertical_scroll_extent.invoke_i32_0(self.0)
  value
}

///|
let m_view__compute_vertical_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"computeVerticalScrollOffset", b"()I", false,
)

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn View::compute_vertical_scroll_offset(self : View) -> Int32 {
  let value = m_view__compute_vertical_scroll_offset.invoke_i32_0(self.0)
  value
}

///|
let m_view__compute_vertical_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"computeVerticalScrollRange", b"()I", false,
)

///|
/// Compute the vertical range that the vertical scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollRange()>
pub fn View::compute_vertical_scroll_range(self : View) -> Int32 {
  let value = m_view__compute_vertical_scroll_range.invoke_i32_0(self.0)
  value
}

///|
let m_view__content_capture_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getContentCaptureSession", b"()Landroid/view/contentcapture/ContentCaptureSession;",
  false,
)

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn View::content_capture_session(
  self : View,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__content_capture_session.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidViewContentcapture.ContentCaptureSession::from_jobject(obj))
  }
}

///|
pub fn View::content_capture_session_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getContentDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn View::content_description(self : View) -> @JavaLang.CharSequence? {
  let value = m_view__content_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_view__content_sensitivity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getContentSensitivity", b"()I", false,
)

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn View::content_sensitivity(
  self : View,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_view__content_sensitivity.invoke_i32_0(self.0)
  value
}

///|
pub fn View::content_sensitivity_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getContext", b"()Landroid/content/Context;", false,
)

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn View::context(self : View) -> @AndroidContent.Context {
  let value = m_view__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_view__context_menu_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getContextMenuInfo", b"()Landroid/view/ContextMenu$ContextMenuInfo;",
  false,
)

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn View::context_menu_info(self : View) -> ContextMenu_ContextMenuInfo? {
  let value = m_view__context_menu_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ContextMenu_ContextMenuInfo::from_jobject(obj))
  }
}

///|
let m_view__create_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"createAccessibilityNodeInfo", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Returns an `AccessibilityNodeInfo` representing this view from the point of view of an `android.accessibilityservice.AccessibilityService`.
/// Docs: <https://developer.android.com/reference/android/view/View#createAccessibilityNodeInfo()>
pub fn View::create_accessibility_node_info(
  self : View,
) -> @JniRuntime.JObject? {
  let value = m_view__create_accessibility_node_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_view__create_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"createContextMenu", b"(Landroid/view/ContextMenu;)V", false,
)

///|
/// Show the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#createContextMenu(android.view.ContextMenu)>
pub fn[T : IsContextMenu] View::create_context_menu(
  self : View,
  menu : T,
) -> Unit {
  m_view__create_context_menu.invoke_void_obj(
    self.0,
    menu.as_context_menu().as_jobject(),
  )
}

///|
let m_view__default_focus_highlight_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getDefaultFocusHighlightEnabled", b"()Z", false,
)

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn View::default_focus_highlight_enabled(self : View) -> Bool {
  let value = m_view__default_focus_highlight_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__destroy_drawing_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"destroyDrawingCache", b"()V", false,
)

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn View::destroy_drawing_cache(self : View) -> Unit {
  m_view__destroy_drawing_cache.invoke_void_0(self.0)
}

///|
let m_view__dispatch_apply_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchApplyWindowInsets", b"(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;",
  false,
)

///|
/// Request to apply the given window insets to this view or another view in its subtree.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : IsWindowInsets] View::dispatch_apply_window_insets(
  self : View,
  insets : T,
) -> WindowInsets? {
  let value = m_view__dispatch_apply_window_insets.invoke_obj_obj(
    self.0,
    insets.as_window_insets().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WindowInsets::from_jobject(obj))
  }
}

///|
let m_view__dispatch_captured_pointer_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchCapturedPointerEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Pass a captured pointer event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::dispatch_captured_pointer_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__dispatch_captured_pointer_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Dispatch a notification about a resource configuration change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] View::dispatch_configuration_changed(
  self : View,
  new_config : T,
) -> Unit {
  m_view__dispatch_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_view__dispatch_create_view_translation_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchCreateViewTranslationRequest", b"(Ljava/util/Map;[ILandroid/view/translation/TranslationCapability;Ljava/util/List;)V",
  false,
)

///|
/// Dispatch to collect the `ViewTranslationRequest`s for translation purpose by traversing the hierarchy when the app requests ui translation.
/// signature: (Ljava/util/Map<Landroid/view/autofill/AutofillId;[J>;[ILandroid/view/translation/TranslationCapability;Ljava/util/List<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCreateViewTranslationRequest(java.util.Map,%20int[],%20android.view.translation.TranslationCapability,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T2 : @AndroidViewTranslation.IsTranslationCapability,
  T3 : @JavaUtil.IsList,
] View::dispatch_create_view_translation_request(
  self : View,
  view_ids : T0,
  supported_formats : @JniRuntime.JIntArray,
  capability : T2,
  requests : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_view__dispatch_create_view_translation_request.borrow_args(4)
  let held0 = view_ids.as_map().as_jobject()
  args.set_obj(0, held0)
  let held1 = supported_formats.as_jobject()
  args.set_obj(1, held1)
  let held2 = capability.as_translation_capability().as_jobject()
  args.set_obj(2, held2)
  let held3 = requests.as_list().as_jobject()
  args.set_obj(3, held3)
  m_view__dispatch_create_view_translation_request.invoke_void(self.0, args)
  m_view__dispatch_create_view_translation_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn View::dispatch_create_view_translation_request_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__dispatch_display_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchDisplayHint", b"(I)V", false,
)

///|
/// Dispatch a hint about whether this view is displayed.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDisplayHint(int)>
pub fn View::dispatch_display_hint(self : View, hint : Int32) -> Unit {
  m_view__dispatch_display_hint.invoke_void_i32(self.0, hint)
}

///|
let m_view__dispatch_drag_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchDragEvent", b"(Landroid/view/DragEvent;)Z", false,
)

///|
/// Detects if this View is enabled and has a drag event listener.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : IsDragEvent] View::dispatch_drag_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__dispatch_drag_event.invoke_bool_obj(
    self.0,
    event.as_drag_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchDraw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Called by draw to draw the child views.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] View::dispatch_draw(
  self : View,
  canvas : T,
) -> Unit {
  m_view__dispatch_draw.invoke_void_obj(self.0, canvas.as_canvas().as_jobject())
}

///|
let m_view__dispatch_drawable_hotspot_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchDrawableHotspotChanged", b"(FF)V", false,
)

///|
/// Dispatches drawableHotspotChanged to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDrawableHotspotChanged(float,%20float)>
pub fn View::dispatch_drawable_hotspot_changed(
  self : View,
  x : Float,
  y : Float,
) -> Unit {
  m_view__dispatch_drawable_hotspot_changed.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_view__dispatch_finish_temporary_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchFinishTemporaryDetach", b"()V", false,
)

///|
/// Dispatch `#onFinishTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchFinishTemporaryDetach()>
pub fn View::dispatch_finish_temporary_detach(self : View) -> Unit {
  m_view__dispatch_finish_temporary_detach.invoke_void_0(self.0)
}

///|
let m_view__dispatch_generic_focused_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchGenericFocusedEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Dispatch a generic motion event to the currently focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::dispatch_generic_focused_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__dispatch_generic_focused_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::dispatch_generic_motion_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__dispatch_generic_motion_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_generic_pointer_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchGenericPointerEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Dispatch a generic motion event to the view under the first pointer.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::dispatch_generic_pointer_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__dispatch_generic_pointer_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_hover_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchHoverEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Dispatch a hover event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::dispatch_hover_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__dispatch_hover_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z", false,
)

///|
/// Dispatch a key event to the next view on the focus path.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] View::dispatch_key_event(self : View, event : T) -> Bool {
  let value = m_view__dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_key_event_pre_ime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchKeyEventPreIme", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Dispatch a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] View::dispatch_key_event_pre_ime(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__dispatch_key_event_pre_ime.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_key_shortcut_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchKeyShortcutEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Dispatches a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] View::dispatch_key_shortcut_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__dispatch_key_shortcut_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchNestedFling", b"(FFZ)Z", false,
)

///|
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedFling(float,%20float,%20boolean)>
pub fn View::dispatch_nested_fling(
  self : View,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  let args = m_view__dispatch_nested_fling.borrow_args(3)
  args.set_f32(0, velocity_x)
  args.set_f32(1, velocity_y)
  args.set_bool(2, consumed)
  let value = m_view__dispatch_nested_fling.invoke_bool(self.0, args)
  m_view__dispatch_nested_fling.release_args()
  value
}

///|
let m_view__dispatch_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchNestedPreFling", b"(FF)Z", false,
)

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn View::dispatch_nested_pre_fling(
  self : View,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_view__dispatch_nested_pre_fling.borrow_args(2)
  args.set_f32(0, velocity_x)
  args.set_f32(1, velocity_y)
  let value = m_view__dispatch_nested_pre_fling.invoke_bool(self.0, args)
  m_view__dispatch_nested_pre_fling.release_args()
  value
}

///|
let m_view__dispatch_nested_pre_perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchNestedPrePerformAccessibilityAction", b"(ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] View::dispatch_nested_pre_perform_accessibility_action(
  self : View,
  action : Int32,
  arguments : T?,
) -> Bool {
  let args = m_view__dispatch_nested_pre_perform_accessibility_action.borrow_args(
    2,
  )
  args.set_i32(0, action)
  let held1 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_view__dispatch_nested_pre_perform_accessibility_action.invoke_bool(
    self.0,
    args,
  )
  m_view__dispatch_nested_pre_perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view__dispatch_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchNestedPreScroll", b"(II[I[I)Z", false,
)

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn View::dispatch_nested_pre_scroll(
  self : View,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  let args = m_view__dispatch_nested_pre_scroll.borrow_args(4)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = match consumed {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_view__dispatch_nested_pre_scroll.invoke_bool(self.0, args)
  m_view__dispatch_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_view__dispatch_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchNestedScroll", b"(IIII[I)Z", false,
)

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn View::dispatch_nested_scroll(
  self : View,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  let args = m_view__dispatch_nested_scroll.borrow_args(5)
  args.set_i32(0, dx_consumed)
  args.set_i32(1, dy_consumed)
  args.set_i32(2, dx_unconsumed)
  args.set_i32(3, dy_unconsumed)
  let held4 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_view__dispatch_nested_scroll.invoke_bool(self.0, args)
  m_view__dispatch_nested_scroll.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_view__dispatch_pointer_capture_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchPointerCaptureChanged", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchPointerCaptureChanged(boolean)>
pub fn View::dispatch_pointer_capture_changed(
  self : View,
  has_capture : Bool,
) -> Unit {
  m_view__dispatch_pointer_capture_changed.invoke_void_bool(self.0, has_capture)
}

///|
let m_view__dispatch_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchPopulateAccessibilityEvent", b"(Landroid/view/accessibility/AccessibilityEvent;)Z",
  false,
)

///|
/// Dispatches an `AccessibilityEvent` to the `View` to add the text content of the view and its children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn View::dispatch_populate_accessibility_event(
  self : View,
  event : @JniRuntime.JObject,
) -> Bool {
  let value = m_view__dispatch_populate_accessibility_event.invoke_bool_obj(
    self.0,
    event.as_jobject(),
  )
  value
}

///|
let m_view__dispatch_provide_autofill_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchProvideAutofillStructure", b"(Landroid/view/ViewStructure;I)V",
  false,
)

///|
/// Dispatches creation of a `ViewStructure`s for autofill purposes down the hierarchy, when an Assist structure is being created as part of an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : IsViewStructure] View::dispatch_provide_autofill_structure(
  self : View,
  structure : T,
  flags : Int32,
) -> Unit {
  m_view__dispatch_provide_autofill_structure.invoke_void_obj_i32(
    self.0,
    structure.as_view_structure().as_jobject(),
    flags,
  )
}

///|
let m_view__dispatch_provide_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchProvideStructure", b"(Landroid/view/ViewStructure;)V",
  false,
)

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : IsViewStructure] View::dispatch_provide_structure(
  self : View,
  structure : T,
) -> Unit {
  m_view__dispatch_provide_structure.invoke_void_obj(
    self.0,
    structure.as_view_structure().as_jobject(),
  )
}

///|
let m_view__dispatch_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchRestoreInstanceState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// Called by `#restoreHierarchyState(android.util.SparseArray)` to retrieve the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] View::dispatch_restore_instance_state(
  self : View,
  container : T,
) -> Unit {
  m_view__dispatch_restore_instance_state.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_view__dispatch_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchSaveInstanceState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// Called by `#saveHierarchyState(android.util.SparseArray)` to store the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] View::dispatch_save_instance_state(
  self : View,
  container : T,
) -> Unit {
  m_view__dispatch_save_instance_state.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_view__dispatch_scroll_capture_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchScrollCaptureSearch", b"(Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Dispatch a scroll capture search request down the view hierarchy.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] View::dispatch_scroll_capture_search(
  self : View,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_view__dispatch_scroll_capture_search.borrow_args(3)
  let held0 = local_visible_rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = window_offset.as_point().as_jobject()
  args.set_obj(1, held1)
  let held2 = targets.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_view__dispatch_scroll_capture_search.invoke_void(self.0, args)
  m_view__dispatch_scroll_capture_search.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn View::dispatch_scroll_capture_search_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__dispatch_set_activated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchSetActivated", b"(Z)V", false,
)

///|
/// Dispatch setActivated to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetActivated(boolean)>
pub fn View::dispatch_set_activated(self : View, activated : Bool) -> Unit {
  m_view__dispatch_set_activated.invoke_void_bool(self.0, activated)
}

///|
let m_view__dispatch_set_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchSetPressed", b"(Z)V", false,
)

///|
/// Dispatch setPressed to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetPressed(boolean)>
pub fn View::dispatch_set_pressed(self : View, pressed : Bool) -> Unit {
  m_view__dispatch_set_pressed.invoke_void_bool(self.0, pressed)
}

///|
let m_view__dispatch_set_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchSetSelected", b"(Z)V", false,
)

///|
/// Dispatch setSelected to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetSelected(boolean)>
pub fn View::dispatch_set_selected(self : View, selected : Bool) -> Unit {
  m_view__dispatch_set_selected.invoke_void_bool(self.0, selected)
}

///|
let m_view__dispatch_start_temporary_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchStartTemporaryDetach", b"()V", false,
)

///|
/// Dispatch `#onStartTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchStartTemporaryDetach()>
pub fn View::dispatch_start_temporary_detach(self : View) -> Unit {
  m_view__dispatch_start_temporary_detach.invoke_void_0(self.0)
}

///|
let m_view__dispatch_system_ui_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchSystemUiVisibilityChanged", b"(I)V", false,
)

///|
/// Dispatch callbacks to `#setOnSystemUiVisibilityChangeListener` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSystemUiVisibilityChanged(int)>
pub fn View::dispatch_system_ui_visibility_changed(
  self : View,
  visibility : Int32,
) -> Unit {
  m_view__dispatch_system_ui_visibility_changed.invoke_void_i32(
    self.0,
    visibility,
  )
}

///|
let m_view__dispatch_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Pass the touch screen motion event down to the target view, or this view if it is the target.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::dispatch_touch_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__dispatch_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchTrackballEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Pass a trackball motion event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::dispatch_trackball_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__dispatch_trackball_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__dispatch_unhandled_move : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchUnhandledMove", b"(Landroid/view/View;I)Z", false,
)

///|
/// This method is the last chance for the focused view and its ancestors to respond to an arrow key.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : IsView] View::dispatch_unhandled_move(
  self : View,
  focused : T,
  direction : Int32,
) -> Bool {
  let args = m_view__dispatch_unhandled_move.borrow_args(2)
  let held0 = focused.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_view__dispatch_unhandled_move.invoke_bool(self.0, args)
  m_view__dispatch_unhandled_move.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view__dispatch_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchVisibilityChanged", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Dispatch a view visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : IsView] View::dispatch_visibility_changed(
  self : View,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  m_view__dispatch_visibility_changed.invoke_void_obj_i32(
    self.0,
    changed_view.as_view().as_jobject(),
    visibility,
  )
}

///|
let m_view__dispatch_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchWindowFocusChanged", b"(Z)V", false,
)

///|
/// Called when the window containing this view gains or loses window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowFocusChanged(boolean)>
pub fn View::dispatch_window_focus_changed(
  self : View,
  has_focus : Bool,
) -> Unit {
  m_view__dispatch_window_focus_changed.invoke_void_bool(self.0, has_focus)
}

///|
let m_view__dispatch_window_insets_animation_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchWindowInsetsAnimationEnd", b"(Landroid/view/WindowInsetsAnimation;)V",
  false,
)

///|
/// Dispatches `WindowInsetsAnimation.Callback#onEnd(WindowInsetsAnimation)` when Window Insets animation ends.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationEnd(android.view.WindowInsetsAnimation)>
pub fn[T : IsWindowInsetsAnimation] View::dispatch_window_insets_animation_end(
  self : View,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_view__dispatch_window_insets_animation_end.invoke_void_obj(
    self.0,
    animation.as_window_insets_animation().as_jobject(),
  )
}

///|
pub fn View::dispatch_window_insets_animation_end_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__dispatch_window_insets_animation_prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchWindowInsetsAnimationPrepare", b"(Landroid/view/WindowInsetsAnimation;)V",
  false,
)

///|
/// Dispatches `WindowInsetsAnimation.Callback#onPrepare(WindowInsetsAnimation)` when Window Insets animation is being prepared.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : IsWindowInsetsAnimation] View::dispatch_window_insets_animation_prepare(
  self : View,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_view__dispatch_window_insets_animation_prepare.invoke_void_obj(
    self.0,
    animation.as_window_insets_animation().as_jobject(),
  )
}

///|
pub fn View::dispatch_window_insets_animation_prepare_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__dispatch_window_insets_animation_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchWindowInsetsAnimationProgress", b"(Landroid/view/WindowInsets;Ljava/util/List;)Landroid/view/WindowInsets;",
  false,
)

///|
/// Dispatches `WindowInsetsAnimation.Callback#onProgress(WindowInsets, List)` when Window Insets animation makes progress.
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : IsWindowInsets, T1 : @JavaUtil.IsList] View::dispatch_window_insets_animation_progress(
  self : View,
  insets : T0,
  running_animations : T1,
) -> WindowInsets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view__dispatch_window_insets_animation_progress.invoke_obj_obj_obj(
    self.0,
    insets.as_window_insets().as_jobject(),
    running_animations.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
pub fn View::dispatch_window_insets_animation_progress_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__dispatch_window_insets_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchWindowInsetsAnimationStart", b"(Landroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;)Landroid/view/WindowInsetsAnimation$Bounds;",
  false,
)

///|
/// Dispatches `WindowInsetsAnimation.Callback#onStart(WindowInsetsAnimation, Bounds)` when Window Insets animation is started.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[T0 : IsWindowInsetsAnimation, T1 : IsWindowInsetsAnimation_Bounds] View::dispatch_window_insets_animation_start(
  self : View,
  animation : T0,
  bounds : T1,
) -> WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view__dispatch_window_insets_animation_start.invoke_obj_obj_obj(
    self.0,
    animation.as_window_insets_animation().as_jobject(),
    bounds.as_window_insets_animation_bounds().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimation_Bounds::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsAnimation_Bounds::from_jobject(obj)
  }
}

///|
pub fn View::dispatch_window_insets_animation_start_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__dispatch_window_system_ui_visiblity_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchWindowSystemUiVisiblityChanged", b"(I)V", false,
)

///|
/// Dispatch callbacks to `#onWindowSystemUiVisibilityChanged(int)` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn View::dispatch_window_system_ui_visiblity_changed(
  self : View,
  visible : Int32,
) -> Unit {
  m_view__dispatch_window_system_ui_visiblity_changed.invoke_void_i32(
    self.0,
    visible,
  )
}

///|
let m_view__dispatch_window_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchWindowVisibilityChanged", b"(I)V", false,
)

///|
/// Dispatch a window visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowVisibilityChanged(int)>
pub fn View::dispatch_window_visibility_changed(
  self : View,
  visibility : Int32,
) -> Unit {
  m_view__dispatch_window_visibility_changed.invoke_void_i32(self.0, visibility)
}

///|
let m_view__display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getDisplay", b"()Landroid/view/Display;", false,
)

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn View::display(self : View) -> Display? {
  let value = m_view__display.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Display::from_jobject(obj))
  }
}

///|
let m_view__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"draw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Manually render this view (and all of its children) to the given Canvas.
/// Docs: <https://developer.android.com/reference/android/view/View#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] View::draw(
  self : View,
  canvas : T,
) -> Unit {
  m_view__draw.invoke_void_obj(self.0, canvas.as_canvas().as_jobject())
}

///|
let m_view__drawable_hotspot_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"drawableHotspotChanged", b"(FF)V", false,
)

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn View::drawable_hotspot_changed(
  self : View,
  x : Float,
  y : Float,
) -> Unit {
  m_view__drawable_hotspot_changed.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_view__drawable_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getDrawableState", b"()[I", false,
)

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn View::drawable_state(self : View) -> @JniRuntime.JIntArray? {
  let value = m_view__drawable_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_view__drawable_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"drawableStateChanged", b"()V", false,
)

///|
/// This function is called whenever the state of the view changes in such a way that it impacts the state of drawables being shown.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableStateChanged()>
pub fn View::drawable_state_changed(self : View) -> Unit {
  m_view__drawable_state_changed.invoke_void_0(self.0)
}

///|
let m_view__drawing_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getDrawingCache", b"()Landroid/graphics/Bitmap;", false,
)

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn View::drawing_cache(self : View) -> @AndroidGraphics.Bitmap? {
  let value = m_view__drawing_cache.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_view__drawing_cache_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getDrawingCacheBackgroundColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn View::drawing_cache_background_color(self : View) -> Int32 {
  let value = m_view__drawing_cache_background_color.invoke_i32_0(self.0)
  value
}

///|
let m_view__drawing_cache_quality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getDrawingCacheQuality", b"()I", false,
)

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn View::drawing_cache_quality(self : View) -> Int32 {
  let value = m_view__drawing_cache_quality.invoke_i32_0(self.0)
  value
}

///|
let m_view__drawing_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getDrawingTime", b"()J", false,
)

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn View::drawing_time(self : View) -> Int64 {
  let value = m_view__drawing_time.invoke_i64_0(self.0)
  value
}

///|
let m_view__elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getElevation", b"()F", false,
)

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn View::elevation(self : View) -> Float {
  let value = m_view__elevation.invoke_f32_0(self.0)
  value
}

///|
let m_view__explicit_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getExplicitStyle", b"()I", false,
)

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn View::explicit_style(self : View) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__explicit_style.invoke_i32_0(self.0)
  value
}

///|
pub fn View::explicit_style_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__filter_touches_when_obscured : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getFilterTouchesWhenObscured", b"()Z", false,
)

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn View::filter_touches_when_obscured(self : View) -> Bool {
  let value = m_view__filter_touches_when_obscured.invoke_bool_0(self.0)
  value
}

///|
let m_view__find_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"findFocus", b"()Landroid/view/View;", false,
)

///|
/// Find the view in the hierarchy rooted at this view that currently has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#findFocus()>
pub fn View::find_focus(self : View) -> View? {
  let value = m_view__find_focus.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view__find_on_back_invoked_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"findOnBackInvokedDispatcher", b"()Landroid/window/OnBackInvokedDispatcher;",
  false,
)

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn View::find_on_back_invoked_dispatcher(
  self : View,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_view__find_on_back_invoked_dispatcher.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidWindow.OnBackInvokedDispatcher::from_jobject(obj))
  }
}

///|
pub fn View::find_on_back_invoked_dispatcher_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_view__find_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"findViewById", b"(I)Landroid/view/View;", false,
)

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn View::find_view_by_id(self : View, id : Int32) -> View? {
  let value = m_view__find_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view__find_view_with_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"findViewWithTag", b"(Ljava/lang/Object;)Landroid/view/View;",
  false,
)

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] View::find_view_with_tag(
  self : View,
  tag : W,
) -> View? {
  let value = m_view__find_view_with_tag.invoke_obj_obj(
    self.0,
    tag.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view__find_views_with_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"findViewsWithText", b"(Ljava/util/ArrayList;Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Finds the Views that contain given text.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] View::find_views_with_text(
  self : View,
  out_views : T0,
  searched : T1,
  flags : Int32,
) -> Unit {
  let args = m_view__find_views_with_text.borrow_args(3)
  let held0 = out_views.as_array_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = searched.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_view__find_views_with_text.invoke_void(self.0, args)
  m_view__find_views_with_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view__fit_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"fitSystemWindows", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::fit_system_windows(
  self : View,
  insets : T,
) -> Bool {
  let value = m_view__fit_system_windows.invoke_bool_obj(
    self.0,
    insets.as_rect().as_jobject(),
  )
  value
}

///|
let m_view__fits_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getFitsSystemWindows", b"()Z", false,
)

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn View::fits_system_windows(self : View) -> Bool {
  let value = m_view__fits_system_windows.invoke_bool_0(self.0)
  value
}

///|
let m_view__focus_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"focusSearch", b"(I)Landroid/view/View;", false,
)

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn View::focus_search(self : View, direction : Int32) -> View? {
  let value = m_view__focus_search.invoke_obj_i32(self.0, direction)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view__focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getFocusable", b"()I", false,
)

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn View::focusable(self : View) -> Int32 {
  let value = m_view__focusable.invoke_i32_0(self.0)
  value
}

///|
let m_view__force_has_overlapping_rendering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"forceHasOverlappingRendering", b"(Z)V", false,
)

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn View::force_has_overlapping_rendering(
  self : View,
  has_overlapping_rendering : Bool,
) -> Unit {
  m_view__force_has_overlapping_rendering.invoke_void_bool(
    self.0,
    has_overlapping_rendering,
  )
}

///|
let m_view__force_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"forceLayout", b"()V", false,
)

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn View::force_layout(self : View) -> Unit {
  m_view__force_layout.invoke_void_0(self.0)
}

///|
let m_view__foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getForeground", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn View::foreground(self : View) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_view__foreground.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_view__foreground_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getForegroundGravity", b"()I", false,
)

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn View::foreground_gravity(self : View) -> Int32 {
  let value = m_view__foreground_gravity.invoke_i32_0(self.0)
  value
}

///|
let m_view__foreground_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getForegroundTintBlendMode", b"()Landroid/graphics/BlendMode;",
  false,
)

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn View::foreground_tint_blend_mode(
  self : View,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__foreground_tint_blend_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.BlendMode::from_jobject(obj))
  }
}

///|
pub fn View::foreground_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__foreground_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getForegroundTintList", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn View::foreground_tint_list(
  self : View,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_view__foreground_tint_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_view__foreground_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getForegroundTintMode", b"()Landroid/graphics/PorterDuff$Mode;",
  false,
)

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn View::foreground_tint_mode(
  self : View,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_view__foreground_tint_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_view__frame_content_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getFrameContentVelocity", b"()F", false,
)

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn View::frame_content_velocity(
  self : View,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_view__frame_content_velocity.invoke_f32_0(self.0)
  value
}

///|
pub fn View::frame_content_velocity_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__gather_transparent_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"gatherTransparentRegion", b"(Landroid/graphics/Region;)Z",
  false,
)

///|
/// This is used by the ViewRoot to perform an optimization when the view hierarchy contains one or several SurfaceView.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] View::gather_transparent_region(
  self : View,
  region : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match region {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_region().as_jobject()
  }
  let value = m_view__gather_transparent_region.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn View::gather_transparent_region_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__generate_display_hash : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"generateDisplayHash", b"(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/concurrent/Executor;Landroid/view/displayhash/DisplayHashResultCallback;)V",
  false,
)

///|
/// Called to generate a `DisplayHash` for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#generateDisplayHash(java.lang.String,%20android.graphics.Rect,%20java.util.concurrent.Executor,%20android.view.displayhash.DisplayHashResultCallback)>
pub fn[
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidViewDisplayhash.IsDisplayHashResultCallback,
] View::generate_display_hash(
  self : View,
  hash_algorithm : String,
  bounds : T1?,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_view__generate_display_hash.borrow_args(4)
  args.set_string(0, hash_algorithm)
  let held1 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_display_hash_result_callback().as_jobject()
  args.set_obj(3, held3)
  m_view__generate_display_hash.invoke_void(self.0, args)
  args.drop_locals()
  m_view__generate_display_hash.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn View::generate_display_hash_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__generate_view_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"generateViewId", b"()I", true,
)

///|
/// Generate a value suitable for use in `#setId(int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#generateViewId()>
pub fn View::generate_view_id() -> Int32 {
  let value = m_view__generate_view_id.invoke_static_i32_0()
  value
}

///|
let m_view__get_attribute_resolution_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getAttributeResolutionStack", b"(I)[I", false,
)

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn View::get_attribute_resolution_stack(
  self : View,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__get_attribute_resolution_stack.invoke_obj_i32(
    self.0,
    attribute,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn View::get_attribute_resolution_stack_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__get_clip_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getClipBounds", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::get_clip_bounds(
  self : View,
  out_rect : T,
) -> Bool {
  let value = m_view__get_clip_bounds.invoke_bool_obj(
    self.0,
    out_rect.as_rect().as_jobject(),
  )
  value
}

///|
let m_view__get_default_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getDefaultSize", b"(II)I", true,
)

///|
/// Utility to return a default size.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultSize(int,%20int)>
pub fn View::get_default_size(size : Int32, measure_spec : Int32) -> Int32 {
  let args = m_view__get_default_size.borrow_args(2)
  args.set_i32(0, size)
  args.set_i32(1, measure_spec)
  let value = m_view__get_default_size.invoke_static_i32(args)
  m_view__get_default_size.release_args()
  value
}

///|
let m_view__get_drawing_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getDrawingCache", b"(Z)Landroid/graphics/Bitmap;", false,
)

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn View::get_drawing_cache(
  self : View,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  let args = m_view__get_drawing_cache.borrow_args(1)
  args.set_bool(0, auto_scale)
  let value = m_view__get_drawing_cache.invoke_obj(self.0, args)
  m_view__get_drawing_cache.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_view__get_drawing_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getDrawingRect", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::get_drawing_rect(
  self : View,
  out_rect : T,
) -> Unit {
  m_view__get_drawing_rect.invoke_void_obj(
    self.0,
    out_rect.as_rect().as_jobject(),
  )
}

///|
let m_view__get_focusables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getFocusables", b"(I)Ljava/util/ArrayList;", false,
)

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn View::get_focusables(
  self : View,
  direction : Int32,
) -> @JavaUtil.ArrayList[View]? {
  let value = m_view__get_focusables.invoke_obj_i32(self.0, direction)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_view__get_focused_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getFocusedRect", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::get_focused_rect(
  self : View,
  r : T,
) -> Unit {
  m_view__get_focused_rect.invoke_void_obj(self.0, r.as_rect().as_jobject())
}

///|
let m_view__get_global_visible_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getGlobalVisibleRect", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::get_global_visible_rect(
  self : View,
  r : T,
) -> Bool {
  let value = m_view__get_global_visible_rect.invoke_bool_obj(
    self.0,
    r.as_rect().as_jobject(),
  )
  value
}

///|
let m_view__get_global_visible_rect_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getGlobalVisibleRect", b"(Landroid/graphics/Rect;Landroid/graphics/Point;)Z",
  false,
)

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] View::get_global_visible_rect_point(
  self : View,
  r : T0,
  global_offset : T1,
) -> Bool {
  let args = m_view__get_global_visible_rect_point.borrow_args(2)
  let held0 = r.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = global_offset.as_point().as_jobject()
  args.set_obj(1, held1)
  let value = m_view__get_global_visible_rect_point.invoke_bool(self.0, args)
  m_view__get_global_visible_rect_point.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view__get_has_overlapping_rendering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHasOverlappingRendering", b"()Z", false,
)

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn View::get_has_overlapping_rendering(self : View) -> Bool {
  let value = m_view__get_has_overlapping_rendering.invoke_bool_0(self.0)
  value
}

///|
let m_view__get_hit_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHitRect", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::get_hit_rect(
  self : View,
  out_rect : T,
) -> Unit {
  m_view__get_hit_rect.invoke_void_obj(self.0, out_rect.as_rect().as_jobject())
}

///|
let m_view__get_local_visible_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLocalVisibleRect", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::get_local_visible_rect(
  self : View,
  r : T,
) -> Bool {
  let value = m_view__get_local_visible_rect.invoke_bool_obj(
    self.0,
    r.as_rect().as_jobject(),
  )
  value
}

///|
let m_view__get_location_in_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLocationInSurface", b"([I)V", false,
)

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn View::get_location_in_surface(
  self : View,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view__get_location_in_surface.invoke_void_obj(self.0, location.as_jobject())
}

///|
pub fn View::get_location_in_surface_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__get_location_in_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLocationInWindow", b"([I)V", false,
)

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn View::get_location_in_window(
  self : View,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  m_view__get_location_in_window.invoke_void_obj(
    self.0,
    out_location.as_jobject(),
  )
}

///|
let m_view__get_location_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLocationOnScreen", b"([I)V", false,
)

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn View::get_location_on_screen(
  self : View,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  m_view__get_location_on_screen.invoke_void_obj(
    self.0,
    out_location.as_jobject(),
  )
}

///|
let m_view__get_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTag", b"(I)Ljava/lang/Object;", false,
)

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn View::get_tag(self : View, key : Int32) -> @JavaLang.Object? {
  let value = m_view__get_tag.invoke_obj_i32(self.0, key)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_view__get_window_visible_display_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getWindowVisibleDisplayFrame", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::get_window_visible_display_frame(
  self : View,
  out_rect : T,
) -> Unit {
  m_view__get_window_visible_display_frame.invoke_void_obj(
    self.0,
    out_rect.as_rect().as_jobject(),
  )
}

///|
let m_view__handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHandler", b"()Landroid/os/Handler;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn View::handler(self : View) -> @AndroidOs.Handler? {
  let value = m_view__handler.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Handler::from_jobject(obj))
  }
}

///|
let m_view__handwriting_bounds_offset_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHandwritingBoundsOffsetBottom", b"()F", false,
)

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn View::handwriting_bounds_offset_bottom(
  self : View,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view__handwriting_bounds_offset_bottom.invoke_f32_0(self.0)
  value
}

///|
pub fn View::handwriting_bounds_offset_bottom_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__handwriting_bounds_offset_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHandwritingBoundsOffsetLeft", b"()F", false,
)

///|
/// Return the amount of offset applied to the left edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetLeft()>
pub fn View::handwriting_bounds_offset_left(
  self : View,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view__handwriting_bounds_offset_left.invoke_f32_0(self.0)
  value
}

///|
pub fn View::handwriting_bounds_offset_left_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__handwriting_bounds_offset_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHandwritingBoundsOffsetRight", b"()F", false,
)

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn View::handwriting_bounds_offset_right(
  self : View,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view__handwriting_bounds_offset_right.invoke_f32_0(self.0)
  value
}

///|
pub fn View::handwriting_bounds_offset_right_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__handwriting_bounds_offset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHandwritingBoundsOffsetTop", b"()F", false,
)

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn View::handwriting_bounds_offset_top(
  self : View,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view__handwriting_bounds_offset_top.invoke_f32_0(self.0)
  value
}

///|
pub fn View::handwriting_bounds_offset_top_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__handwriting_delegate_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHandwritingDelegateFlags", b"()I", false,
)

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn View::handwriting_delegate_flags(
  self : View,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_view__handwriting_delegate_flags.invoke_i32_0(self.0)
  value
}

///|
pub fn View::handwriting_delegate_flags_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__handwriting_delegator_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHandwritingDelegatorCallback", b"()Ljava/lang/Runnable;",
  false,
)

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn View::handwriting_delegator_callback(
  self : View,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view__handwriting_delegator_callback.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Runnable::from_jobject(obj))
  }
}

///|
pub fn View::handwriting_delegator_callback_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__has_explicit_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"hasExplicitFocusable", b"()Z", false,
)

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn View::has_explicit_focusable(self : View) -> Bool {
  let value = m_view__has_explicit_focusable.invoke_bool_0(self.0)
  value
}

///|
let m_view__has_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"hasFocus", b"()Z", false,
)

///|
/// Returns true if this view has focus itself, or is the ancestor of the view that has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocus()>
pub fn View::has_focus(self : View) -> Bool {
  let value = m_view__has_focus.invoke_bool_0(self.0)
  value
}

///|
let m_view__has_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"hasFocusable", b"()Z", false,
)

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn View::has_focusable(self : View) -> Bool {
  let value = m_view__has_focusable.invoke_bool_0(self.0)
  value
}

///|
let m_view__has_nested_scrolling_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"hasNestedScrollingParent", b"()Z", false,
)

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn View::has_nested_scrolling_parent(self : View) -> Bool {
  let value = m_view__has_nested_scrolling_parent.invoke_bool_0(self.0)
  value
}

///|
let m_view__has_on_click_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"hasOnClickListeners", b"()Z", false,
)

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn View::has_on_click_listeners(self : View) -> Bool {
  let value = m_view__has_on_click_listeners.invoke_bool_0(self.0)
  value
}

///|
let m_view__has_on_long_click_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"hasOnLongClickListeners", b"()Z", false,
)

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn View::has_on_long_click_listeners(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view__has_on_long_click_listeners.invoke_bool_0(self.0)
  value
}

///|
pub fn View::has_on_long_click_listeners_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__has_overlapping_rendering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"hasOverlappingRendering", b"()Z", false,
)

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn View::has_overlapping_rendering(self : View) -> Bool {
  let value = m_view__has_overlapping_rendering.invoke_bool_0(self.0)
  value
}

///|
let m_view__has_pointer_capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"hasPointerCapture", b"()Z", false,
)

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn View::has_pointer_capture(self : View) -> Bool {
  let value = m_view__has_pointer_capture.invoke_bool_0(self.0)
  value
}

///|
let m_view__has_transient_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"hasTransientState", b"()Z", false,
)

///|
/// Indicates whether the view is currently tracking transient state that the app should not need to concern itself with saving and restoring, but that the framework should take special
/// Docs: <https://developer.android.com/reference/android/view/View#hasTransientState()>
pub fn View::has_transient_state(self : View) -> Bool {
  let value = m_view__has_transient_state.invoke_bool_0(self.0)
  value
}

///|
let m_view__has_window_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"hasWindowFocus", b"()Z", false,
)

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn View::has_window_focus(self : View) -> Bool {
  let value = m_view__has_window_focus.invoke_bool_0(self.0)
  value
}

///|
let m_view__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHeight", b"()I", false,
)

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn View::height(self : View) -> Int32 {
  let value = m_view__height.invoke_i32_0(self.0)
  value
}

///|
let m_view__horizontal_fading_edge_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHorizontalFadingEdgeLength", b"()I", false,
)

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn View::horizontal_fading_edge_length(self : View) -> Int32 {
  let value = m_view__horizontal_fading_edge_length.invoke_i32_0(self.0)
  value
}

///|
let m_view__horizontal_scrollbar_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHorizontalScrollbarHeight", b"()I", false,
)

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn View::horizontal_scrollbar_height(self : View) -> Int32 {
  let value = m_view__horizontal_scrollbar_height.invoke_i32_0(self.0)
  value
}

///|
let m_view__horizontal_scrollbar_thumb_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHorizontalScrollbarThumbDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn View::horizontal_scrollbar_thumb_drawable(
  self : View,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__horizontal_scrollbar_thumb_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn View::horizontal_scrollbar_thumb_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__horizontal_scrollbar_track_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getHorizontalScrollbarTrackDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn View::horizontal_scrollbar_track_drawable(
  self : View,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__horizontal_scrollbar_track_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn View::horizontal_scrollbar_track_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getId", b"()I", false,
)

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn View::id(self : View) -> Int32 {
  let value = m_view__id.invoke_i32_0(self.0)
  value
}

///|
let m_view__important_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getImportantForAccessibility", b"()I", false,
)

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn View::important_for_accessibility(self : View) -> Int32 {
  let value = m_view__important_for_accessibility.invoke_i32_0(self.0)
  value
}

///|
let m_view__important_for_autofill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getImportantForAutofill", b"()I", false,
)

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn View::important_for_autofill(self : View) -> Int32 {
  let value = m_view__important_for_autofill.invoke_i32_0(self.0)
  value
}

///|
let m_view__important_for_content_capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getImportantForContentCapture", b"()I", false,
)

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn View::important_for_content_capture(
  self : View,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view__important_for_content_capture.invoke_i32_0(self.0)
  value
}

///|
pub fn View::important_for_content_capture_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"inflate", b"(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;",
  true,
)

///|
/// Inflate a view from an XML resource.
/// Docs: <https://developer.android.com/reference/android/view/View#inflate(android.content.Context,%20int,%20android.view.ViewGroup)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsViewGroup] View::inflate(
  context : T0,
  resource : Int32,
  root : T2,
) -> View? {
  let args = m_view__inflate.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource)
  let held2 = root.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_view__inflate.invoke_static_obj(args)
  m_view__inflate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view__invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"invalidate", b"()V", false,
)

///|
/// Invalidate the whole view.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate()>
pub fn View::invalidate(self : View) -> Unit {
  m_view__invalidate.invoke_void_0(self.0)
}

///|
let m_view__invalidate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"invalidateDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] View::invalidate_drawable(
  self : View,
  drawable : T,
) -> Unit {
  m_view__invalidate_drawable.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_view__invalidate_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"invalidate", b"(IIII)V", false,
)

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn View::invalidate_int_int_int_int(
  self : View,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  m_view__invalidate_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    l,
    t,
    r,
    b,
  )
}

///|
let m_view__invalidate_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"invalidateOutline", b"()V", false,
)

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn View::invalidate_outline(self : View) -> Unit {
  m_view__invalidate_outline.invoke_void_0(self.0)
}

///|
let m_view__invalidate_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"invalidate", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::invalidate_rect(
  self : View,
  dirty : T,
) -> Unit {
  m_view__invalidate_rect.invoke_void_obj(self.0, dirty.as_rect().as_jobject())
}

///|
let m_view__is_accessibility_data_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isAccessibilityDataSensitive", b"()Z", false,
)

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn View::is_accessibility_data_sensitive(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view__is_accessibility_data_sensitive.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_accessibility_data_sensitive_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__is_accessibility_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isAccessibilityFocused", b"()Z", false,
)

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn View::is_accessibility_focused(self : View) -> Bool {
  let value = m_view__is_accessibility_focused.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_accessibility_heading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isAccessibilityHeading", b"()Z", false,
)

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn View::is_accessibility_heading(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_view__is_accessibility_heading.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_accessibility_heading_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__is_activated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isActivated", b"()Z", false,
)

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn View::is_activated(self : View) -> Bool {
  let value = m_view__is_activated.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isAttachedToWindow", b"()Z", false,
)

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn View::is_attached_to_window(self : View) -> Bool {
  let value = m_view__is_attached_to_window.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_auto_handwriting_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isAutoHandwritingEnabled", b"()Z", false,
)

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn View::is_auto_handwriting_enabled(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_view__is_auto_handwriting_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_auto_handwriting_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_view__is_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isClickable", b"()Z", false,
)

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn View::is_clickable(self : View) -> Bool {
  let value = m_view__is_clickable.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_content_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isContentSensitive", b"()Z", false,
)

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn View::is_content_sensitive(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_view__is_content_sensitive.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_content_sensitive_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__is_context_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isContextClickable", b"()Z", false,
)

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn View::is_context_clickable(self : View) -> Bool {
  let value = m_view__is_context_clickable.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_credential : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isCredential", b"()Z", false,
)

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn View::is_credential(self : View) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view__is_credential.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_credential_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__is_dirty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isDirty", b"()Z", false,
)

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn View::is_dirty(self : View) -> Bool {
  let value = m_view__is_dirty.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_drawing_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isDrawingCacheEnabled", b"()Z", false,
)

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn View::is_drawing_cache_enabled(self : View) -> Bool {
  let value = m_view__is_drawing_cache_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_duplicate_parent_state_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isDuplicateParentStateEnabled", b"()Z", false,
)

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn View::is_duplicate_parent_state_enabled(self : View) -> Bool {
  let value = m_view__is_duplicate_parent_state_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isEnabled", b"()Z", false,
)

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn View::is_enabled(self : View) -> Bool {
  let value = m_view__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isFocusable", b"()Z", false,
)

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn View::is_focusable(self : View) -> Bool {
  let value = m_view__is_focusable.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_focusable_in_touch_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isFocusableInTouchMode", b"()Z", false,
)

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn View::is_focusable_in_touch_mode(self : View) -> Bool {
  let value = m_view__is_focusable_in_touch_mode.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isFocused", b"()Z", false,
)

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn View::is_focused(self : View) -> Bool {
  let value = m_view__is_focused.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_focused_by_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isFocusedByDefault", b"()Z", false,
)

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn View::is_focused_by_default(self : View) -> Bool {
  let value = m_view__is_focused_by_default.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_force_dark_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isForceDarkAllowed", b"()Z", false,
)

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn View::is_force_dark_allowed(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__is_force_dark_allowed.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_force_dark_allowed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__is_handwriting_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isHandwritingDelegate", b"()Z", false,
)

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn View::is_handwriting_delegate(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view__is_handwriting_delegate.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_handwriting_delegate_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__is_haptic_feedback_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isHapticFeedbackEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn View::is_haptic_feedback_enabled(self : View) -> Bool {
  let value = m_view__is_haptic_feedback_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_hardware_accelerated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isHardwareAccelerated", b"()Z", false,
)

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn View::is_hardware_accelerated(self : View) -> Bool {
  let value = m_view__is_hardware_accelerated.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_horizontal_fading_edge_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isHorizontalFadingEdgeEnabled", b"()Z", false,
)

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn View::is_horizontal_fading_edge_enabled(self : View) -> Bool {
  let value = m_view__is_horizontal_fading_edge_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_horizontal_scroll_bar_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isHorizontalScrollBarEnabled", b"()Z", false,
)

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn View::is_horizontal_scroll_bar_enabled(self : View) -> Bool {
  let value = m_view__is_horizontal_scroll_bar_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_hovered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isHovered", b"()Z", false,
)

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn View::is_hovered(self : View) -> Bool {
  let value = m_view__is_hovered.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_important_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isImportantForAccessibility", b"()Z", false,
)

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn View::is_important_for_accessibility(self : View) -> Bool {
  let value = m_view__is_important_for_accessibility.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_important_for_autofill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isImportantForAutofill", b"()Z", false,
)

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn View::is_important_for_autofill(self : View) -> Bool {
  let value = m_view__is_important_for_autofill.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_important_for_content_capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isImportantForContentCapture", b"()Z", false,
)

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn View::is_important_for_content_capture(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view__is_important_for_content_capture.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_important_for_content_capture_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__is_in_edit_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isInEditMode", b"()Z", false,
)

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn View::is_in_edit_mode(self : View) -> Bool {
  let value = m_view__is_in_edit_mode.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_in_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isInLayout", b"()Z", false,
)

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn View::is_in_layout(self : View) -> Bool {
  let value = m_view__is_in_layout.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_in_touch_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isInTouchMode", b"()Z", false,
)

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn View::is_in_touch_mode(self : View) -> Bool {
  let value = m_view__is_in_touch_mode.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_keyboard_navigation_cluster : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isKeyboardNavigationCluster", b"()Z", false,
)

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn View::is_keyboard_navigation_cluster(self : View) -> Bool {
  let value = m_view__is_keyboard_navigation_cluster.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_laid_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isLaidOut", b"()Z", false,
)

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn View::is_laid_out(self : View) -> Bool {
  let value = m_view__is_laid_out.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_layout_direction_resolved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isLayoutDirectionResolved", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutDirectionResolved()>
pub fn View::is_layout_direction_resolved(self : View) -> Bool {
  let value = m_view__is_layout_direction_resolved.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_layout_requested : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isLayoutRequested", b"()Z", false,
)

///|
/// Indicates whether or not this view's layout will be requested during the next hierarchy layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutRequested()>
pub fn View::is_layout_requested(self : View) -> Bool {
  let value = m_view__is_layout_requested.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_long_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isLongClickable", b"()Z", false,
)

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn View::is_long_clickable(self : View) -> Bool {
  let value = m_view__is_long_clickable.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isNestedScrollingEnabled", b"()Z", false,
)

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn View::is_nested_scrolling_enabled(self : View) -> Bool {
  let value = m_view__is_nested_scrolling_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isOpaque", b"()Z", false,
)

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn View::is_opaque(self : View) -> Bool {
  let value = m_view__is_opaque.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_padding_offset_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isPaddingOffsetRequired", b"()Z", false,
)

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn View::is_padding_offset_required(self : View) -> Bool {
  let value = m_view__is_padding_offset_required.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_padding_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isPaddingRelative", b"()Z", false,
)

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn View::is_padding_relative(self : View) -> Bool {
  let value = m_view__is_padding_relative.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_pivot_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isPivotSet", b"()Z", false,
)

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn View::is_pivot_set(self : View) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_view__is_pivot_set.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_pivot_set_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__is_prefer_keep_clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isPreferKeepClear", b"()Z", false,
)

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn View::is_prefer_keep_clear(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_view__is_prefer_keep_clear.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_prefer_keep_clear_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_view__is_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isPressed", b"()Z", false,
)

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn View::is_pressed(self : View) -> Bool {
  let value = m_view__is_pressed.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_save_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isSaveEnabled", b"()Z", false,
)

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn View::is_save_enabled(self : View) -> Bool {
  let value = m_view__is_save_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_save_from_parent_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isSaveFromParentEnabled", b"()Z", false,
)

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn View::is_save_from_parent_enabled(self : View) -> Bool {
  let value = m_view__is_save_from_parent_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_screen_reader_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isScreenReaderFocusable", b"()Z", false,
)

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn View::is_screen_reader_focusable(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_view__is_screen_reader_focusable.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_screen_reader_focusable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__is_scroll_container : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isScrollContainer", b"()Z", false,
)

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn View::is_scroll_container(self : View) -> Bool {
  let value = m_view__is_scroll_container.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_scrollbar_fading_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isScrollbarFadingEnabled", b"()Z", false,
)

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn View::is_scrollbar_fading_enabled(self : View) -> Bool {
  let value = m_view__is_scrollbar_fading_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isSelected", b"()Z", false,
)

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn View::is_selected(self : View) -> Bool {
  let value = m_view__is_selected.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_showing_layout_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isShowingLayoutBounds", b"()Z", false,
)

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn View::is_showing_layout_bounds(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view__is_showing_layout_bounds.invoke_bool_0(self.0)
  value
}

///|
pub fn View::is_showing_layout_bounds_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__is_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isShown", b"()Z", false,
)

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn View::is_shown(self : View) -> Bool {
  let value = m_view__is_shown.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_sound_effects_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isSoundEffectsEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn View::is_sound_effects_enabled(self : View) -> Bool {
  let value = m_view__is_sound_effects_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_temporarily_detached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isTemporarilyDetached", b"()Z", false,
)

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn View::is_temporarily_detached(self : View) -> Bool {
  let value = m_view__is_temporarily_detached.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_text_alignment_resolved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isTextAlignmentResolved", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextAlignmentResolved()>
pub fn View::is_text_alignment_resolved(self : View) -> Bool {
  let value = m_view__is_text_alignment_resolved.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_text_direction_resolved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isTextDirectionResolved", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextDirectionResolved()>
pub fn View::is_text_direction_resolved(self : View) -> Bool {
  let value = m_view__is_text_direction_resolved.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_vertical_fading_edge_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isVerticalFadingEdgeEnabled", b"()Z", false,
)

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn View::is_vertical_fading_edge_enabled(self : View) -> Bool {
  let value = m_view__is_vertical_fading_edge_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_vertical_scroll_bar_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isVerticalScrollBarEnabled", b"()Z", false,
)

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn View::is_vertical_scroll_bar_enabled(self : View) -> Bool {
  let value = m_view__is_vertical_scroll_bar_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_view__is_visible_to_user_for_autofill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"isVisibleToUserForAutofill", b"(I)Z", false,
)

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn View::is_visible_to_user_for_autofill(
  self : View,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_view__is_visible_to_user_for_autofill.invoke_bool_i32(
    self.0,
    virtual_id,
  )
  value
}

///|
pub fn View::is_visible_to_user_for_autofill_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__jump_drawables_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"jumpDrawablesToCurrentState", b"()V", false,
)

///|
/// Call `Drawable#jumpToCurrentState() Drawable.jumpToCurrentState()` on all Drawable objects associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#jumpDrawablesToCurrentState()>
pub fn View::jump_drawables_to_current_state(self : View) -> Unit {
  m_view__jump_drawables_to_current_state.invoke_void_0(self.0)
}

///|
let m_view__keep_screen_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getKeepScreenOn", b"()Z", false,
)

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn View::keep_screen_on(self : View) -> Bool {
  let value = m_view__keep_screen_on.invoke_bool_0(self.0)
  value
}

///|
let m_view__key_dispatcher_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getKeyDispatcherState", b"()Landroid/view/KeyEvent$DispatcherState;",
  false,
)

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn View::key_dispatcher_state(self : View) -> KeyEvent_DispatcherState? {
  let value = m_view__key_dispatcher_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(KeyEvent_DispatcherState::from_jobject(obj))
  }
}

///|
let m_view__keyboard_navigation_cluster_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"keyboardNavigationClusterSearch", b"(Landroid/view/View;I)Landroid/view/View;",
  false,
)

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/View#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : IsView] View::keyboard_navigation_cluster_search(
  self : View,
  current_cluster : T,
  direction : Int32,
) -> View? {
  let args = m_view__keyboard_navigation_cluster_search.borrow_args(2)
  let held0 = current_cluster.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_view__keyboard_navigation_cluster_search.invoke_obj(
    self.0,
    args,
  )
  m_view__keyboard_navigation_cluster_search.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view__label_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLabelFor", b"()I", false,
)

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn View::label_for(self : View) -> Int32 {
  let value = m_view__label_for.invoke_i32_0(self.0)
  value
}

///|
let m_view__layer_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLayerType", b"()I", false,
)

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn View::layer_type(self : View) -> Int32 {
  let value = m_view__layer_type.invoke_i32_0(self.0)
  value
}

///|
let m_view__layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"layout", b"(IIII)V", false,
)

///|
/// Assign a size and position to a view and all of its descendants
/// Docs: <https://developer.android.com/reference/android/view/View#layout(int,%20int,%20int,%20int)>
pub fn View::layout(
  self : View,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  m_view__layout.invoke_void_i32_i32_i32_i32(self.0, l, t, r, b)
}

///|
let m_view__layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLayoutDirection", b"()I", false,
)

///|
/// Returns the resolved layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutDirection()>
pub fn View::layout_direction(self : View) -> Int32 {
  let value = m_view__layout_direction.invoke_i32_0(self.0)
  value
}

///|
let m_view__layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLayoutParams", b"()Landroid/view/ViewGroup$LayoutParams;",
  false,
)

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn View::layout_params(self : View) -> ViewGroup_LayoutParams? {
  let value = m_view__layout_params.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewGroup_LayoutParams::from_jobject(obj))
  }
}

///|
let m_view__left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLeft", b"()I", false,
)

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn View::left(self : View) -> Int32 {
  let value = m_view__left.invoke_i32_0(self.0)
  value
}

///|
let m_view__left_fading_edge_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLeftFadingEdgeStrength", b"()F", false,
)

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn View::left_fading_edge_strength(self : View) -> Float {
  let value = m_view__left_fading_edge_strength.invoke_f32_0(self.0)
  value
}

///|
let m_view__left_padding_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getLeftPaddingOffset", b"()I", false,
)

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn View::left_padding_offset(self : View) -> Int32 {
  let value = m_view__left_padding_offset.invoke_i32_0(self.0)
  value
}

///|
let m_view__matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getMatrix", b"()Landroid/graphics/Matrix;", false,
)

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn View::matrix(self : View) -> @AndroidGraphics.Matrix? {
  let value = m_view__matrix.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Matrix::from_jobject(obj))
  }
}

///|
let m_view__measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"measure", b"(II)V", false,
)

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn View::measure(
  self : View,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_view__measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_view__measured_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getMeasuredHeight", b"()I", false,
)

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn View::measured_height(self : View) -> Int32 {
  let value = m_view__measured_height.invoke_i32_0(self.0)
  value
}

///|
let m_view__measured_height_and_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getMeasuredHeightAndState", b"()I", false,
)

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn View::measured_height_and_state(self : View) -> Int32 {
  let value = m_view__measured_height_and_state.invoke_i32_0(self.0)
  value
}

///|
let m_view__measured_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getMeasuredState", b"()I", false,
)

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn View::measured_state(self : View) -> Int32 {
  let value = m_view__measured_state.invoke_i32_0(self.0)
  value
}

///|
let m_view__measured_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getMeasuredWidth", b"()I", false,
)

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn View::measured_width(self : View) -> Int32 {
  let value = m_view__measured_width.invoke_i32_0(self.0)
  value
}

///|
let m_view__measured_width_and_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getMeasuredWidthAndState", b"()I", false,
)

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn View::measured_width_and_state(self : View) -> Int32 {
  let value = m_view__measured_width_and_state.invoke_i32_0(self.0)
  value
}

///|
let m_view__merge_drawable_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"mergeDrawableStates", b"([I[I)[I", true,
)

///|
/// Merge your own state values in additionalState into the base state values baseState that were returned by `#onCreateDrawableState(int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#mergeDrawableStates(int[],%20int[])>
pub fn View::merge_drawable_states(
  base_state : @JniRuntime.JIntArray,
  additional_state : @JniRuntime.JIntArray,
) -> @JniRuntime.JIntArray? {
  let args = m_view__merge_drawable_states.borrow_args(2)
  let held0 = base_state.as_jobject()
  args.set_obj(0, held0)
  let held1 = additional_state.as_jobject()
  args.set_obj(1, held1)
  let value = m_view__merge_drawable_states.invoke_static_obj(args)
  m_view__merge_drawable_states.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_view__minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getMinimumHeight", b"()I", false,
)

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn View::minimum_height(self : View) -> Int32 {
  let value = m_view__minimum_height.invoke_i32_0(self.0)
  value
}

///|
let m_view__minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getMinimumWidth", b"()I", false,
)

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn View::minimum_width(self : View) -> Int32 {
  let value = m_view__minimum_width.invoke_i32_0(self.0)
  value
}

///|
let m_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Simple constructor to use when creating a view from code.
/// Docs: <https://developer.android.com/reference/android/view/View#View(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] View::new(context : T) -> View {
  let made = m_view__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => View::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Constructor that is called when inflating a view from XML.
/// Docs: <https://developer.android.com/reference/android/view/View#View(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] View::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> View {
  let args = m_view__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_view__new_attribute_set.invoke_new(args)
  m_view__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => View::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Perform inflation from XML and apply a class-specific base style from a theme attribute.
/// Docs: <https://developer.android.com/reference/android/view/View#View(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] View::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> View {
  let args = m_view__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_view__new_attribute_set_int.invoke_new(args)
  m_view__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => View::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Perform inflation from XML and apply a class-specific base style from a theme attribute or style resource.
/// Docs: <https://developer.android.com/reference/android/view/View#View(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] View::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> View {
  let args = m_view__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_view__new_attribute_set_int_int.invoke_new(args)
  m_view__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => View::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view__next_cluster_forward_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getNextClusterForwardId", b"()I", false,
)

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn View::next_cluster_forward_id(self : View) -> Int32 {
  let value = m_view__next_cluster_forward_id.invoke_i32_0(self.0)
  value
}

///|
let m_view__next_focus_down_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getNextFocusDownId", b"()I", false,
)

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn View::next_focus_down_id(self : View) -> Int32 {
  let value = m_view__next_focus_down_id.invoke_i32_0(self.0)
  value
}

///|
let m_view__next_focus_forward_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getNextFocusForwardId", b"()I", false,
)

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn View::next_focus_forward_id(self : View) -> Int32 {
  let value = m_view__next_focus_forward_id.invoke_i32_0(self.0)
  value
}

///|
let m_view__next_focus_left_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getNextFocusLeftId", b"()I", false,
)

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn View::next_focus_left_id(self : View) -> Int32 {
  let value = m_view__next_focus_left_id.invoke_i32_0(self.0)
  value
}

///|
let m_view__next_focus_right_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getNextFocusRightId", b"()I", false,
)

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn View::next_focus_right_id(self : View) -> Int32 {
  let value = m_view__next_focus_right_id.invoke_i32_0(self.0)
  value
}

///|
let m_view__next_focus_up_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getNextFocusUpId", b"()I", false,
)

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn View::next_focus_up_id(self : View) -> Int32 {
  let value = m_view__next_focus_up_id.invoke_i32_0(self.0)
  value
}

///|
let m_view__offset_left_and_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"offsetLeftAndRight", b"(I)V", false,
)

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn View::offset_left_and_right(self : View, offset : Int32) -> Unit {
  m_view__offset_left_and_right.invoke_void_i32(self.0, offset)
}

///|
let m_view__offset_top_and_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"offsetTopAndBottom", b"(I)V", false,
)

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn View::offset_top_and_bottom(self : View, offset : Int32) -> Unit {
  m_view__offset_top_and_bottom.invoke_void_i32(self.0, offset)
}

///|
let m_view__on_animation_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onAnimationEnd", b"()V", false,
)

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn View::on_animation_end(self : View) -> Unit {
  m_view__on_animation_end.invoke_void_0(self.0)
}

///|
let m_view__on_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onAnimationStart", b"()V", false,
)

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn View::on_animation_start(self : View) -> Unit {
  m_view__on_animation_start.invoke_void_0(self.0)
}

///|
let m_view__on_apply_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onApplyWindowInsets", b"(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;",
  false,
)

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : IsWindowInsets] View::on_apply_window_insets(
  self : View,
  insets : T,
) -> WindowInsets? {
  let value = m_view__on_apply_window_insets.invoke_obj_obj(
    self.0,
    insets.as_window_insets().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WindowInsets::from_jobject(obj))
  }
}

///|
let m_view__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onAttachedToWindow", b"()V", false,
)

///|
/// This is called when the view is attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#onAttachedToWindow()>
pub fn View::on_attached_to_window(self : View) -> Unit {
  m_view__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_view__on_cancel_pending_input_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onCancelPendingInputEvents", b"()V", false,
)

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn View::on_cancel_pending_input_events(self : View) -> Unit {
  m_view__on_cancel_pending_input_events.invoke_void_0(self.0)
}

///|
let m_view__on_captured_pointer_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onCapturedPointerEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::on_captured_pointer_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__on_captured_pointer_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__on_check_is_text_editor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onCheckIsTextEditor", b"()Z", false,
)

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn View::on_check_is_text_editor(self : View) -> Bool {
  let value = m_view__on_check_is_text_editor.invoke_bool_0(self.0)
  value
}

///|
let m_view__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Called when the current configuration of the resources being used by the application have changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] View::on_configuration_changed(
  self : View,
  new_config : T,
) -> Unit {
  m_view__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_view__on_create_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onCreateContextMenu", b"(Landroid/view/ContextMenu;)V",
  false,
)

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : IsContextMenu] View::on_create_context_menu(
  self : View,
  menu : T,
) -> Unit {
  m_view__on_create_context_menu.invoke_void_obj(
    self.0,
    menu.as_context_menu().as_jobject(),
  )
}

///|
let m_view__on_create_drawable_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onCreateDrawableState", b"(I)[I", false,
)

///|
/// Generate the new `android.graphics.drawable.Drawable` state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateDrawableState(int)>
pub fn View::on_create_drawable_state(
  self : View,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  let value = m_view__on_create_drawable_state.invoke_obj_i32(
    self.0,
    extra_space,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_view__on_create_input_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onCreateInputConnection", b"(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;",
  false,
)

///|
/// Create a new InputConnection for an InputMethod to interact with the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateInputConnection(android.view.inputmethod.EditorInfo)>
pub fn View::on_create_input_connection(
  self : View,
  out_attrs : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  let value = m_view__on_create_input_connection.invoke_obj_obj(
    self.0,
    out_attrs.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_view__on_create_view_translation_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onCreateViewTranslationRequest", b"([ILjava/util/function/Consumer;)V",
  false,
)

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] View::on_create_view_translation_request(
  self : View,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_view__on_create_view_translation_request.invoke_void_obj_obj(
    self.0,
    supported_formats.as_jobject(),
    requests_collector.as_consumer().as_jobject(),
  )
}

///|
pub fn View::on_create_view_translation_request_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__on_create_virtual_view_translation_requests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onCreateVirtualViewTranslationRequests", b"([J[ILjava/util/function/Consumer;)V",
  false,
)

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] View::on_create_virtual_view_translation_requests(
  self : View,
  virtual_ids : @JniRuntime.JLongArray,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_view__on_create_virtual_view_translation_requests.borrow_args(3)
  let held0 = virtual_ids.as_jobject()
  args.set_obj(0, held0)
  let held1 = supported_formats.as_jobject()
  args.set_obj(1, held1)
  let held2 = requests_collector.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_view__on_create_virtual_view_translation_requests.invoke_void(self.0, args)
  m_view__on_create_virtual_view_translation_requests.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn View::on_create_virtual_view_translation_requests_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onDetachedFromWindow", b"()V", false,
)

///|
/// This is called when the view is detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#onDetachedFromWindow()>
pub fn View::on_detached_from_window(self : View) -> Unit {
  m_view__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_view__on_display_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onDisplayHint", b"(I)V", false,
)

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn View::on_display_hint(self : View, hint : Int32) -> Unit {
  m_view__on_display_hint.invoke_void_i32(self.0, hint)
}

///|
let m_view__on_drag_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onDragEvent", b"(Landroid/view/DragEvent;)Z", false,
)

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : IsDragEvent] View::on_drag_event(self : View, event : T) -> Bool {
  let value = m_view__on_drag_event.invoke_bool_obj(
    self.0,
    event.as_drag_event().as_jobject(),
  )
  value
}

///|
let m_view__on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onDraw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Implement this to do your drawing.
/// Docs: <https://developer.android.com/reference/android/view/View#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] View::on_draw(
  self : View,
  canvas : T,
) -> Unit {
  m_view__on_draw.invoke_void_obj(self.0, canvas.as_canvas().as_jobject())
}

///|
let m_view__on_draw_foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onDrawForeground", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] View::on_draw_foreground(
  self : View,
  canvas : T,
) -> Unit {
  m_view__on_draw_foreground.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_view__on_draw_scroll_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onDrawScrollBars", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] View::on_draw_scroll_bars(
  self : View,
  canvas : T,
) -> Unit {
  m_view__on_draw_scroll_bars.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_view__on_filter_touch_event_for_security : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onFilterTouchEventForSecurity", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::on_filter_touch_event_for_security(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__on_filter_touch_event_for_security.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__on_finish_inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onFinishInflate", b"()V", false,
)

///|
/// Finalize inflating a view from XML.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishInflate()>
pub fn View::on_finish_inflate(self : View) -> Unit {
  m_view__on_finish_inflate.invoke_void_0(self.0)
}

///|
let m_view__on_finish_temporary_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onFinishTemporaryDetach", b"()V", false,
)

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn View::on_finish_temporary_detach(self : View) -> Unit {
  m_view__on_finish_temporary_detach.invoke_void_0(self.0)
}

///|
let m_view__on_focus_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getOnFocusChangeListener", b"()Landroid/view/View$OnFocusChangeListener;",
  false,
)

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn View::on_focus_change_listener(
  self : View,
) -> View_OnFocusChangeListener? {
  let value = m_view__on_focus_change_listener.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View_OnFocusChangeListener::from_jobject(obj))
  }
}

///|
let m_view__on_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onFocusChanged", b"(ZILandroid/graphics/Rect;)V", false,
)

///|
/// Called by the view system when the focus state of this view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::on_focus_changed(
  self : View,
  gain_focus : Bool,
  direction : Int32,
  previously_focused_rect : T?,
) -> Unit {
  let args = m_view__on_focus_changed.borrow_args(3)
  args.set_bool(0, gain_focus)
  args.set_i32(1, direction)
  let held2 = match previously_focused_rect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(2, held2)
  m_view__on_focus_changed.invoke_void(self.0, args)
  m_view__on_focus_changed.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_view__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Implement this method to handle generic motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::on_generic_motion_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__on_generic_motion_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__on_hover_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onHoverChanged", b"(Z)V", false,
)

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn View::on_hover_changed(self : View, hovered : Bool) -> Unit {
  m_view__on_hover_changed.invoke_void_bool(self.0, hovered)
}

///|
let m_view__on_hover_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onHoverEvent", b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::on_hover_event(self : View, event : T) -> Bool {
  let value = m_view__on_hover_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onInitializeAccessibilityEvent", b"(Landroid/view/accessibility/AccessibilityEvent;)V",
  false,
)

///|
/// Initializes an `AccessibilityEvent` with information about this View which is the event source.
/// Docs: <https://developer.android.com/reference/android/view/View#onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn View::on_initialize_accessibility_event(
  self : View,
  event : @JniRuntime.JObject,
) -> Unit {
  m_view__on_initialize_accessibility_event.invoke_void_obj(
    self.0,
    event.as_jobject(),
  )
}

///|
let m_view__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onInitializeAccessibilityNodeInfo", b"(Landroid/view/accessibility/AccessibilityNodeInfo;)V",
  false,
)

///|
/// Initializes an `AccessibilityNodeInfo` with information about this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo)>
pub fn View::on_initialize_accessibility_node_info(
  self : View,
  info : @JniRuntime.JObject,
) -> Unit {
  m_view__on_initialize_accessibility_node_info.invoke_void_obj(
    self.0,
    info.as_jobject(),
  )
}

///|
let m_view__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Default implementation of `KeyEvent.Callback#onKeyDown(int, KeyEvent)` KeyEvent.Callback.onKeyDown()}: perform press of the view when `KeyEvent#KEYCODE_DPAD_CENTER` or `KeyEvent#KEYCODE_ENTER` is
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] View::on_key_down(
  self : View,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_view__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view__on_key_down.invoke_bool(self.0, args)
  m_view__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view__on_key_long_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onKeyLongPress", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] View::on_key_long_press(
  self : View,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_view__on_key_long_press.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view__on_key_long_press.invoke_bool(self.0, args)
  m_view__on_key_long_press.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view__on_key_multiple : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onKeyMultiple", b"(IILandroid/view/KeyEvent;)Z", false,
)

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] View::on_key_multiple(
  self : View,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  let args = m_view__on_key_multiple.borrow_args(3)
  args.set_i32(0, key_code)
  args.set_i32(1, repeat_count)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_view__on_key_multiple.invoke_bool(self.0, args)
  m_view__on_key_multiple.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view__on_key_pre_ime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onKeyPreIme", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] View::on_key_pre_ime(
  self : View,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_view__on_key_pre_ime.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view__on_key_pre_ime.invoke_bool(self.0, args)
  m_view__on_key_pre_ime.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view__on_key_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onKeyShortcut", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] View::on_key_shortcut(
  self : View,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_view__on_key_shortcut.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view__on_key_shortcut.invoke_bool(self.0, args)
  m_view__on_key_shortcut.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onKeyUp", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Default implementation of `KeyEvent.Callback#onKeyUp(int, KeyEvent)` KeyEvent.Callback.onKeyUp()}: perform clicking of the view when `KeyEvent#KEYCODE_DPAD_CENTER`, `KeyEvent#KEYCODE_ENTER` or
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] View::on_key_up(
  self : View,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_view__on_key_up.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view__on_key_up.invoke_bool(self.0, args)
  m_view__on_key_up.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onLayout", b"(ZIIII)V", false,
)

///|
/// Called from layout when this view should assign a size and position to each of its children.
/// Docs: <https://developer.android.com/reference/android/view/View#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn View::on_layout(
  self : View,
  changed : Bool,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_view__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_view__on_layout.invoke_void(self.0, args)
  m_view__on_layout.release_args()
}

///|
let m_view__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onMeasure", b"(II)V", false,
)

///|
/// Measure the view and its content to determine the measured width and the measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#onMeasure(int,%20int)>
pub fn View::on_measure(
  self : View,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_view__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_view__on_over_scrolled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onOverScrolled", b"(IIZZ)V", false,
)

///|
/// Called by `#overScrollBy(int, int, int, int, int, int, int, int, boolean)` to respond to the results of an over-scroll operation.
/// Docs: <https://developer.android.com/reference/android/view/View#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn View::on_over_scrolled(
  self : View,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  let args = m_view__on_over_scrolled.borrow_args(4)
  args.set_i32(0, scroll_x)
  args.set_i32(1, scroll_y)
  args.set_bool(2, clamped_x)
  args.set_bool(3, clamped_y)
  m_view__on_over_scrolled.invoke_void(self.0, args)
  m_view__on_over_scrolled.release_args()
}

///|
let m_view__on_pointer_capture_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onPointerCaptureChange", b"(Z)V", false,
)

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn View::on_pointer_capture_change(self : View, has_capture : Bool) -> Unit {
  m_view__on_pointer_capture_change.invoke_void_bool(self.0, has_capture)
}

///|
let m_view__on_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onPopulateAccessibilityEvent", b"(Landroid/view/accessibility/AccessibilityEvent;)V",
  false,
)

///|
/// Called from `#dispatchPopulateAccessibilityEvent(AccessibilityEvent)` giving a chance to this View to populate the accessibility event with its text content.
/// Docs: <https://developer.android.com/reference/android/view/View#onPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn View::on_populate_accessibility_event(
  self : View,
  event : @JniRuntime.JObject,
) -> Unit {
  m_view__on_populate_accessibility_event.invoke_void_obj(
    self.0,
    event.as_jobject(),
  )
}

///|
let m_view__on_provide_autofill_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onProvideAutofillStructure", b"(Landroid/view/ViewStructure;I)V",
  false,
)

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : IsViewStructure] View::on_provide_autofill_structure(
  self : View,
  structure : T,
  flags : Int32,
) -> Unit {
  m_view__on_provide_autofill_structure.invoke_void_obj_i32(
    self.0,
    structure.as_view_structure().as_jobject(),
    flags,
  )
}

///|
let m_view__on_provide_autofill_virtual_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onProvideAutofillVirtualStructure", b"(Landroid/view/ViewStructure;I)V",
  false,
)

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : IsViewStructure] View::on_provide_autofill_virtual_structure(
  self : View,
  structure : T,
  flags : Int32,
) -> Unit {
  m_view__on_provide_autofill_virtual_structure.invoke_void_obj_i32(
    self.0,
    structure.as_view_structure().as_jobject(),
    flags,
  )
}

///|
let m_view__on_provide_content_capture_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onProvideContentCaptureStructure", b"(Landroid/view/ViewStructure;I)V",
  false,
)

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : IsViewStructure] View::on_provide_content_capture_structure(
  self : View,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_view__on_provide_content_capture_structure.invoke_void_obj_i32(
    self.0,
    structure.as_view_structure().as_jobject(),
    flags,
  )
}

///|
pub fn View::on_provide_content_capture_structure_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__on_provide_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onProvideStructure", b"(Landroid/view/ViewStructure;)V",
  false,
)

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : IsViewStructure] View::on_provide_structure(
  self : View,
  structure : T,
) -> Unit {
  m_view__on_provide_structure.invoke_void_obj(
    self.0,
    structure.as_view_structure().as_jobject(),
  )
}

///|
let m_view__on_provide_virtual_structure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onProvideVirtualStructure", b"(Landroid/view/ViewStructure;)V",
  false,
)

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : IsViewStructure] View::on_provide_virtual_structure(
  self : View,
  structure : T,
) -> Unit {
  m_view__on_provide_virtual_structure.invoke_void_obj(
    self.0,
    structure.as_view_structure().as_jobject(),
  )
}

///|
let m_view__on_receive_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onReceiveContent", b"(Landroid/view/ContentInfo;)Landroid/view/ContentInfo;",
  false,
)

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : IsContentInfo] View::on_receive_content(
  self : View,
  payload : T,
) -> ContentInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_view__on_receive_content.invoke_obj_obj(
    self.0,
    payload.as_content_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ContentInfo::from_jobject(obj))
  }
}

///|
pub fn View::on_receive_content_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__on_resolve_pointer_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onResolvePointerIcon", b"(Landroid/view/MotionEvent;I)Landroid/view/PointerIcon;",
  false,
)

///|
/// Resolve the pointer icon that should be used for specified pointer in the motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : IsMotionEvent] View::on_resolve_pointer_icon(
  self : View,
  event : T,
  pointer_index : Int32,
) -> PointerIcon? {
  let args = m_view__on_resolve_pointer_icon.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pointer_index)
  let value = m_view__on_resolve_pointer_icon.invoke_obj(self.0, args)
  m_view__on_resolve_pointer_icon.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(PointerIcon::from_jobject(obj))
  }
}

///|
let m_view__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onRestoreInstanceState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Hook allowing a view to re-apply a representation of its internal state that had previously been generated by `#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/android/view/View#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] View::on_restore_instance_state(
  self : View,
  state : T,
) -> Unit {
  m_view__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_parcelable().as_jobject(),
  )
}

///|
let m_view__on_rtl_properties_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onRtlPropertiesChanged", b"(I)V", false,
)

///|
/// Called when any RTL property (layout direction or text direction or text alignment) has been changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onRtlPropertiesChanged(int)>
pub fn View::on_rtl_properties_changed(
  self : View,
  layout_direction : Int32,
) -> Unit {
  m_view__on_rtl_properties_changed.invoke_void_i32(self.0, layout_direction)
}

///|
let m_view__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onSaveInstanceState", b"()Landroid/os/Parcelable;", false,
)

///|
/// Hook allowing a view to generate a representation of its internal state that can later be used to create a new instance with that same state.
/// Docs: <https://developer.android.com/reference/android/view/View#onSaveInstanceState()>
pub fn View::on_save_instance_state(self : View) -> @AndroidOs.Parcelable? {
  let value = m_view__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_view__on_screen_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onScreenStateChanged", b"(I)V", false,
)

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn View::on_screen_state_changed(self : View, screen_state : Int32) -> Unit {
  m_view__on_screen_state_changed.invoke_void_i32(self.0, screen_state)
}

///|
let m_view__on_scroll_capture_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onScrollCaptureSearch", b"(Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Called when scroll capture is requested, to search for appropriate content to scroll.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] View::on_scroll_capture_search(
  self : View,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_view__on_scroll_capture_search.borrow_args(3)
  let held0 = local_visible_rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = window_offset.as_point().as_jobject()
  args.set_obj(1, held1)
  let held2 = targets.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_view__on_scroll_capture_search.invoke_void(self.0, args)
  m_view__on_scroll_capture_search.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn View::on_scroll_capture_search_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__on_scroll_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onScrollChanged", b"(IIII)V", false,
)

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn View::on_scroll_changed(
  self : View,
  l : Int32,
  t : Int32,
  oldl : Int32,
  oldt : Int32,
) -> Unit {
  m_view__on_scroll_changed.invoke_void_i32_i32_i32_i32(
    self.0,
    l,
    t,
    oldl,
    oldt,
  )
}

///|
let m_view__on_set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onSetAlpha", b"(I)Z", false,
)

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn View::on_set_alpha(self : View, alpha : Int32) -> Bool {
  let value = m_view__on_set_alpha.invoke_bool_i32(self.0, alpha)
  value
}

///|
let m_view__on_size_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onSizeChanged", b"(IIII)V", false,
)

///|
/// This is called during layout when the size of this view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onSizeChanged(int,%20int,%20int,%20int)>
pub fn View::on_size_changed(
  self : View,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  m_view__on_size_changed.invoke_void_i32_i32_i32_i32(self.0, w, h, oldw, oldh)
}

///|
let m_view__on_start_temporary_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onStartTemporaryDetach", b"()V", false,
)

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn View::on_start_temporary_detach(self : View) -> Unit {
  m_view__on_start_temporary_detach.invoke_void_0(self.0)
}

///|
let m_view__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Implement this method to handle touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTouchEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::on_touch_event(self : View, event : T) -> Bool {
  let value = m_view__on_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__on_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onTrackballEvent", b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::on_trackball_event(
  self : View,
  event : T,
) -> Bool {
  let value = m_view__on_trackball_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_view__on_view_translation_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onViewTranslationResponse", b"(Landroid/view/translation/ViewTranslationResponse;)V",
  false,
)

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] View::on_view_translation_response(
  self : View,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_view__on_view_translation_response.invoke_void_obj(
    self.0,
    response.as_view_translation_response().as_jobject(),
  )
}

///|
pub fn View::on_view_translation_response_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__on_virtual_view_translation_responses : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onVirtualViewTranslationResponses", b"(Landroid/util/LongSparseArray;)V",
  false,
)

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] View::on_virtual_view_translation_responses(
  self : View,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_view__on_virtual_view_translation_responses.invoke_void_obj(
    self.0,
    response.as_long_sparse_array().as_jobject(),
  )
}

///|
pub fn View::on_virtual_view_translation_responses_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__on_visibility_aggregated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onVisibilityAggregated", b"(Z)V", false,
)

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn View::on_visibility_aggregated(self : View, is_visible : Bool) -> Unit {
  m_view__on_visibility_aggregated.invoke_void_bool(self.0, is_visible)
}

///|
let m_view__on_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onVisibilityChanged", b"(Landroid/view/View;I)V", false,
)

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : IsView] View::on_visibility_changed(
  self : View,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  m_view__on_visibility_changed.invoke_void_obj_i32(
    self.0,
    changed_view.as_view().as_jobject(),
    visibility,
  )
}

///|
let m_view__on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onWindowFocusChanged", b"(Z)V", false,
)

///|
/// Called when the window containing this view gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowFocusChanged(boolean)>
pub fn View::on_window_focus_changed(
  self : View,
  has_window_focus : Bool,
) -> Unit {
  m_view__on_window_focus_changed.invoke_void_bool(self.0, has_window_focus)
}

///|
let m_view__on_window_system_ui_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onWindowSystemUiVisibilityChanged", b"(I)V", false,
)

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn View::on_window_system_ui_visibility_changed(
  self : View,
  visible : Int32,
) -> Unit {
  m_view__on_window_system_ui_visibility_changed.invoke_void_i32(
    self.0,
    visible,
  )
}

///|
let m_view__on_window_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onWindowVisibilityChanged", b"(I)V", false,
)

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn View::on_window_visibility_changed(
  self : View,
  visibility : Int32,
) -> Unit {
  m_view__on_window_visibility_changed.invoke_void_i32(self.0, visibility)
}

///|
let m_view__outline_ambient_shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getOutlineAmbientShadowColor", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn View::outline_ambient_shadow_color(
  self : View,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_view__outline_ambient_shadow_color.invoke_i32_0(self.0)
  value
}

///|
pub fn View::outline_ambient_shadow_color_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__outline_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getOutlineProvider", b"()Landroid/view/ViewOutlineProvider;",
  false,
)

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn View::outline_provider(self : View) -> ViewOutlineProvider? {
  let value = m_view__outline_provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewOutlineProvider::from_jobject(obj))
  }
}

///|
let m_view__outline_spot_shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getOutlineSpotShadowColor", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn View::outline_spot_shadow_color(
  self : View,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_view__outline_spot_shadow_color.invoke_i32_0(self.0)
  value
}

///|
pub fn View::outline_spot_shadow_color_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__over_scroll_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"overScrollBy", b"(IIIIIIIIZ)Z", false,
)

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn View::over_scroll_by(
  self : View,
  delta_x : Int32,
  delta_y : Int32,
  scroll_x : Int32,
  scroll_y : Int32,
  scroll_range_x : Int32,
  scroll_range_y : Int32,
  max_over_scroll_x : Int32,
  max_over_scroll_y : Int32,
  is_touch_event : Bool,
) -> Bool {
  let args = m_view__over_scroll_by.borrow_args(9)
  args.set_i32(0, delta_x)
  args.set_i32(1, delta_y)
  args.set_i32(2, scroll_x)
  args.set_i32(3, scroll_y)
  args.set_i32(4, scroll_range_x)
  args.set_i32(5, scroll_range_y)
  args.set_i32(6, max_over_scroll_x)
  args.set_i32(7, max_over_scroll_y)
  args.set_bool(8, is_touch_event)
  let value = m_view__over_scroll_by.invoke_bool(self.0, args)
  m_view__over_scroll_by.release_args()
  value
}

///|
let m_view__over_scroll_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getOverScrollMode", b"()I", false,
)

///|
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverScrollMode()>
pub fn View::over_scroll_mode(self : View) -> Int32 {
  let value = m_view__over_scroll_mode.invoke_i32_0(self.0)
  value
}

///|
let m_view__overlay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getOverlay", b"()Landroid/view/ViewOverlay;", false,
)

///|
/// Returns the overlay for this view, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverlay()>
pub fn View::overlay(self : View) -> ViewOverlay? {
  let value = m_view__overlay.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewOverlay::from_jobject(obj))
  }
}

///|
let m_view__padding_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPaddingBottom", b"()I", false,
)

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn View::padding_bottom(self : View) -> Int32 {
  let value = m_view__padding_bottom.invoke_i32_0(self.0)
  value
}

///|
let m_view__padding_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPaddingEnd", b"()I", false,
)

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn View::padding_end(self : View) -> Int32 {
  let value = m_view__padding_end.invoke_i32_0(self.0)
  value
}

///|
let m_view__padding_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPaddingLeft", b"()I", false,
)

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn View::padding_left(self : View) -> Int32 {
  let value = m_view__padding_left.invoke_i32_0(self.0)
  value
}

///|
let m_view__padding_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPaddingRight", b"()I", false,
)

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn View::padding_right(self : View) -> Int32 {
  let value = m_view__padding_right.invoke_i32_0(self.0)
  value
}

///|
let m_view__padding_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPaddingStart", b"()I", false,
)

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn View::padding_start(self : View) -> Int32 {
  let value = m_view__padding_start.invoke_i32_0(self.0)
  value
}

///|
let m_view__padding_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPaddingTop", b"()I", false,
)

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn View::padding_top(self : View) -> Int32 {
  let value = m_view__padding_top.invoke_i32_0(self.0)
  value
}

///|
let m_view__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getParent", b"()Landroid/view/ViewParent;", false,
)

///|
/// Gets the parent of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getParent()>
pub fn View::parent(self : View) -> ViewParent? {
  let value = m_view__parent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewParent::from_jobject(obj))
  }
}

///|
let m_view__parent_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getParentForAccessibility", b"()Landroid/view/ViewParent;",
  false,
)

///|
/// Gets the parent for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getParentForAccessibility()>
pub fn View::parent_for_accessibility(self : View) -> ViewParent? {
  let value = m_view__parent_for_accessibility.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewParent::from_jobject(obj))
  }
}

///|
let m_view__pending_credential_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPendingCredentialCallback", b"()Landroid/os/OutcomeReceiver;",
  false,
)

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn View::pending_credential_callback(
  self : View,
) -> @AndroidOs.OutcomeReceiver[
  @AndroidCredentials.GetCredentialResponse,
  @AndroidCredentials.GetCredentialException,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_view__pending_credential_callback.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.OutcomeReceiver::from_jobject(obj))
  }
}

///|
pub fn View::pending_credential_callback_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__pending_credential_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPendingCredentialRequest", b"()Landroid/credentials/GetCredentialRequest;",
  false,
)

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn View::pending_credential_request(
  self : View,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_view__pending_credential_request.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidCredentials.GetCredentialRequest::from_jobject(obj))
  }
}

///|
pub fn View::pending_credential_request_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"performAccessibilityAction", b"(ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/android/view/View#performAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] View::perform_accessibility_action(
  self : View,
  action : Int32,
  arguments : T?,
) -> Bool {
  let args = m_view__perform_accessibility_action.borrow_args(2)
  args.set_i32(0, action)
  let held1 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_view__perform_accessibility_action.invoke_bool(self.0, args)
  m_view__perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view__perform_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"performClick", b"()Z", false,
)

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn View::perform_click(self : View) -> Bool {
  let value = m_view__perform_click.invoke_bool_0(self.0)
  value
}

///|
let m_view__perform_context_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"performContextClick", b"()Z", false,
)

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn View::perform_context_click(self : View) -> Bool {
  let value = m_view__perform_context_click.invoke_bool_0(self.0)
  value
}

///|
let m_view__perform_context_click_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"performContextClick", b"(FF)Z", false,
)

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn View::perform_context_click_float_float(
  self : View,
  x : Float,
  y : Float,
) -> Bool {
  let args = m_view__perform_context_click_float_float.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_view__perform_context_click_float_float.invoke_bool(
    self.0,
    args,
  )
  m_view__perform_context_click_float_float.release_args()
  value
}

///|
let m_view__perform_haptic_feedback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"performHapticFeedback", b"(I)Z", false,
)

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn View::perform_haptic_feedback(
  self : View,
  feedback_constant : Int32,
) -> Bool {
  let value = m_view__perform_haptic_feedback.invoke_bool_i32(
    self.0,
    feedback_constant,
  )
  value
}

///|
let m_view__perform_haptic_feedback_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"performHapticFeedback", b"(II)Z", false,
)

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn View::perform_haptic_feedback_int(
  self : View,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  let args = m_view__perform_haptic_feedback_int.borrow_args(2)
  args.set_i32(0, feedback_constant)
  args.set_i32(1, flags)
  let value = m_view__perform_haptic_feedback_int.invoke_bool(self.0, args)
  m_view__perform_haptic_feedback_int.release_args()
  value
}

///|
let m_view__perform_long_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"performLongClick", b"()Z", false,
)

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn View::perform_long_click(self : View) -> Bool {
  let value = m_view__perform_long_click.invoke_bool_0(self.0)
  value
}

///|
let m_view__perform_long_click_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"performLongClick", b"(FF)Z", false,
)

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn View::perform_long_click_float_float(
  self : View,
  x : Float,
  y : Float,
) -> Bool {
  let args = m_view__perform_long_click_float_float.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_view__perform_long_click_float_float.invoke_bool(self.0, args)
  m_view__perform_long_click_float_float.release_args()
  value
}

///|
let m_view__perform_receive_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"performReceiveContent", b"(Landroid/view/ContentInfo;)Landroid/view/ContentInfo;",
  false,
)

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : IsContentInfo] View::perform_receive_content(
  self : View,
  payload : T,
) -> ContentInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_view__perform_receive_content.invoke_obj_obj(
    self.0,
    payload.as_content_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ContentInfo::from_jobject(obj))
  }
}

///|
pub fn View::perform_receive_content_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPivotX", b"()F", false,
)

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn View::pivot_x(self : View) -> Float {
  let value = m_view__pivot_x.invoke_f32_0(self.0)
  value
}

///|
let m_view__pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPivotY", b"()F", false,
)

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn View::pivot_y(self : View) -> Float {
  let value = m_view__pivot_y.invoke_f32_0(self.0)
  value
}

///|
let m_view__play_sound_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"playSoundEffect", b"(I)V", false,
)

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn View::play_sound_effect(self : View, sound_constant : Int32) -> Unit {
  m_view__play_sound_effect.invoke_void_i32(self.0, sound_constant)
}

///|
let m_view__pointer_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPointerIcon", b"()Landroid/view/PointerIcon;", false,
)

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn View::pointer_icon(self : View) -> PointerIcon? {
  let value = m_view__pointer_icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PointerIcon::from_jobject(obj))
  }
}

///|
let m_view__post : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"post", b"(Ljava/lang/Runnable;)Z", false,
)

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] View::post(self : View, action : T) -> Bool {
  let value = m_view__post.invoke_bool_obj(
    self.0,
    action.as_runnable().as_jobject(),
  )
  value
}

///|
let m_view__post_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"postDelayed", b"(Ljava/lang/Runnable;J)Z", false,
)

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] View::post_delayed(
  self : View,
  action : T,
  delay_millis : Int64,
) -> Bool {
  let args = m_view__post_delayed.borrow_args(2)
  let held0 = action.as_runnable().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay_millis)
  let value = m_view__post_delayed.invoke_bool(self.0, args)
  m_view__post_delayed.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_view__post_invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"postInvalidate", b"()V", false,
)

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn View::post_invalidate(self : View) -> Unit {
  m_view__post_invalidate.invoke_void_0(self.0)
}

///|
let m_view__post_invalidate_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"postInvalidateDelayed", b"(J)V", false,
)

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long)>
pub fn View::post_invalidate_delayed(
  self : View,
  delay_milliseconds : Int64,
) -> Unit {
  m_view__post_invalidate_delayed.invoke_void_i64(self.0, delay_milliseconds)
}

///|
let m_view__post_invalidate_delayed_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"postInvalidateDelayed", b"(JIIII)V", false,
)

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn View::post_invalidate_delayed_int_int_int_int(
  self : View,
  delay_milliseconds : Int64,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_view__post_invalidate_delayed_int_int_int_int.borrow_args(5)
  args.set_i64(0, delay_milliseconds)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_view__post_invalidate_delayed_int_int_int_int.invoke_void(self.0, args)
  m_view__post_invalidate_delayed_int_int_int_int.release_args()
}

///|
let m_view__post_invalidate_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"postInvalidate", b"(IIII)V", false,
)

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn View::post_invalidate_int_int_int_int(
  self : View,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_view__post_invalidate_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_view__post_invalidate_on_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"postInvalidateOnAnimation", b"()V", false,
)

///|
/// Cause an invalidate to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation()>
pub fn View::post_invalidate_on_animation(self : View) -> Unit {
  m_view__post_invalidate_on_animation.invoke_void_0(self.0)
}

///|
let m_view__post_invalidate_on_animation_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"postInvalidateOnAnimation", b"(IIII)V", false,
)

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn View::post_invalidate_on_animation_int_int_int_int(
  self : View,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_view__post_invalidate_on_animation_int_int_int_int.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_view__post_on_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"postOnAnimation", b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] View::post_on_animation(
  self : View,
  action : T,
) -> Unit {
  m_view__post_on_animation.invoke_void_obj(
    self.0,
    action.as_runnable().as_jobject(),
  )
}

///|
let m_view__post_on_animation_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"postOnAnimationDelayed", b"(Ljava/lang/Runnable;J)V", false,
)

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] View::post_on_animation_delayed(
  self : View,
  action : T,
  delay_millis : Int64,
) -> Unit {
  let args = m_view__post_on_animation_delayed.borrow_args(2)
  let held0 = action.as_runnable().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay_millis)
  m_view__post_on_animation_delayed.invoke_void(self.0, args)
  m_view__post_on_animation_delayed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view__prefer_keep_clear_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getPreferKeepClearRects", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn View::prefer_keep_clear_rects(
  self : View,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_view__prefer_keep_clear_rects.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn View::prefer_keep_clear_rects_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_view__receive_content_mime_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getReceiveContentMimeTypes", b"()[Ljava/lang/String;",
  false,
)

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn View::receive_content_mime_types(
  self : View,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_view__receive_content_mime_types.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn View::receive_content_mime_types_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__refresh_drawable_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"refreshDrawableState", b"()V", false,
)

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn View::refresh_drawable_state(self : View) -> Unit {
  m_view__refresh_drawable_state.invoke_void_0(self.0)
}

///|
let m_view__release_pointer_capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"releasePointerCapture", b"()V", false,
)

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn View::release_pointer_capture(self : View) -> Unit {
  m_view__release_pointer_capture.invoke_void_0(self.0)
}

///|
let m_view__remove_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"removeCallbacks", b"(Ljava/lang/Runnable;)Z", false,
)

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] View::remove_callbacks(
  self : View,
  action : T,
) -> Bool {
  let value = m_view__remove_callbacks.invoke_bool_obj(
    self.0,
    action.as_runnable().as_jobject(),
  )
  value
}

///|
let m_view__remove_on_attach_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"removeOnAttachStateChangeListener", b"(Landroid/view/View$OnAttachStateChangeListener;)V",
  false,
)

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : IsView_OnAttachStateChangeListener] View::remove_on_attach_state_change_listener(
  self : View,
  listener : T,
) -> Unit {
  m_view__remove_on_attach_state_change_listener.invoke_void_obj(
    self.0,
    listener.as_view_on_attach_state_change_listener().as_jobject(),
  )
}

///|
let m_view__remove_on_layout_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"removeOnLayoutChangeListener", b"(Landroid/view/View$OnLayoutChangeListener;)V",
  false,
)

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : IsView_OnLayoutChangeListener] View::remove_on_layout_change_listener(
  self : View,
  listener : T,
) -> Unit {
  m_view__remove_on_layout_change_listener.invoke_void_obj(
    self.0,
    listener.as_view_on_layout_change_listener().as_jobject(),
  )
}

///|
let m_view__remove_on_unhandled_key_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"removeOnUnhandledKeyEventListener", b"(Landroid/view/View$OnUnhandledKeyEventListener;)V",
  false,
)

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : IsView_OnUnhandledKeyEventListener] View::remove_on_unhandled_key_event_listener(
  self : View,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_view__remove_on_unhandled_key_event_listener.invoke_void_obj(
    self.0,
    listener.as_view_on_unhandled_key_event_listener().as_jobject(),
  )
}

///|
pub fn View::remove_on_unhandled_key_event_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__request_apply_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestApplyInsets", b"()V", false,
)

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn View::request_apply_insets(self : View) -> Unit {
  m_view__request_apply_insets.invoke_void_0(self.0)
}

///|
let m_view__request_fit_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestFitSystemWindows", b"()V", false,
)

///|
/// Ask that a new dispatch of `#fitSystemWindows(Rect)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFitSystemWindows()>
pub fn View::request_fit_system_windows(self : View) -> Unit {
  m_view__request_fit_system_windows.invoke_void_0(self.0)
}

///|
let m_view__request_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestFocus", b"()Z", false,
)

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn View::request_focus(self : View) -> Bool {
  let value = m_view__request_focus.invoke_bool_0(self.0)
  value
}

///|
let m_view__request_focus_from_touch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestFocusFromTouch", b"()Z", false,
)

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn View::request_focus_from_touch(self : View) -> Bool {
  let value = m_view__request_focus_from_touch.invoke_bool_0(self.0)
  value
}

///|
let m_view__request_focus_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestFocus", b"(I)Z", false,
)

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn View::request_focus_int(self : View, direction : Int32) -> Bool {
  let value = m_view__request_focus_int.invoke_bool_i32(self.0, direction)
  value
}

///|
let m_view__request_focus_int_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestFocus", b"(ILandroid/graphics/Rect;)Z", false,
)

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it hints about the direction and a specific rectangle that the focus is coming from.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::request_focus_int_rect(
  self : View,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  let args = m_view__request_focus_int_rect.borrow_args(2)
  args.set_i32(0, direction)
  let held1 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_view__request_focus_int_rect.invoke_bool(self.0, args)
  m_view__request_focus_int_rect.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view__request_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestLayout", b"()V", false,
)

///|
/// Call this when something has changed which has invalidated the layout of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#requestLayout()>
pub fn View::request_layout(self : View) -> Unit {
  m_view__request_layout.invoke_void_0(self.0)
}

///|
let m_view__request_pointer_capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestPointerCapture", b"()V", false,
)

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn View::request_pointer_capture(self : View) -> Unit {
  m_view__request_pointer_capture.invoke_void_0(self.0)
}

///|
let m_view__request_rectangle_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestRectangleOnScreen", b"(Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::request_rectangle_on_screen(
  self : View,
  rectangle : T,
) -> Bool {
  let value = m_view__request_rectangle_on_screen.invoke_bool_obj(
    self.0,
    rectangle.as_rect().as_jobject(),
  )
  value
}

///|
let m_view__request_rectangle_on_screen_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestRectangleOnScreen", b"(Landroid/graphics/Rect;Z)Z",
  false,
)

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] View::request_rectangle_on_screen_bool(
  self : View,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  let value = m_view__request_rectangle_on_screen_bool.invoke_bool_obj_bool(
    self.0,
    rectangle.as_rect().as_jobject(),
    immediate,
  )
  value
}

///|
let m_view__request_unbuffered_dispatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestUnbufferedDispatch", b"(Landroid/view/MotionEvent;)V",
  false,
)

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] View::request_unbuffered_dispatch(
  self : View,
  event : T,
) -> Unit {
  m_view__request_unbuffered_dispatch.invoke_void_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
}

///|
let m_view__request_unbuffered_dispatch_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requestUnbufferedDispatch", b"(I)V", false,
)

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn View::request_unbuffered_dispatch_int(
  self : View,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_view__request_unbuffered_dispatch_int.invoke_void_i32(self.0, source)
}

///|
pub fn View::request_unbuffered_dispatch_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__requested_frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRequestedFrameRate", b"()F", false,
)

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn View::requested_frame_rate(
  self : View,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_view__requested_frame_rate.invoke_f32_0(self.0)
  value
}

///|
pub fn View::requested_frame_rate_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__require_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"requireViewById", b"(I)Landroid/view/View;", false,
)

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn View::require_view_by_id(
  self : View,
  id : Int32,
) -> View raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_view__require_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => View::from_jobject(obj)
  }
}

///|
pub fn View::require_view_by_id_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__reset_pivot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"resetPivot", b"()V", false,
)

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn View::reset_pivot(self : View) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_view__reset_pivot.invoke_void_0(self.0)
}

///|
pub fn View::reset_pivot_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__resolve_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"resolveSize", b"(II)I", true,
)

///|
/// Version of `#resolveSizeAndState(int, int, int)` returning only the `#MEASURED_SIZE_MASK` bits of the result.
/// Docs: <https://developer.android.com/reference/android/view/View#resolveSize(int,%20int)>
pub fn View::resolve_size(size : Int32, measure_spec : Int32) -> Int32 {
  let args = m_view__resolve_size.borrow_args(2)
  args.set_i32(0, size)
  args.set_i32(1, measure_spec)
  let value = m_view__resolve_size.invoke_static_i32(args)
  m_view__resolve_size.release_args()
  value
}

///|
let m_view__resolve_size_and_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"resolveSizeAndState", b"(III)I", true,
)

///|
/// Utility to reconcile a desired size and state, with constraints imposed by a MeasureSpec.
/// Docs: <https://developer.android.com/reference/android/view/View#resolveSizeAndState(int,%20int,%20int)>
pub fn View::resolve_size_and_state(
  size : Int32,
  measure_spec : Int32,
  child_measured_state : Int32,
) -> Int32 {
  let args = m_view__resolve_size_and_state.borrow_args(3)
  args.set_i32(0, size)
  args.set_i32(1, measure_spec)
  args.set_i32(2, child_measured_state)
  let value = m_view__resolve_size_and_state.invoke_static_i32(args)
  m_view__resolve_size_and_state.release_args()
  value
}

///|
let m_view__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getResources", b"()Landroid/content/res/Resources;", false,
)

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn View::resources(self : View) -> @AndroidContentRes.Resources {
  let value = m_view__resources.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Resources::from_jobject(obj)
  }
}

///|
let m_view__restore_default_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"restoreDefaultFocus", b"()Z", false,
)

///|
/// Gives focus to the default-focus view in the view hierarchy that has this view as a root.
/// Docs: <https://developer.android.com/reference/android/view/View#restoreDefaultFocus()>
pub fn View::restore_default_focus(self : View) -> Bool {
  let value = m_view__restore_default_focus.invoke_bool_0(self.0)
  value
}

///|
let m_view__restore_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"restoreHierarchyState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] View::restore_hierarchy_state(
  self : View,
  container : T,
) -> Unit {
  m_view__restore_hierarchy_state.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_view__reveal_on_focus_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRevealOnFocusHint", b"()Z", false,
)

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn View::reveal_on_focus_hint(self : View) -> Bool {
  let value = m_view__reveal_on_focus_hint.invoke_bool_0(self.0)
  value
}

///|
let m_view__right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRight", b"()I", false,
)

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn View::right(self : View) -> Int32 {
  let value = m_view__right.invoke_i32_0(self.0)
  value
}

///|
let m_view__right_fading_edge_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRightFadingEdgeStrength", b"()F", false,
)

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn View::right_fading_edge_strength(self : View) -> Float {
  let value = m_view__right_fading_edge_strength.invoke_f32_0(self.0)
  value
}

///|
let m_view__right_padding_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRightPaddingOffset", b"()I", false,
)

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn View::right_padding_offset(self : View) -> Int32 {
  let value = m_view__right_padding_offset.invoke_i32_0(self.0)
  value
}

///|
let m_view__root_surface_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRootSurfaceControl", b"()Landroid/view/AttachedSurfaceControl;",
  false,
)

///|
/// The AttachedSurfaceControl itself is not a View, it is just the interface to the windowing-system object that contains the entire view hierarchy.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRootSurfaceControl()>
pub fn View::root_surface_control(
  self : View,
) -> AttachedSurfaceControl? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_view__root_surface_control.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AttachedSurfaceControl::from_jobject(obj))
  }
}

///|
pub fn View::root_surface_control_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__root_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRootView", b"()Landroid/view/View;", false,
)

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn View::root_view(self : View) -> View? {
  let value = m_view__root_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_view__root_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRootWindowInsets", b"()Landroid/view/WindowInsets;",
  false,
)

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn View::root_window_insets(self : View) -> WindowInsets? {
  let value = m_view__root_window_insets.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WindowInsets::from_jobject(obj))
  }
}

///|
let m_view__rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRotation", b"()F", false,
)

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn View::rotation(self : View) -> Float {
  let value = m_view__rotation.invoke_f32_0(self.0)
  value
}

///|
let m_view__rotation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRotationX", b"()F", false,
)

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn View::rotation_x(self : View) -> Float {
  let value = m_view__rotation_x.invoke_f32_0(self.0)
  value
}

///|
let m_view__rotation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getRotationY", b"()F", false,
)

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn View::rotation_y(self : View) -> Float {
  let value = m_view__rotation_y.invoke_f32_0(self.0)
  value
}

///|
let m_view__save_attribute_data_for_styleable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"saveAttributeDataForStyleable", b"(Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;II)V",
  false,
)

///|
/// Stores debugging information about attributes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#saveAttributeDataForStyleable(android.content.Context,%20int[],%20android.util.AttributeSet,%20android.content.res.TypedArray,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsTypedArray,
] View::save_attribute_data_for_styleable(
  self : View,
  context : T0,
  styleable : @JniRuntime.JIntArray,
  attrs : T2?,
  t : T3,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_view__save_attribute_data_for_styleable.borrow_args(6)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = styleable.as_jobject()
  args.set_obj(1, held1)
  let held2 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = t.as_typed_array().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, def_style_attr)
  args.set_i32(5, def_style_res)
  m_view__save_attribute_data_for_styleable.invoke_void(self.0, args)
  m_view__save_attribute_data_for_styleable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn View::save_attribute_data_for_styleable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__save_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"saveHierarchyState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] View::save_hierarchy_state(
  self : View,
  container : T,
) -> Unit {
  m_view__save_hierarchy_state.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_view__scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getScaleX", b"()F", false,
)

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn View::scale_x(self : View) -> Float {
  let value = m_view__scale_x.invoke_f32_0(self.0)
  value
}

///|
let m_view__scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getScaleY", b"()F", false,
)

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn View::scale_y(self : View) -> Float {
  let value = m_view__scale_y.invoke_f32_0(self.0)
  value
}

///|
let m_view__schedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"scheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V",
  false,
)

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] View::schedule_drawable(
  self : View,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  let args = m_view__schedule_drawable.borrow_args(3)
  let held0 = who.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_runnable().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, when)
  m_view__schedule_drawable.invoke_void(self.0, args)
  m_view__schedule_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view__scroll_bar_default_delay_before_fade : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getScrollBarDefaultDelayBeforeFade", b"()I", false,
)

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn View::scroll_bar_default_delay_before_fade(self : View) -> Int32 {
  let value = m_view__scroll_bar_default_delay_before_fade.invoke_i32_0(self.0)
  value
}

///|
let m_view__scroll_bar_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getScrollBarFadeDuration", b"()I", false,
)

///|
/// Returns the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarFadeDuration()>
pub fn View::scroll_bar_fade_duration(self : View) -> Int32 {
  let value = m_view__scroll_bar_fade_duration.invoke_i32_0(self.0)
  value
}

///|
let m_view__scroll_bar_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getScrollBarSize", b"()I", false,
)

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn View::scroll_bar_size(self : View) -> Int32 {
  let value = m_view__scroll_bar_size.invoke_i32_0(self.0)
  value
}

///|
let m_view__scroll_bar_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getScrollBarStyle", b"()I", false,
)

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn View::scroll_bar_style(self : View) -> Int32 {
  let value = m_view__scroll_bar_style.invoke_i32_0(self.0)
  value
}

///|
let m_view__scroll_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"scrollBy", b"(II)V", false,
)

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn View::scroll_by(self : View, x : Int32, y : Int32) -> Unit {
  m_view__scroll_by.invoke_void_i32_i32(self.0, x, y)
}

///|
let m_view__scroll_capture_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getScrollCaptureHint", b"()I", false,
)

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn View::scroll_capture_hint(
  self : View,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_view__scroll_capture_hint.invoke_i32_0(self.0)
  value
}

///|
pub fn View::scroll_capture_hint_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__scroll_indicators : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getScrollIndicators", b"()I", false,
)

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn View::scroll_indicators(self : View) -> Int32 {
  let value = m_view__scroll_indicators.invoke_i32_0(self.0)
  value
}

///|
let m_view__scroll_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"scrollTo", b"(II)V", false,
)

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn View::scroll_to(self : View, x : Int32, y : Int32) -> Unit {
  m_view__scroll_to.invoke_void_i32_i32(self.0, x, y)
}

///|
let m_view__scroll_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getScrollX", b"()I", false,
)

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn View::scroll_x(self : View) -> Int32 {
  let value = m_view__scroll_x.invoke_i32_0(self.0)
  value
}

///|
let m_view__scroll_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getScrollY", b"()I", false,
)

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn View::scroll_y(self : View) -> Int32 {
  let value = m_view__scroll_y.invoke_i32_0(self.0)
  value
}

///|
let m_view__send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"sendAccessibilityEvent", b"(I)V", false,
)

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn View::send_accessibility_event(self : View, event_type : Int32) -> Unit {
  m_view__send_accessibility_event.invoke_void_i32(self.0, event_type)
}

///|
let m_view__send_accessibility_event_unchecked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"sendAccessibilityEventUnchecked", b"(Landroid/view/accessibility/AccessibilityEvent;)V",
  false,
)

///|
/// This method behaves exactly as `#sendAccessibilityEvent(int)` but takes as an argument an empty `AccessibilityEvent` and does not perform a check whether accessibility is enabled.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEventUnchecked(android.view.accessibility.AccessibilityEvent)>
pub fn View::send_accessibility_event_unchecked(
  self : View,
  event : @JniRuntime.JObject,
) -> Unit {
  m_view__send_accessibility_event_unchecked.invoke_void_obj(
    self.0,
    event.as_jobject(),
  )
}

///|
let m_view__set_accessibility_data_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAccessibilityDataSensitive", b"(I)V", false,
)

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn View::set_accessibility_data_sensitive(
  self : View,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_view__set_accessibility_data_sensitive.invoke_void_i32(
    self.0,
    accessibility_data_sensitive,
  )
}

///|
pub fn View::set_accessibility_data_sensitive_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__set_accessibility_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAccessibilityDelegate", b"(Landroid/view/View$AccessibilityDelegate;)V",
  false,
)

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : IsView_AccessibilityDelegate] View::set_accessibility_delegate(
  self : View,
  delegate : T?,
) -> Unit {
  let held0 = match delegate {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_accessibility_delegate().as_jobject()
  }
  m_view__set_accessibility_delegate.invoke_void_obj(self.0, held0)
}

///|
let m_view__set_accessibility_heading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAccessibilityHeading", b"(Z)V", false,
)

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn View::set_accessibility_heading(
  self : View,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_view__set_accessibility_heading.invoke_void_bool(self.0, is_heading)
}

///|
pub fn View::set_accessibility_heading_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__set_accessibility_live_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAccessibilityLiveRegion", b"(I)V", false,
)

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn View::set_accessibility_live_region(self : View, mode : Int32) -> Unit {
  m_view__set_accessibility_live_region.invoke_void_i32(self.0, mode)
}

///|
let m_view__set_accessibility_pane_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAccessibilityPaneTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] View::set_accessibility_pane_title(
  self : View,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_view__set_accessibility_pane_title.invoke_void_obj(
    self.0,
    accessibility_pane_title.to_char_sequence(),
  )
}

///|
pub fn View::set_accessibility_pane_title_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__set_accessibility_traversal_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAccessibilityTraversalAfter", b"(I)V", false,
)

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn View::set_accessibility_traversal_after(
  self : View,
  after_id : Int32,
) -> Unit {
  m_view__set_accessibility_traversal_after.invoke_void_i32(self.0, after_id)
}

///|
let m_view__set_accessibility_traversal_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAccessibilityTraversalBefore", b"(I)V", false,
)

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn View::set_accessibility_traversal_before(
  self : View,
  before_id : Int32,
) -> Unit {
  m_view__set_accessibility_traversal_before.invoke_void_i32(self.0, before_id)
}

///|
let m_view__set_activated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setActivated", b"(Z)V", false,
)

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn View::set_activated(self : View, activated : Bool) -> Unit {
  m_view__set_activated.invoke_void_bool(self.0, activated)
}

///|
let m_view__set_allow_click_when_disabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAllowClickWhenDisabled", b"(Z)V", false,
)

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn View::set_allow_click_when_disabled(
  self : View,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_view__set_allow_click_when_disabled.invoke_void_bool(
    self.0,
    clickable_when_disabled,
  )
}

///|
pub fn View::set_allow_click_when_disabled_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__set_allowed_handwriting_delegate_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAllowedHandwritingDelegatePackage", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn View::set_allowed_handwriting_delegate_package(
  self : View,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_view__set_allowed_handwriting_delegate_package.borrow_args(1)
  args.set_string_opt(0, allowed_package_name)
  m_view__set_allowed_handwriting_delegate_package.invoke_void(self.0, args)
  args.drop_locals()
  m_view__set_allowed_handwriting_delegate_package.release_args()
}

///|
pub fn View::set_allowed_handwriting_delegate_package_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__set_allowed_handwriting_delegator_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAllowedHandwritingDelegatorPackage", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn View::set_allowed_handwriting_delegator_package(
  self : View,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_view__set_allowed_handwriting_delegator_package.borrow_args(1)
  args.set_string_opt(0, allowed_package_name)
  m_view__set_allowed_handwriting_delegator_package.invoke_void(self.0, args)
  args.drop_locals()
  m_view__set_allowed_handwriting_delegator_package.release_args()
}

///|
pub fn View::set_allowed_handwriting_delegator_package_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAlpha", b"(F)V", false,
)

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn View::set_alpha(self : View, alpha : Float) -> Unit {
  m_view__set_alpha.invoke_void_f32(self.0, alpha)
}

///|
let m_view__set_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAnimation", b"(Landroid/view/animation/Animation;)V",
  false,
)

///|
/// Sets the next animation to play for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimation(android.view.animation.Animation)>
pub fn View::set_animation(
  self : View,
  animation : @JniRuntime.JObject,
) -> Unit {
  m_view__set_animation.invoke_void_obj(self.0, animation.as_jobject())
}

///|
let m_view__set_animation_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAnimationMatrix", b"(Landroid/graphics/Matrix;)V", false,
)

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] View::set_animation_matrix(
  self : View,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match matrix {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_matrix().as_jobject()
  }
  m_view__set_animation_matrix.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_animation_matrix_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_auto_handwriting_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAutoHandwritingEnabled", b"(Z)V", false,
)

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn View::set_auto_handwriting_enabled(
  self : View,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_view__set_auto_handwriting_enabled.invoke_void_bool(self.0, enabled)
}

///|
pub fn View::set_auto_handwriting_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_view__set_autofill_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAutofillHints", b"([Ljava/lang/String;)V", false,
)

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn View::set_autofill_hints(
  self : View,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  let held0 = match autofill_hints {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_view__set_autofill_hints.invoke_void_obj(self.0, held0)
}

///|
let m_view__set_autofill_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setAutofillId", b"(Landroid/view/autofill/AutofillId;)V",
  false,
)

///|
/// Sets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillId(android.view.autofill.AutofillId)>
pub fn[T : @AndroidViewAutofill.IsAutofillId] View::set_autofill_id(
  self : View,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_autofill_id().as_jobject()
  }
  m_view__set_autofill_id.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_autofill_id_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__set_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setBackground", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] View::set_background(
  self : View,
  background : T,
) -> Unit {
  m_view__set_background.invoke_void_obj(
    self.0,
    background.as_drawable().as_jobject(),
  )
}

///|
let m_view__set_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setBackgroundColor", b"(I)V", false,
)

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn View::set_background_color(self : View, color : Int32) -> Unit {
  m_view__set_background_color.invoke_void_i32(self.0, color)
}

///|
let m_view__set_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] View::set_background_drawable(
  self : View,
  background : T,
) -> Unit {
  m_view__set_background_drawable.invoke_void_obj(
    self.0,
    background.as_drawable().as_jobject(),
  )
}

///|
let m_view__set_background_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setBackgroundResource", b"(I)V", false,
)

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn View::set_background_resource(self : View, resid : Int32) -> Unit {
  m_view__set_background_resource.invoke_void_i32(self.0, resid)
}

///|
let m_view__set_background_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setBackgroundTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] View::set_background_tint_blend_mode(
  self : View,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match blend_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  m_view__set_background_tint_blend_mode.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_background_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setBackgroundTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] View::set_background_tint_list(
  self : View,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_view__set_background_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_view__set_background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setBackgroundTintMode", b"(Landroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] View::set_background_tint_mode(
  self : View,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_view__set_background_tint_mode.invoke_void_obj(self.0, held0)
}

///|
let m_view__set_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setBottom", b"(I)V", false,
)

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn View::set_bottom(self : View, bottom : Int32) -> Unit {
  m_view__set_bottom.invoke_void_i32(self.0, bottom)
}

///|
let m_view__set_camera_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setCameraDistance", b"(F)V", false,
)

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn View::set_camera_distance(self : View, distance : Float) -> Unit {
  m_view__set_camera_distance.invoke_void_f32(self.0, distance)
}

///|
let m_view__set_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setClickable", b"(Z)V", false,
)

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn View::set_clickable(self : View, clickable : Bool) -> Unit {
  m_view__set_clickable.invoke_void_bool(self.0, clickable)
}

///|
let m_view__set_clip_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setClipBounds", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] View::set_clip_bounds(
  self : View,
  clip_bounds : T,
) -> Unit {
  m_view__set_clip_bounds.invoke_void_obj(
    self.0,
    clip_bounds.as_rect().as_jobject(),
  )
}

///|
let m_view__set_clip_to_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setClipToOutline", b"(Z)V", false,
)

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn View::set_clip_to_outline(self : View, clip_to_outline : Bool) -> Unit {
  m_view__set_clip_to_outline.invoke_void_bool(self.0, clip_to_outline)
}

///|
let m_view__set_content_capture_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setContentCaptureSession", b"(Landroid/view/contentcapture/ContentCaptureSession;)V",
  false,
)

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] View::set_content_capture_session(
  self : View,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match content_capture_session {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_capture_session().as_jobject()
  }
  m_view__set_content_capture_session.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_content_capture_session_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setContentDescription", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] View::set_content_description(
  self : View,
  content_description : T,
) -> Unit {
  m_view__set_content_description.invoke_void_obj(
    self.0,
    content_description.to_char_sequence(),
  )
}

///|
let m_view__set_content_sensitivity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setContentSensitivity", b"(I)V", false,
)

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn View::set_content_sensitivity(
  self : View,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_view__set_content_sensitivity.invoke_void_i32(self.0, mode)
}

///|
pub fn View::set_content_sensitivity_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__set_context_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setContextClickable", b"(Z)V", false,
)

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn View::set_context_clickable(
  self : View,
  context_clickable : Bool,
) -> Unit {
  m_view__set_context_clickable.invoke_void_bool(self.0, context_clickable)
}

///|
let m_view__set_default_focus_highlight_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setDefaultFocusHighlightEnabled", b"(Z)V", false,
)

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn View::set_default_focus_highlight_enabled(
  self : View,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  m_view__set_default_focus_highlight_enabled.invoke_void_bool(
    self.0,
    default_focus_highlight_enabled,
  )
}

///|
let m_view__set_drawing_cache_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setDrawingCacheBackgroundColor", b"(I)V", false,
)

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn View::set_drawing_cache_background_color(
  self : View,
  color : Int32,
) -> Unit {
  m_view__set_drawing_cache_background_color.invoke_void_i32(self.0, color)
}

///|
let m_view__set_drawing_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setDrawingCacheEnabled", b"(Z)V", false,
)

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn View::set_drawing_cache_enabled(self : View, enabled : Bool) -> Unit {
  m_view__set_drawing_cache_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_view__set_drawing_cache_quality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setDrawingCacheQuality", b"(I)V", false,
)

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn View::set_drawing_cache_quality(self : View, quality : Int32) -> Unit {
  m_view__set_drawing_cache_quality.invoke_void_i32(self.0, quality)
}

///|
let m_view__set_duplicate_parent_state_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setDuplicateParentStateEnabled", b"(Z)V", false,
)

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn View::set_duplicate_parent_state_enabled(
  self : View,
  enabled : Bool,
) -> Unit {
  m_view__set_duplicate_parent_state_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_view__set_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setElevation", b"(F)V", false,
)

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn View::set_elevation(self : View, elevation : Float) -> Unit {
  m_view__set_elevation.invoke_void_f32(self.0, elevation)
}

///|
let m_view__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setEnabled", b"(Z)V", false,
)

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn View::set_enabled(self : View, enabled : Bool) -> Unit {
  m_view__set_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_view__set_fading_edge_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setFadingEdgeLength", b"(I)V", false,
)

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn View::set_fading_edge_length(self : View, length : Int32) -> Unit {
  m_view__set_fading_edge_length.invoke_void_i32(self.0, length)
}

///|
let m_view__set_filter_touches_when_obscured : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setFilterTouchesWhenObscured", b"(Z)V", false,
)

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn View::set_filter_touches_when_obscured(
  self : View,
  enabled : Bool,
) -> Unit {
  m_view__set_filter_touches_when_obscured.invoke_void_bool(self.0, enabled)
}

///|
let m_view__set_fits_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setFitsSystemWindows", b"(Z)V", false,
)

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn View::set_fits_system_windows(
  self : View,
  fit_system_windows : Bool,
) -> Unit {
  m_view__set_fits_system_windows.invoke_void_bool(self.0, fit_system_windows)
}

///|
let m_view__set_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setFocusable", b"(Z)V", false,
)

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn View::set_focusable(self : View, focusable : Bool) -> Unit {
  m_view__set_focusable.invoke_void_bool(self.0, focusable)
}

///|
let m_view__set_focusable_in_touch_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setFocusableInTouchMode", b"(Z)V", false,
)

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn View::set_focusable_in_touch_mode(
  self : View,
  focusable_in_touch_mode : Bool,
) -> Unit {
  m_view__set_focusable_in_touch_mode.invoke_void_bool(
    self.0,
    focusable_in_touch_mode,
  )
}

///|
let m_view__set_focusable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setFocusable", b"(I)V", false,
)

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn View::set_focusable_int(self : View, focusable : Int32) -> Unit {
  m_view__set_focusable_int.invoke_void_i32(self.0, focusable)
}

///|
let m_view__set_focused_by_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setFocusedByDefault", b"(Z)V", false,
)

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn View::set_focused_by_default(
  self : View,
  is_focused_by_default : Bool,
) -> Unit {
  m_view__set_focused_by_default.invoke_void_bool(self.0, is_focused_by_default)
}

///|
let m_view__set_force_dark_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setForceDarkAllowed", b"(Z)V", false,
)

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn View::set_force_dark_allowed(
  self : View,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view__set_force_dark_allowed.invoke_void_bool(self.0, allow)
}

///|
pub fn View::set_force_dark_allowed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setForeground", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] View::set_foreground(
  self : View,
  foreground : T,
) -> Unit {
  m_view__set_foreground.invoke_void_obj(
    self.0,
    foreground.as_drawable().as_jobject(),
  )
}

///|
let m_view__set_foreground_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setForegroundGravity", b"(I)V", false,
)

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn View::set_foreground_gravity(self : View, gravity : Int32) -> Unit {
  m_view__set_foreground_gravity.invoke_void_i32(self.0, gravity)
}

///|
let m_view__set_foreground_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setForegroundTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] View::set_foreground_tint_blend_mode(
  self : View,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match blend_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  m_view__set_foreground_tint_blend_mode.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_foreground_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_foreground_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setForegroundTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] View::set_foreground_tint_list(
  self : View,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_view__set_foreground_tint_list.invoke_void_obj(self.0, held0)
}

///|
let m_view__set_foreground_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setForegroundTintMode", b"(Landroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] View::set_foreground_tint_mode(
  self : View,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_view__set_foreground_tint_mode.invoke_void_obj(self.0, held0)
}

///|
let m_view__set_frame_content_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setFrameContentVelocity", b"(F)V", false,
)

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn View::set_frame_content_velocity(
  self : View,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_view__set_frame_content_velocity.invoke_void_f32(self.0, pixels_per_second)
}

///|
pub fn View::set_frame_content_velocity_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__set_handwriting_bounds_offsets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setHandwritingBoundsOffsets", b"(FFFF)V", false,
)

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn View::set_handwriting_bounds_offsets(
  self : View,
  offset_left : Float,
  offset_top : Float,
  offset_right : Float,
  offset_bottom : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_view__set_handwriting_bounds_offsets.invoke_void_f32_f32_f32_f32(
    self.0,
    offset_left,
    offset_top,
    offset_right,
    offset_bottom,
  )
}

///|
pub fn View::set_handwriting_bounds_offsets_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__set_handwriting_delegate_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setHandwritingDelegateFlags", b"(I)V", false,
)

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn View::set_handwriting_delegate_flags(
  self : View,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_view__set_handwriting_delegate_flags.invoke_void_i32(self.0, flags)
}

///|
pub fn View::set_handwriting_delegate_flags_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__set_handwriting_delegator_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setHandwritingDelegatorCallback", b"(Ljava/lang/Runnable;)V",
  false,
)

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] View::set_handwriting_delegator_callback(
  self : View,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  m_view__set_handwriting_delegator_callback.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_handwriting_delegator_callback_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__set_haptic_feedback_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setHapticFeedbackEnabled", b"(Z)V", false,
)

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn View::set_haptic_feedback_enabled(
  self : View,
  haptic_feedback_enabled : Bool,
) -> Unit {
  m_view__set_haptic_feedback_enabled.invoke_void_bool(
    self.0,
    haptic_feedback_enabled,
  )
}

///|
let m_view__set_has_transient_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setHasTransientState", b"(Z)V", false,
)

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn View::set_has_transient_state(
  self : View,
  has_transient_state : Bool,
) -> Unit {
  m_view__set_has_transient_state.invoke_void_bool(self.0, has_transient_state)
}

///|
let m_view__set_horizontal_fading_edge_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setHorizontalFadingEdgeEnabled", b"(Z)V", false,
)

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn View::set_horizontal_fading_edge_enabled(
  self : View,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  m_view__set_horizontal_fading_edge_enabled.invoke_void_bool(
    self.0,
    horizontal_fading_edge_enabled,
  )
}

///|
let m_view__set_horizontal_scroll_bar_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setHorizontalScrollBarEnabled", b"(Z)V", false,
)

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn View::set_horizontal_scroll_bar_enabled(
  self : View,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  m_view__set_horizontal_scroll_bar_enabled.invoke_void_bool(
    self.0,
    horizontal_scroll_bar_enabled,
  )
}

///|
let m_view__set_horizontal_scrollbar_thumb_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setHorizontalScrollbarThumbDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] View::set_horizontal_scrollbar_thumb_drawable(
  self : View,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_view__set_horizontal_scrollbar_thumb_drawable.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_horizontal_scrollbar_thumb_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_horizontal_scrollbar_track_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setHorizontalScrollbarTrackDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] View::set_horizontal_scrollbar_track_drawable(
  self : View,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_view__set_horizontal_scrollbar_track_drawable.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_horizontal_scrollbar_track_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_hovered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setHovered", b"(Z)V", false,
)

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn View::set_hovered(self : View, hovered : Bool) -> Unit {
  m_view__set_hovered.invoke_void_bool(self.0, hovered)
}

///|
let m_view__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setId", b"(I)V", false,
)

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn View::set_id(self : View, id : Int32) -> Unit {
  m_view__set_id.invoke_void_i32(self.0, id)
}

///|
let m_view__set_important_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setImportantForAccessibility", b"(I)V", false,
)

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn View::set_important_for_accessibility(self : View, mode : Int32) -> Unit {
  m_view__set_important_for_accessibility.invoke_void_i32(self.0, mode)
}

///|
let m_view__set_important_for_autofill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setImportantForAutofill", b"(I)V", false,
)

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn View::set_important_for_autofill(self : View, mode : Int32) -> Unit {
  m_view__set_important_for_autofill.invoke_void_i32(self.0, mode)
}

///|
let m_view__set_important_for_content_capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setImportantForContentCapture", b"(I)V", false,
)

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn View::set_important_for_content_capture(
  self : View,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_view__set_important_for_content_capture.invoke_void_i32(self.0, mode)
}

///|
pub fn View::set_important_for_content_capture_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__set_is_credential : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setIsCredential", b"(Z)V", false,
)

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn View::set_is_credential(
  self : View,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_view__set_is_credential.invoke_void_bool(self.0, is_credential)
}

///|
pub fn View::set_is_credential_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__set_is_handwriting_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setIsHandwritingDelegate", b"(Z)V", false,
)

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn View::set_is_handwriting_delegate(
  self : View,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_view__set_is_handwriting_delegate.invoke_void_bool(
    self.0,
    is_handwriting_delegate,
  )
}

///|
pub fn View::set_is_handwriting_delegate_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view__set_keep_screen_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setKeepScreenOn", b"(Z)V", false,
)

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn View::set_keep_screen_on(self : View, keep_screen_on : Bool) -> Unit {
  m_view__set_keep_screen_on.invoke_void_bool(self.0, keep_screen_on)
}

///|
let m_view__set_keyboard_navigation_cluster : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setKeyboardNavigationCluster", b"(Z)V", false,
)

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn View::set_keyboard_navigation_cluster(
  self : View,
  is_cluster : Bool,
) -> Unit {
  m_view__set_keyboard_navigation_cluster.invoke_void_bool(self.0, is_cluster)
}

///|
let m_view__set_label_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setLabelFor", b"(I)V", false,
)

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn View::set_label_for(self : View, id : Int32) -> Unit {
  m_view__set_label_for.invoke_void_i32(self.0, id)
}

///|
let m_view__set_layer_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setLayerPaint", b"(Landroid/graphics/Paint;)V", false,
)

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] View::set_layer_paint(
  self : View,
  paint : T?,
) -> Unit {
  let held0 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  m_view__set_layer_paint.invoke_void_obj(self.0, held0)
}

///|
let m_view__set_layer_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setLayerType", b"(ILandroid/graphics/Paint;)V", false,
)

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] View::set_layer_type(
  self : View,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  let held1 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  m_view__set_layer_type.invoke_void_i32_obj(self.0, layer_type, held1)
}

///|
let m_view__set_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setLayoutDirection", b"(I)V", false,
)

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn View::set_layout_direction(
  self : View,
  layout_direction : Int32,
) -> Unit {
  m_view__set_layout_direction.invoke_void_i32(self.0, layout_direction)
}

///|
let m_view__set_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setLayoutParams", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : IsViewGroup_LayoutParams] View::set_layout_params(
  self : View,
  params : T,
) -> Unit {
  m_view__set_layout_params.invoke_void_obj(
    self.0,
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_view__set_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setLeft", b"(I)V", false,
)

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn View::set_left(self : View, left : Int32) -> Unit {
  m_view__set_left.invoke_void_i32(self.0, left)
}

///|
let m_view__set_left_top_right_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setLeftTopRightBottom", b"(IIII)V", false,
)

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn View::set_left_top_right_bottom(
  self : View,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view__set_left_top_right_bottom.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
pub fn View::set_left_top_right_bottom_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_long_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setLongClickable", b"(Z)V", false,
)

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn View::set_long_clickable(self : View, long_clickable : Bool) -> Unit {
  m_view__set_long_clickable.invoke_void_bool(self.0, long_clickable)
}

///|
let m_view__set_measured_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setMeasuredDimension", b"(II)V", false,
)

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn View::set_measured_dimension(
  self : View,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  m_view__set_measured_dimension.invoke_void_i32_i32(
    self.0,
    measured_width,
    measured_height,
  )
}

///|
let m_view__set_minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setMinimumHeight", b"(I)V", false,
)

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn View::set_minimum_height(self : View, min_height : Int32) -> Unit {
  m_view__set_minimum_height.invoke_void_i32(self.0, min_height)
}

///|
let m_view__set_minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setMinimumWidth", b"(I)V", false,
)

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn View::set_minimum_width(self : View, min_width : Int32) -> Unit {
  m_view__set_minimum_width.invoke_void_i32(self.0, min_width)
}

///|
let m_view__set_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setNestedScrollingEnabled", b"(Z)V", false,
)

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn View::set_nested_scrolling_enabled(self : View, enabled : Bool) -> Unit {
  m_view__set_nested_scrolling_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_view__set_next_cluster_forward_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setNextClusterForwardId", b"(I)V", false,
)

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn View::set_next_cluster_forward_id(
  self : View,
  next_cluster_forward_id : Int32,
) -> Unit {
  m_view__set_next_cluster_forward_id.invoke_void_i32(
    self.0,
    next_cluster_forward_id,
  )
}

///|
let m_view__set_next_focus_down_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setNextFocusDownId", b"(I)V", false,
)

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn View::set_next_focus_down_id(
  self : View,
  next_focus_down_id : Int32,
) -> Unit {
  m_view__set_next_focus_down_id.invoke_void_i32(self.0, next_focus_down_id)
}

///|
let m_view__set_next_focus_forward_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setNextFocusForwardId", b"(I)V", false,
)

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn View::set_next_focus_forward_id(
  self : View,
  next_focus_forward_id : Int32,
) -> Unit {
  m_view__set_next_focus_forward_id.invoke_void_i32(
    self.0,
    next_focus_forward_id,
  )
}

///|
let m_view__set_next_focus_left_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setNextFocusLeftId", b"(I)V", false,
)

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn View::set_next_focus_left_id(
  self : View,
  next_focus_left_id : Int32,
) -> Unit {
  m_view__set_next_focus_left_id.invoke_void_i32(self.0, next_focus_left_id)
}

///|
let m_view__set_next_focus_right_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setNextFocusRightId", b"(I)V", false,
)

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn View::set_next_focus_right_id(
  self : View,
  next_focus_right_id : Int32,
) -> Unit {
  m_view__set_next_focus_right_id.invoke_void_i32(self.0, next_focus_right_id)
}

///|
let m_view__set_next_focus_up_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setNextFocusUpId", b"(I)V", false,
)

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn View::set_next_focus_up_id(
  self : View,
  next_focus_up_id : Int32,
) -> Unit {
  m_view__set_next_focus_up_id.invoke_void_i32(self.0, next_focus_up_id)
}

///|
let m_view__set_on_apply_window_insets_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnApplyWindowInsetsListener", b"(Landroid/view/View$OnApplyWindowInsetsListener;)V",
  false,
)

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : IsView_OnApplyWindowInsetsListener] View::set_on_apply_window_insets_listener(
  self : View,
  listener : T,
) -> Unit {
  m_view__set_on_apply_window_insets_listener.invoke_void_obj(
    self.0,
    listener.as_view_on_apply_window_insets_listener().as_jobject(),
  )
}

///|
let m_view__set_on_captured_pointer_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnCapturedPointerListener", b"(Landroid/view/View$OnCapturedPointerListener;)V",
  false,
)

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : IsView_OnCapturedPointerListener] View::set_on_captured_pointer_listener(
  self : View,
  l : T,
) -> Unit {
  m_view__set_on_captured_pointer_listener.invoke_void_obj(
    self.0,
    l.as_view_on_captured_pointer_listener().as_jobject(),
  )
}

///|
let m_view__set_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnClickListener", b"(Landroid/view/View$OnClickListener;)V",
  false,
)

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : IsView_OnClickListener] View::set_on_click_listener(
  self : View,
  l : T?,
) -> Unit {
  let held0 = match l {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_on_click_listener().as_jobject()
  }
  m_view__set_on_click_listener.invoke_void_obj(self.0, held0)
}

///|
let m_view__set_on_context_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnContextClickListener", b"(Landroid/view/View$OnContextClickListener;)V",
  false,
)

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : IsView_OnContextClickListener] View::set_on_context_click_listener(
  self : View,
  l : T?,
) -> Unit {
  let held0 = match l {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_on_context_click_listener().as_jobject()
  }
  m_view__set_on_context_click_listener.invoke_void_obj(self.0, held0)
}

///|
let m_view__set_on_create_context_menu_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnCreateContextMenuListener", b"(Landroid/view/View$OnCreateContextMenuListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : IsView_OnCreateContextMenuListener] View::set_on_create_context_menu_listener(
  self : View,
  l : T,
) -> Unit {
  m_view__set_on_create_context_menu_listener.invoke_void_obj(
    self.0,
    l.as_view_on_create_context_menu_listener().as_jobject(),
  )
}

///|
let m_view__set_on_drag_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnDragListener", b"(Landroid/view/View$OnDragListener;)V",
  false,
)

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : IsView_OnDragListener] View::set_on_drag_listener(
  self : View,
  l : T,
) -> Unit {
  m_view__set_on_drag_listener.invoke_void_obj(
    self.0,
    l.as_view_on_drag_listener().as_jobject(),
  )
}

///|
let m_view__set_on_focus_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnFocusChangeListener", b"(Landroid/view/View$OnFocusChangeListener;)V",
  false,
)

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : IsView_OnFocusChangeListener] View::set_on_focus_change_listener(
  self : View,
  l : T,
) -> Unit {
  m_view__set_on_focus_change_listener.invoke_void_obj(
    self.0,
    l.as_view_on_focus_change_listener().as_jobject(),
  )
}

///|
let m_view__set_on_generic_motion_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnGenericMotionListener", b"(Landroid/view/View$OnGenericMotionListener;)V",
  false,
)

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : IsView_OnGenericMotionListener] View::set_on_generic_motion_listener(
  self : View,
  l : T,
) -> Unit {
  m_view__set_on_generic_motion_listener.invoke_void_obj(
    self.0,
    l.as_view_on_generic_motion_listener().as_jobject(),
  )
}

///|
let m_view__set_on_hover_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnHoverListener", b"(Landroid/view/View$OnHoverListener;)V",
  false,
)

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : IsView_OnHoverListener] View::set_on_hover_listener(
  self : View,
  l : T,
) -> Unit {
  m_view__set_on_hover_listener.invoke_void_obj(
    self.0,
    l.as_view_on_hover_listener().as_jobject(),
  )
}

///|
let m_view__set_on_key_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnKeyListener", b"(Landroid/view/View$OnKeyListener;)V",
  false,
)

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : IsView_OnKeyListener] View::set_on_key_listener(
  self : View,
  l : T,
) -> Unit {
  m_view__set_on_key_listener.invoke_void_obj(
    self.0,
    l.as_view_on_key_listener().as_jobject(),
  )
}

///|
let m_view__set_on_long_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnLongClickListener", b"(Landroid/view/View$OnLongClickListener;)V",
  false,
)

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : IsView_OnLongClickListener] View::set_on_long_click_listener(
  self : View,
  l : T?,
) -> Unit {
  let held0 = match l {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_on_long_click_listener().as_jobject()
  }
  m_view__set_on_long_click_listener.invoke_void_obj(self.0, held0)
}

///|
let m_view__set_on_receive_content_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnReceiveContentListener", b"([Ljava/lang/String;Landroid/view/OnReceiveContentListener;)V",
  false,
)

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : IsOnReceiveContentListener] View::set_on_receive_content_listener(
  self : View,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match mime_types {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let held1 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_on_receive_content_listener().as_jobject()
  }
  m_view__set_on_receive_content_listener.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
pub fn View::set_on_receive_content_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__set_on_scroll_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnScrollChangeListener", b"(Landroid/view/View$OnScrollChangeListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : IsView_OnScrollChangeListener] View::set_on_scroll_change_listener(
  self : View,
  l : T,
) -> Unit {
  m_view__set_on_scroll_change_listener.invoke_void_obj(
    self.0,
    l.as_view_on_scroll_change_listener().as_jobject(),
  )
}

///|
let m_view__set_on_system_ui_visibility_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnSystemUiVisibilityChangeListener", b"(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V",
  false,
)

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : IsView_OnSystemUiVisibilityChangeListener] View::set_on_system_ui_visibility_change_listener(
  self : View,
  l : T,
) -> Unit {
  m_view__set_on_system_ui_visibility_change_listener.invoke_void_obj(
    self.0,
    l.as_view_on_system_ui_visibility_change_listener().as_jobject(),
  )
}

///|
let m_view__set_on_touch_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOnTouchListener", b"(Landroid/view/View$OnTouchListener;)V",
  false,
)

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : IsView_OnTouchListener] View::set_on_touch_listener(
  self : View,
  l : T,
) -> Unit {
  m_view__set_on_touch_listener.invoke_void_obj(
    self.0,
    l.as_view_on_touch_listener().as_jobject(),
  )
}

///|
let m_view__set_outline_ambient_shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOutlineAmbientShadowColor", b"(I)V", false,
)

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn View::set_outline_ambient_shadow_color(
  self : View,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_view__set_outline_ambient_shadow_color.invoke_void_i32(self.0, color)
}

///|
pub fn View::set_outline_ambient_shadow_color_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__set_outline_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOutlineProvider", b"(Landroid/view/ViewOutlineProvider;)V",
  false,
)

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : IsViewOutlineProvider] View::set_outline_provider(
  self : View,
  provider : T,
) -> Unit {
  m_view__set_outline_provider.invoke_void_obj(
    self.0,
    provider.as_view_outline_provider().as_jobject(),
  )
}

///|
let m_view__set_outline_spot_shadow_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOutlineSpotShadowColor", b"(I)V", false,
)

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn View::set_outline_spot_shadow_color(
  self : View,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_view__set_outline_spot_shadow_color.invoke_void_i32(self.0, color)
}

///|
pub fn View::set_outline_spot_shadow_color_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__set_over_scroll_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setOverScrollMode", b"(I)V", false,
)

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn View::set_over_scroll_mode(
  self : View,
  over_scroll_mode : Int32,
) -> Unit {
  m_view__set_over_scroll_mode.invoke_void_i32(self.0, over_scroll_mode)
}

///|
let m_view__set_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setPadding", b"(IIII)V", false,
)

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn View::set_padding(
  self : View,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_view__set_padding.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_view__set_padding_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setPaddingRelative", b"(IIII)V", false,
)

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/android/view/View#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn View::set_padding_relative(
  self : View,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  m_view__set_padding_relative.invoke_void_i32_i32_i32_i32(
    self.0,
    start,
    top,
    end,
    bottom,
  )
}

///|
let m_view__set_pending_credential_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setPendingCredentialRequest", b"(Landroid/credentials/GetCredentialRequest;Landroid/os/OutcomeReceiver;)V",
  false,
)

///|
/// Sets a `CredentialManager` request to retrieve credentials, when the user focuses on this given view.
/// signature: (Landroid/credentials/GetCredentialRequest;Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPendingCredentialRequest(android.credentials.GetCredentialRequest,%20android.os.OutcomeReceiver)>
pub fn[
  T0 : @AndroidCredentials.IsGetCredentialRequest,
  T1 : @AndroidOs.IsOutcomeReceiver,
] View::set_pending_credential_request(
  self : View,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_view__set_pending_credential_request.invoke_void_obj_obj(
    self.0,
    request.as_get_credential_request().as_jobject(),
    callback.as_outcome_receiver().as_jobject(),
  )
}

///|
pub fn View::set_pending_credential_request_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__set_pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setPivotX", b"(F)V", false,
)

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn View::set_pivot_x(self : View, pivot_x : Float) -> Unit {
  m_view__set_pivot_x.invoke_void_f32(self.0, pivot_x)
}

///|
let m_view__set_pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setPivotY", b"(F)V", false,
)

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn View::set_pivot_y(self : View, pivot_y : Float) -> Unit {
  m_view__set_pivot_y.invoke_void_f32(self.0, pivot_y)
}

///|
let m_view__set_pointer_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setPointerIcon", b"(Landroid/view/PointerIcon;)V", false,
)

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : IsPointerIcon] View::set_pointer_icon(
  self : View,
  pointer_icon : T,
) -> Unit {
  m_view__set_pointer_icon.invoke_void_obj(
    self.0,
    pointer_icon.as_pointer_icon().as_jobject(),
  )
}

///|
let m_view__set_prefer_keep_clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setPreferKeepClear", b"(Z)V", false,
)

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn View::set_prefer_keep_clear(
  self : View,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_view__set_prefer_keep_clear.invoke_void_bool(self.0, prefer_keep_clear)
}

///|
pub fn View::set_prefer_keep_clear_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_view__set_prefer_keep_clear_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setPreferKeepClearRects", b"(Ljava/util/List;)V", false,
)

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] View::set_prefer_keep_clear_rects(
  self : View,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_view__set_prefer_keep_clear_rects.invoke_void_obj(
    self.0,
    rects.as_list().as_jobject(),
  )
}

///|
pub fn View::set_prefer_keep_clear_rects_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_view__set_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setPressed", b"(Z)V", false,
)

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn View::set_pressed(self : View, pressed : Bool) -> Unit {
  m_view__set_pressed.invoke_void_bool(self.0, pressed)
}

///|
let m_view__set_render_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setRenderEffect", b"(Landroid/graphics/RenderEffect;)V",
  false,
)

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] View::set_render_effect(
  self : View,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match render_effect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_render_effect().as_jobject()
  }
  m_view__set_render_effect.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_render_effect_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__set_requested_frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setRequestedFrameRate", b"(F)V", false,
)

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn View::set_requested_frame_rate(
  self : View,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_view__set_requested_frame_rate.invoke_void_f32(self.0, frame_rate)
}

///|
pub fn View::set_requested_frame_rate_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_view__set_reveal_on_focus_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setRevealOnFocusHint", b"(Z)V", false,
)

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn View::set_reveal_on_focus_hint(
  self : View,
  reveal_on_focus : Bool,
) -> Unit {
  m_view__set_reveal_on_focus_hint.invoke_void_bool(self.0, reveal_on_focus)
}

///|
let m_view__set_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setRight", b"(I)V", false,
)

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn View::set_right(self : View, right : Int32) -> Unit {
  m_view__set_right.invoke_void_i32(self.0, right)
}

///|
let m_view__set_rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setRotation", b"(F)V", false,
)

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn View::set_rotation(self : View, rotation : Float) -> Unit {
  m_view__set_rotation.invoke_void_f32(self.0, rotation)
}

///|
let m_view__set_rotation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setRotationX", b"(F)V", false,
)

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn View::set_rotation_x(self : View, rotation_x : Float) -> Unit {
  m_view__set_rotation_x.invoke_void_f32(self.0, rotation_x)
}

///|
let m_view__set_rotation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setRotationY", b"(F)V", false,
)

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn View::set_rotation_y(self : View, rotation_y : Float) -> Unit {
  m_view__set_rotation_y.invoke_void_f32(self.0, rotation_y)
}

///|
let m_view__set_save_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setSaveEnabled", b"(Z)V", false,
)

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn View::set_save_enabled(self : View, enabled : Bool) -> Unit {
  m_view__set_save_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_view__set_save_from_parent_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setSaveFromParentEnabled", b"(Z)V", false,
)

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn View::set_save_from_parent_enabled(self : View, enabled : Bool) -> Unit {
  m_view__set_save_from_parent_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_view__set_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScaleX", b"(F)V", false,
)

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn View::set_scale_x(self : View, scale_x : Float) -> Unit {
  m_view__set_scale_x.invoke_void_f32(self.0, scale_x)
}

///|
let m_view__set_scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScaleY", b"(F)V", false,
)

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn View::set_scale_y(self : View, scale_y : Float) -> Unit {
  m_view__set_scale_y.invoke_void_f32(self.0, scale_y)
}

///|
let m_view__set_screen_reader_focusable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScreenReaderFocusable", b"(Z)V", false,
)

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn View::set_screen_reader_focusable(
  self : View,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_view__set_screen_reader_focusable.invoke_void_bool(
    self.0,
    screen_reader_focusable,
  )
}

///|
pub fn View::set_screen_reader_focusable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view__set_scroll_bar_default_delay_before_fade : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollBarDefaultDelayBeforeFade", b"(I)V", false,
)

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn View::set_scroll_bar_default_delay_before_fade(
  self : View,
  scroll_bar_default_delay_before_fade : Int32,
) -> Unit {
  m_view__set_scroll_bar_default_delay_before_fade.invoke_void_i32(
    self.0,
    scroll_bar_default_delay_before_fade,
  )
}

///|
let m_view__set_scroll_bar_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollBarFadeDuration", b"(I)V", false,
)

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn View::set_scroll_bar_fade_duration(
  self : View,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  m_view__set_scroll_bar_fade_duration.invoke_void_i32(
    self.0,
    scroll_bar_fade_duration,
  )
}

///|
let m_view__set_scroll_bar_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollBarSize", b"(I)V", false,
)

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn View::set_scroll_bar_size(self : View, scroll_bar_size : Int32) -> Unit {
  m_view__set_scroll_bar_size.invoke_void_i32(self.0, scroll_bar_size)
}

///|
let m_view__set_scroll_bar_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollBarStyle", b"(I)V", false,
)

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn View::set_scroll_bar_style(self : View, style : Int32) -> Unit {
  m_view__set_scroll_bar_style.invoke_void_i32(self.0, style)
}

///|
let m_view__set_scroll_capture_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollCaptureCallback", b"(Landroid/view/ScrollCaptureCallback;)V",
  false,
)

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : IsScrollCaptureCallback] View::set_scroll_capture_callback(
  self : View,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_scroll_capture_callback().as_jobject()
  }
  m_view__set_scroll_capture_callback.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_scroll_capture_callback_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__set_scroll_capture_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollCaptureHint", b"(I)V", false,
)

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn View::set_scroll_capture_hint(
  self : View,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_view__set_scroll_capture_hint.invoke_void_i32(self.0, hint)
}

///|
pub fn View::set_scroll_capture_hint_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__set_scroll_container : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollContainer", b"(Z)V", false,
)

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn View::set_scroll_container(
  self : View,
  is_scroll_container : Bool,
) -> Unit {
  m_view__set_scroll_container.invoke_void_bool(self.0, is_scroll_container)
}

///|
let m_view__set_scroll_indicators : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollIndicators", b"(I)V", false,
)

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn View::set_scroll_indicators(self : View, indicators : Int32) -> Unit {
  m_view__set_scroll_indicators.invoke_void_i32(self.0, indicators)
}

///|
let m_view__set_scroll_indicators_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollIndicators", b"(II)V", false,
)

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn View::set_scroll_indicators_int(
  self : View,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  m_view__set_scroll_indicators_int.invoke_void_i32_i32(
    self.0,
    indicators,
    mask,
  )
}

///|
let m_view__set_scroll_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollX", b"(I)V", false,
)

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn View::set_scroll_x(self : View, value : Int32) -> Unit {
  m_view__set_scroll_x.invoke_void_i32(self.0, value)
}

///|
let m_view__set_scroll_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollY", b"(I)V", false,
)

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn View::set_scroll_y(self : View, value : Int32) -> Unit {
  m_view__set_scroll_y.invoke_void_i32(self.0, value)
}

///|
let m_view__set_scrollbar_fading_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setScrollbarFadingEnabled", b"(Z)V", false,
)

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn View::set_scrollbar_fading_enabled(
  self : View,
  fade_scrollbars : Bool,
) -> Unit {
  m_view__set_scrollbar_fading_enabled.invoke_void_bool(self.0, fade_scrollbars)
}

///|
let m_view__set_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setSelected", b"(Z)V", false,
)

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn View::set_selected(self : View, selected : Bool) -> Unit {
  m_view__set_selected.invoke_void_bool(self.0, selected)
}

///|
let m_view__set_sound_effects_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setSoundEffectsEnabled", b"(Z)V", false,
)

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn View::set_sound_effects_enabled(
  self : View,
  sound_effects_enabled : Bool,
) -> Unit {
  m_view__set_sound_effects_enabled.invoke_void_bool(
    self.0,
    sound_effects_enabled,
  )
}

///|
let m_view__set_state_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setStateDescription", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] View::set_state_description(
  self : View,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_view__set_state_description.invoke_void_obj(
    self.0,
    state_description.to_char_sequence(),
  )
}

///|
pub fn View::set_state_description_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__set_state_list_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setStateListAnimator", b"(Landroid/animation/StateListAnimator;)V",
  false,
)

///|
/// Attaches the provided StateListAnimator to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setStateListAnimator(android.animation.StateListAnimator)>
pub fn View::set_state_list_animator(
  self : View,
  state_list_animator : @JniRuntime.JObject,
) -> Unit {
  m_view__set_state_list_animator.invoke_void_obj(
    self.0,
    state_list_animator.as_jobject(),
  )
}

///|
let m_view__set_system_gesture_exclusion_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setSystemGestureExclusionRects", b"(Ljava/util/List;)V",
  false,
)

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] View::set_system_gesture_exclusion_rects(
  self : View,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view__set_system_gesture_exclusion_rects.invoke_void_obj(
    self.0,
    rects.as_list().as_jobject(),
  )
}

///|
pub fn View::set_system_gesture_exclusion_rects_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_system_ui_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setSystemUiVisibility", b"(I)V", false,
)

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn View::set_system_ui_visibility(self : View, visibility : Int32) -> Unit {
  m_view__set_system_ui_visibility.invoke_void_i32(self.0, visibility)
}

///|
let m_view__set_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTag", b"(Ljava/lang/Object;)V", false,
)

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] View::set_tag(self : View, tag : T) -> Unit {
  m_view__set_tag.invoke_void_obj(self.0, tag.as_object().as_jobject())
}

///|
let m_view__set_tag_int_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTag", b"(ILjava/lang/Object;)V", false,
)

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] View::set_tag_int_object(
  self : View,
  key : Int32,
  tag : T,
) -> Unit {
  m_view__set_tag_int_object.invoke_void_i32_obj(
    self.0,
    key,
    tag.as_object().as_jobject(),
  )
}

///|
let m_view__set_text_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTextAlignment", b"(I)V", false,
)

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn View::set_text_alignment(self : View, text_alignment : Int32) -> Unit {
  m_view__set_text_alignment.invoke_void_i32(self.0, text_alignment)
}

///|
let m_view__set_text_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTextDirection", b"(I)V", false,
)

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn View::set_text_direction(self : View, text_direction : Int32) -> Unit {
  m_view__set_text_direction.invoke_void_i32(self.0, text_direction)
}

///|
let m_view__set_tooltip_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTooltipText", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Sets the tooltip text which will be displayed in a small popup next to the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] View::set_tooltip_text(
  self : View,
  tooltip_text : T,
) -> Unit {
  m_view__set_tooltip_text.invoke_void_obj(
    self.0,
    tooltip_text.to_char_sequence(),
  )
}

///|
let m_view__set_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTop", b"(I)V", false,
)

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn View::set_top(self : View, top : Int32) -> Unit {
  m_view__set_top.invoke_void_i32(self.0, top)
}

///|
let m_view__set_touch_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTouchDelegate", b"(Landroid/view/TouchDelegate;)V",
  false,
)

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : IsTouchDelegate] View::set_touch_delegate(
  self : View,
  delegate : T,
) -> Unit {
  m_view__set_touch_delegate.invoke_void_obj(
    self.0,
    delegate.as_touch_delegate().as_jobject(),
  )
}

///|
let m_view__set_transition_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTransitionAlpha", b"(F)V", false,
)

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn View::set_transition_alpha(
  self : View,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view__set_transition_alpha.invoke_void_f32(self.0, alpha)
}

///|
pub fn View::set_transition_alpha_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_transition_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTransitionName", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn View::set_transition_name(self : View, transition_name : String) -> Unit {
  let args = m_view__set_transition_name.borrow_args(1)
  args.set_string(0, transition_name)
  m_view__set_transition_name.invoke_void(self.0, args)
  args.drop_locals()
  m_view__set_transition_name.release_args()
}

///|
let m_view__set_transition_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTransitionVisibility", b"(I)V", false,
)

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn View::set_transition_visibility(
  self : View,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view__set_transition_visibility.invoke_void_i32(self.0, visibility)
}

///|
pub fn View::set_transition_visibility_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTranslationX", b"(F)V", false,
)

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn View::set_translation_x(self : View, translation_x : Float) -> Unit {
  m_view__set_translation_x.invoke_void_f32(self.0, translation_x)
}

///|
let m_view__set_translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTranslationY", b"(F)V", false,
)

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn View::set_translation_y(self : View, translation_y : Float) -> Unit {
  m_view__set_translation_y.invoke_void_f32(self.0, translation_y)
}

///|
let m_view__set_translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setTranslationZ", b"(F)V", false,
)

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn View::set_translation_z(self : View, translation_z : Float) -> Unit {
  m_view__set_translation_z.invoke_void_f32(self.0, translation_z)
}

///|
let m_view__set_vertical_fading_edge_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setVerticalFadingEdgeEnabled", b"(Z)V", false,
)

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn View::set_vertical_fading_edge_enabled(
  self : View,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  m_view__set_vertical_fading_edge_enabled.invoke_void_bool(
    self.0,
    vertical_fading_edge_enabled,
  )
}

///|
let m_view__set_vertical_scroll_bar_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setVerticalScrollBarEnabled", b"(Z)V", false,
)

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn View::set_vertical_scroll_bar_enabled(
  self : View,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  m_view__set_vertical_scroll_bar_enabled.invoke_void_bool(
    self.0,
    vertical_scroll_bar_enabled,
  )
}

///|
let m_view__set_vertical_scrollbar_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setVerticalScrollbarPosition", b"(I)V", false,
)

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn View::set_vertical_scrollbar_position(
  self : View,
  position : Int32,
) -> Unit {
  m_view__set_vertical_scrollbar_position.invoke_void_i32(self.0, position)
}

///|
let m_view__set_vertical_scrollbar_thumb_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setVerticalScrollbarThumbDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] View::set_vertical_scrollbar_thumb_drawable(
  self : View,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_view__set_vertical_scrollbar_thumb_drawable.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_vertical_scrollbar_thumb_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_vertical_scrollbar_track_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setVerticalScrollbarTrackDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] View::set_vertical_scrollbar_track_drawable(
  self : View,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_view__set_vertical_scrollbar_track_drawable.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_vertical_scrollbar_track_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__set_view_translation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setViewTranslationCallback", b"(Landroid/view/translation/ViewTranslationCallback;)V",
  false,
)

///|
/// Sets a `ViewTranslationCallback` that is used to display/hide the translated information.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setViewTranslationCallback(android.view.translation.ViewTranslationCallback)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] View::set_view_translation_callback(
  self : View,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_view__set_view_translation_callback.invoke_void_obj(
    self.0,
    callback.as_view_translation_callback().as_jobject(),
  )
}

///|
pub fn View::set_view_translation_callback_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__set_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setVisibility", b"(I)V", false,
)

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn View::set_visibility(self : View, visibility : Int32) -> Unit {
  m_view__set_visibility.invoke_void_i32(self.0, visibility)
}

///|
let m_view__set_will_not_cache_drawing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setWillNotCacheDrawing", b"(Z)V", false,
)

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn View::set_will_not_cache_drawing(
  self : View,
  will_not_cache_drawing : Bool,
) -> Unit {
  m_view__set_will_not_cache_drawing.invoke_void_bool(
    self.0,
    will_not_cache_drawing,
  )
}

///|
let m_view__set_will_not_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setWillNotDraw", b"(Z)V", false,
)

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn View::set_will_not_draw(self : View, will_not_draw : Bool) -> Unit {
  m_view__set_will_not_draw.invoke_void_bool(self.0, will_not_draw)
}

///|
let m_view__set_window_insets_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setWindowInsetsAnimationCallback", b"(Landroid/view/WindowInsetsAnimation$Callback;)V",
  false,
)

///|
/// Sets a `WindowInsetsAnimation.Callback` to be notified about animations of windows that cause insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : IsWindowInsetsAnimation_Callback] View::set_window_insets_animation_callback(
  self : View,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_window_insets_animation_callback().as_jobject()
  }
  m_view__set_window_insets_animation_callback.invoke_void_obj(self.0, held0)
}

///|
pub fn View::set_window_insets_animation_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__set_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setX", b"(F)V", false,
)

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn View::set_x(self : View, x : Float) -> Unit {
  m_view__set_x.invoke_void_f32(self.0, x)
}

///|
let m_view__set_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setY", b"(F)V", false,
)

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn View::set_y(self : View, y : Float) -> Unit {
  m_view__set_y.invoke_void_f32(self.0, y)
}

///|
let m_view__set_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"setZ", b"(F)V", false,
)

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn View::set_z(self : View, z : Float) -> Unit {
  m_view__set_z.invoke_void_f32(self.0, z)
}

///|
let m_view__show_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"showContextMenu", b"()Z", false,
)

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn View::show_context_menu(self : View) -> Bool {
  let value = m_view__show_context_menu.invoke_bool_0(self.0)
  value
}

///|
let m_view__show_context_menu_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"showContextMenu", b"(FF)Z", false,
)

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn View::show_context_menu_float_float(
  self : View,
  x : Float,
  y : Float,
) -> Bool {
  let args = m_view__show_context_menu_float_float.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_view__show_context_menu_float_float.invoke_bool(self.0, args)
  m_view__show_context_menu_float_float.release_args()
  value
}

///|
let m_view__solid_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getSolidColor", b"()I", false,
)

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn View::solid_color(self : View) -> Int32 {
  let value = m_view__solid_color.invoke_i32_0(self.0)
  value
}

///|
let m_view__source_layout_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getSourceLayoutResId", b"()I", false,
)

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn View::source_layout_res_id(
  self : View,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__source_layout_res_id.invoke_i32_0(self.0)
  value
}

///|
pub fn View::source_layout_res_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__start_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"startActionMode", b"(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;",
  false,
)

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : IsActionMode_Callback] View::start_action_mode(
  self : View,
  callback : T,
) -> ActionMode? {
  let value = m_view__start_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionMode::from_jobject(obj))
  }
}

///|
let m_view__start_action_mode_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"startActionMode", b"(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;",
  false,
)

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : IsActionMode_Callback] View::start_action_mode_int(
  self : View,
  callback : T,
  type_ : Int32,
) -> ActionMode? {
  let args = m_view__start_action_mode_int.borrow_args(2)
  let held0 = callback.as_action_mode_callback().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let value = m_view__start_action_mode_int.invoke_obj(self.0, args)
  m_view__start_action_mode_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ActionMode::from_jobject(obj))
  }
}

///|
let m_view__start_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"startAnimation", b"(Landroid/view/animation/Animation;)V",
  false,
)

///|
/// Start the specified animation now.
/// Docs: <https://developer.android.com/reference/android/view/View#startAnimation(android.view.animation.Animation)>
pub fn View::start_animation(
  self : View,
  animation : @JniRuntime.JObject,
) -> Unit {
  m_view__start_animation.invoke_void_obj(self.0, animation.as_jobject())
}

///|
let m_view__start_drag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"startDrag", b"(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#startDrag(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] View::start_drag(
  self : View,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  let args = m_view__start_drag.borrow_args(4)
  let held0 = data.as_clip_data().as_jobject()
  args.set_obj(0, held0)
  let held1 = shadow_builder.as_view_drag_shadow_builder().as_jobject()
  args.set_obj(1, held1)
  let held2 = my_local_state.as_object().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_view__start_drag.invoke_bool(self.0, args)
  m_view__start_drag.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view__start_drag_and_drop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"startDragAndDrop", b"(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z",
  false,
)

///|
/// Starts a drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#startDragAndDrop(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] View::start_drag_and_drop(
  self : View,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  let args = m_view__start_drag_and_drop.borrow_args(4)
  let held0 = data.as_clip_data().as_jobject()
  args.set_obj(0, held0)
  let held1 = shadow_builder.as_view_drag_shadow_builder().as_jobject()
  args.set_obj(1, held1)
  let held2 = my_local_state.as_object().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_view__start_drag_and_drop.invoke_bool(self.0, args)
  m_view__start_drag_and_drop.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_view__start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"startNestedScroll", b"(I)Z", false,
)

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn View::start_nested_scroll(self : View, axes : Int32) -> Bool {
  let value = m_view__start_nested_scroll.invoke_bool_i32(self.0, axes)
  value
}

///|
let m_view__state_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getStateDescription", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn View::state_description(
  self : View,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view__state_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn View::state_description_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__state_list_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getStateListAnimator", b"()Landroid/animation/StateListAnimator;",
  false,
)

///|
/// Returns the current StateListAnimator if exists.
/// Docs: <https://developer.android.com/reference/android/view/View#getStateListAnimator()>
pub fn View::state_list_animator(self : View) -> @JniRuntime.JObject? {
  let value = m_view__state_list_animator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_view__stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"stopNestedScroll", b"()V", false,
)

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn View::stop_nested_scroll(self : View) -> Unit {
  m_view__stop_nested_scroll.invoke_void_0(self.0)
}

///|
let m_view__suggested_minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getSuggestedMinimumHeight", b"()I", false,
)

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn View::suggested_minimum_height(self : View) -> Int32 {
  let value = m_view__suggested_minimum_height.invoke_i32_0(self.0)
  value
}

///|
let m_view__suggested_minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getSuggestedMinimumWidth", b"()I", false,
)

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn View::suggested_minimum_width(self : View) -> Int32 {
  let value = m_view__suggested_minimum_width.invoke_i32_0(self.0)
  value
}

///|
let m_view__system_gesture_exclusion_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getSystemGestureExclusionRects", b"()Ljava/util/List;",
  false,
)

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn View::system_gesture_exclusion_rects(
  self : View,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__system_gesture_exclusion_rects.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn View::system_gesture_exclusion_rects_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__system_ui_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getSystemUiVisibility", b"()I", false,
)

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn View::system_ui_visibility(self : View) -> Int32 {
  let value = m_view__system_ui_visibility.invoke_i32_0(self.0)
  value
}

///|
let m_view__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTag", b"()Ljava/lang/Object;", false,
)

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn View::tag(self : View) -> @JavaLang.Object? {
  let value = m_view__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_view__text_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTextAlignment", b"()I", false,
)

///|
/// Return the resolved text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextAlignment()>
pub fn View::text_alignment(self : View) -> Int32 {
  let value = m_view__text_alignment.invoke_i32_0(self.0)
  value
}

///|
let m_view__text_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTextDirection", b"()I", false,
)

///|
/// Return the resolved text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextDirection()>
pub fn View::text_direction(self : View) -> Int32 {
  let value = m_view__text_direction.invoke_i32_0(self.0)
  value
}

///|
let m_view__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#toString()>
pub fn View::to_string_(self : View) -> String? {
  let value = m_view__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_view__tooltip_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTooltipText", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn View::tooltip_text(self : View) -> @JavaLang.CharSequence? {
  let value = m_view__tooltip_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_view__top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTop", b"()I", false,
)

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn View::top(self : View) -> Int32 {
  let value = m_view__top.invoke_i32_0(self.0)
  value
}

///|
let m_view__top_fading_edge_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTopFadingEdgeStrength", b"()F", false,
)

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn View::top_fading_edge_strength(self : View) -> Float {
  let value = m_view__top_fading_edge_strength.invoke_f32_0(self.0)
  value
}

///|
let m_view__top_padding_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTopPaddingOffset", b"()I", false,
)

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn View::top_padding_offset(self : View) -> Int32 {
  let value = m_view__top_padding_offset.invoke_i32_0(self.0)
  value
}

///|
let m_view__touch_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTouchDelegate", b"()Landroid/view/TouchDelegate;", false,
)

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn View::touch_delegate(self : View) -> TouchDelegate? {
  let value = m_view__touch_delegate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TouchDelegate::from_jobject(obj))
  }
}

///|
let m_view__touchables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTouchables", b"()Ljava/util/ArrayList;", false,
)

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn View::touchables(self : View) -> @JavaUtil.ArrayList[View]? {
  let value = m_view__touchables.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_view__transform_matrix_to_global : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"transformMatrixToGlobal", b"(Landroid/graphics/Matrix;)V",
  false,
)

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] View::transform_matrix_to_global(
  self : View,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view__transform_matrix_to_global.invoke_void_obj(
    self.0,
    matrix.as_matrix().as_jobject(),
  )
}

///|
pub fn View::transform_matrix_to_global_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__transform_matrix_to_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"transformMatrixToLocal", b"(Landroid/graphics/Matrix;)V",
  false,
)

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] View::transform_matrix_to_local(
  self : View,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view__transform_matrix_to_local.invoke_void_obj(
    self.0,
    matrix.as_matrix().as_jobject(),
  )
}

///|
pub fn View::transform_matrix_to_local_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__transition_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTransitionAlpha", b"()F", false,
)

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn View::transition_alpha(self : View) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__transition_alpha.invoke_f32_0(self.0)
  value
}

///|
pub fn View::transition_alpha_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__transition_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTransitionName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn View::transition_name(self : View) -> String? {
  let value = m_view__transition_name.invoke_string_0(self.0)
  value
}

///|
let m_view__translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTranslationX", b"()F", false,
)

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn View::translation_x(self : View) -> Float {
  let value = m_view__translation_x.invoke_f32_0(self.0)
  value
}

///|
let m_view__translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTranslationY", b"()F", false,
)

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn View::translation_y(self : View) -> Float {
  let value = m_view__translation_y.invoke_f32_0(self.0)
  value
}

///|
let m_view__translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getTranslationZ", b"()F", false,
)

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn View::translation_z(self : View) -> Float {
  let value = m_view__translation_z.invoke_f32_0(self.0)
  value
}

///|
let m_view__unique_drawing_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getUniqueDrawingId", b"()J", false,
)

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn View::unique_drawing_id(self : View) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__unique_drawing_id.invoke_i64_0(self.0)
  value
}

///|
pub fn View::unique_drawing_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__unschedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"unscheduleDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] View::unschedule_drawable(
  self : View,
  who : T,
) -> Unit {
  m_view__unschedule_drawable.invoke_void_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
}

///|
let m_view__unschedule_drawable_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"unscheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] View::unschedule_drawable_runnable(
  self : View,
  who : T0,
  what : T1,
) -> Unit {
  m_view__unschedule_drawable_runnable.invoke_void_obj_obj(
    self.0,
    who.as_drawable().as_jobject(),
    what.as_runnable().as_jobject(),
  )
}

///|
let m_view__update_drag_shadow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"updateDragShadow", b"(Landroid/view/View$DragShadowBuilder;)V",
  false,
)

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : IsView_DragShadowBuilder] View::update_drag_shadow(
  self : View,
  shadow_builder : T,
) -> Unit {
  m_view__update_drag_shadow.invoke_void_obj(
    self.0,
    shadow_builder.as_view_drag_shadow_builder().as_jobject(),
  )
}

///|
let m_view__verify_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"verifyDrawable", b"(Landroid/graphics/drawable/Drawable;)Z",
  false,
)

///|
/// If your view subclass is displaying its own Drawable objects, it should override this function and return true for any Drawable it is displaying.
/// Docs: <https://developer.android.com/reference/android/view/View#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] View::verify_drawable(
  self : View,
  who : T,
) -> Bool {
  let value = m_view__verify_drawable.invoke_bool_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
  value
}

///|
let m_view__vertical_fading_edge_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getVerticalFadingEdgeLength", b"()I", false,
)

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn View::vertical_fading_edge_length(self : View) -> Int32 {
  let value = m_view__vertical_fading_edge_length.invoke_i32_0(self.0)
  value
}

///|
let m_view__vertical_scrollbar_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getVerticalScrollbarPosition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn View::vertical_scrollbar_position(self : View) -> Int32 {
  let value = m_view__vertical_scrollbar_position.invoke_i32_0(self.0)
  value
}

///|
let m_view__vertical_scrollbar_thumb_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getVerticalScrollbarThumbDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn View::vertical_scrollbar_thumb_drawable(
  self : View,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__vertical_scrollbar_thumb_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn View::vertical_scrollbar_thumb_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__vertical_scrollbar_track_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getVerticalScrollbarTrackDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn View::vertical_scrollbar_track_drawable(
  self : View,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view__vertical_scrollbar_track_drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn View::vertical_scrollbar_track_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view__vertical_scrollbar_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getVerticalScrollbarWidth", b"()I", false,
)

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn View::vertical_scrollbar_width(self : View) -> Int32 {
  let value = m_view__vertical_scrollbar_width.invoke_i32_0(self.0)
  value
}

///|
let m_view__view_translation_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getViewTranslationResponse", b"()Landroid/view/translation/ViewTranslationResponse;",
  false,
)

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn View::view_translation_response(
  self : View,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_view__view_translation_response.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidViewTranslation.ViewTranslationResponse::from_jobject(obj))
  }
}

///|
pub fn View::view_translation_response_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view__view_tree_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getViewTreeObserver", b"()Landroid/view/ViewTreeObserver;",
  false,
)

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn View::view_tree_observer(self : View) -> ViewTreeObserver? {
  let value = m_view__view_tree_observer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ViewTreeObserver::from_jobject(obj))
  }
}

///|
let m_view__visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getVisibility", b"()I", false,
)

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn View::visibility(self : View) -> Int32 {
  let value = m_view__visibility.invoke_i32_0(self.0)
  value
}

///|
let m_view__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getWidth", b"()I", false,
)

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn View::width(self : View) -> Int32 {
  let value = m_view__width.invoke_i32_0(self.0)
  value
}

///|
let m_view__will_not_cache_drawing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"willNotCacheDrawing", b"()Z", false,
)

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn View::will_not_cache_drawing(self : View) -> Bool {
  let value = m_view__will_not_cache_drawing.invoke_bool_0(self.0)
  value
}

///|
let m_view__will_not_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"willNotDraw", b"()Z", false,
)

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn View::will_not_draw(self : View) -> Bool {
  let value = m_view__will_not_draw.invoke_bool_0(self.0)
  value
}

///|
let m_view__window_attach_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getWindowAttachCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn View::window_attach_count(self : View) -> Int32 {
  let value = m_view__window_attach_count.invoke_i32_0(self.0)
  value
}

///|
let m_view__window_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getWindowId", b"()Landroid/view/WindowId;", false,
)

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn View::window_id(self : View) -> WindowId? {
  let value = m_view__window_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WindowId::from_jobject(obj))
  }
}

///|
let m_view__window_insets_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getWindowInsetsController", b"()Landroid/view/WindowInsetsController;",
  false,
)

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn View::window_insets_controller(
  self : View,
) -> WindowInsetsController? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view__window_insets_controller.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WindowInsetsController::from_jobject(obj))
  }
}

///|
pub fn View::window_insets_controller_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view__window_system_ui_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getWindowSystemUiVisibility", b"()I", false,
)

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn View::window_system_ui_visibility(self : View) -> Int32 {
  let value = m_view__window_system_ui_visibility.invoke_i32_0(self.0)
  value
}

///|
let m_view__window_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getWindowToken", b"()Landroid/os/IBinder;", false,
)

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn View::window_token(self : View) -> @AndroidOs.IBinder? {
  let value = m_view__window_token.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_view__window_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getWindowVisibility", b"()I", false,
)

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn View::window_visibility(self : View) -> Int32 {
  let value = m_view__window_visibility.invoke_i32_0(self.0)
  value
}

///|
let m_view__x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getX", b"()F", false,
)

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn View::x(self : View) -> Float {
  let value = m_view__x.invoke_f32_0(self.0)
  value
}

///|
let m_view__y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getY", b"()F", false,
)

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn View::y(self : View) -> Float {
  let value = m_view__y.invoke_f32_0(self.0)
  value
}

///|
let m_view__z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"getZ", b"()F", false,
)

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn View::z(self : View) -> Float {
  let value = m_view__z.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] View::cast(obj : T) -> View? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.android.view.View`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait ViewImpl {
  fn on_focus_changed(Self, View, Bool, Int32, @AndroidGraphics.Rect?) -> Unit raise = _
  fn dispatch_key_event(Self, View, KeyEvent?) -> Bool raise = _
  fn on_window_focus_changed(Self, View, Bool) -> Unit raise = _
  fn on_visibility_changed(Self, View, View, Int32) -> Unit raise = _
  fn on_key_down(Self, View, Int32, KeyEvent?) -> Bool raise = _
  fn on_key_up(Self, View, Int32, KeyEvent?) -> Bool raise = _
  fn on_check_is_text_editor(Self, View) -> Bool raise = _
  fn on_create_input_connection(Self, View, @JniRuntime.JObject?) -> @JniRuntime.JObject? raise = _
  fn on_touch_event(Self, View, MotionEvent?) -> Bool raise = _
  fn on_size_changed(Self, View, Int32, Int32, Int32, Int32) -> Unit raise = _
  fn on_draw(Self, View, @AndroidGraphics.Canvas) -> Unit raise = _
  fn on_attached_to_window(Self, View) -> Unit raise = _
  fn on_detached_from_window(Self, View) -> Unit raise = _
  fn on_layout(Self, View, Bool, Int32, Int32, Int32, Int32) -> Unit raise = _
  fn on_measure(Self, View, Int32, Int32) -> Unit raise = _
}

///|
let m_view_super_on_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onFocusChanged", b"(ZILandroid/graphics/Rect;)V", false,
)

///|
/// Calls `super.onFocusChanged` non-virtually on `android.view.View`.
pub fn View::super_on_focus_changed(
  self : View,
  a0 : Bool,
  a1 : Int32,
  a2 : @AndroidGraphics.Rect?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_focus_changed.borrow_args(3)
  args.set_bool(0, a0)
  args.set_i32(1, a1)
  let held2 = match a2 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(2, held2)
  m_view_super_on_focus_changed.invoke_nonvirtual_void(self.0, super_cls, args)
  m_view_super_on_focus_changed.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_view_super_dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z", false,
)

///|
/// Calls `super.dispatchKeyEvent` non-virtually on `android.view.View`.
pub fn View::super_dispatch_key_event(
  self : View,
  a0 : KeyEvent?,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_dispatch_key_event.borrow_args(1)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_view_super_dispatch_key_event.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  m_view_super_dispatch_key_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_view_super_on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onWindowFocusChanged", b"(Z)V", false,
)

///|
/// Calls `super.onWindowFocusChanged` non-virtually on `android.view.View`.
pub fn View::super_on_window_focus_changed(
  self : View,
  a0 : Bool,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_window_focus_changed.borrow_args(1)
  args.set_bool(0, a0)
  m_view_super_on_window_focus_changed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_view_super_on_window_focus_changed.release_args()
  @JniRuntime.check_jni()
}

///|
let m_view_super_on_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onVisibilityChanged", b"(Landroid/view/View;I)V", false,
)

///|
/// Calls `super.onVisibilityChanged` non-virtually on `android.view.View`.
pub fn View::super_on_visibility_changed(
  self : View,
  a0 : View,
  a1 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_visibility_changed.borrow_args(2)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, a1)
  m_view_super_on_visibility_changed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_view_super_on_visibility_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_view_super_on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Calls `super.onKeyDown` non-virtually on `android.view.View`.
pub fn View::super_on_key_down(
  self : View,
  a0 : Int32,
  a1 : KeyEvent?,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_key_down.borrow_args(2)
  args.set_i32(0, a0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_view_super_on_key_down.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  m_view_super_on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_view_super_on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onKeyUp", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Calls `super.onKeyUp` non-virtually on `android.view.View`.
pub fn View::super_on_key_up(
  self : View,
  a0 : Int32,
  a1 : KeyEvent?,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_key_up.borrow_args(2)
  args.set_i32(0, a0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_view_super_on_key_up.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  m_view_super_on_key_up.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_view_super_on_check_is_text_editor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onCheckIsTextEditor", b"()Z", false,
)

///|
/// Calls `super.onCheckIsTextEditor` non-virtually on `android.view.View`.
pub fn View::super_on_check_is_text_editor(
  self : View,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  let value = m_view_super_on_check_is_text_editor.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_view_super_on_create_input_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onCreateInputConnection", b"(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;",
  false,
)

///|
/// Calls `super.onCreateInputConnection` non-virtually on `android.view.View`.
pub fn View::super_on_create_input_connection(
  self : View,
  a0 : @JniRuntime.JObject?,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_create_input_connection.borrow_args(1)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_view_super_on_create_input_connection.invoke_nonvirtual_obj(
    self.0,
    super_cls,
    args,
  )
  m_view_super_on_create_input_connection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_view_super_on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Calls `super.onTouchEvent` non-virtually on `android.view.View`.
pub fn View::super_on_touch_event(
  self : View,
  a0 : MotionEvent?,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_touch_event.borrow_args(1)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_view_super_on_touch_event.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  m_view_super_on_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_view_super_on_size_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onSizeChanged", b"(IIII)V", false,
)

///|
/// Calls `super.onSizeChanged` non-virtually on `android.view.View`.
pub fn View::super_on_size_changed(
  self : View,
  a0 : Int32,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_size_changed.borrow_args(4)
  args.set_i32(0, a0)
  args.set_i32(1, a1)
  args.set_i32(2, a2)
  args.set_i32(3, a3)
  m_view_super_on_size_changed.invoke_nonvirtual_void(self.0, super_cls, args)
  m_view_super_on_size_changed.release_args()
  @JniRuntime.check_jni()
}

///|
let m_view_super_on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onDraw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Calls `super.onDraw` non-virtually on `android.view.View`.
pub fn View::super_on_draw(
  self : View,
  a0 : @AndroidGraphics.Canvas,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_draw.borrow_args(1)
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  m_view_super_on_draw.invoke_nonvirtual_void(self.0, super_cls, args)
  m_view_super_on_draw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_view_super_on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onAttachedToWindow", b"()V", false,
)

///|
/// Calls `super.onAttachedToWindow` non-virtually on `android.view.View`.
pub fn View::super_on_attached_to_window(
  self : View,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_view_super_on_attached_to_window.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
}

///|
let m_view_super_on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onDetachedFromWindow", b"()V", false,
)

///|
/// Calls `super.onDetachedFromWindow` non-virtually on `android.view.View`.
pub fn View::super_on_detached_from_window(
  self : View,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_view_super_on_detached_from_window.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  @JniRuntime.check_jni()
}

///|
let m_view_super_on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onLayout", b"(ZIIII)V", false,
)

///|
/// Calls `super.onLayout` non-virtually on `android.view.View`.
pub fn View::super_on_layout(
  self : View,
  a0 : Bool,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
  a4 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_layout.borrow_args(5)
  args.set_bool(0, a0)
  args.set_i32(1, a1)
  args.set_i32(2, a2)
  args.set_i32(3, a3)
  args.set_i32(4, a4)
  m_view_super_on_layout.invoke_nonvirtual_void(self.0, super_cls, args)
  m_view_super_on_layout.release_args()
  @JniRuntime.check_jni()
}

///|
let m_view_super_on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View", b"onMeasure", b"(II)V", false,
)

///|
/// Calls `super.onMeasure` non-virtually on `android.view.View`.
pub fn View::super_on_measure(
  self : View,
  a0 : Int32,
  a1 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/view/View") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_view_super_on_measure.borrow_args(2)
  args.set_i32(0, a0)
  args.set_i32(1, a1)
  m_view_super_on_measure.invoke_nonvirtual_void(self.0, super_cls, args)
  m_view_super_on_measure.release_args()
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.onFocusChanged`.
impl ViewImpl with fn on_focus_changed(_self, _host, _a0, _a1, _a2) {
  ()
}

///|
/// Calls `super.dispatchKeyEvent`.
impl ViewImpl with fn dispatch_key_event(_self, host, a0) {
  View::super_dispatch_key_event(host, a0)
}

///|
/// Java already ran `super.onWindowFocusChanged`.
impl ViewImpl with fn on_window_focus_changed(_self, _host, _a0) {
  ()
}

///|
/// Java already ran `super.onVisibilityChanged`.
impl ViewImpl with fn on_visibility_changed(_self, _host, _a0, _a1) {
  ()
}

///|
/// Calls `super.onKeyDown`.
impl ViewImpl with fn on_key_down(_self, host, a0, a1) {
  View::super_on_key_down(host, a0, a1)
}

///|
/// Calls `super.onKeyUp`.
impl ViewImpl with fn on_key_up(_self, host, a0, a1) {
  View::super_on_key_up(host, a0, a1)
}

///|
/// Calls `super.onCheckIsTextEditor`.
impl ViewImpl with fn on_check_is_text_editor(_self, host) {
  View::super_on_check_is_text_editor(host)
}

///|
/// Calls `super.onCreateInputConnection`.
impl ViewImpl with fn on_create_input_connection(_self, host, a0) {
  View::super_on_create_input_connection(host, a0)
}

///|
/// Calls `super.onTouchEvent`.
impl ViewImpl with fn on_touch_event(_self, host, a0) {
  View::super_on_touch_event(host, a0)
}

///|
/// Calls `super.onSizeChanged`.
impl ViewImpl with fn on_size_changed(_self, host, a0, a1, a2, a3) {
  View::super_on_size_changed(host, a0, a1, a2, a3)
}

///|
/// Calls `super.onDraw`.
impl ViewImpl with fn on_draw(_self, host, a0) {
  View::super_on_draw(host, a0)
}

///|
/// Java already ran `super.onAttachedToWindow`.
impl ViewImpl with fn on_attached_to_window(_self, _host) {
  ()
}

///|
/// Java already ran `super.onDetachedFromWindow`.
impl ViewImpl with fn on_detached_from_window(_self, _host) {
  ()
}

///|
/// Calls `super.onLayout`.
impl ViewImpl with fn on_layout(_self, host, a0, a1, a2, a3, a4) {
  View::super_on_layout(host, a0, a1, a2, a3, a4)
}

///|
/// Calls `super.onMeasure`.
impl ViewImpl with fn on_measure(_self, host, a0, a1) {
  View::super_on_measure(host, a0, a1)
}

///|
fn dispatch_view_impl(
  target : &ViewImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : View = View::from_jobject(obj)
  match key {
    "on_focus_changed" => {
      let a0 = @JniRuntime.unbox_bool(args[1])
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = match args[3] {
        None => None
        Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
      }
      target.on_focus_changed(host, a0, a1, a2)
      None
    }
    "dispatch_key_event" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(KeyEvent::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(target.dispatch_key_event(host, a0)))
    }
    "on_window_focus_changed" => {
      let a0 = @JniRuntime.unbox_bool(args[1])
      target.on_window_focus_changed(host, a0)
      None
    }
    "on_visibility_changed" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          View::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => View::from_jobject(obj)
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      target.on_visibility_changed(host, a0, a1)
      None
    }
    "on_key_down" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(KeyEvent::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(target.on_key_down(host, a0, a1)))
    }
    "on_key_up" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(KeyEvent::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(target.on_key_up(host, a0, a1)))
    }
    "on_check_is_text_editor" =>
      Some(@JniRuntime.box_bool(target.on_check_is_text_editor(host)))
    "on_create_input_connection" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
      }
      match target.on_create_input_connection(host, a0) {
        None => None
        Some(value) => Some(value.as_jobject())
      }
    }
    "on_touch_event" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(MotionEvent::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(target.on_touch_event(host, a0)))
    }
    "on_size_changed" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = @JniRuntime.unbox_int(args[3])
      let a3 = @JniRuntime.unbox_int(args[4])
      target.on_size_changed(host, a0, a1, a2, a3)
      None
    }
    "on_draw" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          @AndroidGraphics.Canvas::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidGraphics.Canvas::from_jobject(obj)
      }
      target.on_draw(host, a0)
      None
    }
    "on_attached_to_window" => {
      target.on_attached_to_window(host)
      None
    }
    "on_detached_from_window" => {
      target.on_detached_from_window(host)
      None
    }
    "on_layout" => {
      let a0 = @JniRuntime.unbox_bool(args[1])
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = @JniRuntime.unbox_int(args[3])
      let a3 = @JniRuntime.unbox_int(args[4])
      let a4 = @JniRuntime.unbox_int(args[5])
      target.on_layout(host, a0, a1, a2, a3, a4)
      None
    }
    "on_measure" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      let a1 = @JniRuntime.unbox_int(args[2])
      target.on_measure(host, a0, a1)
      None
    }
    _ => None
  }
}

///|
fn dispatch_view_impl_fast(
  target : &ViewImpl,
  obj : @JniRuntime.JObject,
  key : String,
  obj0 : @JniRuntime.JObject?,
  a0 : Int32,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
  a4 : Int32,
) -> Int32 raise {
  ignore(obj0)
  ignore(a0)
  ignore(a1)
  ignore(a2)
  ignore(a3)
  ignore(a4)
  let host : View = View::from_jobject(obj)
  match key {
    "dispatch_key_event" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(KeyEvent::from_jobject(obj))
      }
      if target.dispatch_key_event(host, arg0) {
        1
      } else {
        0
      }
    }
    "on_touch_event" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(MotionEvent::from_jobject(obj))
      }
      if target.on_touch_event(host, arg0) {
        1
      } else {
        0
      }
    }
    "on_size_changed" => {
      target.on_size_changed(host, a0, a1, a2, a3)
      0
    }
    "on_draw" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          @AndroidGraphics.Canvas::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidGraphics.Canvas::from_jobject(obj)
      }
      target.on_draw(host, arg0)
      0
    }
    "on_attached_to_window" => {
      target.on_attached_to_window(host)
      0
    }
    "on_detached_from_window" => {
      target.on_detached_from_window(host)
      0
    }
    "on_layout" => {
      target.on_layout(host, a0 != 0, a1, a2, a3, a4)
      0
    }
    "on_measure" => {
      target.on_measure(host, a0, a1)
      0
    }
    _ => 0
  }
}

///|
let m_view_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/View", b"<init>", b"(JLandroid/content/Context;)V", false,
)

///|
/// A new `mbt.sub.android.view.View` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn View::from_impl(
  target : &ViewImpl,
  context : @AndroidContent.Context,
) -> View raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(2)
  args.set_i64(0, handle)
  let held0 = context.as_jobject()
  args.set_obj(1, held0)
  let made = m_view_impl_new.invoke_new(args)
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => View::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
let m_view_impl_new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/View", b"<init>", b"(JLandroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// A new `mbt.sub.android.view.View` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn View::from_impl_context_attribute_set(
  target : &ViewImpl,
  context : @AndroidContent.Context,
  attrs : @AndroidUtil.AttributeSet?,
) -> View raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(3)
  args.set_i64(0, handle)
  let held0 = context.as_jobject()
  args.set_obj(1, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(value) => value.as_jobject()
  }
  args.set_obj(2, held1)
  let made = m_view_impl_new_context_attribute_set.invoke_new(args)
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => View::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
let m_view_impl_new_context_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/View", b"<init>", b"(JLandroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// A new `mbt.sub.android.view.View` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn View::from_impl_context_attribute_set_int(
  target : &ViewImpl,
  context : @AndroidContent.Context,
  attrs : @AndroidUtil.AttributeSet?,
  def_style_attr : Int32,
) -> View raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(4)
  args.set_i64(0, handle)
  let held0 = context.as_jobject()
  args.set_obj(1, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(value) => value.as_jobject()
  }
  args.set_obj(2, held1)
  args.set_i32(3, def_style_attr)
  let made = m_view_impl_new_context_attribute_set_int.invoke_new(args)
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => View::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
let m_view_impl_new_context_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/view/View", b"<init>", b"(JLandroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// A new `mbt.sub.android.view.View` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn View::from_impl_context_attribute_set_int_int(
  target : &ViewImpl,
  context : @AndroidContent.Context,
  attrs : @AndroidUtil.AttributeSet?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> View raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_view_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_view_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(5)
  args.set_i64(0, handle)
  let held0 = context.as_jobject()
  args.set_obj(1, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(value) => value.as_jobject()
  }
  args.set_obj(2, held1)
  args.set_i32(3, def_style_attr)
  args.set_i32(4, def_style_res)
  let made = m_view_impl_new_context_attribute_set_int_int.invoke_new(args)
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => View::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.view.View` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `View::replace_impl_factory` to swap it.
pub fn View::register_impl_factory(
  make : (View) -> &ViewImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory("mbt/sub/android/view/View", obj => {
    let target = make(View::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_view_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_view_impl_fast(target, stub, key, obj0, a0, a1, a2, a3, a4)
      },
    )
  })
}

///|
/// Installs `make` as the factory of `mbt.sub.android.view.View`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn View::replace_impl_factory(
  make : (View) -> &ViewImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory("mbt/sub/android/view/View", obj => {
    let target = make(View::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_view_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_view_impl_fast(target, stub, key, obj0, a0, a1, a2, a3, a4)
      },
    )
  })
}

///|
/// `mbt.sub.android.view.View`, for `Class` arguments and manifests.
pub fn View::impl_class_name() -> String {
  "mbt.sub.android.view.View"
}
