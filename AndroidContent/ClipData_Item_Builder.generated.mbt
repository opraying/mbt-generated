///|
/// A builder for a ClipData Item.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item.Builder>
/// java: android.content.ClipData$Item$Builder
pub struct ClipData_Item_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClipData_Item_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClipData_Item_Builder with fn from_jobject(
  obj,
) {
  ClipData_Item_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClipData_Item_Builder with fn static_class_name() {
  Some(b"android/content/ClipData$Item$Builder")
}

///|
pub impl Eq for ClipData_Item_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClipData_Item_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClipData_Item_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClipData_Item_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClipData_Item_Builder with Eq::{equal, not_equal}

///|
pub extend ClipData_Item_Builder with Hash::{hash_combine, hash}

///|
pub extend ClipData_Item_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ClipData_Item_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClipData_Item_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClipData_Item_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsClipData_Item_Builder {
  fn as_clip_data_item_builder(Self) -> ClipData_Item_Builder
}

///|
pub impl IsClipData_Item_Builder for ClipData_Item_Builder with fn as_clip_data_item_builder(
  self,
) {
  self
}

///|
pub extend ClipData_Item_Builder with IsClipData_Item_Builder::{
  as_clip_data_item_builder,
}

///|
pub impl @JavaLang.IsObject for ClipData_Item_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClipData_Item_Builder with @JavaLang.IsObject::{as_object}

///|
let m_clip_data_item_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item$Builder", b"build", b"()Landroid/content/ClipData$Item;",
  false,
)

///|
/// Constructs a new Item with the properties set on this builder.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item.Builder#build()>
pub fn ClipData_Item_Builder::build(
  self : ClipData_Item_Builder,
) -> ClipData_Item raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_clip_data_item_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ClipData_Item::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ClipData_Item::from_jobject(obj)
  }
}

///|
pub fn ClipData_Item_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_clip_data_item_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item.Builder#Builder()>
pub fn ClipData_Item_Builder::new() -> ClipData_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_clip_data_item_builder__new.invoke_new_0()
  match made {
    Some(obj) => ClipData_Item_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipData_Item_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ClipData_Item_Builder::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_clip_data_item_builder__set_html_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item$Builder", b"setHtmlText", b"(Ljava/lang/String;)Landroid/content/ClipData$Item$Builder;",
  false,
)

///|
/// Sets the HTML text for the item to be constructed.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item.Builder#setHtmlText(java.lang.String)>
pub fn ClipData_Item_Builder::set_html_text(
  self : ClipData_Item_Builder,
  html_text : String?,
) -> ClipData_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_clip_data_item_builder__set_html_text.borrow_args(1)
  args.set_string_opt(0, html_text)
  let value = m_clip_data_item_builder__set_html_text.invoke_obj(self.0, args)
  args.drop_locals()
  m_clip_data_item_builder__set_html_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ClipData_Item_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ClipData_Item_Builder::from_jobject(obj)
  }
}

///|
pub fn ClipData_Item_Builder::set_html_text_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_clip_data_item_builder__set_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item$Builder", b"setIntent", b"(Landroid/content/Intent;)Landroid/content/ClipData$Item$Builder;",
  false,
)

///|
/// Sets the Intent for the item to be constructed.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item.Builder#setIntent(android.content.Intent)>
pub fn[T : IsIntent] ClipData_Item_Builder::set_intent(
  self : ClipData_Item_Builder,
  intent : T?,
) -> ClipData_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_clip_data_item_builder__set_intent.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ClipData_Item_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ClipData_Item_Builder::from_jobject(obj)
  }
}

///|
pub fn ClipData_Item_Builder::set_intent_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_clip_data_item_builder__set_intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item$Builder", b"setIntentSender", b"(Landroid/content/IntentSender;)Landroid/content/ClipData$Item$Builder;",
  false,
)

///|
/// Sets the `IntentSender` for the item to be constructed.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item.Builder#setIntentSender(android.content.IntentSender)>
pub fn[T : IsIntentSender] ClipData_Item_Builder::set_intent_sender(
  self : ClipData_Item_Builder,
  intent_sender : T?,
) -> ClipData_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match intent_sender {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent_sender().as_jobject()
  }
  let value = m_clip_data_item_builder__set_intent_sender.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ClipData_Item_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ClipData_Item_Builder::from_jobject(obj)
  }
}

///|
pub fn ClipData_Item_Builder::set_intent_sender_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_clip_data_item_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item$Builder", b"setText", b"(Ljava/lang/CharSequence;)Landroid/content/ClipData$Item$Builder;",
  false,
)

///|
/// Sets the text for the item to be constructed.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item.Builder#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ClipData_Item_Builder::set_text(
  self : ClipData_Item_Builder,
  text : T,
) -> ClipData_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_clip_data_item_builder__set_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ClipData_Item_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ClipData_Item_Builder::from_jobject(obj)
  }
}

///|
pub fn ClipData_Item_Builder::set_text_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_clip_data_item_builder__set_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ClipData$Item$Builder", b"setUri", b"(Landroid/net/Uri;)Landroid/content/ClipData$Item$Builder;",
  false,
)

///|
/// Sets the URI for the item to be constructed.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ClipData.Item.Builder#setUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ClipData_Item_Builder::set_uri(
  self : ClipData_Item_Builder,
  uri : T?,
) -> ClipData_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  let value = m_clip_data_item_builder__set_uri.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ClipData_Item_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ClipData_Item_Builder::from_jobject(obj)
  }
}

///|
pub fn ClipData_Item_Builder::set_uri_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ClipData_Item_Builder::cast(
  obj : T,
) -> ClipData_Item_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
