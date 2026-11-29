using TallerAutomotrizApp.Models;
using TallerAutomotrizApp.Services;

namespace TallerAutomotrizApp.Views;

public partial class FormularioPage : ContentPage
{
    public FormularioPage()
    {
        InitializeComponent();
    }

    private async void OnGuardarClicked(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(EntryPlaca.Text) ||
            string.IsNullOrWhiteSpace(EntryMarca.Text) ||
            string.IsNullOrWhiteSpace(EntryModelo.Text) ||
            string.IsNullOrWhiteSpace(EntryCliente.Text))
        {
            await DisplayAlert(
                "Datos incompletos",
                "Por favor completa al menos la placa, la marca, el modelo y el cliente.",
                "Entendido");
            return;
        }

        var vehiculo = new Vehiculo
        {
            Placa = EntryPlaca.Text.Trim(),
            Marca = EntryMarca.Text.Trim(),
            Modelo = EntryModelo.Text.Trim(),
            Anio = EntryAnio.Text?.Trim() ?? string.Empty,
            Color = EntryColor.Text?.Trim() ?? string.Empty,
            Cliente = EntryCliente.Text.Trim(),
            Telefono = EntryTelefono.Text?.Trim() ?? string.Empty,
            Estado = PickerEstado.SelectedItem as string ?? "En taller",
        };

        await VehiculoDatabase.Instance.GuardarAsync(vehiculo);

        await DisplayAlert("Guardado", "El vehÃ­culo se registrÃ³ correctamente.", "OK");
        await Shell.Current.GoToAsync("..");
    }

    private async void OnCancelarClicked(object sender, EventArgs e)
    {
        await Shell.Current.GoToAsync("..");
    }
}
