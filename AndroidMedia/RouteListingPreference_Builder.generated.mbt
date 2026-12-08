///|
/// Builder for `RouteListingPreference`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Builder>
/// java: android.media.RouteListingPreference$Builder
pub struct RouteListingPreference_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference_Builder with fn from_jobject(
  obj,
) {
  RouteListingPreference_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RouteListingPreference_Builder with fn static_class_name() {
  Some(b"android/media/RouteListingPreference$Builder")
}

///|
pub impl Eq for RouteListingPreference_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RouteListingPreference_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RouteListingPreference_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RouteListingPreference_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RouteListingPreference_Builder with Eq::{equal, not_equal}

///|
pub extend RouteListingPreference_Builder with Hash::{hash_combine, hash}

///|
pub extend RouteListingPreference_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RouteListingPreference_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RouteListingPreference_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RouteListingPreference_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRouteListingPreference_Builder {
  fn as_route_listing_preference_builder(Self) -> RouteListingPreference_Builder
}

///|
pub impl IsRouteListingPreference_Builder for RouteListingPreference_Builder with fn as_route_listing_preference_builder(
  self,
) {
  self
}

///|
pub extend RouteListingPreference_Builder with IsRouteListingPreference_Builder::{
  as_route_listing_preference_builder,
}

///|
pub impl @JavaLang.IsObject for RouteListingPreference_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RouteListingPreference_Builder with @JavaLang.IsObject::{as_object}

///|
let m_route_listing_preference_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Builder", b"build", b"()Landroid/media/RouteListingPreference;",
  false,
)

///|
/// Creates and returns a new `RouteListingPreference` instance with the given parameters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Builder#build()>
pub fn RouteListingPreference_Builder::build(
  self : RouteListingPreference_Builder,
) -> RouteListingPreference raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RouteListingPreference::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Builder", b"<init>", b"()V", false,
)

///|
/// Creates a new instance with default values (documented in the setters).
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Builder#Builder()>
pub fn RouteListingPreference_Builder::new() -> RouteListingPreference_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_route_listing_preference_builder__new.invoke_new_0()
  match made {
    Some(obj) => RouteListingPreference_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RouteListingPreference_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_builder__set_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Builder", b"setItems", b"(Ljava/util/List;)Landroid/media/RouteListingPreference$Builder;",
  false,
)

///|
/// See `#getItems()`
/// signature: (Ljava/util/List<Landroid/media/RouteListingPreference$Item;>;)Landroid/media/RouteListingPreference$Builder;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Builder#setItems(java.util.List)>
pub fn[T : @JavaUtil.IsList] RouteListingPreference_Builder::set_items(
  self : RouteListingPreference_Builder,
  items : T,
) -> RouteListingPreference_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_route_listing_preference_builder__set_items.invoke_obj_obj(
    self.0,
    items.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RouteListingPreference_Builder::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference_Builder::set_items_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_builder__set_linked_item_component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Builder", b"setLinkedItemComponentName",
  b"(Landroid/content/ComponentName;)Landroid/media/RouteListingPreference$Builder;",
  false,
)

///|
/// See `#getLinkedItemComponentName()`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Builder#setLinkedItemComponentName(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] RouteListingPreference_Builder::set_linked_item_component_name(
  self : RouteListingPreference_Builder,
  linked_item_component_name : T?,
) -> RouteListingPreference_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match linked_item_component_name {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  let value = m_route_listing_preference_builder__set_linked_item_component_name.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RouteListingPreference_Builder::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference_Builder::set_linked_item_component_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_route_listing_preference_builder__set_use_system_ordering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteListingPreference$Builder", b"setUseSystemOrdering", b"(Z)Landroid/media/RouteListingPreference$Builder;",
  false,
)

///|
/// See `#getUseSystemOrdering()`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteListingPreference.Builder#setUseSystemOrdering(boolean)>
pub fn RouteListingPreference_Builder::set_use_system_ordering(
  self : RouteListingPreference_Builder,
  use_system_ordering : Bool,
) -> RouteListingPreference_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_route_listing_preference_builder__set_use_system_ordering.borrow_args(
    1,
  )
  args.set_bool(0, use_system_ordering)
  let value = m_route_listing_preference_builder__set_use_system_ordering.invoke_obj(
    self.0,
    args,
  )
  m_route_listing_preference_builder__set_use_system_ordering.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteListingPreference_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RouteListingPreference_Builder::from_jobject(obj)
  }
}

///|
pub fn RouteListingPreference_Builder::set_use_system_ordering_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] RouteListingPreference_Builder::cast(
  obj : T,
) -> RouteListingPreference_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
