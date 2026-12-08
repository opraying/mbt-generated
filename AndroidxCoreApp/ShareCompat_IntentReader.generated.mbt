///|
/// IntentReader is a helper for reading the data contained within a sharing (ACTION_SEND) Intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader>
/// java: androidx.core.app.ShareCompat$IntentReader
pub struct ShareCompat_IntentReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShareCompat_IntentReader with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShareCompat_IntentReader with fn from_jobject(
  obj,
) {
  ShareCompat_IntentReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShareCompat_IntentReader with fn static_class_name() {
  Some(b"androidx/core/app/ShareCompat$IntentReader")
}

///|
pub impl Eq for ShareCompat_IntentReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShareCompat_IntentReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShareCompat_IntentReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShareCompat_IntentReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShareCompat_IntentReader with Eq::{equal, not_equal}

///|
pub extend ShareCompat_IntentReader with Hash::{hash_combine, hash}

///|
pub extend ShareCompat_IntentReader with Show::{output, to_string}

///|
pub impl @debug.Debug for ShareCompat_IntentReader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShareCompat_IntentReader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShareCompat_IntentReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsShareCompat_IntentReader {
  fn as_share_compat_intent_reader(Self) -> ShareCompat_IntentReader
}

///|
pub impl IsShareCompat_IntentReader for ShareCompat_IntentReader with fn as_share_compat_intent_reader(
  self,
) {
  self
}

///|
pub extend ShareCompat_IntentReader with IsShareCompat_IntentReader::{
  as_share_compat_intent_reader,
}

///|
pub impl @JavaLang.IsObject for ShareCompat_IntentReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShareCompat_IntentReader with @JavaLang.IsObject::{as_object}

///|
let m_share_compat_intent_reader__calling_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getCallingActivity", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Get the `ComponentName` of the Activity that invoked this sharing intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getCallingActivity()>
pub fn ShareCompat_IntentReader::calling_activity(
  self : ShareCompat_IntentReader,
) -> @AndroidContent.ComponentName? {
  let value = m_share_compat_intent_reader__calling_activity.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_share_compat_intent_reader__calling_activity_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getCallingActivityIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Get the icon of the calling activity as a Drawable if data about the calling activity is available.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getCallingActivityIcon()>
pub fn ShareCompat_IntentReader::calling_activity_icon(
  self : ShareCompat_IntentReader,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_share_compat_intent_reader__calling_activity_icon.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_share_compat_intent_reader__calling_application_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getCallingApplicationIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Get the icon of the calling application as a Drawable if data about the calling package is available.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getCallingApplicationIcon()>
pub fn ShareCompat_IntentReader::calling_application_icon(
  self : ShareCompat_IntentReader,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_share_compat_intent_reader__calling_application_icon.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_share_compat_intent_reader__calling_application_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getCallingApplicationLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Get the human-readable label (title) of the calling application if data about the calling package is available.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getCallingApplicationLabel()>
pub fn ShareCompat_IntentReader::calling_application_label(
  self : ShareCompat_IntentReader,
) -> @JavaLang.CharSequence? {
  let value = m_share_compat_intent_reader__calling_application_label.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_share_compat_intent_reader__calling_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getCallingPackage", b"()Ljava/lang/String;",
  false,
)

///|
/// Get the name of the package that invoked this sharing intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getCallingPackage()>
pub fn ShareCompat_IntentReader::calling_package(
  self : ShareCompat_IntentReader,
) -> String? {
  let value = m_share_compat_intent_reader__calling_package.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_share_compat_intent_reader__email_bcc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getEmailBcc", b"()[Ljava/lang/String;",
  false,
)

///|
/// Get an array of Strings, each an email address to BCC on this share.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getEmailBcc()>
pub fn ShareCompat_IntentReader::email_bcc(
  self : ShareCompat_IntentReader,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_share_compat_intent_reader__email_bcc.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_share_compat_intent_reader__email_cc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getEmailCc", b"()[Ljava/lang/String;",
  false,
)

///|
/// Get an array of Strings, each an email address to CC on this share.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getEmailCc()>
pub fn ShareCompat_IntentReader::email_cc(
  self : ShareCompat_IntentReader,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_share_compat_intent_reader__email_cc.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_share_compat_intent_reader__email_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getEmailTo", b"()[Ljava/lang/String;",
  false,
)

///|
/// Get an array of Strings, each an email address to share to.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getEmailTo()>
pub fn ShareCompat_IntentReader::email_to(
  self : ShareCompat_IntentReader,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_share_compat_intent_reader__email_to.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_share_compat_intent_reader__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"from", b"(Landroid/app/Activity;)Landroidx/core/app/ShareCompat$IntentReader;",
  true,
)

///|
/// Get an IntentReader for parsing and interpreting the sharing intent used to start the given activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#from(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ShareCompat_IntentReader::from(
  activity : T,
) -> ShareCompat_IntentReader {
  let value = m_share_compat_intent_reader__from.invoke_static_obj_obj(
    activity.as_activity().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentReader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentReader::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_reader__get_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getStream", b"(I)Landroid/net/Uri;",
  false,
)

///|
/// Get the URI of a stream item shared with the target activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getStream(int)>
pub fn ShareCompat_IntentReader::get_stream(
  self : ShareCompat_IntentReader,
  index : Int32,
) -> @AndroidNet.Uri? {
  let value = m_share_compat_intent_reader__get_stream.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_share_compat_intent_reader__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getType", b"()Ljava/lang/String;",
  false,
)

///|
/// Get the mimetype of the data shared to this activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getType()>
pub fn ShareCompat_IntentReader::get_type(
  self : ShareCompat_IntentReader,
) -> String? {
  let value = m_share_compat_intent_reader__get_type.invoke_string_0(self.0)
  value
}

///|
let m_share_compat_intent_reader__html_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getHtmlText", b"()Ljava/lang/String;",
  false,
)

///|
/// Get the styled HTML text shared with the target activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getHtmlText()>
pub fn ShareCompat_IntentReader::html_text(
  self : ShareCompat_IntentReader,
) -> String? {
  let value = m_share_compat_intent_reader__html_text.invoke_string_0(self.0)
  value
}

///|
let m_share_compat_intent_reader__is_multiple_share : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"isMultipleShare", b"()Z", false,
)

///|
/// Returns true if the activity this reader was obtained for was started with an `Intent#ACTION_SEND_MULTIPLE` intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#isMultipleShare()>
pub fn ShareCompat_IntentReader::is_multiple_share(
  self : ShareCompat_IntentReader,
) -> Bool {
  let value = m_share_compat_intent_reader__is_multiple_share.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_share_compat_intent_reader__is_share_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"isShareIntent", b"()Z", false,
)

///|
/// Returns true if the activity this reader was obtained for was started with an `Intent#ACTION_SEND` or `Intent#ACTION_SEND_MULTIPLE` sharing Intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#isShareIntent()>
pub fn ShareCompat_IntentReader::is_share_intent(
  self : ShareCompat_IntentReader,
) -> Bool {
  let value = m_share_compat_intent_reader__is_share_intent.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_share_compat_intent_reader__is_single_share : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"isSingleShare", b"()Z", false,
)

///|
/// Returns true if the activity this reader was obtained for was started with an `Intent#ACTION_SEND` intent and contains a single shared item.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#isSingleShare()>
pub fn ShareCompat_IntentReader::is_single_share(
  self : ShareCompat_IntentReader,
) -> Bool {
  let value = m_share_compat_intent_reader__is_single_share.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_share_compat_intent_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"<init>", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Create an IntentReader for parsing and interpreting the sharing intent used to start the given activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#IntentReader(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ShareCompat_IntentReader::new(
  activity : T,
) -> ShareCompat_IntentReader {
  let made = m_share_compat_intent_reader__new.invoke_new_obj(
    activity.as_activity().as_jobject(),
  )
  match made {
    Some(obj) => ShareCompat_IntentReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_share_compat_intent_reader__new_context_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"<init>", b"(Landroid/content/Context;Landroid/content/Intent;)V",
  false,
)

///|
/// Create an IntentReader for parsing and interpreting the given sharing intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#IntentReader(android.content.Context,%20android.content.Intent)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsIntent] ShareCompat_IntentReader::new_context_intent(
  context : T0,
  intent : T1,
) -> ShareCompat_IntentReader {
  let args = m_share_compat_intent_reader__new_context_intent.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let made = m_share_compat_intent_reader__new_context_intent.invoke_new(args)
  m_share_compat_intent_reader__new_context_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ShareCompat_IntentReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_share_compat_intent_reader__stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getStream", b"()Landroid/net/Uri;",
  false,
)

///|
/// Get a URI referring to a data stream shared with the target activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getStream()>
pub fn ShareCompat_IntentReader::stream(
  self : ShareCompat_IntentReader,
) -> @AndroidNet.Uri? {
  let value = m_share_compat_intent_reader__stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_share_compat_intent_reader__stream_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getStreamCount", b"()I", false,
)

///|
/// Return the number of stream items shared.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getStreamCount()>
pub fn ShareCompat_IntentReader::stream_count(
  self : ShareCompat_IntentReader,
) -> Int32 {
  let value = m_share_compat_intent_reader__stream_count.invoke_i32_0(self.0)
  value
}

///|
let m_share_compat_intent_reader__subject : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getSubject", b"()Ljava/lang/String;",
  false,
)

///|
/// Get a subject heading for this share; useful when sharing via email.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getSubject()>
pub fn ShareCompat_IntentReader::subject(
  self : ShareCompat_IntentReader,
) -> String? {
  let value = m_share_compat_intent_reader__subject.invoke_string_0(self.0)
  value
}

///|
let m_share_compat_intent_reader__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentReader", b"getText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Get the literal text shared with the target activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentReader#getText()>
pub fn ShareCompat_IntentReader::text(
  self : ShareCompat_IntentReader,
) -> @JavaLang.CharSequence? {
  let value = m_share_compat_intent_reader__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ShareCompat_IntentReader::cast(
  obj : T,
) -> ShareCompat_IntentReader? {
  @JniRuntime.cast(obj.as_jobject())
}
