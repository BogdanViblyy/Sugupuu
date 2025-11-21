using System;
using System.IO;
using System.Web.UI;
using System.Xml;
using System.Xml.Xsl;

namespace YourNamespace
{
    public partial class OmaSugupuu : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                RenderXslt();
        }

        private void RenderXslt()
        {
            string xmlPath = Server.MapPath("~/App_Data/family.xml");
            string xsltPath = Server.MapPath("~/App_Data/family.xslt");

            var xslt = new XslCompiledTransform();
            xslt.Load(xsltPath);

            var args = new XsltArgumentList();
            args.AddParam("currentYear", "", DateTime.Now.Year);

            using (var sw = new StringWriter())
            using (var xw = XmlWriter.Create(sw))
            using (var xr = XmlReader.Create(xmlPath))
            {
                xslt.Transform(xr, args, xw);
                LiteralOutput.Text = sw.ToString();
            }
        }
    }
}
