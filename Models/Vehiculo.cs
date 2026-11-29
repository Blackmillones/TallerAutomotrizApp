using SQLite;

namespace TallerAutomotrizApp.Models;

public class Vehiculo
{
    [PrimaryKey, AutoIncrement]
    public int Id { get; set; }

    public string Placa { get; set; } = string.Empty;
    public string Marca { get; set; } = string.Empty;
    public string Modelo { get; set; } = string.Empty;
    public string Anio { get; set; } = string.Empty;
    public string Color { get; set; } = string.Empty;
    public string Cliente { get; set; } = string.Empty;
    public string Telefono { get; set; } = string.Empty;
    public string Estado { get; set; } = "En taller";

    // Propiedad calculada para mostrar marca, modelo y año juntos en el listado.
    [Ignore]
    public string MarcaModelo => $"{Marca} {Modelo} {Anio}".Trim();
}
