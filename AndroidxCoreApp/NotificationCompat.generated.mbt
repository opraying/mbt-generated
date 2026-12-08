///|
/// Helper for accessing features in `android.app.Notification`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat>
/// java: androidx.core.app.NotificationCompat
pub struct NotificationCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat with fn from_jobject(obj) {
  NotificationCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat")
}

///|
pub impl Eq for NotificationCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat with Eq::{equal, not_equal}

///|
pub extend NotificationCompat with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat {
  fn as_notification_compat(Self) -> NotificationCompat
}

///|
pub impl IsNotificationCompat for NotificationCompat with fn as_notification_compat(
  self,
) {
  self
}

///|
pub extend NotificationCompat with IsNotificationCompat::{
  as_notification_compat,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#BADGE_ICON_LARGE>
pub const NotificationCompat_BADGE_ICON_LARGE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#BADGE_ICON_NONE>
pub const NotificationCompat_BADGE_ICON_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#BADGE_ICON_SMALL>
pub const NotificationCompat_BADGE_ICON_SMALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_ALARM>
pub const NotificationCompat_CATEGORY_ALARM : String = "alarm"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_CALL>
pub const NotificationCompat_CATEGORY_CALL : String = "call"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_EMAIL>
pub const NotificationCompat_CATEGORY_EMAIL : String = "email"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_ERROR>
pub const NotificationCompat_CATEGORY_ERROR : String = "err"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_EVENT>
pub const NotificationCompat_CATEGORY_EVENT : String = "event"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_LOCATION_SHARING>
pub const NotificationCompat_CATEGORY_LOCATION_SHARING : String = "location_sharing"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_MESSAGE>
pub const NotificationCompat_CATEGORY_MESSAGE : String = "msg"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_MISSED_CALL>
pub const NotificationCompat_CATEGORY_MISSED_CALL : String = "missed_call"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_NAVIGATION>
pub const NotificationCompat_CATEGORY_NAVIGATION : String = "navigation"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_PROGRESS>
pub const NotificationCompat_CATEGORY_PROGRESS : String = "progress"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_PROMO>
pub const NotificationCompat_CATEGORY_PROMO : String = "promo"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_RECOMMENDATION>
pub const NotificationCompat_CATEGORY_RECOMMENDATION : String = "recommendation"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_REMINDER>
pub const NotificationCompat_CATEGORY_REMINDER : String = "reminder"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_SERVICE>
pub const NotificationCompat_CATEGORY_SERVICE : String = "service"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_SOCIAL>
pub const NotificationCompat_CATEGORY_SOCIAL : String = "social"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_STATUS>
pub const NotificationCompat_CATEGORY_STATUS : String = "status"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_STOPWATCH>
pub const NotificationCompat_CATEGORY_STOPWATCH : String = "stopwatch"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_SYSTEM>
pub const NotificationCompat_CATEGORY_SYSTEM : String = "sys"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_TRANSPORT>
pub const NotificationCompat_CATEGORY_TRANSPORT : String = "transport"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_VOICEMAIL>
pub const NotificationCompat_CATEGORY_VOICEMAIL : String = "voicemail"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#CATEGORY_WORKOUT>
pub const NotificationCompat_CATEGORY_WORKOUT : String = "workout"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#COLOR_DEFAULT>
pub const NotificationCompat_COLOR_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#DEFAULT_ALL>
pub const NotificationCompat_DEFAULT_ALL : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#DEFAULT_LIGHTS>
pub const NotificationCompat_DEFAULT_LIGHTS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#DEFAULT_SOUND>
pub const NotificationCompat_DEFAULT_SOUND : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#DEFAULT_VIBRATE>
pub const NotificationCompat_DEFAULT_VIBRATE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_ANSWER_COLOR>
pub const NotificationCompat_EXTRA_ANSWER_COLOR : String = "android.answerColor"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_ANSWER_INTENT>
pub const NotificationCompat_EXTRA_ANSWER_INTENT : String = "android.answerIntent"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_AUDIO_CONTENTS_URI>
pub const NotificationCompat_EXTRA_AUDIO_CONTENTS_URI : String = "android.audioContents"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_BACKGROUND_IMAGE_URI>
pub const NotificationCompat_EXTRA_BACKGROUND_IMAGE_URI : String = "android.backgroundImageUri"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_BIG_TEXT>
pub const NotificationCompat_EXTRA_BIG_TEXT : String = "android.bigText"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_CALL_IS_VIDEO>
pub const NotificationCompat_EXTRA_CALL_IS_VIDEO : String = "android.callIsVideo"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_CALL_PERSON>
pub const NotificationCompat_EXTRA_CALL_PERSON : String = "android.callPerson"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_CALL_PERSON_COMPAT>
pub const NotificationCompat_EXTRA_CALL_PERSON_COMPAT : String = "android.callPersonCompat"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_CALL_TYPE>
pub const NotificationCompat_EXTRA_CALL_TYPE : String = "android.callType"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_CHANNEL_GROUP_ID>
pub const NotificationCompat_EXTRA_CHANNEL_GROUP_ID : String = "android.intent.extra.CHANNEL_GROUP_ID"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_CHANNEL_ID>
pub const NotificationCompat_EXTRA_CHANNEL_ID : String = "android.intent.extra.CHANNEL_ID"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_CHRONOMETER_COUNT_DOWN>
pub const NotificationCompat_EXTRA_CHRONOMETER_COUNT_DOWN : String = "android.chronometerCountDown"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_COLORIZED>
pub const NotificationCompat_EXTRA_COLORIZED : String = "android.colorized"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_COMPACT_ACTIONS>
pub const NotificationCompat_EXTRA_COMPACT_ACTIONS : String = "android.compactActions"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_COMPAT_TEMPLATE>
pub const NotificationCompat_EXTRA_COMPAT_TEMPLATE : String = "androidx.core.app.extra.COMPAT_TEMPLATE"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_CONVERSATION_TITLE>
pub const NotificationCompat_EXTRA_CONVERSATION_TITLE : String = "android.conversationTitle"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_DECLINE_COLOR>
pub const NotificationCompat_EXTRA_DECLINE_COLOR : String = "android.declineColor"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_DECLINE_INTENT>
pub const NotificationCompat_EXTRA_DECLINE_INTENT : String = "android.declineIntent"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_HANG_UP_INTENT>
pub const NotificationCompat_EXTRA_HANG_UP_INTENT : String = "android.hangUpIntent"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_HIDDEN_CONVERSATION_TITLE>
pub const NotificationCompat_EXTRA_HIDDEN_CONVERSATION_TITLE : String = "android.hiddenConversationTitle"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_HISTORIC_MESSAGES>
pub const NotificationCompat_EXTRA_HISTORIC_MESSAGES : String = "android.messages.historic"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_INFO_TEXT>
pub const NotificationCompat_EXTRA_INFO_TEXT : String = "android.infoText"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_IS_GROUP_CONVERSATION>
pub const NotificationCompat_EXTRA_IS_GROUP_CONVERSATION : String = "android.isGroupConversation"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_LARGE_ICON>
pub const NotificationCompat_EXTRA_LARGE_ICON : String = "android.largeIcon"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_LARGE_ICON_BIG>
pub const NotificationCompat_EXTRA_LARGE_ICON_BIG : String = "android.largeIcon.big"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_MEDIA_SESSION>
pub const NotificationCompat_EXTRA_MEDIA_SESSION : String = "android.mediaSession"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_MESSAGES>
pub const NotificationCompat_EXTRA_MESSAGES : String = "android.messages"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_MESSAGING_STYLE_USER>
pub const NotificationCompat_EXTRA_MESSAGING_STYLE_USER : String = "android.messagingStyleUser"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_NOTIFICATION_ID>
pub const NotificationCompat_EXTRA_NOTIFICATION_ID : String = "android.intent.extra.NOTIFICATION_ID"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_NOTIFICATION_TAG>
pub const NotificationCompat_EXTRA_NOTIFICATION_TAG : String = "android.intent.extra.NOTIFICATION_TAG"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PEOPLE>
pub const NotificationCompat_EXTRA_PEOPLE : String = "android.people"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PEOPLE_LIST>
pub const NotificationCompat_EXTRA_PEOPLE_LIST : String = "android.people.list"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PICTURE>
pub const NotificationCompat_EXTRA_PICTURE : String = "android.picture"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PICTURE_CONTENT_DESCRIPTION>
pub const NotificationCompat_EXTRA_PICTURE_CONTENT_DESCRIPTION : String = "android.pictureContentDescription"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PICTURE_ICON>
pub const NotificationCompat_EXTRA_PICTURE_ICON : String = "android.pictureIcon"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PREFER_SMALL_ICON>
pub const NotificationCompat_EXTRA_PREFER_SMALL_ICON : String = "android.app.preferSmallIcon"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PROGRESS>
pub const NotificationCompat_EXTRA_PROGRESS : String = "android.progress"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PROGRESS_END_ICON>
pub const NotificationCompat_EXTRA_PROGRESS_END_ICON : String = "android.progressEndIcon"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PROGRESS_INDETERMINATE>
pub const NotificationCompat_EXTRA_PROGRESS_INDETERMINATE : String = "android.progressIndeterminate"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PROGRESS_MAX>
pub const NotificationCompat_EXTRA_PROGRESS_MAX : String = "android.progressMax"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PROGRESS_POINTS>
pub const NotificationCompat_EXTRA_PROGRESS_POINTS : String = "android.progressPoints"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PROGRESS_SEGMENTS>
pub const NotificationCompat_EXTRA_PROGRESS_SEGMENTS : String = "android.progressSegments"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PROGRESS_START_ICON>
pub const NotificationCompat_EXTRA_PROGRESS_START_ICON : String = "android.progressStartIcon"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_PROGRESS_TRACKER_ICON>
pub const NotificationCompat_EXTRA_PROGRESS_TRACKER_ICON : String = "android.progressTrackerIcon"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_REMOTE_INPUT_HISTORY>
pub const NotificationCompat_EXTRA_REMOTE_INPUT_HISTORY : String = "android.remoteInputHistory"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_REQUEST_PROMOTED_ONGOING>
pub const NotificationCompat_EXTRA_REQUEST_PROMOTED_ONGOING : String = "android.requestPromotedOngoing"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_SELF_DISPLAY_NAME>
pub const NotificationCompat_EXTRA_SELF_DISPLAY_NAME : String = "android.selfDisplayName"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_SHORT_CRITICAL_TEXT>
pub const NotificationCompat_EXTRA_SHORT_CRITICAL_TEXT : String = "android.shortCriticalText"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_SHOW_BIG_PICTURE_WHEN_COLLAPSED>
pub const NotificationCompat_EXTRA_SHOW_BIG_PICTURE_WHEN_COLLAPSED : String = "android.showBigPictureWhenCollapsed"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_SHOW_CHRONOMETER>
pub const NotificationCompat_EXTRA_SHOW_CHRONOMETER : String = "android.showChronometer"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_SHOW_WHEN>
pub const NotificationCompat_EXTRA_SHOW_WHEN : String = "android.showWhen"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_SMALL_ICON>
pub const NotificationCompat_EXTRA_SMALL_ICON : String = "android.icon"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_STYLED_BY_PROGRESS>
pub const NotificationCompat_EXTRA_STYLED_BY_PROGRESS : String = "android.styledByProgress"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_SUB_TEXT>
pub const NotificationCompat_EXTRA_SUB_TEXT : String = "android.subText"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_SUMMARY_TEXT>
pub const NotificationCompat_EXTRA_SUMMARY_TEXT : String = "android.summaryText"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_TEMPLATE>
pub const NotificationCompat_EXTRA_TEMPLATE : String = "android.template"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_TEXT>
pub const NotificationCompat_EXTRA_TEXT : String = "android.text"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_TEXT_LINES>
pub const NotificationCompat_EXTRA_TEXT_LINES : String = "android.textLines"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_TITLE>
pub const NotificationCompat_EXTRA_TITLE : String = "android.title"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_TITLE_BIG>
pub const NotificationCompat_EXTRA_TITLE_BIG : String = "android.title.big"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_VERIFICATION_ICON>
pub const NotificationCompat_EXTRA_VERIFICATION_ICON : String = "android.verificationIcon"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_VERIFICATION_ICON_COMPAT>
pub const NotificationCompat_EXTRA_VERIFICATION_ICON_COMPAT : String = "android.verificationIconCompat"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#EXTRA_VERIFICATION_TEXT>
pub const NotificationCompat_EXTRA_VERIFICATION_TEXT : String = "android.verificationText"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_AUTO_CANCEL>
pub const NotificationCompat_FLAG_AUTO_CANCEL : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_BUBBLE>
pub const NotificationCompat_FLAG_BUBBLE : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_FOREGROUND_SERVICE>
pub const NotificationCompat_FLAG_FOREGROUND_SERVICE : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_GROUP_SUMMARY>
pub const NotificationCompat_FLAG_GROUP_SUMMARY : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_HIGH_PRIORITY>
pub const NotificationCompat_FLAG_HIGH_PRIORITY : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_INSISTENT>
pub const NotificationCompat_FLAG_INSISTENT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_LOCAL_ONLY>
pub const NotificationCompat_FLAG_LOCAL_ONLY : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_NO_CLEAR>
pub const NotificationCompat_FLAG_NO_CLEAR : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_ONGOING_EVENT>
pub const NotificationCompat_FLAG_ONGOING_EVENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_ONLY_ALERT_ONCE>
pub const NotificationCompat_FLAG_ONLY_ALERT_ONCE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FLAG_SHOW_LIGHTS>
pub const NotificationCompat_FLAG_SHOW_LIGHTS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FOREGROUND_SERVICE_DEFAULT>
pub const NotificationCompat_FOREGROUND_SERVICE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FOREGROUND_SERVICE_DEFERRED>
pub const NotificationCompat_FOREGROUND_SERVICE_DEFERRED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#FOREGROUND_SERVICE_IMMEDIATE>
pub const NotificationCompat_FOREGROUND_SERVICE_IMMEDIATE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#GROUP_ALERT_ALL>
pub const NotificationCompat_GROUP_ALERT_ALL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#GROUP_ALERT_CHILDREN>
pub const NotificationCompat_GROUP_ALERT_CHILDREN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#GROUP_ALERT_SUMMARY>
pub const NotificationCompat_GROUP_ALERT_SUMMARY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#GROUP_KEY_SILENT>
pub const NotificationCompat_GROUP_KEY_SILENT : String = "silent"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#INTENT_CATEGORY_NOTIFICATION_PREFERENCES>
pub const NotificationCompat_INTENT_CATEGORY_NOTIFICATION_PREFERENCES : String = "android.intent.category.NOTIFICATION_PREFERENCES"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#MAX_ACTION_BUTTONS>
pub const NotificationCompat_MAX_ACTION_BUTTONS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#PRIORITY_DEFAULT>
pub const NotificationCompat_PRIORITY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#PRIORITY_HIGH>
pub const NotificationCompat_PRIORITY_HIGH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#PRIORITY_LOW>
pub const NotificationCompat_PRIORITY_LOW : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#PRIORITY_MAX>
pub const NotificationCompat_PRIORITY_MAX : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#PRIORITY_MIN>
pub const NotificationCompat_PRIORITY_MIN : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#SEMANTIC_STYLE_CAUTION>
pub const NotificationCompat_SEMANTIC_STYLE_CAUTION : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#SEMANTIC_STYLE_DANGER>
pub const NotificationCompat_SEMANTIC_STYLE_DANGER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#SEMANTIC_STYLE_INFO>
pub const NotificationCompat_SEMANTIC_STYLE_INFO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#SEMANTIC_STYLE_SAFE>
pub const NotificationCompat_SEMANTIC_STYLE_SAFE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#SEMANTIC_STYLE_UNSPECIFIED>
pub const NotificationCompat_SEMANTIC_STYLE_UNSPECIFIED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#STREAM_DEFAULT>
pub const NotificationCompat_STREAM_DEFAULT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#VISIBILITY_PRIVATE>
pub const NotificationCompat_VISIBILITY_PRIVATE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#VISIBILITY_PUBLIC>
pub const NotificationCompat_VISIBILITY_PUBLIC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#VISIBILITY_SECRET>
pub const NotificationCompat_VISIBILITY_SECRET : Int32 = -1

///|
let m_notification_compat__create_semantic_style_annotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"createSemanticStyleAnnotation", b"(I)Landroid/text/ParcelableSpan;",
  true,
)

///|
/// Constructs an `ParcelableSpan` that can be used to span text in a `Spanned` `CharSequence` in some Notification text fields, and which may then be converted into styling of that section
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#createSemanticStyleAnnotation(int)>
pub fn NotificationCompat::create_semantic_style_annotation(
  semantic_style : Int32,
) -> @AndroidText.ParcelableSpan {
  let value = m_notification_compat__create_semantic_style_annotation.invoke_static_obj_i32(
    semantic_style,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.ParcelableSpan::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidText.ParcelableSpan::from_jobject(obj)
  }
}

///|
let m_notification_compat__get_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getAction", b"(Landroid/app/Notification;I)Landroidx/core/app/NotificationCompat$Action;",
  true,
)

///|
/// Get an action on this notification in a backwards compatible manner.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getAction(android.app.Notification,%20int)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_action(
  notification : T,
  action_index : Int32,
) -> NotificationCompat_Action? {
  let args = m_notification_compat__get_action.borrow_args(2)
  let held0 = notification.as_notification().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, action_index)
  let value = m_notification_compat__get_action.invoke_static_obj(args)
  m_notification_compat__get_action.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_Action::from_jobject(obj))
  }
}

///|
let m_notification_compat__get_action_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getActionCount", b"(Landroid/app/Notification;)I",
  true,
)

///|
/// Get the number of actions in this notification in a backwards compatible manner.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getActionCount(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_action_count(
  notification : T,
) -> Int32 {
  let value = m_notification_compat__get_action_count.invoke_static_i32_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_allow_system_generated_contextual_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getAllowSystemGeneratedContextualActions",
  b"(Landroid/app/Notification;)Z", true,
)

///|
/// Returns whether the platform is allowed (by the app developer) to generate contextual actions for this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getAllowSystemGeneratedContextualActions(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_allow_system_generated_contextual_actions(
  notification : T,
) -> Bool {
  let value = m_notification_compat__get_allow_system_generated_contextual_actions.invoke_static_bool_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_auto_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getAutoCancel", b"(Landroid/app/Notification;)Z",
  true,
)

///|
/// Get the value provided to `Builder#setAutoCancel(boolean)`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getAutoCancel(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_auto_cancel(
  notification : T,
) -> Bool {
  let value = m_notification_compat__get_auto_cancel.invoke_static_bool_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_badge_icon_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getBadgeIconType", b"(Landroid/app/Notification;)I",
  true,
)

///|
/// Returns what icon should be shown for this notification if it is being displayed in a Launcher that supports badging.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getBadgeIconType(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_badge_icon_type(
  notification : T,
) -> Int32 {
  let value = m_notification_compat__get_badge_icon_type.invoke_static_i32_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_bubble_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getBubbleMetadata", b"(Landroid/app/Notification;)Landroidx/core/app/NotificationCompat$BubbleMetadata;",
  true,
)

///|
/// Get the `BubbleMetadata` for a notification that will be used to display app content in a floating window over the existing foreground activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getBubbleMetadata(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_bubble_metadata(
  notification : T,
) -> NotificationCompat_BubbleMetadata? {
  let value = m_notification_compat__get_bubble_metadata.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_BubbleMetadata::from_jobject(obj))
  }
}

///|
let m_notification_compat__get_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getCategory", b"(Landroid/app/Notification;)Ljava/lang/String;",
  true,
)

///|
/// Get the category of this notification in a backwards compatible manner.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getCategory(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_category(
  notification : T,
) -> String? {
  let value = m_notification_compat__get_category.invoke_static_string_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_channel_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getChannelId", b"(Landroid/app/Notification;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getChannelId(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_channel_id(
  notification : T,
) -> String? {
  let value = m_notification_compat__get_channel_id.invoke_static_string_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getColor", b"(Landroid/app/Notification;)I",
  true,
)

///|
/// Get the value provided to `Builder#setColor(int)`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getColor(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_color(
  notification : T,
) -> Int32 {
  let value = m_notification_compat__get_color.invoke_static_i32_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_content_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getContentInfo", b"(Landroid/app/Notification;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Returns the content info provided to `Builder#setContentInfo(CharSequence)`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getContentInfo(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_content_info(
  notification : T,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat__get_content_info.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat__get_content_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getContentText", b"(Landroid/app/Notification;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Returns the content text provided to `Builder#setContentText(CharSequence)`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getContentText(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_content_text(
  notification : T,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat__get_content_text.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat__get_content_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getContentTitle", b"(Landroid/app/Notification;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Returns the content title provided to `Builder#setContentTitle(CharSequence)`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getContentTitle(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_content_title(
  notification : T,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat__get_content_title.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat__get_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getExtras", b"(Landroid/app/Notification;)Landroid/os/Bundle;",
  true,
)

///|
/// Gets the `Notification#extras` field from a notification in a backwards compatible manner.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getExtras(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_extras(
  notification : T,
) -> @AndroidOs.Bundle? {
  let value = m_notification_compat__get_extras.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_notification_compat__get_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getGroup", b"(Landroid/app/Notification;)Ljava/lang/String;",
  true,
)

///|
/// Get the key used to group this notification into a cluster or stack with other notifications on devices which support such rendering.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getGroup(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_group(
  notification : T,
) -> String? {
  let value = m_notification_compat__get_group.invoke_static_string_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_group_alert_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getGroupAlertBehavior", b"(Landroid/app/Notification;)I",
  true,
)

///|
/// Returns which type of notifications in a group are responsible for audibly alerting the user.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getGroupAlertBehavior(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_group_alert_behavior(
  notification : T,
) -> Int32 {
  let value = m_notification_compat__get_group_alert_behavior.invoke_static_i32_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_invisible_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getInvisibleActions", b"(Landroid/app/Notification;)Ljava/util/List;",
  true,
)

///|
/// Returns the invisible actions contained within the given notification.
/// signature: (Landroid/app/Notification;)Ljava/util/List<Landroidx/core/app/NotificationCompat$Action;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getInvisibleActions(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_invisible_actions(
  notification : T,
) -> @JavaUtil.List[NotificationCompat_Action] {
  let value = m_notification_compat__get_invisible_actions.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_notification_compat__get_local_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getLocalOnly", b"(Landroid/app/Notification;)Z",
  true,
)

///|
/// Get whether or not this notification is only relevant to the current device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getLocalOnly(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_local_only(
  notification : T,
) -> Bool {
  let value = m_notification_compat__get_local_only.invoke_static_bool_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_locus_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getLocusId", b"(Landroid/app/Notification;)Landroidx/core/content/LocusIdCompat;",
  true,
)

///|
/// Gets the `LocusIdCompat` associated with this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getLocusId(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_locus_id(
  notification : T,
) -> @AndroidxCoreContent.LocusIdCompat? {
  let value = m_notification_compat__get_locus_id.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxCoreContent.LocusIdCompat::from_jobject(obj))
  }
}

///|
let m_notification_compat__get_ongoing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getOngoing", b"(Landroid/app/Notification;)Z",
  true,
)

///|
/// Get the value provided to `Builder#setOngoing(boolean)`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getOngoing(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_ongoing(
  notification : T,
) -> Bool {
  let value = m_notification_compat__get_ongoing.invoke_static_bool_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_only_alert_once : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getOnlyAlertOnce", b"(Landroid/app/Notification;)Z",
  true,
)

///|
/// Get the value provided to `Builder#setOnlyAlertOnce(boolean)`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getOnlyAlertOnce(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_only_alert_once(
  notification : T,
) -> Bool {
  let value = m_notification_compat__get_only_alert_once.invoke_static_bool_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_people : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getPeople", b"(Landroid/app/Notification;)Ljava/util/List;",
  true,
)

///|
/// Returns the people in the notification.
/// signature: (Landroid/app/Notification;)Ljava/util/List<Landroidx/core/app/Person;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getPeople(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_people(
  notification : T,
) -> @JavaUtil.List[Person] {
  let value = m_notification_compat__get_people.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_notification_compat__get_public_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getPublicVersion", b"(Landroid/app/Notification;)Landroid/app/Notification;",
  true,
)

///|
/// Get the value provided to `Builder#setVisibility(int)`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getPublicVersion(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_public_version(
  notification : T,
) -> @AndroidApp.Notification? {
  let value = m_notification_compat__get_public_version.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Notification::from_jobject(obj))
  }
}

///|
let m_notification_compat__get_settings_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getSettingsText", b"(Landroid/app/Notification;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Returns the settings text provided to `Builder#setSettingsText(CharSequence)`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getSettingsText(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_settings_text(
  notification : T,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat__get_settings_text.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat__get_short_critical_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getShortCriticalText", b"(Landroid/app/Notification;)Ljava/lang/String;",
  true,
)

///|
/// Returns the very short text summarizing the most critical information contained in the notification, or null if this field was not set.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getShortCriticalText(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_short_critical_text(
  notification : T,
) -> String? {
  let value = m_notification_compat__get_short_critical_text.invoke_static_string_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_shortcut_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getShortcutId", b"(Landroid/app/Notification;)Ljava/lang/String;",
  true,
)

///|
/// Returns the `ShortcutInfoCompat#getId() id` that this notification supersedes, if any.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getShortcutId(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_shortcut_id(
  notification : T,
) -> String? {
  let value = m_notification_compat__get_shortcut_id.invoke_static_string_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_show_when : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getShowWhen", b"(Landroid/app/Notification;)Z",
  true,
)

///|
/// Get the value provided to `Builder#setShowWhen(boolean)`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getShowWhen(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_show_when(
  notification : T,
) -> Bool {
  let value = m_notification_compat__get_show_when.invoke_static_bool_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_sort_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getSortKey", b"(Landroid/app/Notification;)Ljava/lang/String;",
  true,
)

///|
/// Get a sort key that orders this notification among other notifications from the same package.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getSortKey(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_sort_key(
  notification : T,
) -> String? {
  let value = m_notification_compat__get_sort_key.invoke_static_string_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_sub_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getSubText", b"(Landroid/app/Notification;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Returns the sub text provided to `Builder#setSubText(CharSequence)`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getSubText(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_sub_text(
  notification : T,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat__get_sub_text.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat__get_timeout_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getTimeoutAfter", b"(Landroid/app/Notification;)J",
  true,
)

///|
/// Returns the time at which this notification should be canceled by the system, if it's not canceled already.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getTimeoutAfter(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_timeout_after(
  notification : T,
) -> Int64 {
  let args = m_notification_compat__get_timeout_after.borrow_args(1)
  let held0 = notification.as_notification().as_jobject()
  args.set_obj(0, held0)
  let value = m_notification_compat__get_timeout_after.invoke_static_i64(args)
  m_notification_compat__get_timeout_after.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_notification_compat__get_uses_chronometer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getUsesChronometer", b"(Landroid/app/Notification;)Z",
  true,
)

///|
/// Get the value provided to `Builder#setUsesChronometer(boolean)`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getUsesChronometer(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_uses_chronometer(
  notification : T,
) -> Bool {
  let value = m_notification_compat__get_uses_chronometer.invoke_static_bool_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__get_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"getVisibility", b"(Landroid/app/Notification;)I",
  true,
)

///|
/// Get the value provided to `Builder#setVisibility(int)`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#getVisibility(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::get_visibility(
  notification : T,
) -> Int32 {
  let value = m_notification_compat__get_visibility.invoke_static_i32_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__has_promotable_characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"hasPromotableCharacteristics", b"(Landroid/app/Notification;)Z",
  true,
)

///|
/// Returns whether the notification has any promotable characteristics.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#hasPromotableCharacteristics(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::has_promotable_characteristics(
  notification : T,
) -> Bool {
  let value = m_notification_compat__has_promotable_characteristics.invoke_static_bool_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__is_group_summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"isGroupSummary", b"(Landroid/app/Notification;)Z",
  true,
)

///|
/// Get whether this notification to be the group summary for a group of notifications.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#isGroupSummary(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::is_group_summary(
  notification : T,
) -> Bool {
  let value = m_notification_compat__is_group_summary.invoke_static_bool_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__is_request_promoted_ongoing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"isRequestPromotedOngoing", b"(Landroid/app/Notification;)Z",
  true,
)

///|
/// Returns whether this notification has requested to be a promoted ongoing notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#isRequestPromotedOngoing(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat::is_request_promoted_ongoing(
  notification : T,
) -> Bool {
  let value = m_notification_compat__is_request_promoted_ongoing.invoke_static_bool_obj(
    notification.as_notification().as_jobject(),
  )
  value
}

///|
let m_notification_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#NotificationCompat()>
pub fn NotificationCompat::new() -> NotificationCompat {
  let made = m_notification_compat__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat__reduce_large_icon_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat", b"reduceLargeIconSize", b"(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Reduces the size of a provided `icon` if it's larger than the maximum allowed for a notification large icon; returns the resized icon.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat#reduceLargeIconSize(android.content.Context,%20android.graphics.Bitmap)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidGraphics.IsBitmap] NotificationCompat::reduce_large_icon_size(
  context : T0,
  icon : T1?,
) -> @AndroidGraphics.Bitmap? {
  let args = m_notification_compat__reduce_large_icon_size.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_notification_compat__reduce_large_icon_size.invoke_static_obj(
    args,
  )
  m_notification_compat__reduce_large_icon_size.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat::cast(
  obj : T,
) -> NotificationCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
