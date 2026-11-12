using TallerAutomotrizApp.Views;

namespace TallerAutomotrizApp
{
    public partial class AppShell : Shell
    {
        public AppShell()
        {
            InitializeComponent();

            Routing.RegisterRoute("principal", typeof(PrincipalPage));
            Routing.RegisterRoute("listado", typeof(ListadoPage));
            Routing.RegisterRoute("formulario", typeof(FormularioPage));
        }
    }
}