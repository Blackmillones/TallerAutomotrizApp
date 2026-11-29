# Arreglo 2: corrige un bug del compilador XAML en la pastilla de estado de ListadoPage
if (-not (Test-Path "TallerAutomotrizApp.csproj")) {
    Write-Host "No se encontro TallerAutomotrizApp.csproj en esta carpeta." -ForegroundColor Red
    exit 1
}
git checkout master
git pull origin master
$content = @'
<?xml version="1.0" encoding="utf-8" ?>
<ContentPage xmlns="http://schemas.microsoft.com/dotnet/2021/maui"
             xmlns:x="http://schemas.microsoft.com/winfx/2009/xaml"
             xmlns:conv="clr-namespace:TallerAutomotrizApp.Converters"
             x:Class="TallerAutomotrizApp.Views.ListadoPage"
             Title="Vehículos"
             BackgroundColor="{StaticResource AppBackground}">

    <ContentPage.Resources>
        <conv:EstadoColorConverter x:Key="EstadoColorConverter" />
    </ContentPage.Resources>

    <Grid RowDefinitions="Auto,*" Padding="20">

        <HorizontalStackLayout Grid.Row="0" Spacing="12" Margin="0,0,0,16">
            <Label Text="Vehículos en taller"
                   Style="{StaticResource TituloStyle}"
                   FontSize="22"
                   VerticalOptions="Center"
                   HorizontalOptions="FillAndExpand" />
            <Button Text="+ Nuevo"
                    Style="{StaticResource BotonPrimarioStyle}"
                    WidthRequest="110"
                    Clicked="OnNuevoClicked" />
        </HorizontalStackLayout>

        <CollectionView Grid.Row="1" x:Name="ListaVehiculos">
            <CollectionView.ItemsLayout>
                <LinearItemsLayout Orientation="Vertical" ItemSpacing="10" />
            </CollectionView.ItemsLayout>
            <CollectionView.ItemTemplate>
                <DataTemplate>
                    <Border Style="{StaticResource TarjetaStyle}">
                        <Grid ColumnDefinitions="Auto,*,Auto" ColumnSpacing="14">

                            <Border Grid.Column="0" Style="{StaticResource PlacaBadgeStyle}"
                                    VerticalOptions="Center">
                                <Label Text="{Binding Placa}" Style="{StaticResource PlacaTextStyle}" />
                            </Border>

                            <VerticalStackLayout Grid.Column="1" Spacing="2" VerticalOptions="Center">
                                <Label Text="{Binding MarcaModelo}"
                                       FontAttributes="Bold"
                                       TextColor="{StaticResource AppText}" />
                                <Label Text="{Binding Cliente}"
                                       Style="{StaticResource SubtituloStyle}" />
                            </VerticalStackLayout>

                            <Border Grid.Column="2" VerticalOptions="Center"
                                    Padding="10,5" StrokeThickness="0"
                                    StrokeShape="RoundRectangle 20"
                                    BackgroundColor="{Binding Estado, Converter={StaticResource EstadoColorConverter}, ConverterParameter=Bg}">
                                <Label Text="{Binding Estado}"
                                       FontSize="11"
                                       FontAttributes="Bold"
                                       TextColor="{Binding Estado, Converter={StaticResource EstadoColorConverter}, ConverterParameter=Text}" />
                            </Border>
                        </Grid>
                    </Border>
                </DataTemplate>
            </CollectionView.ItemTemplate>
        </CollectionView>

    </Grid>
</ContentPage>
'@
[System.IO.File]::WriteAllText("Views\ListadoPage.xaml", $content, (New-Object System.Text.UTF8Encoding $true))
git add -A
git commit -m "Corrige bug del compilador XAML en pastilla de estado"
git push origin master
Write-Host "== LISTO ==" -ForegroundColor Green
