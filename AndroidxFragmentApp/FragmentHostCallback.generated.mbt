///|
/// signature: <H:Ljava/lang/Object;>Landroidx/fragment/app/FragmentContainer;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback>
/// java: androidx.fragment.app.FragmentHostCallback
pub struct FragmentHostCallback[H](@JniRuntime.JObject)

///|
pub impl[H] @JniRuntime.JavaObject for FragmentHostCallback[H] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[H] @JniRuntime.JavaObject for FragmentHostCallback[H] with fn from_jobject(
  obj,
) {
  FragmentHostCallback(obj)
}

///|
pub impl[H] @JniRuntime.JavaObject for FragmentHostCallback[H] with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentHostCallback")
}

///|
pub impl[H] Eq for FragmentHostCallback[H] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[H] Hash for FragmentHostCallback[H] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[H] Show for FragmentHostCallback[H] with fn output(self, logger) {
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
pub impl[H] @debug.Debug for FragmentHostCallback[H] with fn to_repr(self) {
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
pub impl[H] IsFragmentHostCallback for FragmentHostCallback[H] with fn as_fragment_host_callback(
  self,
) {
  FragmentHostCallback::from_jobject(self.0)
}

///|
pub extend FragmentHostCallback with IsFragmentHostCallback::{
  as_fragment_host_callback,
}

///|
pub impl[H] IsFragmentContainer for FragmentHostCallback[H] with fn as_fragment_container(
  self,
) {
  FragmentContainer::from_jobject(self.0)
}

///|
pub extend FragmentHostCallback with IsFragmentContainer::{
  as_fragment_container,
}

///|
pub impl[H] @JavaLang.IsObject for FragmentHostCallback[H] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentHostCallback with @JavaLang.IsObject::{as_object}

///|
let m_fragment_host_callback__activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"getActivity", b"()Landroid/app/Activity;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#getActivity()>
pub fn[H] FragmentHostCallback::activity(
  self : FragmentHostCallback[H],
) -> @AndroidApp.Activity? {
  let value = m_fragment_host_callback__activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Activity::from_jobject(obj))
  }
}

///|
let m_fragment_host_callback__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#getContext()>
pub fn[H] FragmentHostCallback::context(
  self : FragmentHostCallback[H],
) -> @AndroidContent.Context {
  let value = m_fragment_host_callback__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_fragment_host_callback__fragment_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"getFragmentManager", b"()Landroidx/fragment/app/FragmentManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#getFragmentManager()>
pub fn[H] FragmentHostCallback::fragment_manager(
  self : FragmentHostCallback[H],
) -> FragmentManager {
  let value = m_fragment_host_callback__fragment_manager.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      FragmentManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FragmentManager::from_jobject(obj)
  }
}

///|
let m_fragment_host_callback__handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"getHandler", b"()Landroid/os/Handler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#getHandler()>
pub fn[H] FragmentHostCallback::handler(
  self : FragmentHostCallback[H],
) -> @AndroidOs.Handler {
  let value = m_fragment_host_callback__handler.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Handler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Handler::from_jobject(obj)
  }
}

///|
let m_fragment_host_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"<init>", b"(Landroidx/fragment/app/FragmentActivity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#FragmentHostCallback(androidx.fragment.app.FragmentActivity)>
pub fn[H, T : IsFragmentActivity] FragmentHostCallback::new(
  activity : T,
) -> FragmentHostCallback[H] {
  let made = m_fragment_host_callback__new.invoke_new_obj(
    activity.as_fragment_activity().as_jobject(),
  )
  match made {
    Some(obj) => FragmentHostCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentHostCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_host_callback__new_activity_context_handler_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"<init>", b"(Landroid/app/Activity;Landroid/content/Context;Landroid/os/Handler;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#FragmentHostCallback(android.app.Activity,%20android.content.Context,%20android.os.Handler,%20int)>
pub fn[
  H,
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidOs.IsHandler,
] FragmentHostCallback::new_activity_context_handler_int(
  activity : T0?,
  context : T1,
  handler : T2,
  window_animations : Int32,
) -> FragmentHostCallback[H] {
  let args = m_fragment_host_callback__new_activity_context_handler_int.borrow_args(
    4,
  )
  let held0 = match activity {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_activity().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = handler.as_handler().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, window_animations)
  let made = m_fragment_host_callback__new_activity_context_handler_int.invoke_new(
    args,
  )
  m_fragment_host_callback__new_activity_context_handler_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => FragmentHostCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FragmentHostCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fragment_host_callback__new_context_handler_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"<init>", b"(Landroid/content/Context;Landroid/os/Handler;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#FragmentHostCallback(android.content.Context,%20android.os.Handler,%20int)>
pub fn[H, T0 : @AndroidContent.IsContext, T1 : @AndroidOs.IsHandler] FragmentHostCallback::new_context_handler_int(
  context : T0,
  handler : T1,
  window_animations : Int32,
) -> FragmentHostCallback[H] {
  let args = m_fragment_host_callback__new_context_handler_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = handler.as_handler().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, window_animations)
  let made = m_fragment_host_callback__new_context_handler_int.invoke_new(args)
  m_fragment_host_callback__new_context_handler_int.release_args()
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
let m_fragment_host_callback__on_dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onDump", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onDump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[H, T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] FragmentHostCallback::on_dump(
  self : FragmentHostCallback[H],
  prefix : String,
  fd : T1?,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  let args = m_fragment_host_callback__on_dump.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = match fd {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_file_descriptor().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = match args_ {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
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
  b"androidx/fragment/app/FragmentHostCallback", b"onFindViewById", b"(I)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onFindViewById(int)>
pub fn[H] FragmentHostCallback::on_find_view_by_id(
  self : FragmentHostCallback[H],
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
  b"androidx/fragment/app/FragmentHostCallback", b"onGetHost", b"()Ljava/lang/Object;",
  false,
)

///|
/// signature: ()TH;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onGetHost()>
pub fn[H : @JniRuntime.JavaObject] FragmentHostCallback::on_get_host(
  self : FragmentHostCallback[H],
) -> H? {
  let value = m_fragment_host_callback__on_get_host.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(H::from_jobject(obj))
  }
}

///|
let m_fragment_host_callback__on_get_layout_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onGetLayoutInflater", b"()Landroid/view/LayoutInflater;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onGetLayoutInflater()>
pub fn[H] FragmentHostCallback::on_get_layout_inflater(
  self : FragmentHostCallback[H],
) -> @AndroidView.LayoutInflater {
  let value = m_fragment_host_callback__on_get_layout_inflater.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.LayoutInflater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.LayoutInflater::from_jobject(obj)
  }
}

///|
let m_fragment_host_callback__on_get_window_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onGetWindowAnimations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onGetWindowAnimations()>
pub fn[H] FragmentHostCallback::on_get_window_animations(
  self : FragmentHostCallback[H],
) -> Int32 {
  let value = m_fragment_host_callback__on_get_window_animations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_fragment_host_callback__on_has_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onHasView", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onHasView()>
pub fn[H] FragmentHostCallback::on_has_view(
  self : FragmentHostCallback[H],
) -> Bool {
  let value = m_fragment_host_callback__on_has_view.invoke_bool_0(self.0)
  value
}

///|
let m_fragment_host_callback__on_has_window_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onHasWindowAnimations", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onHasWindowAnimations()>
pub fn[H] FragmentHostCallback::on_has_window_animations(
  self : FragmentHostCallback[H],
) -> Bool {
  let value = m_fragment_host_callback__on_has_window_animations.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_fragment_host_callback__on_request_permissions_from_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onRequestPermissionsFromFragment",
  b"(Landroidx/fragment/app/Fragment;[Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onRequestPermissionsFromFragment(androidx.fragment.app.Fragment,%20java.lang.String[],%20int)>
pub fn[H, T : IsFragment] FragmentHostCallback::on_request_permissions_from_fragment(
  self : FragmentHostCallback[H],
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
  b"androidx/fragment/app/FragmentHostCallback", b"onShouldSaveFragmentState", b"(Landroidx/fragment/app/Fragment;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onShouldSaveFragmentState(androidx.fragment.app.Fragment)>
pub fn[H, T : IsFragment] FragmentHostCallback::on_should_save_fragment_state(
  self : FragmentHostCallback[H],
  fragment : T,
) -> Bool {
  let value = m_fragment_host_callback__on_should_save_fragment_state.invoke_bool_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
  value
}

///|
let m_fragment_host_callback__on_should_show_request_permission_rationale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onShouldShowRequestPermissionRationale",
  b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onShouldShowRequestPermissionRationale(java.lang.String)>
pub fn[H] FragmentHostCallback::on_should_show_request_permission_rationale(
  self : FragmentHostCallback[H],
  permission : String,
) -> Bool {
  let args = m_fragment_host_callback__on_should_show_request_permission_rationale.borrow_args(
    1,
  )
  args.set_string(0, permission)
  let value = m_fragment_host_callback__on_should_show_request_permission_rationale.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_fragment_host_callback__on_should_show_request_permission_rationale.release_args()
  value
}

///|
let m_fragment_host_callback__on_start_activity_from_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onStartActivityFromFragment",
  b"(Landroidx/fragment/app/Fragment;Landroid/content/Intent;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onStartActivityFromFragment(androidx.fragment.app.Fragment,%20android.content.Intent,%20int)>
pub fn[H, T0 : IsFragment, T1 : @AndroidContent.IsIntent] FragmentHostCallback::on_start_activity_from_fragment(
  self : FragmentHostCallback[H],
  fragment : T0,
  intent : T1,
  request_code : Int32,
) -> Unit {
  let args = m_fragment_host_callback__on_start_activity_from_fragment.borrow_args(
    3,
  )
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  m_fragment_host_callback__on_start_activity_from_fragment.invoke_void(
    self.0,
    args,
  )
  m_fragment_host_callback__on_start_activity_from_fragment.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_fragment_host_callback__on_start_activity_from_fragment_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onStartActivityFromFragment",
  b"(Landroidx/fragment/app/Fragment;Landroid/content/Intent;ILandroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onStartActivityFromFragment(androidx.fragment.app.Fragment,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[
  H,
  T0 : IsFragment,
  T1 : @AndroidContent.IsIntent,
  T3 : @AndroidOs.IsBundle,
] FragmentHostCallback::on_start_activity_from_fragment_bundle(
  self : FragmentHostCallback[H],
  fragment : T0,
  intent : T1,
  request_code : Int32,
  options : T3?,
) -> Unit {
  let args = m_fragment_host_callback__on_start_activity_from_fragment_bundle.borrow_args(
    4,
  )
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  let held3 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  m_fragment_host_callback__on_start_activity_from_fragment_bundle.invoke_void(
    self.0,
    args,
  )
  m_fragment_host_callback__on_start_activity_from_fragment_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_fragment_host_callback__on_start_intent_sender_from_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onStartIntentSenderFromFragment",
  b"(Landroidx/fragment/app/Fragment;Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onStartIntentSenderFromFragment(androidx.fragment.app.Fragment,%20android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  H,
  T0 : IsFragment,
  T1 : @AndroidContent.IsIntentSender,
  T3 : @AndroidContent.IsIntent,
  T7 : @AndroidOs.IsBundle,
] FragmentHostCallback::on_start_intent_sender_from_fragment(
  self : FragmentHostCallback[H],
  fragment : T0,
  intent : T1,
  request_code : Int32,
  fill_in_intent : T3?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T7?,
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
  let held7 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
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
let m_fragment_host_callback__on_support_invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentHostCallback", b"onSupportInvalidateOptionsMenu",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentHostCallback#onSupportInvalidateOptionsMenu()>
pub fn[H] FragmentHostCallback::on_support_invalidate_options_menu(
  self : FragmentHostCallback[H],
) -> Unit {
  m_fragment_host_callback__on_support_invalidate_options_menu.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject, H] FragmentHostCallback::cast(
  obj : T,
) -> FragmentHostCallback[H]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates an instance of the specified fragment, can be overridden to construct fragments with dependencies, or change the fragment being constructed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentContainer#instantiate(android.content.Context,%20java.lang.String,%20android.os.Bundle)>
pub fn[H, T0 : @AndroidContent.IsContext, T2 : @AndroidOs.IsBundle] FragmentHostCallback::instantiate(
  self : FragmentHostCallback[H],
  context : T0,
  class_name : String,
  arguments : T2?,
) -> Fragment {
  self.as_fragment_container().instantiate(context, class_name, arguments)
}
