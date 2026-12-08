///|
/// Manages any creation, deletion for `Profile`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProfileStore>
/// java: androidx.webkit.ProfileStore
pub struct ProfileStore(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProfileStore with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProfileStore with fn from_jobject(obj) {
  ProfileStore(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProfileStore with fn static_class_name() {
  Some(b"androidx/webkit/ProfileStore")
}

///|
pub impl Eq for ProfileStore with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProfileStore with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProfileStore with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProfileStore with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProfileStore with Eq::{equal, not_equal}

///|
pub extend ProfileStore with Hash::{hash_combine, hash}

///|
pub extend ProfileStore with Show::{output, to_string}

///|
pub impl @debug.Debug for ProfileStore with fn to_repr(self) {
  @debug.Repr::opaque_("ProfileStore", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ProfileStore with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfileStore {
  fn as_profile_store(Self) -> ProfileStore
}

///|
pub impl IsProfileStore for ProfileStore with fn as_profile_store(self) {
  self
}

///|
pub extend ProfileStore with IsProfileStore::{as_profile_store}

///|
pub impl @JavaLang.IsObject for ProfileStore with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProfileStore with @JavaLang.IsObject::{as_object}

///|
let m_profile_store__all_profile_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProfileStore", b"getAllProfileNames", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the names of all available profiles.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProfileStore#getAllProfileNames()>
pub fn ProfileStore::all_profile_names(
  self : ProfileStore,
) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_profile_store__all_profile_names.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_profile_store__delete_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProfileStore", b"deleteProfile", b"(Ljava/lang/String;)Z", false,
)

///|
/// Deletes the profile data associated with the name.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProfileStore#deleteProfile(java.lang.String)>
pub fn ProfileStore::delete_profile(self : ProfileStore, name : String) -> Bool {
  let args = m_profile_store__delete_profile.borrow_args(1)
  args.set_string(0, name)
  let value = m_profile_store__delete_profile.invoke_bool(self.0, args)
  args.drop_locals()
  m_profile_store__delete_profile.release_args()
  value
}

///|
let m_profile_store__get_or_create_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProfileStore", b"getOrCreateProfile", b"(Ljava/lang/String;)Landroidx/webkit/Profile;",
  false,
)

///|
/// Returns a profile with the given name, creating if needed.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProfileStore#getOrCreateProfile(java.lang.String)>
pub fn ProfileStore::get_or_create_profile(
  self : ProfileStore,
  name : String,
) -> Profile {
  let args = m_profile_store__get_or_create_profile.borrow_args(1)
  args.set_string(0, name)
  let value = m_profile_store__get_or_create_profile.invoke_obj(self.0, args)
  args.drop_locals()
  m_profile_store__get_or_create_profile.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Profile::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Profile::from_jobject(obj)
  }
}

///|
let m_profile_store__get_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProfileStore", b"getProfile", b"(Ljava/lang/String;)Landroidx/webkit/Profile;",
  false,
)

///|
/// Returns a profile with the given name, if it exists.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProfileStore#getProfile(java.lang.String)>
pub fn ProfileStore::get_profile(
  self : ProfileStore,
  name : String,
) -> Profile? {
  let args = m_profile_store__get_profile.borrow_args(1)
  args.set_string(0, name)
  let value = m_profile_store__get_profile.invoke_obj(self.0, args)
  args.drop_locals()
  m_profile_store__get_profile.release_args()
  match value {
    None => None
    Some(obj) => Some(Profile::from_jobject(obj))
  }
}

///|
let m_profile_store__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProfileStore", b"getInstance", b"()Landroidx/webkit/ProfileStore;",
  true,
)

///|
/// Returns the production instance of ProfileStore.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProfileStore#getInstance()>
pub fn ProfileStore::instance() -> ProfileStore {
  let value = m_profile_store__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ProfileStore::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProfileStore::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProfileStore::cast(obj : T) -> ProfileStore? {
  @JniRuntime.cast(obj.as_jobject())
}
