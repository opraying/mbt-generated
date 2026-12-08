///|
/// Holds preference information for a specific route in a `RouteListingPreference`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item>
/// java: android.media.RouteListingPreference$Item
pub struct RouteListingPreference_Item(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference_Item with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference_Item with fn from_jobject(
  obj,
) {
  RouteListingPreference_Item(obj)
}

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference_Item with fn static_class_name() {
  Some(b"android/media/RouteListingPreference$Item")
}

///|
pub impl Eq for RouteListingPreference_Item with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RouteListingPreference_Item with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RouteListingPreference_Item with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RouteListingPreference_Item with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RouteListingPreference_Item with Eq::{equal, not_equal}

///|
pub extend RouteListingPreference_Item with Hash::{hash_combine, hash}

///|
pub extend RouteListingPreference_Item with Show::{output, to_string}

///|
pub impl @debug.Debug for RouteListingPreference_Item with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RouteListingPreference_Item",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RouteListingPreference_Item with @debug.Debug::{to_repr}

///|
pub(open) trait IsRouteListingPreference_Item {
  fn as_route_listing_preference_item(Self) -> RouteListingPreference_Item
}

///|
pub impl IsRouteListingPreference_Item for RouteListingPreference_Item with fn as_route_listing_preference_item(
  self,
) {
  self
}

///|
pub extend RouteListingPreference_Item with IsRouteListingPreference_Item::{
  as_route_listing_preference_item,
}

///|
pub impl @AndroidOs.IsParcelable for RouteListingPreference_Item with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RouteListingPreference_Item with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for RouteListingPreference_Item with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RouteListingPreference_Item with @JavaLang.IsObject::{as_object}

///|
let f_route_listing_preference_item__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/RouteListingPreference$Item", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/RouteListingPreference$Item;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#CREATOR>
pub fn RouteListingPreference_Item::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_route_listing_preference_item__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference_Item::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#FLAG_ONGOING_SESSION>
pub const RouteListingPreference_Item_FLAG_ONGOING_SESSION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#FLAG_ONGOING_SESSION_MANAGED>
pub const RouteListingPreference_Item_FLAG_ONGOING_SESSION_MANAGED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#FLAG_SUGGESTED>
pub const RouteListingPreference_Item_FLAG_SUGGESTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SELECTION_BEHAVIOR_GO_TO_APP>
pub const RouteListingPreference_Item_SELECTION_BEHAVIOR_GO_TO_APP : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SELECTION_BEHAVIOR_NONE>
pub const RouteListingPreference_Item_SELECTION_BEHAVIOR_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SELECTION_BEHAVIOR_TRANSFER>
pub const RouteListingPreference_Item_SELECTION_BEHAVIOR_TRANSFER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SUBTEXT_AD_ROUTING_DISALLOWED>
pub const RouteListingPreference_Item_SUBTEXT_AD_ROUTING_DISALLOWED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SUBTEXT_CUSTOM>
pub const RouteListingPreference_Item_SUBTEXT_CUSTOM : Int32 = 10000

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SUBTEXT_DEVICE_LOW_POWER>
pub const RouteListingPreference_Item_SUBTEXT_DEVICE_LOW_POWER : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SUBTEXT_DOWNLOADED_CONTENT_ROUTING_DISALLOWED>
pub const RouteListingPreference_Item_SUBTEXT_DOWNLOADED_CONTENT_ROUTING_DISALLOWED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SUBTEXT_ERROR_UNKNOWN>
pub const RouteListingPreference_Item_SUBTEXT_ERROR_UNKNOWN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SUBTEXT_NONE>
pub const RouteListingPreference_Item_SUBTEXT_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SUBTEXT_SUBSCRIPTION_REQUIRED>
pub const RouteListingPreference_Item_SUBTEXT_SUBSCRIPTION_REQUIRED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SUBTEXT_TRACK_UNSUPPORTED>
pub const RouteListingPreference_Item_SUBTEXT_TRACK_UNSUPPORTED : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#SUBTEXT_UNAUTHORIZED>
pub const RouteListingPreference_Item_SUBTEXT_UNAUTHORIZED : Int32 = 6

///|
let m_route_listing_preference_item__custom_subtext_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item", b"getCustomSubtextMessage", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns a human-readable `CharSequence` providing the subtext for the corresponding route.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#getCustomSubtextMessage()>
pub fn RouteListingPreference_Item::custom_subtext_message(
  self : RouteListingPreference_Item,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item__custom_subtext_message.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn RouteListingPreference_Item::custom_subtext_message_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#describeContents()>
pub fn RouteListingPreference_Item::describe_contents(
  self : RouteListingPreference_Item,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn RouteListingPreference_Item::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RouteListingPreference_Item::equals(
  self : RouteListingPreference_Item,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
pub fn RouteListingPreference_Item::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item", b"getFlags", b"()I", false,
)

///|
/// Returns the flags associated to the route that corresponds to this item.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#getFlags()>
pub fn RouteListingPreference_Item::flags(
  self : RouteListingPreference_Item,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item__flags.invoke_i32_0(self.0)
  value
}

///|
pub fn RouteListingPreference_Item::flags_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#hashCode()>
pub fn RouteListingPreference_Item::hash_code(
  self : RouteListingPreference_Item,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn RouteListingPreference_Item::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item__route_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item", b"getRouteId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the id of the route that corresponds to this route listing preference item.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#getRouteId()>
pub fn RouteListingPreference_Item::route_id(
  self : RouteListingPreference_Item,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item__route_id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn RouteListingPreference_Item::route_id_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item__selection_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item", b"getSelectionBehavior", b"()I",
  false,
)

///|
/// Returns the behavior that the corresponding route has if the user selects it.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#getSelectionBehavior()>
pub fn RouteListingPreference_Item::selection_behavior(
  self : RouteListingPreference_Item,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item__selection_behavior.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn RouteListingPreference_Item::selection_behavior_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item__sub_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item", b"getSubText", b"()I", false,
)

///|
/// Returns the type of subtext associated to this route.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#getSubText()>
pub fn RouteListingPreference_Item::sub_text(
  self : RouteListingPreference_Item,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_item__sub_text.invoke_i32_0(self.0)
  value
}

///|
pub fn RouteListingPreference_Item::sub_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_item__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Item", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Item#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RouteListingPreference_Item::write_to_parcel(
  self : RouteListingPreference_Item,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_route_listing_preference_item__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn RouteListingPreference_Item::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] RouteListingPreference_Item::cast(
  obj : T,
) -> RouteListingPreference_Item? {
  @JniRuntime.cast(obj.as_jobject())
}
