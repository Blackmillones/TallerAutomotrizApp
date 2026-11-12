namespace TallerAutomotrizApp.Views;

public partial class PrincipalPage : ContentPage
{
    public PrincipalPage()
    {
        InitializeComponent();
    }

    private async void OnListadoClicked(object sender, EventArgs e)
    {
        await Shell.Current.GoToAsync("listado");
    }

    private async void OnFormularioClicked(object sender, EventArgs e)
    {
        await Shell.Current.GoToAsync("formulario");
    }

    private async void OnSalirClicked(object sender, EventArgs e)
    {
        await Shell.Current.GoToAsync("..");
    }
}