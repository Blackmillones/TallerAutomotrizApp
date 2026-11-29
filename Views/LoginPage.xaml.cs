namespace TallerAutomotrizApp.Views;

public partial class LoginPage : ContentPage
{
    // Credenciales de acceso para esta entrega.
    private const string UsuarioValido = "admin@taller.com";
    private const string ClaveValida = "admin123";

    public LoginPage()
    {
        InitializeComponent();
    }

    private async void OnEntrarClicked(object sender, EventArgs e)
    {
        var usuario = TxtUsuario.Text?.Trim() ?? string.Empty;
        var clave = TxtClave.Text ?? string.Empty;

        if (string.IsNullOrWhiteSpace(usuario) || string.IsNullOrWhiteSpace(clave))
        {
            await DisplayAlert("Datos requeridos", "Ingresa tu usuario y contraseÃ±a.", "Entendido");
            return;
        }

        if (usuario == UsuarioValido && clave == ClaveValida)
        {
            await Shell.Current.GoToAsync("principal");
        }
        else
        {
            await DisplayAlert("Credenciales incorrectas", "El usuario o la contraseÃ±a no son vÃ¡lidos.", "Reintentar");
        }
    }
}
