///|
/// Description of a single item in a ClipData.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item>
/// java: android.content.ClipData$Item
pub struct ClipData_Item(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClipData_Item with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClipData_Item with fn from_jobject(obj) {
  ClipData_Item(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClipData_Item with fn static_class_name() {
  Some(b"android/content/ClipData$Item")
}

///|
pub impl Eq for ClipData_Item with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClipData_Item with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClipData_Item with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClipData_Item with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClipData_Item with Eq::{equal, not_equal}

///|
pub extend ClipData_Item with Hash::{hash_combine, hash}

///|
pub extend ClipData_Item with Show::{output, to_string}

///|
pub impl @debug.Debug for ClipData_Item with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClipData_Item",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClipData_Item with @debug.Debug::{to_repr}

///|
pub(open) trait IsClipData_Item {
  fn as_clip_data_item(Self) -> ClipData_Item
}

///|
pub impl IsClipData_Item for ClipData_Item with fn as_clip_data_item(self) {
  self
}

///|
pub extend ClipData_Item with IsClipData_Item::{as_clip_data_item}

///|
pub impl @JavaLang.IsObject for ClipData_Item with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClipData_Item with @JavaLang.IsObject::{as_object}

///|
let m_clip_data_item__coerce_to_html_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"coerceToHtmlText", b"(Landroid/content/Context;)Ljava/lang/String;",
  false,
)

///|
/// Turn this item into HTML text, regardless of the type of data it actually contains.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#coerceToHtmlText(android.content.Context)>
pub fn[T : IsContext] ClipData_Item::coerce_to_html_text(
  self : ClipData_Item,
  context : T,
) -> String? {
  let value = m_clip_data_item__coerce_to_html_text.invoke_string_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_clip_data_item__coerce_to_styled_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"coerceToStyledText", b"(Landroid/content/Context;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Like `#coerceToHtmlText(Context)`, but any text that would be returned as HTML formatting will be returned as text with style spans.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#coerceToStyledText(android.content.Context)>
pub fn[T : IsContext] ClipData_Item::coerce_to_styled_text(
  self : ClipData_Item,
  context : T,
) -> @JavaLang.CharSequence? {
  let value = m_clip_data_item__coerce_to_styled_text.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_clip_data_item__coerce_to_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"coerceToText", b"(Landroid/content/Context;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Turn this item into text, regardless of the type of data it actually contains.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#coerceToText(android.content.Context)>
pub fn[T : IsContext] ClipData_Item::coerce_to_text(
  self : ClipData_Item,
  context : T,
) -> @JavaLang.CharSequence? {
  let value = m_clip_data_item__coerce_to_text.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_clip_data_item__html_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"getHtmlText", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the raw HTML text contained in this Item.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#getHtmlText()>
pub fn ClipData_Item::html_text(self : ClipData_Item) -> String? {
  let value = m_clip_data_item__html_text.invoke_string_0(self.0)
  value
}

///|
let m_clip_data_item__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"getIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Retrieve the raw Intent contained in this Item.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#getIntent()>
pub fn ClipData_Item::intent(self : ClipData_Item) -> Intent? {
  let value = m_clip_data_item__intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_clip_data_item__intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"getIntentSender", b"()Landroid/content/IntentSender;",
  false,
)

///|
/// Returns the `IntentSender` in this Item.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#getIntentSender()>
pub fn ClipData_Item::intent_sender(
  self : ClipData_Item,
) -> IntentSender? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_clip_data_item__intent_sender.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IntentSender::from_jobject(obj))
  }
}

///|
pub fn ClipData_Item::intent_sender_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_clip_data_item__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"<init>", b"(Landroid/content/Intent;)V", false,
)

///|
/// Create an Item consisting of an arbitrary Intent.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#Item(android.content.Intent)>
pub fn[T : IsIntent] ClipData_Item::new(intent : T) -> ClipData_Item {
  let made = m_clip_data_item__new.invoke_new_obj(
    intent.as_intent().as_jobject(),
  )
  match made {
    Some(obj) => ClipData_Item::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipData_Item::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_data_item__new_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"<init>", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Create an Item consisting of a single block of (possibly styled) text.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#Item(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ClipData_Item::new_char_sequence(
  text : T,
) -> ClipData_Item {
  let made = m_clip_data_item__new_char_sequence.invoke_new_obj(
    text.to_char_sequence(),
  )
  match made {
    Some(obj) => ClipData_Item::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipData_Item::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_data_item__new_char_sequence_intent_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"<init>", b"(Ljava/lang/CharSequence;Landroid/content/Intent;Landroid/net/Uri;)V",
  false,
)

///|
/// Create a complex Item, containing multiple representations of text, Intent, and/or URI.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#Item(java.lang.CharSequence,%20android.content.Intent,%20android.net.Uri)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsIntent, T2 : @AndroidNet.IsUri] ClipData_Item::new_char_sequence_intent_uri(
  text : T0,
  intent : T1,
  uri : T2,
) -> ClipData_Item {
  let args = m_clip_data_item__new_char_sequence_intent_uri.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let made = m_clip_data_item__new_char_sequence_intent_uri.invoke_new(args)
  m_clip_data_item__new_char_sequence_intent_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ClipData_Item::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipData_Item::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_data_item__new_char_sequence_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"<init>", b"(Ljava/lang/CharSequence;Ljava/lang/String;)V",
  false,
)

///|
/// Create an Item consisting of a single block of (possibly styled) text, with an alternative HTML formatted representation.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#Item(java.lang.CharSequence,%20java.lang.String)>
pub fn[T : @JavaLang.ToCharSequence] ClipData_Item::new_char_sequence_string(
  text : T,
  html_text : String,
) -> ClipData_Item {
  let args = m_clip_data_item__new_char_sequence_string.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_string(1, html_text)
  let made = m_clip_data_item__new_char_sequence_string.invoke_new(args)
  args.drop_locals()
  m_clip_data_item__new_char_sequence_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ClipData_Item::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipData_Item::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_data_item__new_char_sequence_string_intent_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"<init>", b"(Ljava/lang/CharSequence;Ljava/lang/String;Landroid/content/Intent;Landroid/net/Uri;)V",
  false,
)

///|
/// Create a complex Item, containing multiple representations of text, HTML text, Intent, and/or URI.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#Item(java.lang.CharSequence,%20java.lang.String,%20android.content.Intent,%20android.net.Uri)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsIntent, T3 : @AndroidNet.IsUri] ClipData_Item::new_char_sequence_string_intent_uri(
  text : T0,
  html_text : String,
  intent : T2,
  uri : T3,
) -> ClipData_Item {
  let args = m_clip_data_item__new_char_sequence_string_intent_uri.borrow_args(
    4,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_string(1, html_text)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let held3 = uri.as_uri().as_jobject()
  args.set_obj(3, held3)
  let made = m_clip_data_item__new_char_sequence_string_intent_uri.invoke_new(
    args,
  )
  args.drop_locals()
  m_clip_data_item__new_char_sequence_string_intent_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ClipData_Item::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipData_Item::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_data_item__new_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"<init>", b"(Landroid/net/Uri;)V", false,
)

///|
/// Create an Item consisting of an arbitrary URI.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#Item(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ClipData_Item::new_uri(uri : T) -> ClipData_Item {
  let made = m_clip_data_item__new_uri.invoke_new_obj(uri.as_uri().as_jobject())
  match made {
    Some(obj) => ClipData_Item::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipData_Item::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_data_item__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"getText", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Retrieve the raw text contained in this Item.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#getText()>
pub fn ClipData_Item::text(self : ClipData_Item) -> @JavaLang.CharSequence? {
  let value = m_clip_data_item__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_clip_data_item__text_links : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"getTextLinks", b"()Landroid/view/textclassifier/TextLinks;",
  false,
)

///|
/// Returns the results of text classification run on the raw text contained in this item, if it was performed, and if any entities were found in the text.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#getTextLinks()>
pub fn ClipData_Item::text_links(
  self : ClipData_Item,
) -> @AndroidViewTextclassifier.TextLinks? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_clip_data_item__text_links.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidViewTextclassifier.TextLinks::from_jobject(obj))
  }
}

///|
pub fn ClipData_Item::text_links_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_clip_data_item__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#toString()>
pub fn ClipData_Item::to_string_(self : ClipData_Item) -> String? {
  let value = m_clip_data_item__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_clip_data_item__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item", b"getUri", b"()Landroid/net/Uri;", false,
)

///|
/// Retrieve the raw URI contained in this Item.
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item#getUri()>
pub fn ClipData_Item::uri(self : ClipData_Item) -> @AndroidNet.Uri? {
  let value = m_clip_data_item__uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ClipData_Item::cast(
  obj : T,
) -> ClipData_Item? {
  @JniRuntime.cast(obj.as_jobject())
}
