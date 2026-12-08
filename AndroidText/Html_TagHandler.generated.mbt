///|
/// Is notified when HTML tags are encountered that the parser does not know how to interpret.
/// Docs: <https://developer.android.com/reference/android/text/Html.TagHandler>
/// java: android.text.Html$TagHandler
pub struct Html_TagHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Html_TagHandler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Html_TagHandler with fn from_jobject(obj) {
  Html_TagHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for Html_TagHandler with fn static_class_name() {
  Some(b"android/text/Html$TagHandler")
}

///|
pub impl Eq for Html_TagHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Html_TagHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Html_TagHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Html_TagHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Html_TagHandler with Eq::{equal, not_equal}

///|
pub extend Html_TagHandler with Hash::{hash_combine, hash}

///|
pub extend Html_TagHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for Html_TagHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Html_TagHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Html_TagHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsHtml_TagHandler {
  fn as_html_tag_handler(Self) -> Html_TagHandler
}

///|
pub impl IsHtml_TagHandler for Html_TagHandler with fn as_html_tag_handler(self) {
  self
}

///|
pub extend Html_TagHandler with IsHtml_TagHandler::{as_html_tag_handler}

///|
pub impl @JavaLang.IsObject for Html_TagHandler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Html_TagHandler with @JavaLang.IsObject::{as_object}

///|
let m_html_tag_handler__handle_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Html$TagHandler", b"handleTag", b"(ZLjava/lang/String;Landroid/text/Editable;Lorg/xml/sax/XMLReader;)V",
  false,
)

///|
/// This method will be called whenn the HTML parser encounters a tag that it does not know how to interpret.
/// Docs: <https://developer.android.com/reference/android/text/Html.TagHandler#handleTag(boolean,%20java.lang.String,%20android.text.Editable,%20org.xml.sax.XMLReader)>
pub fn[T2 : IsEditable, T3 : @OrgXmlSax.IsXMLReader] Html_TagHandler::handle_tag(
  self : Html_TagHandler,
  opening : Bool,
  tag : String,
  output_ : T2,
  xml_reader : T3,
) -> Unit {
  let args = m_html_tag_handler__handle_tag.borrow_args(4)
  args.set_bool(0, opening)
  args.set_string(1, tag)
  let held2 = output_.as_editable().as_jobject()
  args.set_obj(2, held2)
  let held3 = xml_reader.as_xml_reader().as_jobject()
  args.set_obj(3, held3)
  m_html_tag_handler__handle_tag.invoke_void(self.0, args)
  args.drop_locals()
  m_html_tag_handler__handle_tag.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject] Html_TagHandler::cast(
  obj : T,
) -> Html_TagHandler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.Html$TagHandler.handleTag`.
pub fn Html_TagHandler::implement(
  handle_tag : (Bool, String?, Editable?, @OrgXmlSax.XMLReader?) -> Unit raise?,
) -> Html_TagHandler raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/text/Html$TagHandler"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "handleTag(ZLjava/lang/String;Landroid/text/Editable;Lorg/xml/sax/XMLReader;)V" &&
      __args.length() >= 4 {
      let __a0 = @JniRuntime.unbox_bool(__args[0])
      let __a1 : String? = match __args[1] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      let __a2 : Editable? = match __args[2] {
        None => None
        Some(obj) => Some(Editable::from_jobject(obj))
      }
      let __a3 : @OrgXmlSax.XMLReader? = match __args[3] {
        None => None
        Some(obj) => Some(@OrgXmlSax.XMLReader::from_jobject(obj))
      }
      handle_tag(__a0, __a1, __a2, __a3)
      None
    } else {
      None
    }
  })
  Html_TagHandler::from_jobject(__proxy)
}
