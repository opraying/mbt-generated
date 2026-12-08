///|
/// An intent data matching group based on a URI's relative reference which includes the path, query and fragment.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup>
/// java: android.content.UriRelativeFilterGroup
pub struct UriRelativeFilterGroup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UriRelativeFilterGroup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UriRelativeFilterGroup with fn from_jobject(
  obj,
) {
  UriRelativeFilterGroup(obj)
}

///|
pub impl @JniRuntime.JavaObject for UriRelativeFilterGroup with fn static_class_name() {
  Some(b"android/content/UriRelativeFilterGroup")
}

///|
pub impl Eq for UriRelativeFilterGroup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UriRelativeFilterGroup with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UriRelativeFilterGroup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UriRelativeFilterGroup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UriRelativeFilterGroup with Eq::{equal, not_equal}

///|
pub extend UriRelativeFilterGroup with Hash::{hash_combine, hash}

///|
pub extend UriRelativeFilterGroup with Show::{output, to_string}

///|
pub impl @debug.Debug for UriRelativeFilterGroup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UriRelativeFilterGroup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UriRelativeFilterGroup with @debug.Debug::{to_repr}

///|
pub(open) trait IsUriRelativeFilterGroup {
  fn as_uri_relative_filter_group(Self) -> UriRelativeFilterGroup
}

///|
pub impl IsUriRelativeFilterGroup for UriRelativeFilterGroup with fn as_uri_relative_filter_group(
  self,
) {
  self
}

///|
pub extend UriRelativeFilterGroup with IsUriRelativeFilterGroup::{
  as_uri_relative_filter_group,
}

///|
pub impl @JavaLang.IsObject for UriRelativeFilterGroup with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UriRelativeFilterGroup with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup#ACTION_ALLOW>
pub const UriRelativeFilterGroup_ACTION_ALLOW : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup#ACTION_BLOCK>
pub const UriRelativeFilterGroup_ACTION_BLOCK : Int32 = 1

///|
let m_uri_relative_filter_group__action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilterGroup", b"getAction", b"()I", false,
)

///|
/// Return `UriRelativeFilterGroup#ACTION_ALLOW` if a URI is allowed when matched and `UriRelativeFilterGroup#ACTION_BLOCK` if a URI is blacked when matched.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup#getAction()>
pub fn UriRelativeFilterGroup::action(
  self : UriRelativeFilterGroup,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter_group__action.invoke_i32_0(self.0)
  value
}

///|
pub fn UriRelativeFilterGroup::action_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter_group__add_uri_relative_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilterGroup", b"addUriRelativeFilter", b"(Landroid/content/UriRelativeFilter;)V",
  false,
)

///|
/// Add a filter to the group.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup#addUriRelativeFilter(android.content.UriRelativeFilter)>
pub fn[T : IsUriRelativeFilter] UriRelativeFilterGroup::add_uri_relative_filter(
  self : UriRelativeFilterGroup,
  uri_relative_filter : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_uri_relative_filter_group__add_uri_relative_filter.invoke_void_obj(
    self.0,
    uri_relative_filter.as_uri_relative_filter().as_jobject(),
  )
}

///|
pub fn UriRelativeFilterGroup::add_uri_relative_filter_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter_group__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilterGroup", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UriRelativeFilterGroup::equals(
  self : UriRelativeFilterGroup,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_uri_relative_filter_group__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn UriRelativeFilterGroup::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter_group__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilterGroup", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup#hashCode()>
pub fn UriRelativeFilterGroup::hash_code(
  self : UriRelativeFilterGroup,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter_group__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn UriRelativeFilterGroup::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter_group__match_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilterGroup", b"matchData", b"(Landroid/net/Uri;)Z",
  false,
)

///|
/// Match all URI filter in this group against `Intent#getData()`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup#matchData(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] UriRelativeFilterGroup::match_data(
  self : UriRelativeFilterGroup,
  data : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter_group__match_data.invoke_bool_obj(
    self.0,
    data.as_uri().as_jobject(),
  )
  value
}

///|
pub fn UriRelativeFilterGroup::match_data_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter_group__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilterGroup", b"<init>", b"(I)V", false,
)

///|
/// New UriRelativeFilterGroup that matches a Intent data.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup#UriRelativeFilterGroup(int)>
pub fn UriRelativeFilterGroup::new(
  action : Int32,
) -> UriRelativeFilterGroup raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_uri_relative_filter_group__new.invoke_new_i32(action)
  match made {
    Some(obj) => UriRelativeFilterGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UriRelativeFilterGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn UriRelativeFilterGroup::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter_group__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilterGroup", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup#toString()>
pub fn UriRelativeFilterGroup::to_string_(
  self : UriRelativeFilterGroup,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter_group__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn UriRelativeFilterGroup::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter_group__uri_relative_filters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilterGroup", b"getUriRelativeFilters", b"()Ljava/util/Collection;",
  false,
)

///|
/// Returns a unmodifiable view of the UriRelativeFilters list in this group.
/// signature: ()Ljava/util/Collection<Landroid/content/UriRelativeFilter;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilterGroup#getUriRelativeFilters()>
pub fn UriRelativeFilterGroup::uri_relative_filters(
  self : UriRelativeFilterGroup,
) -> @JavaUtil.Collection[UriRelativeFilter] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter_group__uri_relative_filters.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
pub fn UriRelativeFilterGroup::uri_relative_filters_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] UriRelativeFilterGroup::cast(
  obj : T,
) -> UriRelativeFilterGroup? {
  @JniRuntime.cast(obj.as_jobject())
}
