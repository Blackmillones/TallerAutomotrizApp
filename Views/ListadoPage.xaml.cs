namespace TallerAutomotrizApp.Views;

public partial class ListadoPage : ContentPage
{
    public ListadoPage()
    {
        InitializeComponent();

        ListaVehiculos.ItemsSource = new List<VehiculoItem>
        {
            new() { Placa = "A123456", MarcaModelo = "Toyota Corolla 2020", Cliente = "Juan Pérez", Estado = "En taller" },
            new() { Placa = "G987654", MarcaModelo = "Honda Civic 2019", Cliente = "María Gómez", Estado = "Listo" },
            new() { Placa = "L456789", MarcaModelo = "Hyundai Accent 2022", Cliente = "Pedro Ramírez", Estado = "Entregado" },
        };
    }

    private async void OnNuevoClicked(object sender, EventArgs e)
    {
        await Shell.Current.GoToAsync("formulario");
    }
}

public class VehiculoItem
{
    public string Placa { get; set; } = "";
    public string MarcaModelo { get; set; } = "";
    public string Cliente { get; set; } = "";
    public string Estado { get; set; } = "";
}