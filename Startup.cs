using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(zeynepnaz0.Startup))]
namespace zeynepnaz0
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
