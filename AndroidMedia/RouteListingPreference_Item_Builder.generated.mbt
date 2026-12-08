///|
/// Builder for `Item`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item.Builder>
/// java: android.media.RouteListingPreference$Item$Builder
pub struct RouteListingPreference_Item_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference_Item_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference_Item_Builder with fn from_jobject(
  obj,
) {
  RouteListingPreference_Item_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference_Item_Builder with fn static_class_name() {
  Some(b"android/media/RouteListingPreference$Item$Builder")
}

///|
pub impl Eq for RouteListingPreference_Item_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RouteListingPreference_Item_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RouteListingPreference_Item_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RouteListingPreference_Item_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RouteListingPreference_Item_Builder with Eq::{equal, not_equal}

///|
pub extend RouteListingPreference_Item_Builder with Hash::{hash_combine, hash}

///|
pub extend RouteListingPreference_Item_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RouteListingPreference_Item_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RouteListingPreference_Item_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RouteListingPreference_Item_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRouteListingPreference_Item_Builder {
  fn as_route_listing_preference_item_builder(Self) -> RouteListingPreference_Item_Builder
}

///|
pub impl IsRouteListingPreference_Item_Builder for RouteListingPreference_Item_Builder with fn as_route_listing_preference_item_builder(
  self,
) {
  self
}

///|
pub extend RouteListingPreference_Item_Builder with IsRouteListingPreference_Item_Builder::{
  as_route_listing_preference_item_builder,
}

///|
pub impl @JavaLang.IsObject for RouteListingPreference_Item_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RouteListingPreference_Item_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_route_listing_preference_item_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item$Builder", b"build", b"()Landroid/media/RouteListingPreference$Item;",
  false,
)

///|
/// Creates and returns a new `Item` with the given parameters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item.Builder#build()>
pub fn RouteListingPreference_Item_Builder::build(
  self : RouteListingPreference_Item_Builder,
) -> RouteListingPreference_Item raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference_Item::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RouteListingPreference_Item::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference_Item_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item$Builder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructor.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item.Builder#Builder(java.lang.String)>
pub fn RouteListingPreference_Item_Builder::new(
  route_id : String,
) -> RouteListingPreference_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_route_listing_preference_item_builder__new.borrow_args(1)
  args.set_string(0, route_id)
  let made = m_route_listing_preference_item_builder__new.invoke_new(args)
  args.drop_locals()
  m_route_listing_preference_item_builder__new.release_args()
  match made {
    Some(obj) => RouteListingPreference_Item_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference_Item_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn RouteListingPreference_Item_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item_builder__set_custom_subtext_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item$Builder", b"setCustomSubtextMessage",
  b"(Ljava/lang/CharSequence;)Landroid/media/RouteListingPreference$Item$Builder;",
  false,
)

///|
/// See `Item#getCustomSubtextMessage()`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item.Builder#setCustomSubtextMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RouteListingPreference_Item_Builder::set_custom_subtext_message(
  self : RouteListingPreference_Item_Builder,
  custom_subtext_message : T,
) -> RouteListingPreference_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item_builder__set_custom_subtext_message.invoke_obj_obj(
    self.0,
    custom_subtext_message.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference_Item_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RouteListingPreference_Item_Builder::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference_Item_Builder::set_custom_subtext_message_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item_builder__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item$Builder", b"setFlags", b"(I)Landroid/media/RouteListingPreference$Item$Builder;",
  false,
)

///|
/// See `Item#getFlags()`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item.Builder#setFlags(int)>
pub fn RouteListingPreference_Item_Builder::set_flags(
  self : RouteListingPreference_Item_Builder,
  flags : Int32,
) -> RouteListingPreference_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item_builder__set_flags.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference_Item_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RouteListingPreference_Item_Builder::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference_Item_Builder::set_flags_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item_builder__set_selection_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item$Builder", b"setSelectionBehavior",
  b"(I)Landroid/media/RouteListingPreference$Item$Builder;", false,
)

///|
/// See `Item#getSelectionBehavior()`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item.Builder#setSelectionBehavior(int)>
pub fn RouteListingPreference_Item_Builder::set_selection_behavior(
  self : RouteListingPreference_Item_Builder,
  selection_behavior : Int32,
) -> RouteListingPreference_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item_builder__set_selection_behavior.invoke_obj_i32(
    self.0,
    selection_behavior,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference_Item_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RouteListingPreference_Item_Builder::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference_Item_Builder::set_selection_behavior_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item_builder__set_sub_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item$Builder", b"setSubText", b"(I)Landroid/media/RouteListingPreference$Item$Builder;",
  false,
)

///|
/// See `Item#getSubText()`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item.Builder#setSubText(int)>
pub fn RouteListingPreference_Item_Builder::set_sub_text(
  self : RouteListingPreference_Item_Builder,
  sub_text : Int32,
) -> RouteListingPreference_Item_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item_builder__set_sub_text.invoke_obj_i32(
    self.0,
    sub_text,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference_Item_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RouteListingPreference_Item_Builder::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference_Item_Builder::set_sub_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] RouteListingPreference_Item_Builder::cast(
  obj : T,
) -> RouteListingPreference_Item_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
