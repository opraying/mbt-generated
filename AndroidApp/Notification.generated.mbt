///|
/// A class that represents how a persistent notification is to be presented to the user using the `android.app.NotificationManager`.
/// Docs: <https://developer.android.com/reference/android/app/Notification>
/// java: android.app.Notification
pub struct Notification(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification with fn from_jobject(obj) {
  Notification(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification with fn static_class_name() {
  Some(b"android/app/Notification")
}

///|
pub impl Eq for Notification with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification with Eq::{equal, not_equal}

///|
pub extend Notification with Hash::{hash_combine, hash}

///|
pub extend Notification with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification with fn to_repr(self) {
  @debug.Repr::opaque_("Notification", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Notification with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification {
  fn as_notification(Self) -> Notification
}

///|
pub impl IsNotification for Notification with fn as_notification(self) {
  self
}

///|
pub extend Notification with IsNotification::{as_notification}

///|
pub impl @AndroidOs.IsParcelable for Notification with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Notification with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Notification with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification with @JavaLang.IsObject::{as_object}

///|
let f_notification__audio_attributes_default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"AUDIO_ATTRIBUTES_DEFAULT", b"Landroid/media/AudioAttributes;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#AUDIO_ATTRIBUTES_DEFAULT>
pub fn Notification::get_audio_attributes_default() -> @AndroidMedia.AudioAttributes? {
  match f_notification__audio_attributes_default.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidMedia.AudioAttributes::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#BADGE_ICON_LARGE>
pub const Notification_BADGE_ICON_LARGE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#BADGE_ICON_NONE>
pub const Notification_BADGE_ICON_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#BADGE_ICON_SMALL>
pub const Notification_BADGE_ICON_SMALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_ALARM>
pub const Notification_CATEGORY_ALARM : String = "alarm"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_CALL>
pub const Notification_CATEGORY_CALL : String = "call"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_EMAIL>
pub const Notification_CATEGORY_EMAIL : String = "email"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_ERROR>
pub const Notification_CATEGORY_ERROR : String = "err"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_EVENT>
pub const Notification_CATEGORY_EVENT : String = "event"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_LOCATION_SHARING>
pub const Notification_CATEGORY_LOCATION_SHARING : String = "location_sharing"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_MESSAGE>
pub const Notification_CATEGORY_MESSAGE : String = "msg"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_MISSED_CALL>
pub const Notification_CATEGORY_MISSED_CALL : String = "missed_call"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_NAVIGATION>
pub const Notification_CATEGORY_NAVIGATION : String = "navigation"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_PROGRESS>
pub const Notification_CATEGORY_PROGRESS : String = "progress"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_PROMO>
pub const Notification_CATEGORY_PROMO : String = "promo"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_RECOMMENDATION>
pub const Notification_CATEGORY_RECOMMENDATION : String = "recommendation"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_REMINDER>
pub const Notification_CATEGORY_REMINDER : String = "reminder"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_SERVICE>
pub const Notification_CATEGORY_SERVICE : String = "service"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_SOCIAL>
pub const Notification_CATEGORY_SOCIAL : String = "social"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_STATUS>
pub const Notification_CATEGORY_STATUS : String = "status"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_STOPWATCH>
pub const Notification_CATEGORY_STOPWATCH : String = "stopwatch"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_SYSTEM>
pub const Notification_CATEGORY_SYSTEM : String = "sys"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_TRANSPORT>
pub const Notification_CATEGORY_TRANSPORT : String = "transport"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_VOICEMAIL>
pub const Notification_CATEGORY_VOICEMAIL : String = "voicemail"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#CATEGORY_WORKOUT>
pub const Notification_CATEGORY_WORKOUT : String = "workout"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#COLOR_DEFAULT>
pub const Notification_COLOR_DEFAULT : Int32 = 0

///|
let f_notification__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/Notification;>;
/// Docs: <https://developer.android.com/reference/android/app/Notification#CREATOR>
pub fn Notification::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_notification__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#DEFAULT_ALL>
pub const Notification_DEFAULT_ALL : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#DEFAULT_LIGHTS>
pub const Notification_DEFAULT_LIGHTS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#DEFAULT_SOUND>
pub const Notification_DEFAULT_SOUND : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#DEFAULT_VIBRATE>
pub const Notification_DEFAULT_VIBRATE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_ANSWER_COLOR>
pub const Notification_EXTRA_ANSWER_COLOR : String = "android.answerColor"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_ANSWER_INTENT>
pub const Notification_EXTRA_ANSWER_INTENT : String = "android.answerIntent"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_AUDIO_CONTENTS_URI>
pub const Notification_EXTRA_AUDIO_CONTENTS_URI : String = "android.audioContents"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_BACKGROUND_IMAGE_URI>
pub const Notification_EXTRA_BACKGROUND_IMAGE_URI : String = "android.backgroundImageUri"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_BIG_TEXT>
pub const Notification_EXTRA_BIG_TEXT : String = "android.bigText"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_CALL_IS_VIDEO>
pub const Notification_EXTRA_CALL_IS_VIDEO : String = "android.callIsVideo"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_CALL_PERSON>
pub const Notification_EXTRA_CALL_PERSON : String = "android.callPerson"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_CALL_TYPE>
pub const Notification_EXTRA_CALL_TYPE : String = "android.callType"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_CHANNEL_GROUP_ID>
pub const Notification_EXTRA_CHANNEL_GROUP_ID : String = "android.intent.extra.CHANNEL_GROUP_ID"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_CHANNEL_ID>
pub const Notification_EXTRA_CHANNEL_ID : String = "android.intent.extra.CHANNEL_ID"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_CHRONOMETER_COUNT_DOWN>
pub const Notification_EXTRA_CHRONOMETER_COUNT_DOWN : String = "android.chronometerCountDown"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_COLORIZED>
pub const Notification_EXTRA_COLORIZED : String = "android.colorized"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_COMPACT_ACTIONS>
pub const Notification_EXTRA_COMPACT_ACTIONS : String = "android.compactActions"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_CONVERSATION_TITLE>
pub const Notification_EXTRA_CONVERSATION_TITLE : String = "android.conversationTitle"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_DECLINE_COLOR>
pub const Notification_EXTRA_DECLINE_COLOR : String = "android.declineColor"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_DECLINE_INTENT>
pub const Notification_EXTRA_DECLINE_INTENT : String = "android.declineIntent"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_HANG_UP_INTENT>
pub const Notification_EXTRA_HANG_UP_INTENT : String = "android.hangUpIntent"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_HISTORIC_MESSAGES>
pub const Notification_EXTRA_HISTORIC_MESSAGES : String = "android.messages.historic"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_INFO_TEXT>
pub const Notification_EXTRA_INFO_TEXT : String = "android.infoText"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_IS_GROUP_CONVERSATION>
pub const Notification_EXTRA_IS_GROUP_CONVERSATION : String = "android.isGroupConversation"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_LARGE_ICON>
pub const Notification_EXTRA_LARGE_ICON : String = "android.largeIcon"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_LARGE_ICON_BIG>
pub const Notification_EXTRA_LARGE_ICON_BIG : String = "android.largeIcon.big"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_MEDIA_SESSION>
pub const Notification_EXTRA_MEDIA_SESSION : String = "android.mediaSession"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_MESSAGES>
pub const Notification_EXTRA_MESSAGES : String = "android.messages"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_MESSAGING_PERSON>
pub const Notification_EXTRA_MESSAGING_PERSON : String = "android.messagingUser"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_NOTIFICATION_ID>
pub const Notification_EXTRA_NOTIFICATION_ID : String = "android.intent.extra.NOTIFICATION_ID"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_NOTIFICATION_TAG>
pub const Notification_EXTRA_NOTIFICATION_TAG : String = "android.intent.extra.NOTIFICATION_TAG"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_PEOPLE>
pub const Notification_EXTRA_PEOPLE : String = "android.people"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_PEOPLE_LIST>
pub const Notification_EXTRA_PEOPLE_LIST : String = "android.people.list"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_PICTURE>
pub const Notification_EXTRA_PICTURE : String = "android.picture"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_PICTURE_CONTENT_DESCRIPTION>
pub const Notification_EXTRA_PICTURE_CONTENT_DESCRIPTION : String = "android.pictureContentDescription"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_PICTURE_ICON>
pub const Notification_EXTRA_PICTURE_ICON : String = "android.pictureIcon"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_PROGRESS>
pub const Notification_EXTRA_PROGRESS : String = "android.progress"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_PROGRESS_INDETERMINATE>
pub const Notification_EXTRA_PROGRESS_INDETERMINATE : String = "android.progressIndeterminate"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_PROGRESS_MAX>
pub const Notification_EXTRA_PROGRESS_MAX : String = "android.progressMax"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_REMOTE_INPUT_DRAFT>
pub const Notification_EXTRA_REMOTE_INPUT_DRAFT : String = "android.remoteInputDraft"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_REMOTE_INPUT_HISTORY>
pub const Notification_EXTRA_REMOTE_INPUT_HISTORY : String = "android.remoteInputHistory"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_SELF_DISPLAY_NAME>
pub const Notification_EXTRA_SELF_DISPLAY_NAME : String = "android.selfDisplayName"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_SHOW_BIG_PICTURE_WHEN_COLLAPSED>
pub const Notification_EXTRA_SHOW_BIG_PICTURE_WHEN_COLLAPSED : String = "android.showBigPictureWhenCollapsed"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_SHOW_CHRONOMETER>
pub const Notification_EXTRA_SHOW_CHRONOMETER : String = "android.showChronometer"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_SHOW_WHEN>
pub const Notification_EXTRA_SHOW_WHEN : String = "android.showWhen"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_SMALL_ICON>
pub const Notification_EXTRA_SMALL_ICON : String = "android.icon"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_SUB_TEXT>
pub const Notification_EXTRA_SUB_TEXT : String = "android.subText"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_SUMMARY_TEXT>
pub const Notification_EXTRA_SUMMARY_TEXT : String = "android.summaryText"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_TEMPLATE>
pub const Notification_EXTRA_TEMPLATE : String = "android.template"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_TEXT>
pub const Notification_EXTRA_TEXT : String = "android.text"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_TEXT_LINES>
pub const Notification_EXTRA_TEXT_LINES : String = "android.textLines"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_TITLE>
pub const Notification_EXTRA_TITLE : String = "android.title"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_TITLE_BIG>
pub const Notification_EXTRA_TITLE_BIG : String = "android.title.big"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_VERIFICATION_ICON>
pub const Notification_EXTRA_VERIFICATION_ICON : String = "android.verificationIcon"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#EXTRA_VERIFICATION_TEXT>
pub const Notification_EXTRA_VERIFICATION_TEXT : String = "android.verificationText"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_AUTO_CANCEL>
pub const Notification_FLAG_AUTO_CANCEL : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_BUBBLE>
pub const Notification_FLAG_BUBBLE : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_FOREGROUND_SERVICE>
pub const Notification_FLAG_FOREGROUND_SERVICE : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_GROUP_SUMMARY>
pub const Notification_FLAG_GROUP_SUMMARY : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_HIGH_PRIORITY>
pub const Notification_FLAG_HIGH_PRIORITY : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_INSISTENT>
pub const Notification_FLAG_INSISTENT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_LOCAL_ONLY>
pub const Notification_FLAG_LOCAL_ONLY : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_NO_CLEAR>
pub const Notification_FLAG_NO_CLEAR : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_ONGOING_EVENT>
pub const Notification_FLAG_ONGOING_EVENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_ONLY_ALERT_ONCE>
pub const Notification_FLAG_ONLY_ALERT_ONCE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FLAG_SHOW_LIGHTS>
pub const Notification_FLAG_SHOW_LIGHTS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FOREGROUND_SERVICE_DEFAULT>
pub const Notification_FOREGROUND_SERVICE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FOREGROUND_SERVICE_DEFERRED>
pub const Notification_FOREGROUND_SERVICE_DEFERRED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#FOREGROUND_SERVICE_IMMEDIATE>
pub const Notification_FOREGROUND_SERVICE_IMMEDIATE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#GROUP_ALERT_ALL>
pub const Notification_GROUP_ALERT_ALL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#GROUP_ALERT_CHILDREN>
pub const Notification_GROUP_ALERT_CHILDREN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#GROUP_ALERT_SUMMARY>
pub const Notification_GROUP_ALERT_SUMMARY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#INTENT_CATEGORY_NOTIFICATION_PREFERENCES>
pub const Notification_INTENT_CATEGORY_NOTIFICATION_PREFERENCES : String = "android.intent.category.NOTIFICATION_PREFERENCES"

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#PRIORITY_DEFAULT>
pub const Notification_PRIORITY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#PRIORITY_HIGH>
pub const Notification_PRIORITY_HIGH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#PRIORITY_LOW>
pub const Notification_PRIORITY_LOW : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#PRIORITY_MAX>
pub const Notification_PRIORITY_MAX : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#PRIORITY_MIN>
pub const Notification_PRIORITY_MIN : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#STREAM_DEFAULT>
pub const Notification_STREAM_DEFAULT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#VISIBILITY_PRIVATE>
pub const Notification_VISIBILITY_PRIVATE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#VISIBILITY_PUBLIC>
pub const Notification_VISIBILITY_PUBLIC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#VISIBILITY_SECRET>
pub const Notification_VISIBILITY_SECRET : Int32 = -1

///|
let f_notification__actions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"actions", b"[Landroid/app/Notification$Action;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#actions>
pub fn Notification::get_actions(
  self : Notification,
) -> @JniRuntime.JObjectArray[Notification_Action]? {
  match f_notification__actions.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn Notification::set_actions(
  self : Notification,
  value : @JniRuntime.JObjectArray[Notification_Action],
) -> Unit {
  f_notification__actions.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__audio_attributes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"audioAttributes", b"Landroid/media/AudioAttributes;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#audioAttributes>
pub fn Notification::get_audio_attributes(
  self : Notification,
) -> @AndroidMedia.AudioAttributes? {
  match f_notification__audio_attributes.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidMedia.AudioAttributes::from_jobject(obj))
  }
}

///|
pub fn Notification::set_audio_attributes(
  self : Notification,
  value : @AndroidMedia.AudioAttributes,
) -> Unit {
  f_notification__audio_attributes.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__audio_stream_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"audioStreamType", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#audioStreamType>
pub fn Notification::get_audio_stream_type(self : Notification) -> Int32 {
  f_notification__audio_stream_type.get_i32(self.0)
}

///|
pub fn Notification::set_audio_stream_type(
  self : Notification,
  value : Int32,
) -> Unit {
  f_notification__audio_stream_type.set_i32(self.0, value)
}

///|
let f_notification__big_content_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"bigContentView", b"Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#bigContentView>
pub fn Notification::get_big_content_view(
  self : Notification,
) -> @AndroidWidget.RemoteViews? {
  match f_notification__big_content_view.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
pub fn Notification::set_big_content_view(
  self : Notification,
  value : @AndroidWidget.RemoteViews,
) -> Unit {
  f_notification__big_content_view.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__category : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"category", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#category>
pub fn Notification::get_category(self : Notification) -> String? {
  match f_notification__category.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn Notification::set_category(self : Notification, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_notification__category.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_notification__color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"color", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#color>
pub fn Notification::get_color(self : Notification) -> Int32 {
  f_notification__color.get_i32(self.0)
}

///|
pub fn Notification::set_color(self : Notification, value : Int32) -> Unit {
  f_notification__color.set_i32(self.0, value)
}

///|
let f_notification__content_intent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"contentIntent", b"Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#contentIntent>
pub fn Notification::get_content_intent(self : Notification) -> PendingIntent? {
  match f_notification__content_intent.get_obj(self.0) {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
pub fn Notification::set_content_intent(
  self : Notification,
  value : PendingIntent,
) -> Unit {
  f_notification__content_intent.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__content_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"contentView", b"Landroid/widget/RemoteViews;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#contentView>
pub fn Notification::get_content_view(
  self : Notification,
) -> @AndroidWidget.RemoteViews? {
  match f_notification__content_view.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
pub fn Notification::set_content_view(
  self : Notification,
  value : @AndroidWidget.RemoteViews,
) -> Unit {
  f_notification__content_view.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__defaults : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"defaults", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#defaults>
pub fn Notification::get_defaults(self : Notification) -> Int32 {
  f_notification__defaults.get_i32(self.0)
}

///|
pub fn Notification::set_defaults(self : Notification, value : Int32) -> Unit {
  f_notification__defaults.set_i32(self.0, value)
}

///|
let f_notification__delete_intent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"deleteIntent", b"Landroid/app/PendingIntent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#deleteIntent>
pub fn Notification::get_delete_intent(self : Notification) -> PendingIntent? {
  match f_notification__delete_intent.get_obj(self.0) {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
pub fn Notification::set_delete_intent(
  self : Notification,
  value : PendingIntent,
) -> Unit {
  f_notification__delete_intent.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__extras : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"extras", b"Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#extras>
pub fn Notification::get_extras(self : Notification) -> @AndroidOs.Bundle? {
  match f_notification__extras.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn Notification::set_extras(
  self : Notification,
  value : @AndroidOs.Bundle,
) -> Unit {
  f_notification__extras.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#flags>
pub fn Notification::get_flags(self : Notification) -> Int32 {
  f_notification__flags.get_i32(self.0)
}

///|
pub fn Notification::set_flags(self : Notification, value : Int32) -> Unit {
  f_notification__flags.set_i32(self.0, value)
}

///|
let f_notification__full_screen_intent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"fullScreenIntent", b"Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#fullScreenIntent>
pub fn Notification::get_full_screen_intent(
  self : Notification,
) -> PendingIntent? {
  match f_notification__full_screen_intent.get_obj(self.0) {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
pub fn Notification::set_full_screen_intent(
  self : Notification,
  value : PendingIntent,
) -> Unit {
  f_notification__full_screen_intent.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__heads_up_content_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"headsUpContentView", b"Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#headsUpContentView>
pub fn Notification::get_heads_up_content_view(
  self : Notification,
) -> @AndroidWidget.RemoteViews? {
  match f_notification__heads_up_content_view.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
pub fn Notification::set_heads_up_content_view(
  self : Notification,
  value : @AndroidWidget.RemoteViews,
) -> Unit {
  f_notification__heads_up_content_view.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_notification__icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"icon", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#icon>
pub fn Notification::get_icon(self : Notification) -> Int32 {
  f_notification__icon.get_i32(self.0)
}

///|
pub fn Notification::set_icon(self : Notification, value : Int32) -> Unit {
  f_notification__icon.set_i32(self.0, value)
}

///|
let f_notification__icon_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"iconLevel", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#iconLevel>
pub fn Notification::get_icon_level(self : Notification) -> Int32 {
  f_notification__icon_level.get_i32(self.0)
}

///|
pub fn Notification::set_icon_level(self : Notification, value : Int32) -> Unit {
  f_notification__icon_level.set_i32(self.0, value)
}

///|
let f_notification__large_icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"largeIcon", b"Landroid/graphics/Bitmap;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#largeIcon>
pub fn Notification::get_large_icon(
  self : Notification,
) -> @AndroidGraphics.Bitmap? {
  match f_notification__large_icon.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn Notification::set_large_icon(
  self : Notification,
  value : @AndroidGraphics.Bitmap,
) -> Unit {
  f_notification__large_icon.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__led_argb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"ledARGB", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#ledARGB>
pub fn Notification::get_led_argb(self : Notification) -> Int32 {
  f_notification__led_argb.get_i32(self.0)
}

///|
pub fn Notification::set_led_argb(self : Notification, value : Int32) -> Unit {
  f_notification__led_argb.set_i32(self.0, value)
}

///|
let f_notification__led_off_ms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"ledOffMS", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#ledOffMS>
pub fn Notification::get_led_off_ms(self : Notification) -> Int32 {
  f_notification__led_off_ms.get_i32(self.0)
}

///|
pub fn Notification::set_led_off_ms(self : Notification, value : Int32) -> Unit {
  f_notification__led_off_ms.set_i32(self.0, value)
}

///|
let f_notification__led_on_ms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"ledOnMS", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#ledOnMS>
pub fn Notification::get_led_on_ms(self : Notification) -> Int32 {
  f_notification__led_on_ms.get_i32(self.0)
}

///|
pub fn Notification::set_led_on_ms(self : Notification, value : Int32) -> Unit {
  f_notification__led_on_ms.set_i32(self.0, value)
}

///|
let f_notification__number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"number", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#number>
pub fn Notification::get_number(self : Notification) -> Int32 {
  f_notification__number.get_i32(self.0)
}

///|
pub fn Notification::set_number(self : Notification, value : Int32) -> Unit {
  f_notification__number.set_i32(self.0, value)
}

///|
let f_notification__priority : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"priority", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#priority>
pub fn Notification::get_priority(self : Notification) -> Int32 {
  f_notification__priority.get_i32(self.0)
}

///|
pub fn Notification::set_priority(self : Notification, value : Int32) -> Unit {
  f_notification__priority.set_i32(self.0, value)
}

///|
let f_notification__public_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"publicVersion", b"Landroid/app/Notification;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#publicVersion>
pub fn Notification::get_public_version(self : Notification) -> Notification? {
  match f_notification__public_version.get_obj(self.0) {
    None => None
    Some(obj) => Some(Notification::from_jobject(obj))
  }
}

///|
pub fn Notification::set_public_version(
  self : Notification,
  value : Notification,
) -> Unit {
  f_notification__public_version.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__sound : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"sound", b"Landroid/net/Uri;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#sound>
pub fn Notification::get_sound(self : Notification) -> @AndroidNet.Uri? {
  match f_notification__sound.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn Notification::set_sound(
  self : Notification,
  value : @AndroidNet.Uri,
) -> Unit {
  f_notification__sound.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__ticker_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"tickerText", b"Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#tickerText>
pub fn Notification::get_ticker_text(
  self : Notification,
) -> @JavaLang.CharSequence? {
  match f_notification__ticker_text.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn Notification::set_ticker_text(
  self : Notification,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_notification__ticker_text.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_notification__ticker_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"tickerView", b"Landroid/widget/RemoteViews;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#tickerView>
pub fn Notification::get_ticker_view(
  self : Notification,
) -> @AndroidWidget.RemoteViews? {
  match f_notification__ticker_view.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
pub fn Notification::set_ticker_view(
  self : Notification,
  value : @AndroidWidget.RemoteViews,
) -> Unit {
  f_notification__ticker_view.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__vibrate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"vibrate", b"[J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#vibrate>
pub fn Notification::get_vibrate(
  self : Notification,
) -> @JniRuntime.JLongArray? {
  match f_notification__vibrate.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

///|
pub fn Notification::set_vibrate(
  self : Notification,
  value : @JniRuntime.JLongArray,
) -> Unit {
  f_notification__vibrate.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_notification__visibility : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"visibility", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#visibility>
pub fn Notification::get_visibility(self : Notification) -> Int32 {
  f_notification__visibility.get_i32(self.0)
}

///|
pub fn Notification::set_visibility(self : Notification, value : Int32) -> Unit {
  f_notification__visibility.set_i32(self.0, value)
}

///|
let f_notification__when : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification", b"when", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#when>
pub fn Notification::get_when(self : Notification) -> Int64 {
  f_notification__when.get_i64(self.0)
}

///|
pub fn Notification::set_when(self : Notification, value : Int64) -> Unit {
  f_notification__when.set_i64(self.0, value)
}

///|
let m_notification__allow_system_generated_contextual_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getAllowSystemGeneratedContextualActions", b"()Z",
  false,
)

///|
/// Returns whether the platform is allowed (by the app developer) to generate contextual actions for this notification.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification#getAllowSystemGeneratedContextualActions()>
pub fn Notification::allow_system_generated_contextual_actions(
  self : Notification,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification__allow_system_generated_contextual_actions.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Notification::allow_system_generated_contextual_actions_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification__badge_icon_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getBadgeIconType", b"()I", false,
)

///|
/// Returns what icon should be shown for this notification if it is being displayed in a Launcher that supports badging.
/// Docs: <https://developer.android.com/reference/android/app/Notification#getBadgeIconType()>
pub fn Notification::badge_icon_type(self : Notification) -> Int32 {
  let value = m_notification__badge_icon_type.invoke_i32_0(self.0)
  value
}

///|
let m_notification__bubble_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getBubbleMetadata", b"()Landroid/app/Notification$BubbleMetadata;",
  false,
)

///|
/// Returns the bubble metadata that will be used to display app content in a floating window over the existing foreground activity.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification#getBubbleMetadata()>
pub fn Notification::bubble_metadata(
  self : Notification,
) -> Notification_BubbleMetadata? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification__bubble_metadata.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Notification_BubbleMetadata::from_jobject(obj))
  }
}

///|
pub fn Notification::bubble_metadata_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification__channel_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getChannelId", b"()Ljava/lang/String;", false,
)

///|
/// Returns the id of the channel this notification posts to.
/// Docs: <https://developer.android.com/reference/android/app/Notification#getChannelId()>
pub fn Notification::channel_id(self : Notification) -> String? {
  let value = m_notification__channel_id.invoke_string_0(self.0)
  value
}

///|
let m_notification__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"clone", b"()Landroid/app/Notification;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#clone()>
pub fn Notification::clone(self : Notification) -> Notification? {
  let value = m_notification__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Notification::from_jobject(obj))
  }
}

///|
let m_notification__contextual_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getContextualActions", b"()Ljava/util/List;", false,
)

///|
/// Returns the actions that are contextual (that is, suggested because of the content of the notification) out of the actions in this notification.
/// signature: ()Ljava/util/List<Landroid/app/Notification$Action;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification#getContextualActions()>
pub fn Notification::contextual_actions(
  self : Notification,
) -> @JavaUtil.List[Notification_Action] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notification__contextual_actions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn Notification::contextual_actions_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#describeContents()>
pub fn Notification::describe_contents(self : Notification) -> Int32 {
  let value = m_notification__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_notification__find_remote_input_action_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"findRemoteInputActionPair", b"(Z)Landroid/util/Pair;",
  false,
)

///|
/// Finds and returns a remote input and its corresponding action.
/// signature: (Z)Landroid/util/Pair<Landroid/app/RemoteInput;Landroid/app/Notification$Action;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification#findRemoteInputActionPair(boolean)>
pub fn Notification::find_remote_input_action_pair(
  self : Notification,
  requires_freeform : Bool,
) -> @AndroidUtil.Pair[RemoteInput, Notification_Action]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_notification__find_remote_input_action_pair.borrow_args(1)
  args.set_bool(0, requires_freeform)
  let value = m_notification__find_remote_input_action_pair.invoke_obj(
    self.0,
    args,
  )
  m_notification__find_remote_input_action_pair.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Pair::from_jobject(obj))
  }
}

///|
pub fn Notification::find_remote_input_action_pair_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification__group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getGroup", b"()Ljava/lang/String;", false,
)

///|
/// Get the key used to group this notification into a cluster or stack with other notifications on devices which support such rendering.
/// Docs: <https://developer.android.com/reference/android/app/Notification#getGroup()>
pub fn Notification::group(self : Notification) -> String? {
  let value = m_notification__group.invoke_string_0(self.0)
  value
}

///|
let m_notification__group_alert_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getGroupAlertBehavior", b"()I", false,
)

///|
/// Returns which type of notifications in a group are responsible for audibly alerting the user.
/// Docs: <https://developer.android.com/reference/android/app/Notification#getGroupAlertBehavior()>
pub fn Notification::group_alert_behavior(self : Notification) -> Int32 {
  let value = m_notification__group_alert_behavior.invoke_i32_0(self.0)
  value
}

///|
let m_notification__has_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"hasImage", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification#hasImage()>
pub fn Notification::has_image(
  self : Notification,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification__has_image.invoke_bool_0(self.0)
  value
}

///|
pub fn Notification::has_image_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification__large_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getLargeIcon", b"()Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// The large icon shown in this notification's content view.
/// Docs: <https://developer.android.com/reference/android/app/Notification#getLargeIcon()>
pub fn Notification::large_icon(
  self : Notification,
) -> @AndroidGraphicsDrawable.Icon? {
  let value = m_notification__large_icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
let m_notification__locus_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getLocusId", b"()Landroid/content/LocusId;", false,
)

///|
/// Gets the `LocusId` associated with this notification.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification#getLocusId()>
pub fn Notification::locus_id(
  self : Notification,
) -> @AndroidContent.LocusId? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification__locus_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.LocusId::from_jobject(obj))
  }
}

///|
pub fn Notification::locus_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"<init>", b"()V", false,
)

///|
/// Constructs a Notification object with default values.
/// Docs: <https://developer.android.com/reference/android/app/Notification#Notification()>
pub fn Notification::new() -> Notification {
  let made = m_notification__new.invoke_new_0()
  match made {
    Some(obj) => Notification::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification__new_int_char_sequence_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"<init>", b"(ILjava/lang/CharSequence;J)V", false,
)

///|
/// Constructs a Notification object with the information needed to have a status bar icon without the standard expanded view.
/// Docs: <https://developer.android.com/reference/android/app/Notification#Notification(int,%20java.lang.CharSequence,%20long)>
pub fn[T : @JavaLang.ToCharSequence] Notification::new_int_char_sequence_long(
  icon : Int32,
  ticker_text : T,
  when : Int64,
) -> Notification {
  let args = m_notification__new_int_char_sequence_long.borrow_args(3)
  args.set_i32(0, icon)
  let held1 = ticker_text.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i64(2, when)
  let made = m_notification__new_int_char_sequence_long.invoke_new(args)
  m_notification__new_int_char_sequence_long.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Notification::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Unflatten the notification from a parcel.
/// Docs: <https://developer.android.com/reference/android/app/Notification#Notification(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] Notification::new_parcel(
  parcel : T,
) -> Notification {
  let made = m_notification__new_parcel.invoke_new_obj(
    parcel.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => Notification::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification__settings_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getSettingsText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the settings text provided to `Builder#setSettingsText(CharSequence)`.
/// Docs: <https://developer.android.com/reference/android/app/Notification#getSettingsText()>
pub fn Notification::settings_text(
  self : Notification,
) -> @JavaLang.CharSequence? {
  let value = m_notification__settings_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification__shortcut_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getShortcutId", b"()Ljava/lang/String;", false,
)

///|
/// Returns the `ShortcutInfo#getId() id` that this notification supersedes, if any.
/// Docs: <https://developer.android.com/reference/android/app/Notification#getShortcutId()>
pub fn Notification::shortcut_id(self : Notification) -> String? {
  let value = m_notification__shortcut_id.invoke_string_0(self.0)
  value
}

///|
let m_notification__small_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getSmallIcon", b"()Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// The small icon representing this notification in the status bar and content view.
/// Docs: <https://developer.android.com/reference/android/app/Notification#getSmallIcon()>
pub fn Notification::small_icon(
  self : Notification,
) -> @AndroidGraphicsDrawable.Icon? {
  let value = m_notification__small_icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Icon::from_jobject(obj))
  }
}

///|
let m_notification__sort_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getSortKey", b"()Ljava/lang/String;", false,
)

///|
/// Get a sort key that orders this notification among other notifications from the same package.
/// Docs: <https://developer.android.com/reference/android/app/Notification#getSortKey()>
pub fn Notification::sort_key(self : Notification) -> String? {
  let value = m_notification__sort_key.invoke_string_0(self.0)
  value
}

///|
let m_notification__timeout_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"getTimeoutAfter", b"()J", false,
)

///|
/// Returns the duration from posting after which this notification should be canceled by the system, if it's not canceled already.
/// Docs: <https://developer.android.com/reference/android/app/Notification#getTimeoutAfter()>
pub fn Notification::timeout_after(self : Notification) -> Int64 {
  let value = m_notification__timeout_after.invoke_i64_0(self.0)
  value
}

///|
let m_notification__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification#toString()>
pub fn Notification::to_string_(self : Notification) -> String? {
  let value = m_notification__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_notification__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Flatten this notification into a parcel.
/// Docs: <https://developer.android.com/reference/android/app/Notification#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Notification::write_to_parcel(
  self : Notification,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_notification__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification::cast(obj : T) -> Notification? {
  @JniRuntime.cast(obj.as_jobject())
}
