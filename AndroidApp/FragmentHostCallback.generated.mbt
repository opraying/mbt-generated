///|
/// Integration points with the Fragment host.
/// signature: <E:Ljava/lang/Object;>Landroid/app/FragmentContainer;
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback>
/// java: android.app.FragmentHostCallback
pub struct FragmentHostCallback[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for FragmentHostCallback[E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for FragmentHostCallback[E] with fn from_jobject(
  obj,
) {
  FragmentHostCallback(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for FragmentHostCallback[E] with fn static_class_name() {
  Some(b"android/app/FragmentHostCallback")
}

///|
pub impl[E] Eq for FragmentHostCallback[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for FragmentHostCallback[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for FragmentHostCallback[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentHostCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentHostCallback with Eq::{equal, not_equal}

///|
pub extend FragmentHostCallback with Hash::{hash_combine, hash}

///|
pub extend FragmentHostCallback with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for FragmentHostCallback[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentHostCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentHostCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentHostCallback {
  fn as_fragment_host_callback(Self) -> FragmentHostCallback[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[E] IsFragmentHostCallback for FragmentHostCallback[E] with fn as_fragment_host_callback(
  self,
) {
  FragmentHostCallback::from_jobject(self.0)
}

///|
pub extend FragmentHostCallback with IsFragmentHostCallback::{
  as_fragment_host_callback,
}

///|
pub impl[E] IsFragmentContainer for FragmentHostCallback[E] with fn as_fragment_container(
  self,
) {
  FragmentContainer::from_jobject(self.0)
}

///|
pub extend FragmentHostCallback with IsFragmentContainer::{
  as_fragment_container,
}

///|
pub impl[E] @JavaLang.IsObject for FragmentHostCallback[E] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentHostCallback with @JavaLang.IsObject::{as_object}

///|
let m_fragment_host_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"<init>", b"(Landroid/content/Context;Landroid/os/Handler;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#FragmentHostCallback(android.content.Context,%20android.os.Handler,%20int)>
pub fn[E, T0 : @AndroidContent.IsContext, T1 : @AndroidOs.IsHandler] FragmentHostCallback::new(
  context : T0,
  handler : T1,
  window_animations : Int32,
) -> FragmentHostCallback[E] {
  let args = m_fragment_host_callback__new.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = handler.as_handler().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, window_animations)
  let made = m_fragment_host_callback__new.invoke_new(args)
  m_fragment_host_callback__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FragmentHostCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentHostCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_host_callback__on_attach_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onAttachFragment", b"(Landroid/app/Fragment;)V",
  false,
)

///|
/// Called when a `Fragment` is being attached to this host, immediately after the call to its `Fragment#onAttach(Context)` method and before `Fragment#onCreate(Bundle)`.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onAttachFragment(android.app.Fragment)>
pub fn[E, T : IsFragment] FragmentHostCallback::on_attach_fragment(
  self : FragmentHostCallback[E],
  fragment : T,
) -> Unit {
  m_fragment_host_callback__on_attach_fragment.invoke_void_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
}

///|
let m_fragment_host_callback__on_dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onDump", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Print internal state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onDump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[E, T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] FragmentHostCallback::on_dump(
  self : FragmentHostCallback[E],
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_fragment_host_callback__on_dump.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = fd.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = args_.as_jobject()
  args.set_obj(3, held3)
  m_fragment_host_callback__on_dump.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_host_callback__on_dump.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_fragment_host_callback__on_find_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onFindViewById", b"(I)Landroid/view/View;",
  false,
)

///|
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onFindViewById(int)>
pub fn[E] FragmentHostCallback::on_find_view_by_id(
  self : FragmentHostCallback[E],
  id : Int32,
) -> @AndroidView.View? {
  let value = m_fragment_host_callback__on_find_view_by_id.invoke_obj_i32(
    self.0,
    id,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_fragment_host_callback__on_get_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onGetHost", b"()Ljava/lang/Object;", false,
)

///|
/// Return the object that's currently hosting the fragment.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onGetHost()>
pub fn[E : @JniRuntime.JavaObject] FragmentHostCallback::on_get_host(
  self : FragmentHostCallback[E],
) -> E? {
  let value = m_fragment_host_callback__on_get_host.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_fragment_host_callback__on_get_layout_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onGetLayoutInflater", b"()Landroid/view/LayoutInflater;",
  false,
)

///|
/// Return a `LayoutInflater`.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onGetLayoutInflater()>
pub fn[E] FragmentHostCallback::on_get_layout_inflater(
  self : FragmentHostCallback[E],
) -> @AndroidView.LayoutInflater? {
  let value = m_fragment_host_callback__on_get_layout_inflater.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.LayoutInflater::from_jobject(obj))
  }
}

///|
let m_fragment_host_callback__on_get_window_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onGetWindowAnimations", b"()I", false,
)

///|
/// Return the window animations.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onGetWindowAnimations()>
pub fn[E] FragmentHostCallback::on_get_window_animations(
  self : FragmentHostCallback[E],
) -> Int32 {
  let value = m_fragment_host_callback__on_get_window_animations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_fragment_host_callback__on_has_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onHasView", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onHasView()>
pub fn[E] FragmentHostCallback::on_has_view(
  self : FragmentHostCallback[E],
) -> Bool {
  let value = m_fragment_host_callback__on_has_view.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_host_callback__on_has_window_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onHasWindowAnimations", b"()Z", false,
)

///|
/// Return `true` if there are window animations.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onHasWindowAnimations()>
pub fn[E] FragmentHostCallback::on_has_window_animations(
  self : FragmentHostCallback[E],
) -> Bool {
  let value = m_fragment_host_callback__on_has_window_animations.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_fragment_host_callback__on_invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onInvalidateOptionsMenu", b"()V", false,
)

///|
/// Invalidates the activity's options menu.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onInvalidateOptionsMenu()>
pub fn[E] FragmentHostCallback::on_invalidate_options_menu(
  self : FragmentHostCallback[E],
) -> Unit {
  m_fragment_host_callback__on_invalidate_options_menu.invoke_void_0(self.0)
}

///|
let m_fragment_host_callback__on_request_permissions_from_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onRequestPermissionsFromFragment", b"(Landroid/app/Fragment;[Ljava/lang/String;I)V",
  false,
)

///|
/// Requests permissions from the given fragment.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onRequestPermissionsFromFragment(android.app.Fragment,%20java.lang.String[],%20int)>
pub fn[E, T : IsFragment] FragmentHostCallback::on_request_permissions_from_fragment(
  self : FragmentHostCallback[E],
  fragment : T,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  let args = m_fragment_host_callback__on_request_permissions_from_fragment.borrow_args(
    3,
  )
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = permissions.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  m_fragment_host_callback__on_request_permissions_from_fragment.invoke_void(
    self.0,
    args,
  )
  m_fragment_host_callback__on_request_permissions_from_fragment.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment_host_callback__on_should_save_fragment_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onShouldSaveFragmentState", b"(Landroid/app/Fragment;)Z",
  false,
)

///|
/// Return `true` if the fragment's state needs to be saved.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onShouldSaveFragmentState(android.app.Fragment)>
pub fn[E, T : IsFragment] FragmentHostCallback::on_should_save_fragment_state(
  self : FragmentHostCallback[E],
  fragment : T,
) -> Bool {
  let value = m_fragment_host_callback__on_should_save_fragment_state.invoke_bool_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  value
}

///|
let m_fragment_host_callback__on_start_activity_from_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onStartActivityFromFragment", b"(Landroid/app/Fragment;Landroid/content/Intent;ILandroid/os/Bundle;)V",
  false,
)

///|
/// Starts a new `Activity` from the given fragment.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onStartActivityFromFragment(android.app.Fragment,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[
  E,
  T0 : IsFragment,
  T1 : @AndroidContent.IsIntent,
  T3 : @AndroidOs.IsBundle,
] FragmentHostCallback::on_start_activity_from_fragment(
  self : FragmentHostCallback[E],
  fragment : T0,
  intent : T1,
  request_code : Int32,
  options : T3,
) -> Unit {
  let args = m_fragment_host_callback__on_start_activity_from_fragment.borrow_args(
    4,
  )
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  let held3 = options.as_bundle().as_jobject()
  args.set_obj(3, held3)
  m_fragment_host_callback__on_start_activity_from_fragment.invoke_void(
    self.0,
    args,
  )
  m_fragment_host_callback__on_start_activity_from_fragment.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_fragment_host_callback__on_start_intent_sender_from_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onStartIntentSenderFromFragment", b"(Landroid/app/Fragment;Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V",
  false,
)

///|
/// Starts a new `IntentSender` from the given fragment.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onStartIntentSenderFromFragment(android.app.Fragment,%20android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  E,
  T0 : IsFragment,
  T1 : @AndroidContent.IsIntentSender,
  T3 : @AndroidContent.IsIntent,
  T7 : @AndroidOs.IsBundle,
] FragmentHostCallback::on_start_intent_sender_from_fragment(
  self : FragmentHostCallback[E],
  fragment : T0,
  intent : T1,
  request_code : Int32,
  fill_in_intent : T3?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T7,
) -> Unit raise @JniRuntime.JniError {
  let args = m_fragment_host_callback__on_start_intent_sender_from_fragment.borrow_args(
    8,
  )
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent_sender().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  let held3 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, flags_mask)
  args.set_i32(5, flags_values)
  args.set_i32(6, extra_flags)
  let held7 = options.as_bundle().as_jobject()
  args.set_obj(7, held7)
  m_fragment_host_callback__on_start_intent_sender_from_fragment.invoke_void(
    self.0,
    args,
  )
  m_fragment_host_callback__on_start_intent_sender_from_fragment.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held7)
  @JniRuntime.check_jni()
}

///|
let m_fragment_host_callback__on_use_fragment_manager_inflater_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/FragmentHostCallback", b"onUseFragmentManagerInflaterFactory", b"()Z",
  false,
)

///|
/// Return `true` if the FragmentManager's LayoutInflaterFactory should be used.
/// Docs: <https://developer.android.com/reference/android/app/FragmentHostCallback#onUseFragmentManagerInflaterFactory()>
pub fn[E] FragmentHostCallback::on_use_fragment_manager_inflater_factory(
  self : FragmentHostCallback[E],
) -> Bool {
  let value = m_fragment_host_callback__on_use_fragment_manager_inflater_factory.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, E] FragmentHostCallback::cast(
  obj : T,
) -> FragmentHostCallback[E]? {
  @JniRuntime.cast(obj.as_jobject())
}
