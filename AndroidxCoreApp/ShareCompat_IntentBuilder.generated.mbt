///|
/// IntentBuilder is a helper for constructing `Intent#ACTION_SEND` and `Intent#ACTION_SEND_MULTIPLE` sharing intents and starting activities to share content.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder>
/// java: androidx.core.app.ShareCompat$IntentBuilder
pub struct ShareCompat_IntentBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShareCompat_IntentBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShareCompat_IntentBuilder with fn from_jobject(
  obj,
) {
  ShareCompat_IntentBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShareCompat_IntentBuilder with fn static_class_name() {
  Some(b"androidx/core/app/ShareCompat$IntentBuilder")
}

///|
pub impl Eq for ShareCompat_IntentBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShareCompat_IntentBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShareCompat_IntentBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShareCompat_IntentBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShareCompat_IntentBuilder with Eq::{equal, not_equal}

///|
pub extend ShareCompat_IntentBuilder with Hash::{hash_combine, hash}

///|
pub extend ShareCompat_IntentBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ShareCompat_IntentBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShareCompat_IntentBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShareCompat_IntentBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsShareCompat_IntentBuilder {
  fn as_share_compat_intent_builder(Self) -> ShareCompat_IntentBuilder
}

///|
pub impl IsShareCompat_IntentBuilder for ShareCompat_IntentBuilder with fn as_share_compat_intent_builder(
  self,
) {
  self
}

///|
pub extend ShareCompat_IntentBuilder with IsShareCompat_IntentBuilder::{
  as_share_compat_intent_builder,
}

///|
pub impl @JavaLang.IsObject for ShareCompat_IntentBuilder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShareCompat_IntentBuilder with @JavaLang.IsObject::{as_object}

///|
let m_share_compat_intent_builder__add_email_bcc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"addEmailBcc", b"(Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Add an email address to be used in the "bcc" field of the final Intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#addEmailBcc(java.lang.String)>
pub fn ShareCompat_IntentBuilder::add_email_bcc(
  self : ShareCompat_IntentBuilder,
  address : String,
) -> ShareCompat_IntentBuilder {
  let args = m_share_compat_intent_builder__add_email_bcc.borrow_args(1)
  args.set_string(0, address)
  let value = m_share_compat_intent_builder__add_email_bcc.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_share_compat_intent_builder__add_email_bcc.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__add_email_bcc_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"addEmailBcc", b"([Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Add an array of email addresses to be used in the "bcc" field of the final Intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#addEmailBcc(java.lang.String[])>
pub fn ShareCompat_IntentBuilder::add_email_bcc_array_string(
  self : ShareCompat_IntentBuilder,
  addresses : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> ShareCompat_IntentBuilder {
  let value = m_share_compat_intent_builder__add_email_bcc_array_string.invoke_obj_obj(
    self.0,
    addresses.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__add_email_cc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"addEmailCc", b"(Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Add an email address to be used in the "cc" field of the final Intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#addEmailCc(java.lang.String)>
pub fn ShareCompat_IntentBuilder::add_email_cc(
  self : ShareCompat_IntentBuilder,
  address : String,
) -> ShareCompat_IntentBuilder {
  let args = m_share_compat_intent_builder__add_email_cc.borrow_args(1)
  args.set_string(0, address)
  let value = m_share_compat_intent_builder__add_email_cc.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_share_compat_intent_builder__add_email_cc.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__add_email_cc_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"addEmailCc", b"([Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Add an array of email addresses to be used in the "cc" field of the final Intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#addEmailCc(java.lang.String[])>
pub fn ShareCompat_IntentBuilder::add_email_cc_array_string(
  self : ShareCompat_IntentBuilder,
  addresses : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> ShareCompat_IntentBuilder {
  let value = m_share_compat_intent_builder__add_email_cc_array_string.invoke_obj_obj(
    self.0,
    addresses.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__add_email_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"addEmailTo", b"(Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Add an email address to be used in the "to" field of the final Intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#addEmailTo(java.lang.String)>
pub fn ShareCompat_IntentBuilder::add_email_to(
  self : ShareCompat_IntentBuilder,
  address : String,
) -> ShareCompat_IntentBuilder {
  let args = m_share_compat_intent_builder__add_email_to.borrow_args(1)
  args.set_string(0, address)
  let value = m_share_compat_intent_builder__add_email_to.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_share_compat_intent_builder__add_email_to.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__add_email_to_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"addEmailTo", b"([Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Add an array of email addresses to be used in the "to" field of the final Intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#addEmailTo(java.lang.String[])>
pub fn ShareCompat_IntentBuilder::add_email_to_array_string(
  self : ShareCompat_IntentBuilder,
  addresses : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> ShareCompat_IntentBuilder {
  let value = m_share_compat_intent_builder__add_email_to_array_string.invoke_obj_obj(
    self.0,
    addresses.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__add_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"addStream", b"(Landroid/net/Uri;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Add a stream URI to the data that should be shared.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#addStream(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ShareCompat_IntentBuilder::add_stream(
  self : ShareCompat_IntentBuilder,
  stream_uri : T,
) -> ShareCompat_IntentBuilder {
  let value = m_share_compat_intent_builder__add_stream.invoke_obj_obj(
    self.0,
    stream_uri.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__create_chooser_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"createChooserIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Create an Intent that will launch the standard Android activity chooser, allowing the user to pick what activity/app on the system should handle the share.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#createChooserIntent()>
pub fn ShareCompat_IntentBuilder::create_chooser_intent(
  self : ShareCompat_IntentBuilder,
) -> @AndroidContent.Intent {
  let value = m_share_compat_intent_builder__create_chooser_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"from", b"(Landroid/app/Activity;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  true,
)

///|
/// Create a new IntentBuilder for launching a sharing action from launchingActivity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#from(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ShareCompat_IntentBuilder::from(
  launching_activity : T,
) -> ShareCompat_IntentBuilder {
  let value = m_share_compat_intent_builder__from.invoke_static_obj_obj(
    launching_activity.as_activity().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"getIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Retrieve the Intent as configured so far by the IntentBuilder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#getIntent()>
pub fn ShareCompat_IntentBuilder::intent(
  self : ShareCompat_IntentBuilder,
) -> @AndroidContent.Intent {
  let value = m_share_compat_intent_builder__intent.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Create a new IntentBuilder for launching a sharing action from launchingContext.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#IntentBuilder(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ShareCompat_IntentBuilder::new(
  launching_context : T,
) -> ShareCompat_IntentBuilder {
  let made = m_share_compat_intent_builder__new.invoke_new_obj(
    launching_context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_share_compat_intent_builder__set_chooser_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setChooserTitle", b"(Ljava/lang/CharSequence;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set the title that will be used for the activity chooser for this share.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setChooserTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ShareCompat_IntentBuilder::set_chooser_title(
  self : ShareCompat_IntentBuilder,
  title : T,
) -> ShareCompat_IntentBuilder {
  let value = m_share_compat_intent_builder__set_chooser_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__set_chooser_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setChooserTitle", b"(I)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set the title that will be used for the activity chooser for this share.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setChooserTitle(int)>
pub fn ShareCompat_IntentBuilder::set_chooser_title_int(
  self : ShareCompat_IntentBuilder,
  res_id : Int32,
) -> ShareCompat_IntentBuilder {
  let value = m_share_compat_intent_builder__set_chooser_title_int.invoke_obj_i32(
    self.0,
    res_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__set_email_bcc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setEmailBcc", b"([Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set an array of email addresses to BCC on this share.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setEmailBcc(java.lang.String[])>
pub fn ShareCompat_IntentBuilder::set_email_bcc(
  self : ShareCompat_IntentBuilder,
  addresses : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> ShareCompat_IntentBuilder {
  let held0 = match addresses {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_share_compat_intent_builder__set_email_bcc.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__set_email_cc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setEmailCc", b"([Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set an array of email addresses to CC on this share.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setEmailCc(java.lang.String[])>
pub fn ShareCompat_IntentBuilder::set_email_cc(
  self : ShareCompat_IntentBuilder,
  addresses : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> ShareCompat_IntentBuilder {
  let held0 = match addresses {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_share_compat_intent_builder__set_email_cc.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__set_email_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setEmailTo", b"([Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set an array of email addresses as recipients of this share.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setEmailTo(java.lang.String[])>
pub fn ShareCompat_IntentBuilder::set_email_to(
  self : ShareCompat_IntentBuilder,
  addresses : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> ShareCompat_IntentBuilder {
  let held0 = match addresses {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_share_compat_intent_builder__set_email_to.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__set_html_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setHtmlText", b"(Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set an HTML string to be sent as part of the share.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setHtmlText(java.lang.String)>
pub fn ShareCompat_IntentBuilder::set_html_text(
  self : ShareCompat_IntentBuilder,
  html_text : String?,
) -> ShareCompat_IntentBuilder {
  let args = m_share_compat_intent_builder__set_html_text.borrow_args(1)
  args.set_string_opt(0, html_text)
  let value = m_share_compat_intent_builder__set_html_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_share_compat_intent_builder__set_html_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__set_intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setIntentSender", b"(Landroid/content/IntentSender;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set the IntentSender that will be used for the activity chooser callback when the user makes a choice.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setIntentSender(android.content.IntentSender)>
pub fn[T : @AndroidContent.IsIntentSender] ShareCompat_IntentBuilder::set_intent_sender(
  self : ShareCompat_IntentBuilder,
  intent_sender : T?,
) -> ShareCompat_IntentBuilder {
  let held0 = match intent_sender {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent_sender().as_jobject()
  }
  let value = m_share_compat_intent_builder__set_intent_sender.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__set_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setStream", b"(Landroid/net/Uri;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set a stream URI to the data that should be shared.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setStream(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ShareCompat_IntentBuilder::set_stream(
  self : ShareCompat_IntentBuilder,
  stream_uri : T?,
) -> ShareCompat_IntentBuilder {
  let held0 = match stream_uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  let value = m_share_compat_intent_builder__set_stream.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__set_subject : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setSubject", b"(Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set a subject heading for this share; useful for sharing via email.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setSubject(java.lang.String)>
pub fn ShareCompat_IntentBuilder::set_subject(
  self : ShareCompat_IntentBuilder,
  subject : String?,
) -> ShareCompat_IntentBuilder {
  let args = m_share_compat_intent_builder__set_subject.borrow_args(1)
  args.set_string_opt(0, subject)
  let value = m_share_compat_intent_builder__set_subject.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_share_compat_intent_builder__set_subject.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setText", b"(Ljava/lang/CharSequence;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set the literal text data to be sent as part of the share.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ShareCompat_IntentBuilder::set_text(
  self : ShareCompat_IntentBuilder,
  text : T,
) -> ShareCompat_IntentBuilder {
  let value = m_share_compat_intent_builder__set_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"setType", b"(Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;",
  false,
)

///|
/// Set the type of data being shared
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#setType(java.lang.String)>
pub fn ShareCompat_IntentBuilder::set_type(
  self : ShareCompat_IntentBuilder,
  mime_type : String?,
) -> ShareCompat_IntentBuilder {
  let args = m_share_compat_intent_builder__set_type.borrow_args(1)
  args.set_string_opt(0, mime_type)
  let value = m_share_compat_intent_builder__set_type.invoke_obj(self.0, args)
  args.drop_locals()
  m_share_compat_intent_builder__set_type.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ShareCompat_IntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShareCompat_IntentBuilder::from_jobject(obj)
  }
}

///|
let m_share_compat_intent_builder__start_chooser : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat$IntentBuilder", b"startChooser", b"()V", false,
)

///|
/// Start a chooser activity for the current share intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat.IntentBuilder#startChooser()>
pub fn ShareCompat_IntentBuilder::start_chooser(
  self : ShareCompat_IntentBuilder,
) -> Unit {
  m_share_compat_intent_builder__start_chooser.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ShareCompat_IntentBuilder::cast(
  obj : T,
) -> ShareCompat_IntentBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
