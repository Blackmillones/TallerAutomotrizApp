using SQLite;
using TallerAutomotrizApp.Models;

namespace TallerAutomotrizApp.Services;

public class VehiculoDatabase
{
    private static VehiculoDatabase? _instancia;
    public static VehiculoDatabase Instance => _instancia ??= new VehiculoDatabase();

    private SQLiteAsyncConnection? _db;

    private VehiculoDatabase()
    {
    }

    private async Task<SQLiteAsyncConnection> ObtenerConexionAsync()
    {
        if (_db is not null)
            return _db;

        var rutaBaseDatos = Path.Combine(FileSystem.AppDataDirectory, "taller_automotriz.db3");
        _db = new SQLiteAsyncConnection(rutaBaseDatos);
        await _db.CreateTableAsync<Vehiculo>();
        return _db;
    }

    public async Task<List<Vehiculo>> ObtenerTodosAsync()
    {
        var db = await ObtenerConexionAsync();
        var lista = await db.Table<Vehiculo>().OrderByDescending(v => v.Id).ToListAsync();

        if (lista.Count == 0)
        {
            await SembrarDatosDeEjemploAsync(db);
            lista = await db.Table<Vehiculo>().OrderByDescending(v => v.Id).ToListAsync();
        }

        return lista;
    }

    public async Task GuardarAsync(Vehiculo vehiculo)
    {
        var db = await ObtenerConexionAsync();
        await db.InsertAsync(vehiculo);
    }

    private static async Task SembrarDatosDeEjemploAsync(SQLiteAsyncConnection db)
    {
        var vehiculosDemo = new List<Vehiculo>
        {
            new() { Placa = "A123456", Marca = "Toyota", Modelo = "Corolla", Anio = "2020", Cliente = "Juan Pérez", Estado = "En taller" },
            new() { Placa = "G987654", Marca = "Honda", Modelo = "Civic", Anio = "2019", Cliente = "María Gómez", Estado = "Listo" },
            new() { Placa = "L456789", Marca = "Hyundai", Modelo = "Accent", Anio = "2022", Cliente = "Pedro Ramírez", Estado = "Entregado" },
        };

        foreach (var vehiculo in vehiculosDemo)
            await db.InsertAsync(vehiculo);
    }
}
