///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextKt>
/// java: androidx.core.content.ContextKt
pub struct ContextKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContextKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContextKt with fn from_jobject(obj) {
  ContextKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContextKt with fn static_class_name() {
  Some(b"androidx/core/content/ContextKt")
}

///|
pub impl Eq for ContextKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContextKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContextKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContextKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContextKt with Eq::{equal, not_equal}

///|
pub extend ContextKt with Hash::{hash_combine, hash}

///|
pub extend ContextKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ContextKt with fn to_repr(self) {
  @debug.Repr::opaque_("ContextKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ContextKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsContextKt {
  fn as_context_kt(Self) -> ContextKt
}

///|
pub impl IsContextKt for ContextKt with fn as_context_kt(self) {
  self
}

///|
pub extend ContextKt with IsContextKt::{as_context_kt}

///|
pub impl @JavaLang.IsObject for ContextKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContextKt with @JavaLang.IsObject::{as_object}

///|
let m_context_kt__with_styled_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextKt", b"withStyledAttributes", b"(Landroid/content/Context;I[ILkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/content/Context;I[ILkotlin/jvm/functions/Function1<-Landroid/content/res/TypedArray;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextKt#withStyledAttributes(android.content.Context,%20int,%20int[],%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidContent.IsContext, T3 : @KotlinJvmFunctions.IsFunction1] ContextKt::with_styled_attributes(
  receiver : T0,
  resource_id : Int32,
  attrs : @JniRuntime.JIntArray,
  block : T3,
) -> Unit {
  let args = m_context_kt__with_styled_attributes.borrow_args(4)
  let held0 = receiver.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource_id)
  let held2 = attrs.as_jobject()
  args.set_obj(2, held2)
  let held3 = block.as_function1().as_jobject()
  args.set_obj(3, held3)
  m_context_kt__with_styled_attributes.invoke_static_void(args)
  m_context_kt__with_styled_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_context_kt__with_styled_attributes_attribute_set_array_int_int_int_function1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContextKt", b"withStyledAttributes", b"(Landroid/content/Context;Landroid/util/AttributeSet;[IIILkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/content/Context;Landroid/util/AttributeSet;[IIILkotlin/jvm/functions/Function1<-Landroid/content/res/TypedArray;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContextKt#withStyledAttributes(android.content.Context,%20android.util.AttributeSet,%20int[],%20int,%20int,%20kotlin.jvm.functions.Function1)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidUtil.IsAttributeSet,
  T5 : @KotlinJvmFunctions.IsFunction1,
] ContextKt::with_styled_attributes_attribute_set_array_int_int_int_function1(
  receiver : T0,
  set : T1?,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
  block : T5,
) -> Unit {
  let args = m_context_kt__with_styled_attributes_attribute_set_array_int_int_int_function1.borrow_args(
    6,
  )
  let held0 = receiver.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match set {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = attrs.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, def_style_attr)
  args.set_i32(4, def_style_res)
  let held5 = block.as_function1().as_jobject()
  args.set_obj(5, held5)
  m_context_kt__with_styled_attributes_attribute_set_array_int_int_int_function1.invoke_static_void(
    args,
  )
  m_context_kt__with_styled_attributes_attribute_set_array_int_int_int_function1.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContextKt::cast(obj : T) -> ContextKt? {
  @JniRuntime.cast(obj.as_jobject())
}
