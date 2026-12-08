///|
/// Allows applications to customize the list of routes used for media routing (for example, in the System UI Output Switcher).
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference>
/// java: android.media.RouteListingPreference
pub struct RouteListingPreference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference with fn from_jobject(
  obj,
) {
  RouteListingPreference(obj)
}

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference with fn static_class_name() {
  Some(b"android/media/RouteListingPreference")
}

///|
pub impl Eq for RouteListingPreference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RouteListingPreference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RouteListingPreference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RouteListingPreference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RouteListingPreference with Eq::{equal, not_equal}

///|
pub extend RouteListingPreference with Hash::{hash_combine, hash}

///|
pub extend RouteListingPreference with Show::{output, to_string}

///|
pub impl @debug.Debug for RouteListingPreference with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RouteListingPreference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RouteListingPreference with @debug.Debug::{to_repr}

///|
pub(open) trait IsRouteListingPreference {
  fn as_route_listing_preference(Self) -> RouteListingPreference
}

///|
pub impl IsRouteListingPreference for RouteListingPreference with fn as_route_listing_preference(
  self,
) {
  self
}

///|
pub extend RouteListingPreference with IsRouteListingPreference::{
  as_route_listing_preference,
}

///|
pub impl @AndroidOs.IsParcelable for RouteListingPreference with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RouteListingPreference with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for RouteListingPreference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RouteListingPreference with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference#ACTION_TRANSFER_MEDIA>
pub const RouteListingPreference_ACTION_TRANSFER_MEDIA : String = "android.media.action.TRANSFER_MEDIA"

///|
let f_route_listing_preference__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/RouteListingPreference", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/RouteListingPreference;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference#CREATOR>
pub fn RouteListingPreference::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_route_listing_preference__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference#EXTRA_ROUTE_ID>
pub const RouteListingPreference_EXTRA_ROUTE_ID : String = "android.media.extra.ROUTE_ID"

///|
let m_route_listing_preference__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference#describeContents()>
pub fn RouteListingPreference::describe_contents(
  self : RouteListingPreference,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn RouteListingPreference::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RouteListingPreference::equals(
  self : RouteListingPreference,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
pub fn RouteListingPreference::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference#hashCode()>
pub fn RouteListingPreference::hash_code(
  self : RouteListingPreference,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn RouteListingPreference::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference__items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference", b"getItems", b"()Ljava/util/List;", false,
)

///|
/// Returns an unmodifiable list containing the `Item items` that the app wants to be listed for media routing.
/// signature: ()Ljava/util/List<Landroid/media/RouteListingPreference$Item;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference#getItems()>
pub fn RouteListingPreference::items(
  self : RouteListingPreference,
) -> @JavaUtil.List[RouteListingPreference_Item] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference__items.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference::items_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference__linked_item_component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference", b"getLinkedItemComponentName", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Returns a `ComponentName` for navigating to the application.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference#getLinkedItemComponentName()>
pub fn RouteListingPreference::linked_item_component_name(
  self : RouteListingPreference,
) -> @AndroidContent.ComponentName? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference__linked_item_component_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
pub fn RouteListingPreference::linked_item_component_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference__use_system_ordering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference", b"getUseSystemOrdering", b"()Z", false,
)

///|
/// Returns true if the application would like media route listing to use the system's ordering strategy, or false if the application would like route listing to respect the ordering obtained
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference#getUseSystemOrdering()>
pub fn RouteListingPreference::use_system_ordering(
  self : RouteListingPreference,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference__use_system_ordering.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn RouteListingPreference::use_system_ordering_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RouteListingPreference::write_to_parcel(
  self : RouteListingPreference,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_route_listing_preference__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn RouteListingPreference::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] RouteListingPreference::cast(
  obj : T,
) -> RouteListingPreference? {
  @JniRuntime.cast(obj.as_jobject())
}
