///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/CurrentUserStyleRepository>
/// java: androidx.wear.watchface.style.CurrentUserStyleRepository
pub struct CurrentUserStyleRepository(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CurrentUserStyleRepository with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CurrentUserStyleRepository with fn from_jobject(
  obj,
) {
  CurrentUserStyleRepository(obj)
}

///|
pub impl @JniRuntime.JavaObject for CurrentUserStyleRepository with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/CurrentUserStyleRepository")
}

///|
pub impl Eq for CurrentUserStyleRepository with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CurrentUserStyleRepository with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CurrentUserStyleRepository with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CurrentUserStyleRepository with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CurrentUserStyleRepository with Eq::{equal, not_equal}

///|
pub extend CurrentUserStyleRepository with Hash::{hash_combine, hash}

///|
pub extend CurrentUserStyleRepository with Show::{output, to_string}

///|
pub impl @debug.Debug for CurrentUserStyleRepository with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CurrentUserStyleRepository",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CurrentUserStyleRepository with @debug.Debug::{to_repr}

///|
pub(open) trait IsCurrentUserStyleRepository {
  fn as_current_user_style_repository(Self) -> CurrentUserStyleRepository
}

///|
pub impl IsCurrentUserStyleRepository for CurrentUserStyleRepository with fn as_current_user_style_repository(
  self,
) {
  self
}

///|
pub extend CurrentUserStyleRepository with IsCurrentUserStyleRepository::{
  as_current_user_style_repository,
}

///|
pub impl @JavaLang.IsObject for CurrentUserStyleRepository with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CurrentUserStyleRepository with @JavaLang.IsObject::{as_object}

///|
let m_current_user_style_repository__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/CurrentUserStyleRepository", b"<init>", b"(Landroidx/wear/watchface/style/UserStyleSchema;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/CurrentUserStyleRepository#CurrentUserStyleRepository(androidx.wear.watchface.style.UserStyleSchema)>
pub fn[T : IsUserStyleSchema] CurrentUserStyleRepository::new(
  schema : T,
) -> CurrentUserStyleRepository {
  let made = m_current_user_style_repository__new.invoke_new_obj(
    schema.as_user_style_schema().as_jobject(),
  )
  match made {
    Some(obj) => CurrentUserStyleRepository::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CurrentUserStyleRepository::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_current_user_style_repository__schema : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/CurrentUserStyleRepository", b"getSchema", b"()Landroidx/wear/watchface/style/UserStyleSchema;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/CurrentUserStyleRepository#getSchema()>
pub fn CurrentUserStyleRepository::schema(
  self : CurrentUserStyleRepository,
) -> UserStyleSchema {
  let value = m_current_user_style_repository__schema.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleSchema::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleSchema::from_jobject(obj)
  }
}

///|
let m_current_user_style_repository__update_user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/CurrentUserStyleRepository", b"updateUserStyle",
  b"(Landroidx/wear/watchface/style/UserStyle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/CurrentUserStyleRepository#updateUserStyle(androidx.wear.watchface.style.UserStyle)>
pub fn[T : IsUserStyle] CurrentUserStyleRepository::update_user_style(
  self : CurrentUserStyleRepository,
  new_user_style : T,
) -> Unit {
  m_current_user_style_repository__update_user_style.invoke_void_obj(
    self.0,
    new_user_style.as_user_style().as_jobject(),
  )
}

///|
let m_current_user_style_repository__update_user_style_for_screenshot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/CurrentUserStyleRepository", b"updateUserStyleForScreenshot",
  b"(Landroidx/wear/watchface/style/UserStyle;)Ljava/lang/AutoCloseable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/CurrentUserStyleRepository#updateUserStyleForScreenshot(androidx.wear.watchface.style.UserStyle)>
pub fn[T : IsUserStyle] CurrentUserStyleRepository::update_user_style_for_screenshot(
  self : CurrentUserStyleRepository,
  new_user_style : T,
) -> @JavaLang.AutoCloseable {
  let value = m_current_user_style_repository__update_user_style_for_screenshot.invoke_obj_obj(
    self.0,
    new_user_style.as_user_style().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.AutoCloseable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.AutoCloseable::from_jobject(obj)
  }
}

///|
let m_current_user_style_repository__user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/CurrentUserStyleRepository", b"getUserStyle", b"()Lkotlinx/coroutines/flow/StateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/StateFlow<Landroidx/wear/watchface/style/UserStyle;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/CurrentUserStyleRepository#getUserStyle()>
pub fn CurrentUserStyleRepository::user_style(
  self : CurrentUserStyleRepository,
) -> @KotlinxCoroutinesFlow.StateFlow[UserStyle] {
  let value = m_current_user_style_repository__user_style.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.StateFlow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.StateFlow::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CurrentUserStyleRepository::cast(
  obj : T,
) -> CurrentUserStyleRepository? {
  @JniRuntime.cast(obj.as_jobject())
}
