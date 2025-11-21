using System;
using System.IO;
using System.Web.UI;
using System.Xml;
using System.Xml.Xsl;

namespace XmlXsltAspNet
{
    public partial class OmaSugupuu : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                RenderXslt();
            }
        }

        private void RenderXslt()
        {
            string xmlPath = Server.MapPath("~/App_Data/family.xml");
            string xsltPath = Server.MapPath("~/App_Data/family.xslt");

            var xslt = new XslCompiledTransform();
            xslt.Load(xsltPath);

            var args = new XsltArgumentList();
            args.AddParam("currentYear", string.Empty, DateTime.Now.Year);
            // letter param (vaikimisi 'a') – võib jätta vaikimisi

            using (var stringWriter = new StringWriter())
            using (var xmlWriter = XmlWriter.Create(stringWriter))
            using (var xmlReader = XmlReader.Create(xmlPath))
            {
                xslt.Transform(xmlReader, args, xmlWriter);
                LiteralOutput.Text = stringWriter.ToString();
            }
        }
    }
}
