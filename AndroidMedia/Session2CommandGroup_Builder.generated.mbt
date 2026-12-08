///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup.Builder>
/// java: android.media.Session2CommandGroup$Builder
pub struct Session2CommandGroup_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Session2CommandGroup_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Session2CommandGroup_Builder with fn from_jobject(
  obj,
) {
  Session2CommandGroup_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Session2CommandGroup_Builder with fn static_class_name() {
  Some(b"android/media/Session2CommandGroup$Builder")
}

///|
pub impl Eq for Session2CommandGroup_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Session2CommandGroup_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Session2CommandGroup_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Session2CommandGroup_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Session2CommandGroup_Builder with Eq::{equal, not_equal}

///|
pub extend Session2CommandGroup_Builder with Hash::{hash_combine, hash}

///|
pub extend Session2CommandGroup_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Session2CommandGroup_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Session2CommandGroup_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Session2CommandGroup_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSession2CommandGroup_Builder {
  fn as_session2command_group_builder(Self) -> Session2CommandGroup_Builder
}

///|
pub impl IsSession2CommandGroup_Builder for Session2CommandGroup_Builder with fn as_session2command_group_builder(
  self,
) {
  self
}

///|
pub extend Session2CommandGroup_Builder with IsSession2CommandGroup_Builder::{
  as_session2command_group_builder,
}

///|
pub impl @JavaLang.IsObject for Session2CommandGroup_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Session2CommandGroup_Builder with @JavaLang.IsObject::{as_object}

///|
let m_session2command_group_builder__add_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2CommandGroup$Builder", b"addCommand", b"(Landroid/media/Session2Command;)Landroid/media/Session2CommandGroup$Builder;",
  false,
)

///|
/// Adds a command to this command group.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup.Builder#addCommand(android.media.Session2Command)>
pub fn[T : IsSession2Command] Session2CommandGroup_Builder::add_command(
  self : Session2CommandGroup_Builder,
  command : T,
) -> Session2CommandGroup_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command_group_builder__add_command.invoke_obj_obj(
    self.0,
    command.as_session2command().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Session2CommandGroup_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Session2CommandGroup_Builder::from_jobject(obj)
  }
}

///|
pub fn Session2CommandGroup_Builder::add_command_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_group_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2CommandGroup$Builder", b"build", b"()Landroid/media/Session2CommandGroup;",
  false,
)

///|
/// Builds `Session2CommandGroup`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup.Builder#build()>
pub fn Session2CommandGroup_Builder::build(
  self : Session2CommandGroup_Builder,
) -> Session2CommandGroup raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command_group_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Session2CommandGroup::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Session2CommandGroup::from_jobject(obj)
  }
}

///|
pub fn Session2CommandGroup_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_group_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2CommandGroup$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup.Builder#Builder()>
pub fn Session2CommandGroup_Builder::new() -> Session2CommandGroup_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_session2command_group_builder__new.invoke_new_0()
  match made {
    Some(obj) => Session2CommandGroup_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Session2CommandGroup_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Session2CommandGroup_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_group_builder__new_session2command_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2CommandGroup$Builder", b"<init>", b"(Landroid/media/Session2CommandGroup;)V",
  false,
)

///|
/// Creates a new builder for `Session2CommandGroup` with commands copied from another `Session2CommandGroup` object.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup.Builder#Builder(android.media.Session2CommandGroup)>
pub fn[T : IsSession2CommandGroup] Session2CommandGroup_Builder::new_session2command_group(
  command_group : T,
) -> Session2CommandGroup_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_session2command_group_builder__new_session2command_group.invoke_new_obj(
    command_group.as_session2command_group().as_jobject(),
  )
  match made {
    Some(obj) => Session2CommandGroup_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Session2CommandGroup_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Session2CommandGroup_Builder::new_session2command_group_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_group_builder__remove_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2CommandGroup$Builder", b"removeCommand", b"(Landroid/media/Session2Command;)Landroid/media/Session2CommandGroup$Builder;",
  false,
)

///|
/// Removes a command from this group which matches given `command`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2CommandGroup.Builder#removeCommand(android.media.Session2Command)>
pub fn[T : IsSession2Command] Session2CommandGroup_Builder::remove_command(
  self : Session2CommandGroup_Builder,
  command : T,
) -> Session2CommandGroup_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command_group_builder__remove_command.invoke_obj_obj(
    self.0,
    command.as_session2command().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Session2CommandGroup_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Session2CommandGroup_Builder::from_jobject(obj)
  }
}

///|
pub fn Session2CommandGroup_Builder::remove_command_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Session2CommandGroup_Builder::cast(
  obj : T,
) -> Session2CommandGroup_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
