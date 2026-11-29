using TallerAutomotrizApp.Services;

namespace TallerAutomotrizApp.Views;

public partial class ListadoPage : ContentPage
{
    public ListadoPage()
    {
        InitializeComponent();
    }

    protected override async void OnAppearing()
    {
        base.OnAppearing();

        // Se recarga cada vez que se entra a la pantalla, para mostrar
        // los vehÃ­culos reciÃ©n guardados desde el formulario.
        var vehiculos = await VehiculoDatabase.Instance.ObtenerTodosAsync();
        ListaVehiculos.ItemsSource = vehiculos;
    }

    private async void OnNuevoClicked(object sender, EventArgs e)
    {
        await Shell.Current.GoToAsync("formulario");
    }
}
