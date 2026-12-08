///|
/// Object used to report key and button events.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent>
/// java: android.view.KeyEvent
pub struct KeyEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyEvent with fn from_jobject(obj) {
  KeyEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyEvent with fn static_class_name() {
  Some(b"android/view/KeyEvent")
}

///|
pub impl Eq for KeyEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyEvent with Eq::{equal, not_equal}

///|
pub extend KeyEvent with Hash::{hash_combine, hash}

///|
pub extend KeyEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyEvent with fn to_repr(self) {
  @debug.Repr::opaque_("KeyEvent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyEvent {
  fn as_key_event(Self) -> KeyEvent
}

///|
pub impl IsKeyEvent for KeyEvent with fn as_key_event(self) {
  self
}

///|
pub extend KeyEvent with IsKeyEvent::{as_key_event}

///|
pub impl @AndroidOs.IsParcelable for KeyEvent with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend KeyEvent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsInputEvent for KeyEvent with fn as_input_event(self) {
  InputEvent::from_jobject(self.0)
}

///|
pub extend KeyEvent with IsInputEvent::{as_input_event}

///|
pub impl @JavaLang.IsObject for KeyEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyEvent with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#ACTION_DOWN>
pub const KeyEvent_ACTION_DOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#ACTION_MULTIPLE>
pub const KeyEvent_ACTION_MULTIPLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#ACTION_UP>
pub const KeyEvent_ACTION_UP : Int32 = 1

///|
let f_key_event__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/KeyEvent", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/KeyEvent;>;
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#CREATOR>
pub fn KeyEvent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_key_event__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_CANCELED>
pub const KeyEvent_FLAG_CANCELED : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_CANCELED_LONG_PRESS>
pub const KeyEvent_FLAG_CANCELED_LONG_PRESS : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_EDITOR_ACTION>
pub const KeyEvent_FLAG_EDITOR_ACTION : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_FALLBACK>
pub const KeyEvent_FLAG_FALLBACK : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_FROM_SYSTEM>
pub const KeyEvent_FLAG_FROM_SYSTEM : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_KEEP_TOUCH_MODE>
pub const KeyEvent_FLAG_KEEP_TOUCH_MODE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_LONG_PRESS>
pub const KeyEvent_FLAG_LONG_PRESS : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_SOFT_KEYBOARD>
pub const KeyEvent_FLAG_SOFT_KEYBOARD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_TRACKING>
pub const KeyEvent_FLAG_TRACKING : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_VIRTUAL_HARD_KEY>
pub const KeyEvent_FLAG_VIRTUAL_HARD_KEY : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#FLAG_WOKE_HERE>
pub const KeyEvent_FLAG_WOKE_HERE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_0>
pub const KeyEvent_KEYCODE_0 : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_1>
pub const KeyEvent_KEYCODE_1 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_11>
pub const KeyEvent_KEYCODE_11 : Int32 = 227

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_12>
pub const KeyEvent_KEYCODE_12 : Int32 = 228

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_2>
pub const KeyEvent_KEYCODE_2 : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_3>
pub const KeyEvent_KEYCODE_3 : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_3D_MODE>
pub const KeyEvent_KEYCODE_3D_MODE : Int32 = 206

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_4>
pub const KeyEvent_KEYCODE_4 : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_5>
pub const KeyEvent_KEYCODE_5 : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_6>
pub const KeyEvent_KEYCODE_6 : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_7>
pub const KeyEvent_KEYCODE_7 : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_8>
pub const KeyEvent_KEYCODE_8 : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_9>
pub const KeyEvent_KEYCODE_9 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_A>
pub const KeyEvent_KEYCODE_A : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ALL_APPS>
pub const KeyEvent_KEYCODE_ALL_APPS : Int32 = 284

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ALT_LEFT>
pub const KeyEvent_KEYCODE_ALT_LEFT : Int32 = 57

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ALT_RIGHT>
pub const KeyEvent_KEYCODE_ALT_RIGHT : Int32 = 58

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_APOSTROPHE>
pub const KeyEvent_KEYCODE_APOSTROPHE : Int32 = 75

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_APP_SWITCH>
pub const KeyEvent_KEYCODE_APP_SWITCH : Int32 = 187

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ASSIST>
pub const KeyEvent_KEYCODE_ASSIST : Int32 = 219

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_AT>
pub const KeyEvent_KEYCODE_AT : Int32 = 77

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_AVR_INPUT>
pub const KeyEvent_KEYCODE_AVR_INPUT : Int32 = 182

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_AVR_POWER>
pub const KeyEvent_KEYCODE_AVR_POWER : Int32 = 181

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_B>
pub const KeyEvent_KEYCODE_B : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BACK>
pub const KeyEvent_KEYCODE_BACK : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BACKSLASH>
pub const KeyEvent_KEYCODE_BACKSLASH : Int32 = 73

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BOOKMARK>
pub const KeyEvent_KEYCODE_BOOKMARK : Int32 = 174

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BREAK>
pub const KeyEvent_KEYCODE_BREAK : Int32 = 121

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BRIGHTNESS_DOWN>
pub const KeyEvent_KEYCODE_BRIGHTNESS_DOWN : Int32 = 220

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BRIGHTNESS_UP>
pub const KeyEvent_KEYCODE_BRIGHTNESS_UP : Int32 = 221

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_1>
pub const KeyEvent_KEYCODE_BUTTON_1 : Int32 = 188

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_10>
pub const KeyEvent_KEYCODE_BUTTON_10 : Int32 = 197

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_11>
pub const KeyEvent_KEYCODE_BUTTON_11 : Int32 = 198

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_12>
pub const KeyEvent_KEYCODE_BUTTON_12 : Int32 = 199

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_13>
pub const KeyEvent_KEYCODE_BUTTON_13 : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_14>
pub const KeyEvent_KEYCODE_BUTTON_14 : Int32 = 201

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_15>
pub const KeyEvent_KEYCODE_BUTTON_15 : Int32 = 202

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_16>
pub const KeyEvent_KEYCODE_BUTTON_16 : Int32 = 203

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_2>
pub const KeyEvent_KEYCODE_BUTTON_2 : Int32 = 189

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_3>
pub const KeyEvent_KEYCODE_BUTTON_3 : Int32 = 190

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_4>
pub const KeyEvent_KEYCODE_BUTTON_4 : Int32 = 191

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_5>
pub const KeyEvent_KEYCODE_BUTTON_5 : Int32 = 192

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_6>
pub const KeyEvent_KEYCODE_BUTTON_6 : Int32 = 193

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_7>
pub const KeyEvent_KEYCODE_BUTTON_7 : Int32 = 194

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_8>
pub const KeyEvent_KEYCODE_BUTTON_8 : Int32 = 195

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_9>
pub const KeyEvent_KEYCODE_BUTTON_9 : Int32 = 196

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_A>
pub const KeyEvent_KEYCODE_BUTTON_A : Int32 = 96

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_B>
pub const KeyEvent_KEYCODE_BUTTON_B : Int32 = 97

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_C>
pub const KeyEvent_KEYCODE_BUTTON_C : Int32 = 98

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_L1>
pub const KeyEvent_KEYCODE_BUTTON_L1 : Int32 = 102

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_L2>
pub const KeyEvent_KEYCODE_BUTTON_L2 : Int32 = 104

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_MODE>
pub const KeyEvent_KEYCODE_BUTTON_MODE : Int32 = 110

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_R1>
pub const KeyEvent_KEYCODE_BUTTON_R1 : Int32 = 103

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_R2>
pub const KeyEvent_KEYCODE_BUTTON_R2 : Int32 = 105

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_SELECT>
pub const KeyEvent_KEYCODE_BUTTON_SELECT : Int32 = 109

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_START>
pub const KeyEvent_KEYCODE_BUTTON_START : Int32 = 108

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_THUMBL>
pub const KeyEvent_KEYCODE_BUTTON_THUMBL : Int32 = 106

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_THUMBR>
pub const KeyEvent_KEYCODE_BUTTON_THUMBR : Int32 = 107

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_X>
pub const KeyEvent_KEYCODE_BUTTON_X : Int32 = 99

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_Y>
pub const KeyEvent_KEYCODE_BUTTON_Y : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_BUTTON_Z>
pub const KeyEvent_KEYCODE_BUTTON_Z : Int32 = 101

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_C>
pub const KeyEvent_KEYCODE_C : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CALCULATOR>
pub const KeyEvent_KEYCODE_CALCULATOR : Int32 = 210

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CALENDAR>
pub const KeyEvent_KEYCODE_CALENDAR : Int32 = 208

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CALL>
pub const KeyEvent_KEYCODE_CALL : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CAMERA>
pub const KeyEvent_KEYCODE_CAMERA : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CAPS_LOCK>
pub const KeyEvent_KEYCODE_CAPS_LOCK : Int32 = 115

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CAPTIONS>
pub const KeyEvent_KEYCODE_CAPTIONS : Int32 = 175

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CHANNEL_DOWN>
pub const KeyEvent_KEYCODE_CHANNEL_DOWN : Int32 = 167

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CHANNEL_UP>
pub const KeyEvent_KEYCODE_CHANNEL_UP : Int32 = 166

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CLEAR>
pub const KeyEvent_KEYCODE_CLEAR : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_COMMA>
pub const KeyEvent_KEYCODE_COMMA : Int32 = 55

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CONTACTS>
pub const KeyEvent_KEYCODE_CONTACTS : Int32 = 207

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_COPY>
pub const KeyEvent_KEYCODE_COPY : Int32 = 278

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CTRL_LEFT>
pub const KeyEvent_KEYCODE_CTRL_LEFT : Int32 = 113

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CTRL_RIGHT>
pub const KeyEvent_KEYCODE_CTRL_RIGHT : Int32 = 114

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_CUT>
pub const KeyEvent_KEYCODE_CUT : Int32 = 277

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_D>
pub const KeyEvent_KEYCODE_D : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DEL>
pub const KeyEvent_KEYCODE_DEL : Int32 = 67

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DEMO_APP_1>
pub const KeyEvent_KEYCODE_DEMO_APP_1 : Int32 = 301

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DEMO_APP_2>
pub const KeyEvent_KEYCODE_DEMO_APP_2 : Int32 = 302

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DEMO_APP_3>
pub const KeyEvent_KEYCODE_DEMO_APP_3 : Int32 = 303

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DEMO_APP_4>
pub const KeyEvent_KEYCODE_DEMO_APP_4 : Int32 = 304

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DPAD_CENTER>
pub const KeyEvent_KEYCODE_DPAD_CENTER : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DPAD_DOWN>
pub const KeyEvent_KEYCODE_DPAD_DOWN : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DPAD_DOWN_LEFT>
pub const KeyEvent_KEYCODE_DPAD_DOWN_LEFT : Int32 = 269

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DPAD_DOWN_RIGHT>
pub const KeyEvent_KEYCODE_DPAD_DOWN_RIGHT : Int32 = 271

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DPAD_LEFT>
pub const KeyEvent_KEYCODE_DPAD_LEFT : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DPAD_RIGHT>
pub const KeyEvent_KEYCODE_DPAD_RIGHT : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DPAD_UP>
pub const KeyEvent_KEYCODE_DPAD_UP : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DPAD_UP_LEFT>
pub const KeyEvent_KEYCODE_DPAD_UP_LEFT : Int32 = 268

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DPAD_UP_RIGHT>
pub const KeyEvent_KEYCODE_DPAD_UP_RIGHT : Int32 = 270

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_DVR>
pub const KeyEvent_KEYCODE_DVR : Int32 = 173

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_E>
pub const KeyEvent_KEYCODE_E : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_EISU>
pub const KeyEvent_KEYCODE_EISU : Int32 = 212

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_EMOJI_PICKER>
pub const KeyEvent_KEYCODE_EMOJI_PICKER : Int32 = 317

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ENDCALL>
pub const KeyEvent_KEYCODE_ENDCALL : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ENTER>
pub const KeyEvent_KEYCODE_ENTER : Int32 = 66

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ENVELOPE>
pub const KeyEvent_KEYCODE_ENVELOPE : Int32 = 65

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_EQUALS>
pub const KeyEvent_KEYCODE_EQUALS : Int32 = 70

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ESCAPE>
pub const KeyEvent_KEYCODE_ESCAPE : Int32 = 111

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_EXPLORER>
pub const KeyEvent_KEYCODE_EXPLORER : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F>
pub const KeyEvent_KEYCODE_F : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F1>
pub const KeyEvent_KEYCODE_F1 : Int32 = 131

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F10>
pub const KeyEvent_KEYCODE_F10 : Int32 = 140

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F11>
pub const KeyEvent_KEYCODE_F11 : Int32 = 141

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F12>
pub const KeyEvent_KEYCODE_F12 : Int32 = 142

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F2>
pub const KeyEvent_KEYCODE_F2 : Int32 = 132

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F3>
pub const KeyEvent_KEYCODE_F3 : Int32 = 133

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F4>
pub const KeyEvent_KEYCODE_F4 : Int32 = 134

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F5>
pub const KeyEvent_KEYCODE_F5 : Int32 = 135

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F6>
pub const KeyEvent_KEYCODE_F6 : Int32 = 136

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F7>
pub const KeyEvent_KEYCODE_F7 : Int32 = 137

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F8>
pub const KeyEvent_KEYCODE_F8 : Int32 = 138

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_F9>
pub const KeyEvent_KEYCODE_F9 : Int32 = 139

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_FEATURED_APP_1>
pub const KeyEvent_KEYCODE_FEATURED_APP_1 : Int32 = 297

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_FEATURED_APP_2>
pub const KeyEvent_KEYCODE_FEATURED_APP_2 : Int32 = 298

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_FEATURED_APP_3>
pub const KeyEvent_KEYCODE_FEATURED_APP_3 : Int32 = 299

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_FEATURED_APP_4>
pub const KeyEvent_KEYCODE_FEATURED_APP_4 : Int32 = 300

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_FOCUS>
pub const KeyEvent_KEYCODE_FOCUS : Int32 = 80

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_FORWARD>
pub const KeyEvent_KEYCODE_FORWARD : Int32 = 125

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_FORWARD_DEL>
pub const KeyEvent_KEYCODE_FORWARD_DEL : Int32 = 112

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_FUNCTION>
pub const KeyEvent_KEYCODE_FUNCTION : Int32 = 119

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_G>
pub const KeyEvent_KEYCODE_G : Int32 = 35

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_GRAVE>
pub const KeyEvent_KEYCODE_GRAVE : Int32 = 68

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_GUIDE>
pub const KeyEvent_KEYCODE_GUIDE : Int32 = 172

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_H>
pub const KeyEvent_KEYCODE_H : Int32 = 36

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_HEADSETHOOK>
pub const KeyEvent_KEYCODE_HEADSETHOOK : Int32 = 79

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_HELP>
pub const KeyEvent_KEYCODE_HELP : Int32 = 259

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_HENKAN>
pub const KeyEvent_KEYCODE_HENKAN : Int32 = 214

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_HOME>
pub const KeyEvent_KEYCODE_HOME : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_I>
pub const KeyEvent_KEYCODE_I : Int32 = 37

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_INFO>
pub const KeyEvent_KEYCODE_INFO : Int32 = 165

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_INSERT>
pub const KeyEvent_KEYCODE_INSERT : Int32 = 124

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_J>
pub const KeyEvent_KEYCODE_J : Int32 = 38

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_K>
pub const KeyEvent_KEYCODE_K : Int32 = 39

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_KANA>
pub const KeyEvent_KEYCODE_KANA : Int32 = 218

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_KATAKANA_HIRAGANA>
pub const KeyEvent_KEYCODE_KATAKANA_HIRAGANA : Int32 = 215

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_KEYBOARD_BACKLIGHT_DOWN>
pub const KeyEvent_KEYCODE_KEYBOARD_BACKLIGHT_DOWN : Int32 = 305

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_KEYBOARD_BACKLIGHT_TOGGLE>
pub const KeyEvent_KEYCODE_KEYBOARD_BACKLIGHT_TOGGLE : Int32 = 307

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_KEYBOARD_BACKLIGHT_UP>
pub const KeyEvent_KEYCODE_KEYBOARD_BACKLIGHT_UP : Int32 = 306

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_L>
pub const KeyEvent_KEYCODE_L : Int32 = 40

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_LANGUAGE_SWITCH>
pub const KeyEvent_KEYCODE_LANGUAGE_SWITCH : Int32 = 204

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_LAST_CHANNEL>
pub const KeyEvent_KEYCODE_LAST_CHANNEL : Int32 = 229

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_LEFT_BRACKET>
pub const KeyEvent_KEYCODE_LEFT_BRACKET : Int32 = 71

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_M>
pub const KeyEvent_KEYCODE_M : Int32 = 41

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MACRO_1>
pub const KeyEvent_KEYCODE_MACRO_1 : Int32 = 313

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MACRO_2>
pub const KeyEvent_KEYCODE_MACRO_2 : Int32 = 314

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MACRO_3>
pub const KeyEvent_KEYCODE_MACRO_3 : Int32 = 315

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MACRO_4>
pub const KeyEvent_KEYCODE_MACRO_4 : Int32 = 316

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MANNER_MODE>
pub const KeyEvent_KEYCODE_MANNER_MODE : Int32 = 205

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_AUDIO_TRACK>
pub const KeyEvent_KEYCODE_MEDIA_AUDIO_TRACK : Int32 = 222

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_CLOSE>
pub const KeyEvent_KEYCODE_MEDIA_CLOSE : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_EJECT>
pub const KeyEvent_KEYCODE_MEDIA_EJECT : Int32 = 129

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_FAST_FORWARD>
pub const KeyEvent_KEYCODE_MEDIA_FAST_FORWARD : Int32 = 90

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_NEXT>
pub const KeyEvent_KEYCODE_MEDIA_NEXT : Int32 = 87

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_PAUSE>
pub const KeyEvent_KEYCODE_MEDIA_PAUSE : Int32 = 127

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_PLAY>
pub const KeyEvent_KEYCODE_MEDIA_PLAY : Int32 = 126

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_PLAY_PAUSE>
pub const KeyEvent_KEYCODE_MEDIA_PLAY_PAUSE : Int32 = 85

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_PREVIOUS>
pub const KeyEvent_KEYCODE_MEDIA_PREVIOUS : Int32 = 88

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_RECORD>
pub const KeyEvent_KEYCODE_MEDIA_RECORD : Int32 = 130

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_REWIND>
pub const KeyEvent_KEYCODE_MEDIA_REWIND : Int32 = 89

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_SKIP_BACKWARD>
pub const KeyEvent_KEYCODE_MEDIA_SKIP_BACKWARD : Int32 = 273

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_SKIP_FORWARD>
pub const KeyEvent_KEYCODE_MEDIA_SKIP_FORWARD : Int32 = 272

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_STEP_BACKWARD>
pub const KeyEvent_KEYCODE_MEDIA_STEP_BACKWARD : Int32 = 275

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_STEP_FORWARD>
pub const KeyEvent_KEYCODE_MEDIA_STEP_FORWARD : Int32 = 274

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_STOP>
pub const KeyEvent_KEYCODE_MEDIA_STOP : Int32 = 86

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MEDIA_TOP_MENU>
pub const KeyEvent_KEYCODE_MEDIA_TOP_MENU : Int32 = 226

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MENU>
pub const KeyEvent_KEYCODE_MENU : Int32 = 82

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_META_LEFT>
pub const KeyEvent_KEYCODE_META_LEFT : Int32 = 117

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_META_RIGHT>
pub const KeyEvent_KEYCODE_META_RIGHT : Int32 = 118

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MINUS>
pub const KeyEvent_KEYCODE_MINUS : Int32 = 69

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MOVE_END>
pub const KeyEvent_KEYCODE_MOVE_END : Int32 = 123

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MOVE_HOME>
pub const KeyEvent_KEYCODE_MOVE_HOME : Int32 = 122

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MUHENKAN>
pub const KeyEvent_KEYCODE_MUHENKAN : Int32 = 213

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MUSIC>
pub const KeyEvent_KEYCODE_MUSIC : Int32 = 209

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_MUTE>
pub const KeyEvent_KEYCODE_MUTE : Int32 = 91

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_N>
pub const KeyEvent_KEYCODE_N : Int32 = 42

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NAVIGATE_IN>
pub const KeyEvent_KEYCODE_NAVIGATE_IN : Int32 = 262

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NAVIGATE_NEXT>
pub const KeyEvent_KEYCODE_NAVIGATE_NEXT : Int32 = 261

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NAVIGATE_OUT>
pub const KeyEvent_KEYCODE_NAVIGATE_OUT : Int32 = 263

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NAVIGATE_PREVIOUS>
pub const KeyEvent_KEYCODE_NAVIGATE_PREVIOUS : Int32 = 260

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NOTIFICATION>
pub const KeyEvent_KEYCODE_NOTIFICATION : Int32 = 83

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUM>
pub const KeyEvent_KEYCODE_NUM : Int32 = 78

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_0>
pub const KeyEvent_KEYCODE_NUMPAD_0 : Int32 = 144

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_1>
pub const KeyEvent_KEYCODE_NUMPAD_1 : Int32 = 145

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_2>
pub const KeyEvent_KEYCODE_NUMPAD_2 : Int32 = 146

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_3>
pub const KeyEvent_KEYCODE_NUMPAD_3 : Int32 = 147

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_4>
pub const KeyEvent_KEYCODE_NUMPAD_4 : Int32 = 148

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_5>
pub const KeyEvent_KEYCODE_NUMPAD_5 : Int32 = 149

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_6>
pub const KeyEvent_KEYCODE_NUMPAD_6 : Int32 = 150

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_7>
pub const KeyEvent_KEYCODE_NUMPAD_7 : Int32 = 151

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_8>
pub const KeyEvent_KEYCODE_NUMPAD_8 : Int32 = 152

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_9>
pub const KeyEvent_KEYCODE_NUMPAD_9 : Int32 = 153

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_ADD>
pub const KeyEvent_KEYCODE_NUMPAD_ADD : Int32 = 157

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_COMMA>
pub const KeyEvent_KEYCODE_NUMPAD_COMMA : Int32 = 159

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_DIVIDE>
pub const KeyEvent_KEYCODE_NUMPAD_DIVIDE : Int32 = 154

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_DOT>
pub const KeyEvent_KEYCODE_NUMPAD_DOT : Int32 = 158

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_ENTER>
pub const KeyEvent_KEYCODE_NUMPAD_ENTER : Int32 = 160

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_EQUALS>
pub const KeyEvent_KEYCODE_NUMPAD_EQUALS : Int32 = 161

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_LEFT_PAREN>
pub const KeyEvent_KEYCODE_NUMPAD_LEFT_PAREN : Int32 = 162

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_MULTIPLY>
pub const KeyEvent_KEYCODE_NUMPAD_MULTIPLY : Int32 = 155

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_RIGHT_PAREN>
pub const KeyEvent_KEYCODE_NUMPAD_RIGHT_PAREN : Int32 = 163

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUMPAD_SUBTRACT>
pub const KeyEvent_KEYCODE_NUMPAD_SUBTRACT : Int32 = 156

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_NUM_LOCK>
pub const KeyEvent_KEYCODE_NUM_LOCK : Int32 = 143

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_O>
pub const KeyEvent_KEYCODE_O : Int32 = 43

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_P>
pub const KeyEvent_KEYCODE_P : Int32 = 44

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PAGE_DOWN>
pub const KeyEvent_KEYCODE_PAGE_DOWN : Int32 = 93

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PAGE_UP>
pub const KeyEvent_KEYCODE_PAGE_UP : Int32 = 92

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PAIRING>
pub const KeyEvent_KEYCODE_PAIRING : Int32 = 225

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PASTE>
pub const KeyEvent_KEYCODE_PASTE : Int32 = 279

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PERIOD>
pub const KeyEvent_KEYCODE_PERIOD : Int32 = 56

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PICTSYMBOLS>
pub const KeyEvent_KEYCODE_PICTSYMBOLS : Int32 = 94

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PLUS>
pub const KeyEvent_KEYCODE_PLUS : Int32 = 81

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_POUND>
pub const KeyEvent_KEYCODE_POUND : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_POWER>
pub const KeyEvent_KEYCODE_POWER : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PROFILE_SWITCH>
pub const KeyEvent_KEYCODE_PROFILE_SWITCH : Int32 = 288

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PROG_BLUE>
pub const KeyEvent_KEYCODE_PROG_BLUE : Int32 = 186

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PROG_GREEN>
pub const KeyEvent_KEYCODE_PROG_GREEN : Int32 = 184

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PROG_RED>
pub const KeyEvent_KEYCODE_PROG_RED : Int32 = 183

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_PROG_YELLOW>
pub const KeyEvent_KEYCODE_PROG_YELLOW : Int32 = 185

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_Q>
pub const KeyEvent_KEYCODE_Q : Int32 = 45

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_R>
pub const KeyEvent_KEYCODE_R : Int32 = 46

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_RECENT_APPS>
pub const KeyEvent_KEYCODE_RECENT_APPS : Int32 = 312

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_REFRESH>
pub const KeyEvent_KEYCODE_REFRESH : Int32 = 285

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_RIGHT_BRACKET>
pub const KeyEvent_KEYCODE_RIGHT_BRACKET : Int32 = 72

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_RO>
pub const KeyEvent_KEYCODE_RO : Int32 = 217

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_S>
pub const KeyEvent_KEYCODE_S : Int32 = 47

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SCREENSHOT>
pub const KeyEvent_KEYCODE_SCREENSHOT : Int32 = 318

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SCROLL_LOCK>
pub const KeyEvent_KEYCODE_SCROLL_LOCK : Int32 = 116

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SEARCH>
pub const KeyEvent_KEYCODE_SEARCH : Int32 = 84

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SEMICOLON>
pub const KeyEvent_KEYCODE_SEMICOLON : Int32 = 74

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SETTINGS>
pub const KeyEvent_KEYCODE_SETTINGS : Int32 = 176

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SHIFT_LEFT>
pub const KeyEvent_KEYCODE_SHIFT_LEFT : Int32 = 59

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SHIFT_RIGHT>
pub const KeyEvent_KEYCODE_SHIFT_RIGHT : Int32 = 60

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SLASH>
pub const KeyEvent_KEYCODE_SLASH : Int32 = 76

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SLEEP>
pub const KeyEvent_KEYCODE_SLEEP : Int32 = 223

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SOFT_LEFT>
pub const KeyEvent_KEYCODE_SOFT_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SOFT_RIGHT>
pub const KeyEvent_KEYCODE_SOFT_RIGHT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SOFT_SLEEP>
pub const KeyEvent_KEYCODE_SOFT_SLEEP : Int32 = 276

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SPACE>
pub const KeyEvent_KEYCODE_SPACE : Int32 = 62

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STAR>
pub const KeyEvent_KEYCODE_STAR : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STB_INPUT>
pub const KeyEvent_KEYCODE_STB_INPUT : Int32 = 180

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STB_POWER>
pub const KeyEvent_KEYCODE_STB_POWER : Int32 = 179

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STEM_1>
pub const KeyEvent_KEYCODE_STEM_1 : Int32 = 265

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STEM_2>
pub const KeyEvent_KEYCODE_STEM_2 : Int32 = 266

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STEM_3>
pub const KeyEvent_KEYCODE_STEM_3 : Int32 = 267

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STEM_PRIMARY>
pub const KeyEvent_KEYCODE_STEM_PRIMARY : Int32 = 264

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STYLUS_BUTTON_PRIMARY>
pub const KeyEvent_KEYCODE_STYLUS_BUTTON_PRIMARY : Int32 = 308

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STYLUS_BUTTON_SECONDARY>
pub const KeyEvent_KEYCODE_STYLUS_BUTTON_SECONDARY : Int32 = 309

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STYLUS_BUTTON_TAIL>
pub const KeyEvent_KEYCODE_STYLUS_BUTTON_TAIL : Int32 = 311

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_STYLUS_BUTTON_TERTIARY>
pub const KeyEvent_KEYCODE_STYLUS_BUTTON_TERTIARY : Int32 = 310

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SWITCH_CHARSET>
pub const KeyEvent_KEYCODE_SWITCH_CHARSET : Int32 = 95

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SYM>
pub const KeyEvent_KEYCODE_SYM : Int32 = 63

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SYSRQ>
pub const KeyEvent_KEYCODE_SYSRQ : Int32 = 120

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SYSTEM_NAVIGATION_DOWN>
pub const KeyEvent_KEYCODE_SYSTEM_NAVIGATION_DOWN : Int32 = 281

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SYSTEM_NAVIGATION_LEFT>
pub const KeyEvent_KEYCODE_SYSTEM_NAVIGATION_LEFT : Int32 = 282

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SYSTEM_NAVIGATION_RIGHT>
pub const KeyEvent_KEYCODE_SYSTEM_NAVIGATION_RIGHT : Int32 = 283

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_SYSTEM_NAVIGATION_UP>
pub const KeyEvent_KEYCODE_SYSTEM_NAVIGATION_UP : Int32 = 280

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_T>
pub const KeyEvent_KEYCODE_T : Int32 = 48

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TAB>
pub const KeyEvent_KEYCODE_TAB : Int32 = 61

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_THUMBS_DOWN>
pub const KeyEvent_KEYCODE_THUMBS_DOWN : Int32 = 287

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_THUMBS_UP>
pub const KeyEvent_KEYCODE_THUMBS_UP : Int32 = 286

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV>
pub const KeyEvent_KEYCODE_TV : Int32 = 170

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_ANTENNA_CABLE>
pub const KeyEvent_KEYCODE_TV_ANTENNA_CABLE : Int32 = 242

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_AUDIO_DESCRIPTION>
pub const KeyEvent_KEYCODE_TV_AUDIO_DESCRIPTION : Int32 = 252

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_AUDIO_DESCRIPTION_MIX_DOWN>
pub const KeyEvent_KEYCODE_TV_AUDIO_DESCRIPTION_MIX_DOWN : Int32 = 254

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_AUDIO_DESCRIPTION_MIX_UP>
pub const KeyEvent_KEYCODE_TV_AUDIO_DESCRIPTION_MIX_UP : Int32 = 253

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_CONTENTS_MENU>
pub const KeyEvent_KEYCODE_TV_CONTENTS_MENU : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_DATA_SERVICE>
pub const KeyEvent_KEYCODE_TV_DATA_SERVICE : Int32 = 230

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_INPUT>
pub const KeyEvent_KEYCODE_TV_INPUT : Int32 = 178

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_INPUT_COMPONENT_1>
pub const KeyEvent_KEYCODE_TV_INPUT_COMPONENT_1 : Int32 = 249

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_INPUT_COMPONENT_2>
pub const KeyEvent_KEYCODE_TV_INPUT_COMPONENT_2 : Int32 = 250

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_INPUT_COMPOSITE_1>
pub const KeyEvent_KEYCODE_TV_INPUT_COMPOSITE_1 : Int32 = 247

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_INPUT_COMPOSITE_2>
pub const KeyEvent_KEYCODE_TV_INPUT_COMPOSITE_2 : Int32 = 248

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_INPUT_HDMI_1>
pub const KeyEvent_KEYCODE_TV_INPUT_HDMI_1 : Int32 = 243

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_INPUT_HDMI_2>
pub const KeyEvent_KEYCODE_TV_INPUT_HDMI_2 : Int32 = 244

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_INPUT_HDMI_3>
pub const KeyEvent_KEYCODE_TV_INPUT_HDMI_3 : Int32 = 245

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_INPUT_HDMI_4>
pub const KeyEvent_KEYCODE_TV_INPUT_HDMI_4 : Int32 = 246

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_INPUT_VGA_1>
pub const KeyEvent_KEYCODE_TV_INPUT_VGA_1 : Int32 = 251

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_MEDIA_CONTEXT_MENU>
pub const KeyEvent_KEYCODE_TV_MEDIA_CONTEXT_MENU : Int32 = 257

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_NETWORK>
pub const KeyEvent_KEYCODE_TV_NETWORK : Int32 = 241

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_NUMBER_ENTRY>
pub const KeyEvent_KEYCODE_TV_NUMBER_ENTRY : Int32 = 234

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_POWER>
pub const KeyEvent_KEYCODE_TV_POWER : Int32 = 177

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_RADIO_SERVICE>
pub const KeyEvent_KEYCODE_TV_RADIO_SERVICE : Int32 = 232

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_SATELLITE>
pub const KeyEvent_KEYCODE_TV_SATELLITE : Int32 = 237

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_SATELLITE_BS>
pub const KeyEvent_KEYCODE_TV_SATELLITE_BS : Int32 = 238

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_SATELLITE_CS>
pub const KeyEvent_KEYCODE_TV_SATELLITE_CS : Int32 = 239

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_SATELLITE_SERVICE>
pub const KeyEvent_KEYCODE_TV_SATELLITE_SERVICE : Int32 = 240

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_TELETEXT>
pub const KeyEvent_KEYCODE_TV_TELETEXT : Int32 = 233

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_TERRESTRIAL_ANALOG>
pub const KeyEvent_KEYCODE_TV_TERRESTRIAL_ANALOG : Int32 = 235

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_TERRESTRIAL_DIGITAL>
pub const KeyEvent_KEYCODE_TV_TERRESTRIAL_DIGITAL : Int32 = 236

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_TIMER_PROGRAMMING>
pub const KeyEvent_KEYCODE_TV_TIMER_PROGRAMMING : Int32 = 258

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_TV_ZOOM_MODE>
pub const KeyEvent_KEYCODE_TV_ZOOM_MODE : Int32 = 255

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_U>
pub const KeyEvent_KEYCODE_U : Int32 = 49

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_UNKNOWN>
pub const KeyEvent_KEYCODE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_V>
pub const KeyEvent_KEYCODE_V : Int32 = 50

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VIDEO_APP_1>
pub const KeyEvent_KEYCODE_VIDEO_APP_1 : Int32 = 289

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VIDEO_APP_2>
pub const KeyEvent_KEYCODE_VIDEO_APP_2 : Int32 = 290

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VIDEO_APP_3>
pub const KeyEvent_KEYCODE_VIDEO_APP_3 : Int32 = 291

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VIDEO_APP_4>
pub const KeyEvent_KEYCODE_VIDEO_APP_4 : Int32 = 292

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VIDEO_APP_5>
pub const KeyEvent_KEYCODE_VIDEO_APP_5 : Int32 = 293

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VIDEO_APP_6>
pub const KeyEvent_KEYCODE_VIDEO_APP_6 : Int32 = 294

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VIDEO_APP_7>
pub const KeyEvent_KEYCODE_VIDEO_APP_7 : Int32 = 295

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VIDEO_APP_8>
pub const KeyEvent_KEYCODE_VIDEO_APP_8 : Int32 = 296

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VOICE_ASSIST>
pub const KeyEvent_KEYCODE_VOICE_ASSIST : Int32 = 231

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VOLUME_DOWN>
pub const KeyEvent_KEYCODE_VOLUME_DOWN : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VOLUME_MUTE>
pub const KeyEvent_KEYCODE_VOLUME_MUTE : Int32 = 164

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_VOLUME_UP>
pub const KeyEvent_KEYCODE_VOLUME_UP : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_W>
pub const KeyEvent_KEYCODE_W : Int32 = 51

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_WAKEUP>
pub const KeyEvent_KEYCODE_WAKEUP : Int32 = 224

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_WINDOW>
pub const KeyEvent_KEYCODE_WINDOW : Int32 = 171

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_X>
pub const KeyEvent_KEYCODE_X : Int32 = 52

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_Y>
pub const KeyEvent_KEYCODE_Y : Int32 = 53

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_YEN>
pub const KeyEvent_KEYCODE_YEN : Int32 = 216

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_Z>
pub const KeyEvent_KEYCODE_Z : Int32 = 54

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ZENKAKU_HANKAKU>
pub const KeyEvent_KEYCODE_ZENKAKU_HANKAKU : Int32 = 211

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ZOOM_IN>
pub const KeyEvent_KEYCODE_ZOOM_IN : Int32 = 168

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_ZOOM_OUT>
pub const KeyEvent_KEYCODE_ZOOM_OUT : Int32 = 169

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#MAX_KEYCODE>
pub const KeyEvent_MAX_KEYCODE : Int32 = 84

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_ALT_LEFT_ON>
pub const KeyEvent_META_ALT_LEFT_ON : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_ALT_MASK>
pub const KeyEvent_META_ALT_MASK : Int32 = 50

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_ALT_ON>
pub const KeyEvent_META_ALT_ON : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_ALT_RIGHT_ON>
pub const KeyEvent_META_ALT_RIGHT_ON : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_CAPS_LOCK_ON>
pub const KeyEvent_META_CAPS_LOCK_ON : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_CTRL_LEFT_ON>
pub const KeyEvent_META_CTRL_LEFT_ON : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_CTRL_MASK>
pub const KeyEvent_META_CTRL_MASK : Int32 = 28672

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_CTRL_ON>
pub const KeyEvent_META_CTRL_ON : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_CTRL_RIGHT_ON>
pub const KeyEvent_META_CTRL_RIGHT_ON : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_FUNCTION_ON>
pub const KeyEvent_META_FUNCTION_ON : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_META_LEFT_ON>
pub const KeyEvent_META_META_LEFT_ON : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_META_MASK>
pub const KeyEvent_META_META_MASK : Int32 = 458752

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_META_ON>
pub const KeyEvent_META_META_ON : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_META_RIGHT_ON>
pub const KeyEvent_META_META_RIGHT_ON : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_NUM_LOCK_ON>
pub const KeyEvent_META_NUM_LOCK_ON : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_SCROLL_LOCK_ON>
pub const KeyEvent_META_SCROLL_LOCK_ON : Int32 = 4194304

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_SHIFT_LEFT_ON>
pub const KeyEvent_META_SHIFT_LEFT_ON : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_SHIFT_MASK>
pub const KeyEvent_META_SHIFT_MASK : Int32 = 193

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_SHIFT_ON>
pub const KeyEvent_META_SHIFT_ON : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_SHIFT_RIGHT_ON>
pub const KeyEvent_META_SHIFT_RIGHT_ON : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#META_SYM_ON>
pub const KeyEvent_META_SYM_ON : Int32 = 4

///|
let m_key_event__action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getAction", b"()I", false,
)

///|
/// Retrieve the action of this key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getAction()>
pub fn KeyEvent::action(self : KeyEvent) -> Int32 {
  let value = m_key_event__action.invoke_i32_0(self.0)
  value
}

///|
let m_key_event__change_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"changeAction", b"(Landroid/view/KeyEvent;I)Landroid/view/KeyEvent;",
  true,
)

///|
/// Create a new key event that is the same as the given one, but whose action is replaced with the given value.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#changeAction(android.view.KeyEvent,%20int)>
pub fn[T : IsKeyEvent] KeyEvent::change_action(
  event : T,
  action : Int32,
) -> KeyEvent? {
  let args = m_key_event__change_action.borrow_args(2)
  let held0 = event.as_key_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action)
  let value = m_key_event__change_action.invoke_static_obj(args)
  m_key_event__change_action.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(KeyEvent::from_jobject(obj))
  }
}

///|
let m_key_event__change_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"changeFlags", b"(Landroid/view/KeyEvent;I)Landroid/view/KeyEvent;",
  true,
)

///|
/// Create a new key event that is the same as the given one, but whose flags are replaced with the given value.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#changeFlags(android.view.KeyEvent,%20int)>
pub fn[T : IsKeyEvent] KeyEvent::change_flags(
  event : T,
  flags : Int32,
) -> KeyEvent? {
  let args = m_key_event__change_flags.borrow_args(2)
  let held0 = event.as_key_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_key_event__change_flags.invoke_static_obj(args)
  m_key_event__change_flags.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(KeyEvent::from_jobject(obj))
  }
}

///|
let m_key_event__change_time_repeat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"changeTimeRepeat", b"(Landroid/view/KeyEvent;JI)Landroid/view/KeyEvent;",
  true,
)

///|
/// Create a new key event that is the same as the given one, but whose event time and repeat count are replaced with the given value.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#changeTimeRepeat(android.view.KeyEvent,%20long,%20int)>
pub fn[T : IsKeyEvent] KeyEvent::change_time_repeat(
  event : T,
  event_time : Int64,
  new_repeat : Int32,
) -> KeyEvent? {
  let args = m_key_event__change_time_repeat.borrow_args(3)
  let held0 = event.as_key_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, event_time)
  args.set_i32(2, new_repeat)
  let value = m_key_event__change_time_repeat.invoke_static_obj(args)
  m_key_event__change_time_repeat.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(KeyEvent::from_jobject(obj))
  }
}

///|
let m_key_event__change_time_repeat_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"changeTimeRepeat", b"(Landroid/view/KeyEvent;JII)Landroid/view/KeyEvent;",
  true,
)

///|
/// Create a new key event that is the same as the given one, but whose event time and repeat count are replaced with the given value.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#changeTimeRepeat(android.view.KeyEvent,%20long,%20int,%20int)>
pub fn[T : IsKeyEvent] KeyEvent::change_time_repeat_int(
  event : T,
  event_time : Int64,
  new_repeat : Int32,
  new_flags : Int32,
) -> KeyEvent? {
  let args = m_key_event__change_time_repeat_int.borrow_args(4)
  let held0 = event.as_key_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, event_time)
  args.set_i32(2, new_repeat)
  args.set_i32(3, new_flags)
  let value = m_key_event__change_time_repeat_int.invoke_static_obj(args)
  m_key_event__change_time_repeat_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(KeyEvent::from_jobject(obj))
  }
}

///|
let m_key_event__characters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getCharacters", b"()Ljava/lang/String;", false,
)

///|
/// For the special case of a `#ACTION_MULTIPLE` event with key code of `#KEYCODE_UNKNOWN`, this is a raw string of characters associated with the event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getCharacters()>
pub fn KeyEvent::characters(self : KeyEvent) -> String? {
  let value = m_key_event__characters.invoke_string_0(self.0)
  value
}

///|
let m_key_event__device_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getDeviceId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getDeviceId()>
pub fn KeyEvent::device_id(self : KeyEvent) -> Int32 {
  let value = m_key_event__device_id.invoke_i32_0(self.0)
  value
}

///|
let m_key_event__dispatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"dispatch", b"(Landroid/view/KeyEvent$Callback;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#dispatch(android.view.KeyEvent.Callback)>
pub fn[T : IsKeyEvent_Callback] KeyEvent::dispatch(
  self : KeyEvent,
  receiver : T,
) -> Bool {
  let value = m_key_event__dispatch.invoke_bool_obj(
    self.0,
    receiver.as_key_event_callback().as_jobject(),
  )
  value
}

///|
let m_key_event__dispatch_dispatcher_state_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"dispatch", b"(Landroid/view/KeyEvent$Callback;Landroid/view/KeyEvent$DispatcherState;Ljava/lang/Object;)Z",
  false,
)

///|
/// Deliver this key event to a `Callback` interface.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#dispatch(android.view.KeyEvent.Callback,%20android.view.KeyEvent.DispatcherState,%20java.lang.Object)>
pub fn[
  T0 : IsKeyEvent_Callback,
  T1 : IsKeyEvent_DispatcherState,
  T2 : @JavaLang.IsObject,
] KeyEvent::dispatch_dispatcher_state_object(
  self : KeyEvent,
  receiver : T0,
  state : T1,
  target : T2,
) -> Bool {
  let args = m_key_event__dispatch_dispatcher_state_object.borrow_args(3)
  let held0 = receiver.as_key_event_callback().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_key_event_dispatcher_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_object().as_jobject()
  args.set_obj(2, held2)
  let value = m_key_event__dispatch_dispatcher_state_object.invoke_bool(
    self.0,
    args,
  )
  m_key_event__dispatch_dispatcher_state_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_key_event__display_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getDisplayLabel", b"()C", false,
)

///|
/// Gets the primary character for this key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getDisplayLabel()>
pub fn KeyEvent::display_label(self : KeyEvent) -> UInt16 {
  let value = m_key_event__display_label.invoke_char_0(self.0)
  value
}

///|
let m_key_event__down_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getDownTime", b"()J", false,
)

///|
/// Retrieve the time of the most recent key down event, in the `android.os.SystemClock#uptimeMillis` time base.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getDownTime()>
pub fn KeyEvent::down_time(self : KeyEvent) -> Int64 {
  let value = m_key_event__down_time.invoke_i64_0(self.0)
  value
}

///|
let m_key_event__event_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getEventTime", b"()J", false,
)

///|
/// Retrieve the time this event occurred, in the `android.os.SystemClock#uptimeMillis` time base.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getEventTime()>
pub fn KeyEvent::event_time(self : KeyEvent) -> Int64 {
  let value = m_key_event__event_time.invoke_i64_0(self.0)
  value
}

///|
let m_key_event__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getFlags", b"()I", false,
)

///|
/// Returns the flags for this key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getFlags()>
pub fn KeyEvent::flags(self : KeyEvent) -> Int32 {
  let value = m_key_event__flags.invoke_i32_0(self.0)
  value
}

///|
let m_key_event__get_dead_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getDeadChar", b"(II)I", true,
)

///|
/// Get the character that is produced by putting accent on the character c.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getDeadChar(int,%20int)>
pub fn KeyEvent::get_dead_char(accent : Int32, c : Int32) -> Int32 {
  let args = m_key_event__get_dead_char.borrow_args(2)
  args.set_i32(0, accent)
  args.set_i32(1, c)
  let value = m_key_event__get_dead_char.invoke_static_i32(args)
  m_key_event__get_dead_char.release_args()
  value
}

///|
let m_key_event__get_key_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getKeyData", b"(Landroid/view/KeyCharacterMap$KeyData;)Z",
  false,
)

///|
/// Get the character conversion data for a given key code.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getKeyData(android.view.KeyCharacterMap.KeyData)>
pub fn[T : IsKeyCharacterMap_KeyData] KeyEvent::get_key_data(
  self : KeyEvent,
  results : T,
) -> Bool {
  let value = m_key_event__get_key_data.invoke_bool_obj(
    self.0,
    results.as_key_character_map_key_data().as_jobject(),
  )
  value
}

///|
let m_key_event__get_match : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getMatch", b"([C)C", false,
)

///|
/// Gets the first character in the character array that can be generated by the specified key code.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getMatch(char[])>
pub fn KeyEvent::get_match(
  self : KeyEvent,
  chars : @JniRuntime.JCharArray,
) -> UInt16 {
  let args = m_key_event__get_match.borrow_args(1)
  let held0 = chars.as_jobject()
  args.set_obj(0, held0)
  let value = m_key_event__get_match.invoke_char(self.0, args)
  m_key_event__get_match.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_key_event__get_match_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getMatch", b"([CI)C", false,
)

///|
/// Gets the first character in the character array that can be generated by the specified key code.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getMatch(char[],%20int)>
pub fn KeyEvent::get_match_int(
  self : KeyEvent,
  chars : @JniRuntime.JCharArray,
  meta_state : Int32,
) -> UInt16 {
  let args = m_key_event__get_match_int.borrow_args(2)
  let held0 = chars.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, meta_state)
  let value = m_key_event__get_match_int.invoke_char(self.0, args)
  m_key_event__get_match_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_key_event__get_unicode_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getUnicodeChar", b"(I)I", false,
)

///|
/// Gets the Unicode character generated by the specified key and meta key state combination.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getUnicodeChar(int)>
pub fn KeyEvent::get_unicode_char(self : KeyEvent, meta_state : Int32) -> Int32 {
  let value = m_key_event__get_unicode_char.invoke_i32_i32(self.0, meta_state)
  value
}

///|
let m_key_event__has_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"hasModifiers", b"(I)Z", false,
)

///|
/// Returns true if only the specified modifiers keys are pressed.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#hasModifiers(int)>
pub fn KeyEvent::has_modifiers(self : KeyEvent, modifiers : Int32) -> Bool {
  let value = m_key_event__has_modifiers.invoke_bool_i32(self.0, modifiers)
  value
}

///|
let m_key_event__has_no_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"hasNoModifiers", b"()Z", false,
)

///|
/// Returns true if no modifier keys are pressed.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#hasNoModifiers()>
pub fn KeyEvent::has_no_modifiers(self : KeyEvent) -> Bool {
  let value = m_key_event__has_no_modifiers.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_alt_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isAltPressed", b"()Z", false,
)

///|
/// Returns the pressed state of the ALT meta key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isAltPressed()>
pub fn KeyEvent::is_alt_pressed(self : KeyEvent) -> Bool {
  let value = m_key_event__is_alt_pressed.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isCanceled", b"()Z", false,
)

///|
/// For `#ACTION_UP` events, indicates that the event has been canceled as per `#FLAG_CANCELED`.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isCanceled()>
pub fn KeyEvent::is_canceled(self : KeyEvent) -> Bool {
  let value = m_key_event__is_canceled.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_caps_lock_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isCapsLockOn", b"()Z", false,
)

///|
/// Returns the locked state of the CAPS LOCK meta key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isCapsLockOn()>
pub fn KeyEvent::is_caps_lock_on(self : KeyEvent) -> Bool {
  let value = m_key_event__is_caps_lock_on.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_ctrl_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isCtrlPressed", b"()Z", false,
)

///|
/// Returns the pressed state of the CTRL meta key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isCtrlPressed()>
pub fn KeyEvent::is_ctrl_pressed(self : KeyEvent) -> Bool {
  let value = m_key_event__is_ctrl_pressed.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_function_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isFunctionPressed", b"()Z", false,
)

///|
/// Returns the pressed state of the FUNCTION meta key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isFunctionPressed()>
pub fn KeyEvent::is_function_pressed(self : KeyEvent) -> Bool {
  let value = m_key_event__is_function_pressed.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_gamepad_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isGamepadButton", b"(I)Z", true,
)

///|
/// Returns true if the specified keycode is a gamepad button.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isGamepadButton(int)>
pub fn KeyEvent::is_gamepad_button(key_code : Int32) -> Bool {
  let args = m_key_event__is_gamepad_button.borrow_args(1)
  args.set_i32(0, key_code)
  let value = m_key_event__is_gamepad_button.invoke_static_bool(args)
  m_key_event__is_gamepad_button.release_args()
  value
}

///|
let m_key_event__is_long_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isLongPress", b"()Z", false,
)

///|
/// For `#ACTION_DOWN` events, indicates that the event has been canceled as per `#FLAG_LONG_PRESS`.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isLongPress()>
pub fn KeyEvent::is_long_press(self : KeyEvent) -> Bool {
  let value = m_key_event__is_long_press.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_media_session_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isMediaSessionKey", b"(I)Z", true,
)

///|
/// Returns whether this key will be sent to the android.media.session.MediaSession.Callback} if not handled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isMediaSessionKey(int)>
pub fn KeyEvent::is_media_session_key(
  key_code : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_key_event__is_media_session_key.borrow_args(1)
  args.set_i32(0, key_code)
  let value = m_key_event__is_media_session_key.invoke_static_bool(args)
  m_key_event__is_media_session_key.release_args()
  value
}

///|
pub fn KeyEvent::is_media_session_key_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_event__is_meta_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isMetaPressed", b"()Z", false,
)

///|
/// Returns the pressed state of the META meta key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isMetaPressed()>
pub fn KeyEvent::is_meta_pressed(self : KeyEvent) -> Bool {
  let value = m_key_event__is_meta_pressed.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_modifier_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isModifierKey", b"(I)Z", true,
)

///|
/// Returns true if this key code is a modifier key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isModifierKey(int)>
pub fn KeyEvent::is_modifier_key(key_code : Int32) -> Bool {
  let args = m_key_event__is_modifier_key.borrow_args(1)
  args.set_i32(0, key_code)
  let value = m_key_event__is_modifier_key.invoke_static_bool(args)
  m_key_event__is_modifier_key.release_args()
  value
}

///|
let m_key_event__is_num_lock_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isNumLockOn", b"()Z", false,
)

///|
/// Returns the locked state of the NUM LOCK meta key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isNumLockOn()>
pub fn KeyEvent::is_num_lock_on(self : KeyEvent) -> Bool {
  let value = m_key_event__is_num_lock_on.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_printing_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isPrintingKey", b"()Z", false,
)

///|
/// Returns true if this key produces a glyph.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isPrintingKey()>
pub fn KeyEvent::is_printing_key(self : KeyEvent) -> Bool {
  let value = m_key_event__is_printing_key.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_scroll_lock_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isScrollLockOn", b"()Z", false,
)

///|
/// Returns the locked state of the SCROLL LOCK meta key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isScrollLockOn()>
pub fn KeyEvent::is_scroll_lock_on(self : KeyEvent) -> Bool {
  let value = m_key_event__is_scroll_lock_on.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_shift_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isShiftPressed", b"()Z", false,
)

///|
/// Returns the pressed state of the SHIFT meta key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isShiftPressed()>
pub fn KeyEvent::is_shift_pressed(self : KeyEvent) -> Bool {
  let value = m_key_event__is_shift_pressed.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_sym_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isSymPressed", b"()Z", false,
)

///|
/// Returns the pressed state of the SYM meta key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isSymPressed()>
pub fn KeyEvent::is_sym_pressed(self : KeyEvent) -> Bool {
  let value = m_key_event__is_sym_pressed.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isSystem", b"()Z", false,
)

///|
/// Is this a system key? System keys can not be used for menu shortcuts.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isSystem()>
pub fn KeyEvent::is_system(self : KeyEvent) -> Bool {
  let value = m_key_event__is_system.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__is_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"isTracking", b"()Z", false,
)

///|
/// For `#ACTION_UP` events, indicates that the event is still being tracked from its initial down event as per `#FLAG_TRACKING`.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#isTracking()>
pub fn KeyEvent::is_tracking(self : KeyEvent) -> Bool {
  let value = m_key_event__is_tracking.invoke_bool_0(self.0)
  value
}

///|
let m_key_event__key_character_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getKeyCharacterMap", b"()Landroid/view/KeyCharacterMap;",
  false,
)

///|
/// Gets the `KeyCharacterMap` associated with the keyboard device.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getKeyCharacterMap()>
pub fn KeyEvent::key_character_map(self : KeyEvent) -> KeyCharacterMap? {
  let value = m_key_event__key_character_map.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(KeyCharacterMap::from_jobject(obj))
  }
}

///|
let m_key_event__key_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getKeyCode", b"()I", false,
)

///|
/// Retrieve the key code of the key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getKeyCode()>
pub fn KeyEvent::key_code(self : KeyEvent) -> Int32 {
  let value = m_key_event__key_code.invoke_i32_0(self.0)
  value
}

///|
let m_key_event__key_code_from_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"keyCodeFromString", b"(Ljava/lang/String;)I", true,
)

///|
/// Gets a keycode by its symbolic name such as "KEYCODE_A" or an equivalent numeric constant such as "29".
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#keyCodeFromString(java.lang.String)>
pub fn KeyEvent::key_code_from_string(symbolic_name : String) -> Int32 {
  let args = m_key_event__key_code_from_string.borrow_args(1)
  args.set_string(0, symbolic_name)
  let value = m_key_event__key_code_from_string.invoke_static_i32(args)
  args.drop_locals()
  m_key_event__key_code_from_string.release_args()
  value
}

///|
let m_key_event__key_code_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"keyCodeToString", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns a string that represents the symbolic name of the specified keycode such as "KEYCODE_A", "KEYCODE_DPAD_UP", or an equivalent numeric constant such as "1001" if unknown.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#keyCodeToString(int)>
pub fn KeyEvent::key_code_to_string(key_code : Int32) -> String? {
  let value = m_key_event__key_code_to_string.invoke_static_string_i32(key_code)
  value
}

///|
let m_key_event__max_key_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getMaxKeyCode", b"()I", true,
)

///|
/// Returns the maximum keycode.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getMaxKeyCode()>
pub fn KeyEvent::max_key_code() -> Int32 {
  let value = m_key_event__max_key_code.invoke_static_i32_0()
  value
}

///|
let m_key_event__meta_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getMetaState", b"()I", false,
)

///|
/// Returns the state of the meta keys.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getMetaState()>
pub fn KeyEvent::meta_state(self : KeyEvent) -> Int32 {
  let value = m_key_event__meta_state.invoke_i32_0(self.0)
  value
}

///|
let m_key_event__meta_state_has_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"metaStateHasModifiers", b"(II)Z", true,
)

///|
/// Returns true if only the specified modifier keys are pressed according to the specified meta state.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#metaStateHasModifiers(int,%20int)>
pub fn KeyEvent::meta_state_has_modifiers(
  meta_state : Int32,
  modifiers : Int32,
) -> Bool {
  let args = m_key_event__meta_state_has_modifiers.borrow_args(2)
  args.set_i32(0, meta_state)
  args.set_i32(1, modifiers)
  let value = m_key_event__meta_state_has_modifiers.invoke_static_bool(args)
  m_key_event__meta_state_has_modifiers.release_args()
  value
}

///|
let m_key_event__meta_state_has_no_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"metaStateHasNoModifiers", b"(I)Z", true,
)

///|
/// Returns true if no modifiers keys are pressed according to the specified meta state.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#metaStateHasNoModifiers(int)>
pub fn KeyEvent::meta_state_has_no_modifiers(meta_state : Int32) -> Bool {
  let args = m_key_event__meta_state_has_no_modifiers.borrow_args(1)
  args.set_i32(0, meta_state)
  let value = m_key_event__meta_state_has_no_modifiers.invoke_static_bool(args)
  m_key_event__meta_state_has_no_modifiers.release_args()
  value
}

///|
let m_key_event__modifier_meta_state_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getModifierMetaStateMask", b"()I", true,
)

///|
/// Gets a mask that includes all valid modifier key meta state bits.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getModifierMetaStateMask()>
pub fn KeyEvent::modifier_meta_state_mask() -> Int32 {
  let value = m_key_event__modifier_meta_state_mask.invoke_static_i32_0()
  value
}

///|
let m_key_event__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getModifiers", b"()I", false,
)

///|
/// Returns the state of the modifier keys.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getModifiers()>
pub fn KeyEvent::modifiers(self : KeyEvent) -> Int32 {
  let value = m_key_event__modifiers.invoke_i32_0(self.0)
  value
}

///|
let m_key_event__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"<init>", b"(II)V", false,
)

///|
/// Create a new key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KeyEvent(int,%20int)>
pub fn KeyEvent::new(action : Int32, code : Int32) -> KeyEvent {
  let args = m_key_event__new.borrow_args(2)
  args.set_i32(0, action)
  args.set_i32(1, code)
  let made = m_key_event__new.invoke_new(args)
  m_key_event__new.release_args()
  match made {
    Some(obj) => KeyEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_event__new_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"<init>", b"(Landroid/view/KeyEvent;)V", false,
)

///|
/// Make an exact copy of an existing key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KeyEvent(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] KeyEvent::new_key_event(orig_event : T) -> KeyEvent {
  let made = m_key_event__new_key_event.invoke_new_obj(
    orig_event.as_key_event().as_jobject(),
  )
  match made {
    Some(obj) => KeyEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_event__new_key_event_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"<init>", b"(Landroid/view/KeyEvent;JI)V", false,
)

///|
/// Copy an existing key event, modifying its time and repeat count.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KeyEvent(android.view.KeyEvent,%20long,%20int)>
pub fn[T : IsKeyEvent] KeyEvent::new_key_event_long_int(
  orig_event : T,
  event_time : Int64,
  new_repeat : Int32,
) -> KeyEvent {
  let args = m_key_event__new_key_event_long_int.borrow_args(3)
  let held0 = orig_event.as_key_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, event_time)
  args.set_i32(2, new_repeat)
  let made = m_key_event__new_key_event_long_int.invoke_new(args)
  m_key_event__new_key_event_long_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => KeyEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_event__new_long_long_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"<init>", b"(JJIII)V", false,
)

///|
/// Create a new key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KeyEvent(long,%20long,%20int,%20int,%20int)>
pub fn KeyEvent::new_long_long_int_int_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  code : Int32,
  repeat : Int32,
) -> KeyEvent {
  let args = m_key_event__new_long_long_int_int_int.borrow_args(5)
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_i32(3, code)
  args.set_i32(4, repeat)
  let made = m_key_event__new_long_long_int_int_int.invoke_new(args)
  m_key_event__new_long_long_int_int_int.release_args()
  match made {
    Some(obj) => KeyEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_event__new_long_long_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"<init>", b"(JJIIII)V", false,
)

///|
/// Create a new key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KeyEvent(long,%20long,%20int,%20int,%20int,%20int)>
pub fn KeyEvent::new_long_long_int_int_int_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  code : Int32,
  repeat : Int32,
  meta_state : Int32,
) -> KeyEvent {
  let args = m_key_event__new_long_long_int_int_int_int.borrow_args(6)
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_i32(3, code)
  args.set_i32(4, repeat)
  args.set_i32(5, meta_state)
  let made = m_key_event__new_long_long_int_int_int_int.invoke_new(args)
  m_key_event__new_long_long_int_int_int_int.release_args()
  match made {
    Some(obj) => KeyEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_event__new_long_long_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"<init>", b"(JJIIIIII)V", false,
)

///|
/// Create a new key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KeyEvent(long,%20long,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn KeyEvent::new_long_long_int_int_int_int_int_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  code : Int32,
  repeat : Int32,
  meta_state : Int32,
  device_id : Int32,
  scancode : Int32,
) -> KeyEvent {
  let args = m_key_event__new_long_long_int_int_int_int_int_int.borrow_args(8)
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_i32(3, code)
  args.set_i32(4, repeat)
  args.set_i32(5, meta_state)
  args.set_i32(6, device_id)
  args.set_i32(7, scancode)
  let made = m_key_event__new_long_long_int_int_int_int_int_int.invoke_new(args)
  m_key_event__new_long_long_int_int_int_int_int_int.release_args()
  match made {
    Some(obj) => KeyEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_event__new_long_long_int_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"<init>", b"(JJIIIIIII)V", false,
)

///|
/// Create a new key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KeyEvent(long,%20long,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn KeyEvent::new_long_long_int_int_int_int_int_int_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  code : Int32,
  repeat : Int32,
  meta_state : Int32,
  device_id : Int32,
  scancode : Int32,
  flags : Int32,
) -> KeyEvent {
  let args = m_key_event__new_long_long_int_int_int_int_int_int_int.borrow_args(
    9,
  )
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_i32(3, code)
  args.set_i32(4, repeat)
  args.set_i32(5, meta_state)
  args.set_i32(6, device_id)
  args.set_i32(7, scancode)
  args.set_i32(8, flags)
  let made = m_key_event__new_long_long_int_int_int_int_int_int_int.invoke_new(
    args,
  )
  m_key_event__new_long_long_int_int_int_int_int_int_int.release_args()
  match made {
    Some(obj) => KeyEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_event__new_long_long_int_int_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"<init>", b"(JJIIIIIIII)V", false,
)

///|
/// Create a new key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KeyEvent(long,%20long,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn KeyEvent::new_long_long_int_int_int_int_int_int_int_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  code : Int32,
  repeat : Int32,
  meta_state : Int32,
  device_id : Int32,
  scancode : Int32,
  flags : Int32,
  source : Int32,
) -> KeyEvent {
  let args = m_key_event__new_long_long_int_int_int_int_int_int_int_int.borrow_args(
    10,
  )
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_i32(3, code)
  args.set_i32(4, repeat)
  args.set_i32(5, meta_state)
  args.set_i32(6, device_id)
  args.set_i32(7, scancode)
  args.set_i32(8, flags)
  args.set_i32(9, source)
  let made = m_key_event__new_long_long_int_int_int_int_int_int_int_int.invoke_new(
    args,
  )
  m_key_event__new_long_long_int_int_int_int_int_int_int_int.release_args()
  match made {
    Some(obj) => KeyEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_event__new_long_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"<init>", b"(JLjava/lang/String;II)V", false,
)

///|
/// Create a new key event for a string of characters.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#KeyEvent(long,%20java.lang.String,%20int,%20int)>
pub fn KeyEvent::new_long_string_int_int(
  time : Int64,
  characters : String,
  device_id : Int32,
  flags : Int32,
) -> KeyEvent {
  let args = m_key_event__new_long_string_int_int.borrow_args(4)
  args.set_i64(0, time)
  args.set_string(1, characters)
  args.set_i32(2, device_id)
  args.set_i32(3, flags)
  let made = m_key_event__new_long_string_int_int.invoke_new(args)
  args.drop_locals()
  m_key_event__new_long_string_int_int.release_args()
  match made {
    Some(obj) => KeyEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_event__normalize_meta_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"normalizeMetaState", b"(I)I", true,
)

///|
/// Normalizes the specified meta state.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#normalizeMetaState(int)>
pub fn KeyEvent::normalize_meta_state(meta_state : Int32) -> Int32 {
  let args = m_key_event__normalize_meta_state.borrow_args(1)
  args.set_i32(0, meta_state)
  let value = m_key_event__normalize_meta_state.invoke_static_i32(args)
  m_key_event__normalize_meta_state.release_args()
  value
}

///|
let m_key_event__number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getNumber", b"()C", false,
)

///|
/// Gets the number or symbol associated with the key.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getNumber()>
pub fn KeyEvent::number(self : KeyEvent) -> UInt16 {
  let value = m_key_event__number.invoke_char_0(self.0)
  value
}

///|
let m_key_event__repeat_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getRepeatCount", b"()I", false,
)

///|
/// Retrieve the repeat count of the event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getRepeatCount()>
pub fn KeyEvent::repeat_count(self : KeyEvent) -> Int32 {
  let value = m_key_event__repeat_count.invoke_i32_0(self.0)
  value
}

///|
let m_key_event__scan_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getScanCode", b"()I", false,
)

///|
/// Retrieve the hardware key id of this key event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getScanCode()>
pub fn KeyEvent::scan_code(self : KeyEvent) -> Int32 {
  let value = m_key_event__scan_code.invoke_i32_0(self.0)
  value
}

///|
let m_key_event__set_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"setSource", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#setSource(int)>
pub fn KeyEvent::set_source(self : KeyEvent, source : Int32) -> Unit {
  m_key_event__set_source.invoke_void_i32(self.0, source)
}

///|
let m_key_event__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getSource", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getSource()>
pub fn KeyEvent::source(self : KeyEvent) -> Int32 {
  let value = m_key_event__source.invoke_i32_0(self.0)
  value
}

///|
let m_key_event__start_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"startTracking", b"()V", false,
)

///|
/// Call this during `Callback#onKeyDown` to have the system track the key through its final up (possibly including a long press).
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#startTracking()>
pub fn KeyEvent::start_tracking(self : KeyEvent) -> Unit {
  m_key_event__start_tracking.invoke_void_0(self.0)
}

///|
let m_key_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#toString()>
pub fn KeyEvent::to_string_(self : KeyEvent) -> String? {
  let value = m_key_event__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_key_event__unicode_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"getUnicodeChar", b"()I", false,
)

///|
/// Gets the Unicode character generated by the specified key and meta key state combination.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#getUnicodeChar()>
pub fn KeyEvent::unicode_char(self : KeyEvent) -> Int32 {
  let value = m_key_event__unicode_char.invoke_i32_0(self.0)
  value
}

///|
let m_key_event__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] KeyEvent::write_to_parcel(
  self : KeyEvent,
  out : T,
  flags : Int32,
) -> Unit {
  m_key_event__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyEvent::cast(obj : T) -> KeyEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the device that this event came from.
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#getDevice()>
pub fn KeyEvent::device(self : KeyEvent) -> InputDevice? {
  self.as_input_event().device()
}

///|
/// Determines whether the event is from the given source.
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#isFromSource(int)>
pub fn KeyEvent::is_from_source(self : KeyEvent, source : Int32) -> Bool {
  self.as_input_event().is_from_source(source)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#describeContents()>
pub fn KeyEvent::describe_contents(self : KeyEvent) -> Int32 {
  self.as_input_event().describe_contents()
}
