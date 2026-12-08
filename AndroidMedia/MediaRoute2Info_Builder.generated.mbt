///|
/// Builder for `MediaRoute2Info media route info`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder>
/// java: android.media.MediaRoute2Info$Builder
pub struct MediaRoute2Info_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRoute2Info_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRoute2Info_Builder with fn from_jobject(
  obj,
) {
  MediaRoute2Info_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRoute2Info_Builder with fn static_class_name() {
  Some(b"android/media/MediaRoute2Info$Builder")
}

///|
pub impl Eq for MediaRoute2Info_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRoute2Info_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRoute2Info_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRoute2Info_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRoute2Info_Builder with Eq::{equal, not_equal}

///|
pub extend MediaRoute2Info_Builder with Hash::{hash_combine, hash}

///|
pub extend MediaRoute2Info_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRoute2Info_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRoute2Info_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRoute2Info_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRoute2Info_Builder {
  fn as_media_route2info_builder(Self) -> MediaRoute2Info_Builder
}

///|
pub impl IsMediaRoute2Info_Builder for MediaRoute2Info_Builder with fn as_media_route2info_builder(
  self,
) {
  self
}

///|
pub extend MediaRoute2Info_Builder with IsMediaRoute2Info_Builder::{
  as_media_route2info_builder,
}

///|
pub impl @JavaLang.IsObject for MediaRoute2Info_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRoute2Info_Builder with @JavaLang.IsObject::{as_object}

///|
let m_media_route2info_builder__add_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"addFeature", b"(Ljava/lang/String;)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Adds a feature for the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#addFeature(java.lang.String)>
pub fn MediaRoute2Info_Builder::add_feature(
  self : MediaRoute2Info_Builder,
  feature : String,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2info_builder__add_feature.borrow_args(1)
  args.set_string(0, feature)
  let value = m_media_route2info_builder__add_feature.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_route2info_builder__add_feature.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::add_feature_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__add_features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"addFeatures", b"(Ljava/util/Collection;)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Adds features for the route.
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)Landroid/media/MediaRoute2Info$Builder;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#addFeatures(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] MediaRoute2Info_Builder::add_features(
  self : MediaRoute2Info_Builder,
  features : T,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info_builder__add_features.invoke_obj_obj(
    self.0,
    features.as_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::add_features_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"build", b"()Landroid/media/MediaRoute2Info;",
  false,
)

///|
/// Builds the `MediaRoute2Info media route info`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#build()>
pub fn MediaRoute2Info_Builder::build(
  self : MediaRoute2Info_Builder,
) -> MediaRoute2Info raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::build_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__clear_features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"clearFeatures", b"()Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Clears the features of the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#clearFeatures()>
pub fn MediaRoute2Info_Builder::clear_features(
  self : MediaRoute2Info_Builder,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info_builder__clear_features.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::clear_features_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"<init>", b"(Landroid/media/MediaRoute2Info;)V",
  false,
)

///|
/// Constructor for builder to create `MediaRoute2Info` with existing `MediaRoute2Info` instance.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#Builder(android.media.MediaRoute2Info)>
pub fn[T : IsMediaRoute2Info] MediaRoute2Info_Builder::new(
  route_info : T,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_media_route2info_builder__new.invoke_new_obj(
    route_info.as_media_route2info().as_jobject(),
  )
  match made {
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaRoute2Info_Builder::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__new_string_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"<init>", b"(Ljava/lang/String;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Constructor for builder to create `MediaRoute2Info`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#Builder(java.lang.String,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaRoute2Info_Builder::new_string_char_sequence(
  id : String,
  name : T,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2info_builder__new_string_char_sequence.borrow_args(2)
  args.set_string(0, id)
  let held1 = name.to_char_sequence()
  args.set_obj(1, held1)
  let made = m_media_route2info_builder__new_string_char_sequence.invoke_new(
    args,
  )
  args.drop_locals()
  m_media_route2info_builder__new_string_char_sequence.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaRoute2Info_Builder::new_string_char_sequence_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__set_client_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setClientPackageName", b"(Ljava/lang/String;)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the package name of the app using the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setClientPackageName(java.lang.String)>
pub fn MediaRoute2Info_Builder::set_client_package_name(
  self : MediaRoute2Info_Builder,
  package_name : String?,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_route2info_builder__set_client_package_name.borrow_args(1)
  args.set_string_opt(0, package_name)
  let value = m_media_route2info_builder__set_client_package_name.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_route2info_builder__set_client_package_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_client_package_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__set_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setConnectionState", b"(I)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the route's connection state.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setConnectionState(int)>
pub fn MediaRoute2Info_Builder::set_connection_state(
  self : MediaRoute2Info_Builder,
  connection_state : Int32,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info_builder__set_connection_state.invoke_obj_i32(
    self.0,
    connection_state,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_connection_state_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__set_deduplication_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setDeduplicationIds", b"(Ljava/util/Set;)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the `MediaRoute2Info#getDeduplicationIds() deduplication IDs` of the route.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Landroid/media/MediaRoute2Info$Builder;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setDeduplicationIds(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] MediaRoute2Info_Builder::set_deduplication_ids(
  self : MediaRoute2Info_Builder,
  id : T,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_route2info_builder__set_deduplication_ids.invoke_obj_obj(
    self.0,
    id.as_set().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_deduplication_ids_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_route2info_builder__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setDescription", b"(Ljava/lang/CharSequence;)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the user-visible description of the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaRoute2Info_Builder::set_description(
  self : MediaRoute2Info_Builder,
  description : T,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info_builder__set_description.invoke_obj_obj(
    self.0,
    description.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_description_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets a bundle of extras for the route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaRoute2Info_Builder::set_extras(
  self : MediaRoute2Info_Builder,
  extras : T?,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_media_route2info_builder__set_extras.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_extras_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__set_icon_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setIconUri", b"(Landroid/net/Uri;)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the URI of the icon representing this route.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setIconUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] MediaRoute2Info_Builder::set_icon_uri(
  self : MediaRoute2Info_Builder,
  icon_uri : T?,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match icon_uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  let value = m_media_route2info_builder__set_icon_uri.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_icon_uri_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__set_suitability_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setSuitabilityStatus", b"(I)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets route suitability status.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setSuitabilityStatus(int)>
pub fn MediaRoute2Info_Builder::set_suitability_status(
  self : MediaRoute2Info_Builder,
  suitability_status : Int32,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_route2info_builder__set_suitability_status.invoke_obj_i32(
    self.0,
    suitability_status,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_suitability_status_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_route2info_builder__set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setType", b"(I)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the route's type.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setType(int)>
pub fn MediaRoute2Info_Builder::set_type(
  self : MediaRoute2Info_Builder,
  type_ : Int32,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_route2info_builder__set_type.invoke_obj_i32(self.0, type_)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_route2info_builder__set_visibility_public : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setVisibilityPublic", b"()Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the visibility of this route to public.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setVisibilityPublic()>
pub fn MediaRoute2Info_Builder::set_visibility_public(
  self : MediaRoute2Info_Builder,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_route2info_builder__set_visibility_public.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_visibility_public_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_route2info_builder__set_visibility_restricted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setVisibilityRestricted", b"(Ljava/util/Set;)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the visibility of this route to restricted.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Landroid/media/MediaRoute2Info$Builder;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setVisibilityRestricted(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] MediaRoute2Info_Builder::set_visibility_restricted(
  self : MediaRoute2Info_Builder,
  allowed_packages : T,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_route2info_builder__set_visibility_restricted.invoke_obj_obj(
    self.0,
    allowed_packages.as_set().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_visibility_restricted_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_route2info_builder__set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setVolume", b"(I)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the route's current volume, or 0 if unknown.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setVolume(int)>
pub fn MediaRoute2Info_Builder::set_volume(
  self : MediaRoute2Info_Builder,
  volume : Int32,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info_builder__set_volume.invoke_obj_i32(
    self.0,
    volume,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_volume_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__set_volume_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setVolumeHandling", b"(I)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the route's volume handling.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setVolumeHandling(int)>
pub fn MediaRoute2Info_Builder::set_volume_handling(
  self : MediaRoute2Info_Builder,
  volume_handling : Int32,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info_builder__set_volume_handling.invoke_obj_i32(
    self.0,
    volume_handling,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_volume_handling_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_route2info_builder__set_volume_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRoute2Info$Builder", b"setVolumeMax", b"(I)Landroid/media/MediaRoute2Info$Builder;",
  false,
)

///|
/// Sets the route's maximum volume, or 0 if unknown.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRoute2Info.Builder#setVolumeMax(int)>
pub fn MediaRoute2Info_Builder::set_volume_max(
  self : MediaRoute2Info_Builder,
  volume_max : Int32,
) -> MediaRoute2Info_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_route2info_builder__set_volume_max.invoke_obj_i32(
    self.0,
    volume_max,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaRoute2Info_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaRoute2Info_Builder::from_jobject(obj)
  }
}

///|
pub fn MediaRoute2Info_Builder::set_volume_max_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRoute2Info_Builder::cast(
  obj : T,
) -> MediaRoute2Info_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
