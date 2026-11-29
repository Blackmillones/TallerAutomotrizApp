# Arreglo 3: agrega el archivo Converters/EstadoColorConverter.cs que se habia perdido
if (-not (Test-Path "TallerAutomotrizApp.csproj")) {
    Write-Host "No se encontro TallerAutomotrizApp.csproj en esta carpeta." -ForegroundColor Red
    exit 1
}
git checkout master
git pull origin master
New-Item -ItemType Directory -Force -Path "Converters" | Out-Null
$content = @'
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
'@
[System.IO.File]::WriteAllText("Converters\EstadoColorConverter.cs", $content, (New-Object System.Text.UTF8Encoding $true))
if (-not (Test-Path "Converters\EstadoColorConverter.cs")) { Write-Host "FALLO: no se creo el archivo" -ForegroundColor Red; exit 1 }
Write-Host "Archivo creado correctamente:" -ForegroundColor Cyan
Get-Item "Converters\EstadoColorConverter.cs" | Format-List Name, Length, FullName
git add -A
git commit -m "Agrega el archivo Converters/EstadoColorConverter.cs que se habia perdido"
git push origin master
Write-Host "== LISTO ==" -ForegroundColor Green
