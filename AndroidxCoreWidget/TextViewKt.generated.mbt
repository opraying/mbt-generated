///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewKt>
/// java: androidx.core.widget.TextViewKt
pub struct TextViewKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextViewKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextViewKt with fn from_jobject(obj) {
  TextViewKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextViewKt with fn static_class_name() {
  Some(b"androidx/core/widget/TextViewKt")
}

///|
pub impl Eq for TextViewKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextViewKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextViewKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextViewKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextViewKt with Eq::{equal, not_equal}

///|
pub extend TextViewKt with Hash::{hash_combine, hash}

///|
pub extend TextViewKt with Show::{output, to_string}

///|
pub impl @debug.Debug for TextViewKt with fn to_repr(self) {
  @debug.Repr::opaque_("TextViewKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TextViewKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextViewKt {
  fn as_text_view_kt(Self) -> TextViewKt
}

///|
pub impl IsTextViewKt for TextViewKt with fn as_text_view_kt(self) {
  self
}

///|
pub extend TextViewKt with IsTextViewKt::{as_text_view_kt}

///|
pub impl @JavaLang.IsObject for TextViewKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextViewKt with @JavaLang.IsObject::{as_object}

///|
let m_text_view_kt__add_text_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewKt", b"addTextChangedListener", b"(Landroid/widget/TextView;Lkotlin/jvm/functions/Function4;Lkotlin/jvm/functions/Function4;Lkotlin/jvm/functions/Function1;)Landroid/text/TextWatcher;",
  true,
)

///|
/// signature: (Landroid/widget/TextView;Lkotlin/jvm/functions/Function4<-Ljava/lang/CharSequence;-Ljava/lang/Integer;-Ljava/lang/Integer;-Ljava/lang/Integer;Lkotlin/Unit;>;Lkotlin/jvm/functions/Function4<-Ljava/lang/CharSequence;-Ljava/lang/Integer;-Ljava/lang/Integer;-Ljava/lang/Integer;Lkotlin/Unit;>;Lkotlin/jvm/functions/Function1<-Landroid/text/Editable;Lkotlin/Unit;>;)Landroid/text/TextWatcher;
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewKt#addTextChangedListener(android.widget.TextView,%20kotlin.jvm.functions.Function4,%20kotlin.jvm.functions.Function4,%20kotlin.jvm.functions.Function1)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @KotlinJvmFunctions.IsFunction4,
  T2 : @KotlinJvmFunctions.IsFunction4,
  T3 : @KotlinJvmFunctions.IsFunction1,
] TextViewKt::add_text_changed_listener(
  receiver : T0,
  before_text_changed : T1,
  on_text_changed : T2,
  after_text_changed : T3,
) -> @AndroidText.TextWatcher {
  let args = m_text_view_kt__add_text_changed_listener.borrow_args(4)
  let held0 = receiver.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = before_text_changed.as_function4().as_jobject()
  args.set_obj(1, held1)
  let held2 = on_text_changed.as_function4().as_jobject()
  args.set_obj(2, held2)
  let held3 = after_text_changed.as_function1().as_jobject()
  args.set_obj(3, held3)
  let value = m_text_view_kt__add_text_changed_listener.invoke_static_obj(args)
  m_text_view_kt__add_text_changed_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.TextWatcher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidText.TextWatcher::from_jobject(obj)
  }
}

///|
let m_text_view_kt__do_after_text_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewKt", b"doAfterTextChanged", b"(Landroid/widget/TextView;Lkotlin/jvm/functions/Function1;)Landroid/text/TextWatcher;",
  true,
)

///|
/// signature: (Landroid/widget/TextView;Lkotlin/jvm/functions/Function1<-Landroid/text/Editable;Lkotlin/Unit;>;)Landroid/text/TextWatcher;
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewKt#doAfterTextChanged(android.widget.TextView,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @KotlinJvmFunctions.IsFunction1] TextViewKt::do_after_text_changed(
  receiver : T0,
  action : T1,
) -> @AndroidText.TextWatcher {
  let args = m_text_view_kt__do_after_text_changed.borrow_args(2)
  let held0 = receiver.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function1().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view_kt__do_after_text_changed.invoke_static_obj(args)
  m_text_view_kt__do_after_text_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.TextWatcher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidText.TextWatcher::from_jobject(obj)
  }
}

///|
let m_text_view_kt__do_before_text_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewKt", b"doBeforeTextChanged", b"(Landroid/widget/TextView;Lkotlin/jvm/functions/Function4;)Landroid/text/TextWatcher;",
  true,
)

///|
/// signature: (Landroid/widget/TextView;Lkotlin/jvm/functions/Function4<-Ljava/lang/CharSequence;-Ljava/lang/Integer;-Ljava/lang/Integer;-Ljava/lang/Integer;Lkotlin/Unit;>;)Landroid/text/TextWatcher;
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewKt#doBeforeTextChanged(android.widget.TextView,%20kotlin.jvm.functions.Function4)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @KotlinJvmFunctions.IsFunction4] TextViewKt::do_before_text_changed(
  receiver : T0,
  action : T1,
) -> @AndroidText.TextWatcher {
  let args = m_text_view_kt__do_before_text_changed.borrow_args(2)
  let held0 = receiver.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function4().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view_kt__do_before_text_changed.invoke_static_obj(args)
  m_text_view_kt__do_before_text_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.TextWatcher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidText.TextWatcher::from_jobject(obj)
  }
}

///|
let m_text_view_kt__do_on_text_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewKt", b"doOnTextChanged", b"(Landroid/widget/TextView;Lkotlin/jvm/functions/Function4;)Landroid/text/TextWatcher;",
  true,
)

///|
/// signature: (Landroid/widget/TextView;Lkotlin/jvm/functions/Function4<-Ljava/lang/CharSequence;-Ljava/lang/Integer;-Ljava/lang/Integer;-Ljava/lang/Integer;Lkotlin/Unit;>;)Landroid/text/TextWatcher;
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewKt#doOnTextChanged(android.widget.TextView,%20kotlin.jvm.functions.Function4)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @KotlinJvmFunctions.IsFunction4] TextViewKt::do_on_text_changed(
  receiver : T0,
  action : T1,
) -> @AndroidText.TextWatcher {
  let args = m_text_view_kt__do_on_text_changed.borrow_args(2)
  let held0 = receiver.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function4().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view_kt__do_on_text_changed.invoke_static_obj(args)
  m_text_view_kt__do_on_text_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidText.TextWatcher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidText.TextWatcher::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TextViewKt::cast(obj : T) -> TextViewKt? {
  @JniRuntime.cast(obj.as_jobject())
}
