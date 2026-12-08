///|
/// Builder class for `CustomContentAction` objects.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomContentAction.Builder>
/// java: androidx.browser.customtabs.CustomContentAction$Builder
pub struct CustomContentAction_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomContentAction_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomContentAction_Builder with fn from_jobject(
  obj,
) {
  CustomContentAction_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomContentAction_Builder with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomContentAction$Builder")
}

///|
pub impl Eq for CustomContentAction_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomContentAction_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomContentAction_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomContentAction_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomContentAction_Builder with Eq::{equal, not_equal}

///|
pub extend CustomContentAction_Builder with Hash::{hash_combine, hash}

///|
pub extend CustomContentAction_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomContentAction_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomContentAction_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomContentAction_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomContentAction_Builder {
  fn as_custom_content_action_builder(Self) -> CustomContentAction_Builder
}

///|
pub impl IsCustomContentAction_Builder for CustomContentAction_Builder with fn as_custom_content_action_builder(
  self,
) {
  self
}

///|
pub extend CustomContentAction_Builder with IsCustomContentAction_Builder::{
  as_custom_content_action_builder,
}

///|
pub impl @JavaLang.IsObject for CustomContentAction_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomContentAction_Builder with @JavaLang.IsObject::{as_object}

///|
let m_custom_content_action_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomContentAction$Builder", b"build", b"()Landroidx/browser/customtabs/CustomContentAction;",
  false,
)

///|
/// Builds the `CustomContentAction` instance.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomContentAction.Builder#build()>
pub fn CustomContentAction_Builder::build(
  self : CustomContentAction_Builder,
) -> CustomContentAction {
  let value = m_custom_content_action_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomContentAction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomContentAction::from_jobject(obj)
  }
}

///|
let m_custom_content_action_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomContentAction$Builder", b"<init>", b"(ILjava/lang/String;Landroid/app/PendingIntent;I)V",
  false,
)

///|
/// Creates a new Builder for `CustomContentAction`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomContentAction.Builder#Builder(int,%20java.lang.String,%20android.app.PendingIntent,%20int)>
pub fn[T : @AndroidApp.IsPendingIntent] CustomContentAction_Builder::new(
  id : Int32,
  label : String,
  pending_intent : T,
  target_type : Int32,
) -> CustomContentAction_Builder {
  let args = m_custom_content_action_builder__new.borrow_args(4)
  args.set_i32(0, id)
  args.set_string(1, label)
  let held2 = pending_intent.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, target_type)
  let made = m_custom_content_action_builder__new.invoke_new(args)
  args.drop_locals()
  m_custom_content_action_builder__new.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => CustomContentAction_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CustomContentAction_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomContentAction_Builder::cast(
  obj : T,
) -> CustomContentAction_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
