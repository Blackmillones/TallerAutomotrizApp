using System.Globalization;

namespace TallerAutomotrizApp.Converters;

/// <summary>
/// Convierte el estado de un vehículo ("En taller", "Listo", "Entregado", "Pendiente")
/// en un color de fondo o de texto para la pastilla de estado del listado.
/// Usar ConverterParameter="Bg" para el fondo y "Text" para el texto.
/// </summary>
public class EstadoColorConverter : IValueConverter
{
    private static readonly Color AmberBg = Color.FromArgb("#FCEBD2");
    private static readonly Color AmberText = Color.FromArgb("#9A5B10");

    private static readonly Color GreenBg = Color.FromArgb("#DCEAE0");
    private static readonly Color GreenText = Color.FromArgb("#2B5B3C");

    private static readonly Color SlateBg = Color.FromArgb("#E2E5E9");
    private static readonly Color SlateText = Color.FromArgb("#475266");

    private static readonly Color RustBg = Color.FromArgb("#F3DAD2");
    private static readonly Color RustText = Color.FromArgb("#8C3620");

    public object Convert(object? value, Type targetType, object? parameter, CultureInfo culture)
    {
        var estado = value as string ?? string.Empty;
        var quiereTexto = (parameter as string)?.Equals("Text", StringComparison.OrdinalIgnoreCase) == true;

        return estado switch
        {
            "Listo" => quiereTexto ? GreenText : GreenBg,
            "Entregado" => quiereTexto ? SlateText : SlateBg,
            "Pendiente" => quiereTexto ? RustText : RustBg,
            _ => quiereTexto ? AmberText : AmberBg, // "En taller" y cualquier otro caso
        };
    }

    public object ConvertBack(object? value, Type targetType, object? parameter, CultureInfo culture)
        => throw new NotSupportedException();
}