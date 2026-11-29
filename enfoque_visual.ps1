# Script para darle un nuevo enfoque visual a la app (panel de instrumentos)
# Requiere: GitHub CLI (gh) instalado y autenticado (ya lo tienes de las actividades anteriores)
# IMPORTANTE: ejecuta este script estando dentro de la carpeta real de tu proyecto en Visual Studio,
# la misma que abres con el archivo .slnx (la de 'SEPTIEMBRE A DICIEMBRE'), NO la del Escritorio sola.
# Uso: abre PowerShell DENTRO de esa carpeta y ejecuta: .\enfoque_visual.ps1

$repo = "Blackmillones/TallerAutomotrizApp"
$branchName = "enfoque-visual"

Write-Host "== Verificando que estas en la carpeta correcta del proyecto ==" -ForegroundColor Cyan
if (-not (Test-Path "TallerAutomotrizApp.csproj")) {
    Write-Host "No se encontro TallerAutomotrizApp.csproj en esta carpeta." -ForegroundColor Red
    Write-Host "Abre PowerShell dentro de la carpeta real de tu proyecto (la que usa Visual Studio) y vuelve a ejecutar el script." -ForegroundColor Red
    exit 1
}

Write-Host "== Verificando autenticacion de gh ==" -ForegroundColor Cyan
gh auth status

Write-Host "== Preparando la rama enfoque-visual ==" -ForegroundColor Cyan
git checkout master
git pull origin master
git checkout -b $branchName

Write-Host "== Escribiendo los archivos del proyecto ==" -ForegroundColor Cyan
$content = @'
﻿<?xml version="1.0" encoding="UTF-8" ?>
<ResourceDictionary 
    xmlns="http://schemas.microsoft.com/dotnet/2021/maui"
    xmlns:x="http://schemas.microsoft.com/winfx/2009/xaml">

    <!-- Note: For Android please see also Platforms\Android\Resources\values\colors.xml -->

    <Color x:Key="Primary">#512BD4</Color>
    <Color x:Key="PrimaryDark">#ac99ea</Color>
    <Color x:Key="PrimaryDarkText">#242424</Color>
    <Color x:Key="Secondary">#DFD8F7</Color>
    <Color x:Key="SecondaryDarkText">#9880e5</Color>
    <Color x:Key="Tertiary">#2B0B98</Color>

    <Color x:Key="White">White</Color>
    <Color x:Key="Black">Black</Color>
    <Color x:Key="Magenta">#D600AA</Color>
    <Color x:Key="MidnightBlue">#190649</Color>
    <Color x:Key="OffBlack">#1f1f1f</Color>

    <Color x:Key="Gray100">#E1E1E1</Color>
    <Color x:Key="Gray200">#C8C8C8</Color>
    <Color x:Key="Gray300">#ACACAC</Color>
    <Color x:Key="Gray400">#919191</Color>
    <Color x:Key="Gray500">#6E6E6E</Color>
    <Color x:Key="Gray600">#404040</Color>
    <Color x:Key="Gray900">#212121</Color>
    <Color x:Key="Gray950">#141414</Color>

    <SolidColorBrush x:Key="PrimaryBrush" Color="{StaticResource Primary}"/>
    <SolidColorBrush x:Key="SecondaryBrush" Color="{StaticResource Secondary}"/>
    <SolidColorBrush x:Key="TertiaryBrush" Color="{StaticResource Tertiary}"/>
    <SolidColorBrush x:Key="WhiteBrush" Color="{StaticResource White}"/>
    <SolidColorBrush x:Key="BlackBrush" Color="{StaticResource Black}"/>

    <SolidColorBrush x:Key="Gray100Brush" Color="{StaticResource Gray100}"/>
    <SolidColorBrush x:Key="Gray200Brush" Color="{StaticResource Gray200}"/>
    <SolidColorBrush x:Key="Gray300Brush" Color="{StaticResource Gray300}"/>
    <SolidColorBrush x:Key="Gray400Brush" Color="{StaticResource Gray400}"/>
    <SolidColorBrush x:Key="Gray500Brush" Color="{StaticResource Gray500}"/>
    <SolidColorBrush x:Key="Gray600Brush" Color="{StaticResource Gray600}"/>
    <SolidColorBrush x:Key="Gray900Brush" Color="{StaticResource Gray900}"/>
    <SolidColorBrush x:Key="Gray950Brush" Color="{StaticResource Gray950}"/>

    <!-- Colores del Taller Automotriz: paleta "panel de instrumentos" -->
    <!-- Carbon: casi-negro grafito, para texto y barras oscuras -->
    <Color x:Key="AppText">#1B1F24</Color>
    <!-- Ignition Amber: acento principal, color de aviso/herramienta -->
    <Color x:Key="AppPrimary">#F2A33D</Color>
    <Color x:Key="AppPrimaryDark">#D9881F</Color>
    <!-- Steel Mist: fondo gris-acero frío, no el típico azul SaaS -->
    <Color x:Key="AppBackground">#E7E9EC</Color>
    <Color x:Key="AppSurface">#FFFFFF</Color>
    <!-- Slate Smoke: texto secundario -->
    <Color x:Key="AppMuted">#5B6472</Color>
    <!-- Estados del taller -->
    <Color x:Key="AppSuccess">#3C7A52</Color>
    <Color x:Key="AppDanger">#B6432B</Color>
</ResourceDictionary>
    
'@
Set-Content -LiteralPath "Resources\Styles\Colors.xaml" -Value $content -Encoding UTF8

$content = @'
﻿<?xml version="1.0" encoding="UTF-8" ?>
<ResourceDictionary 
    xmlns="http://schemas.microsoft.com/dotnet/2021/maui"
    xmlns:x="http://schemas.microsoft.com/winfx/2009/xaml">

    <Style TargetType="ActivityIndicator">
        <Setter Property="Color" Value="{AppThemeBinding Light={StaticResource Primary}, Dark={StaticResource White}}" />
    </Style>

    <Style TargetType="IndicatorView">
        <Setter Property="IndicatorColor" Value="{AppThemeBinding Light={StaticResource Gray200}, Dark={StaticResource Gray500}}"/>
        <Setter Property="SelectedIndicatorColor" Value="{AppThemeBinding Light={StaticResource Gray950}, Dark={StaticResource Gray100}}"/>
    </Style>

    <Style TargetType="Border">
        <Setter Property="Stroke" Value="{AppThemeBinding Light={StaticResource Gray200}, Dark={StaticResource Gray500}}" />
        <Setter Property="StrokeShape" Value="Rectangle"/>
        <Setter Property="StrokeThickness" Value="1"/>
    </Style>

    <Style TargetType="BoxView">
        <Setter Property="BackgroundColor" Value="{AppThemeBinding Light={StaticResource Gray950}, Dark={StaticResource Gray200}}" />
    </Style>

    <Style TargetType="Button">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource White}, Dark={StaticResource PrimaryDarkText}}" />
        <Setter Property="BackgroundColor" Value="{AppThemeBinding Light={StaticResource Primary}, Dark={StaticResource PrimaryDark}}" />
        <Setter Property="FontFamily" Value="OpenSansRegular"/>
        <Setter Property="FontSize" Value="14"/>
        <Setter Property="BorderWidth" Value="0"/>
        <Setter Property="CornerRadius" Value="8"/>
        <Setter Property="Padding" Value="14,10"/>
        <Setter Property="MinimumHeightRequest" Value="44"/>
        <Setter Property="MinimumWidthRequest" Value="44"/>
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray950}, Dark={StaticResource Gray200}}" />
                            <Setter Property="BackgroundColor" Value="{AppThemeBinding Light={StaticResource Gray200}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                    <VisualState x:Name="PointerOver" />
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="CheckBox">
        <Setter Property="Color" Value="{AppThemeBinding Light={StaticResource Primary}, Dark={StaticResource White}}" />
        <Setter Property="MinimumHeightRequest" Value="44"/>
        <Setter Property="MinimumWidthRequest" Value="44"/>
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="Color" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="DatePicker">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray900}, Dark={StaticResource White}}" />
        <Setter Property="BackgroundColor" Value="Transparent" />
        <Setter Property="FontFamily" Value="OpenSansRegular"/>
        <Setter Property="FontSize" Value="14"/>
        <Setter Property="MinimumHeightRequest" Value="44"/>
        <Setter Property="MinimumWidthRequest" Value="44"/>
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray200}, Dark={StaticResource Gray500}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="Editor">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Black}, Dark={StaticResource White}}" />
        <Setter Property="BackgroundColor" Value="Transparent" />
        <Setter Property="FontFamily" Value="OpenSansRegular"/>
        <Setter Property="FontSize" Value="14" />
        <Setter Property="PlaceholderColor" Value="{AppThemeBinding Light={StaticResource Gray200}, Dark={StaticResource Gray500}}" />
        <Setter Property="MinimumHeightRequest" Value="44"/>
        <Setter Property="MinimumWidthRequest" Value="44"/>
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="Entry">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Black}, Dark={StaticResource White}}" />
        <Setter Property="BackgroundColor" Value="Transparent" />
        <Setter Property="FontFamily" Value="OpenSansRegular"/>
        <Setter Property="FontSize" Value="14" />
        <Setter Property="PlaceholderColor" Value="{AppThemeBinding Light={StaticResource Gray200}, Dark={StaticResource Gray500}}" />
        <Setter Property="MinimumHeightRequest" Value="44"/>
        <Setter Property="MinimumWidthRequest" Value="44"/>
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="ImageButton">
        <Setter Property="Opacity" Value="1" />
        <Setter Property="BorderColor" Value="Transparent"/>
        <Setter Property="BorderWidth" Value="0"/>
        <Setter Property="CornerRadius" Value="0"/>
        <Setter Property="MinimumHeightRequest" Value="44"/>
        <Setter Property="MinimumWidthRequest" Value="44"/>
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="Opacity" Value="0.5" />
                        </VisualState.Setters>
                    </VisualState>
                    <VisualState x:Name="PointerOver" />
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="Label">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Black}, Dark={StaticResource White}}" />
        <Setter Property="BackgroundColor" Value="Transparent" />
        <Setter Property="FontFamily" Value="OpenSansRegular" />
        <Setter Property="FontSize" Value="14" />
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="Label" x:Key="Headline">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource MidnightBlue}, Dark={StaticResource White}}" />
        <Setter Property="FontSize" Value="32" />
        <Setter Property="HorizontalOptions" Value="Center" />
        <Setter Property="HorizontalTextAlignment" Value="Center" />
    </Style>

    <Style TargetType="Label" x:Key="SubHeadline">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource MidnightBlue}, Dark={StaticResource White}}" />
        <Setter Property="FontSize" Value="24" />
        <Setter Property="HorizontalOptions" Value="Center" />
        <Setter Property="HorizontalTextAlignment" Value="Center" />
    </Style>

    <Style TargetType="Picker">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray900}, Dark={StaticResource White}}" />
        <Setter Property="TitleColor" Value="{AppThemeBinding Light={StaticResource Gray900}, Dark={StaticResource Gray200}}" />
        <Setter Property="BackgroundColor" Value="Transparent" />
        <Setter Property="FontFamily" Value="OpenSansRegular"/>
        <Setter Property="FontSize" Value="14" />
        <Setter Property="MinimumHeightRequest" Value="44"/>
        <Setter Property="MinimumWidthRequest" Value="44"/>
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                            <Setter Property="TitleColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="ProgressBar">
        <Setter Property="ProgressColor" Value="{AppThemeBinding Light={StaticResource Primary}, Dark={StaticResource White}}" />
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="ProgressColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="RadioButton">
        <Setter Property="BackgroundColor" Value="Transparent"/>
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Black}, Dark={StaticResource White}}" />
        <Setter Property="FontFamily" Value="OpenSansRegular"/>
        <Setter Property="FontSize" Value="14"/>
        <Setter Property="MinimumHeightRequest" Value="44"/>
        <Setter Property="MinimumWidthRequest" Value="44"/>
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="RefreshView">
        <Setter Property="RefreshColor" Value="{AppThemeBinding Light={StaticResource Gray900}, Dark={StaticResource Gray200}}" />
    </Style>

    <Style TargetType="SearchBar">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray900}, Dark={StaticResource White}}" />
        <Setter Property="PlaceholderColor" Value="{StaticResource Gray500}" />
        <Setter Property="CancelButtonColor" Value="{StaticResource Gray500}" />
        <Setter Property="BackgroundColor" Value="Transparent" />
        <Setter Property="FontFamily" Value="OpenSansRegular" />
        <Setter Property="FontSize" Value="14" />
        <Setter Property="MinimumHeightRequest" Value="44"/>
        <Setter Property="MinimumWidthRequest" Value="44"/>
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                            <Setter Property="PlaceholderColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="SearchHandler">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray900}, Dark={StaticResource White}}" />
        <Setter Property="PlaceholderColor" Value="{StaticResource Gray500}" />
        <Setter Property="BackgroundColor" Value="Transparent" />
        <Setter Property="FontFamily" Value="OpenSansRegular" />
        <Setter Property="FontSize" Value="14" />
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                            <Setter Property="PlaceholderColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="Shadow">
        <Setter Property="Radius" Value="15" />
        <Setter Property="Opacity" Value="0.5" />
        <Setter Property="Brush" Value="{AppThemeBinding Light={StaticResource White}, Dark={StaticResource White}}" />
        <Setter Property="Offset" Value="10,10" />
    </Style>

    <Style TargetType="Slider">
        <Setter Property="MinimumTrackColor" Value="{AppThemeBinding Light={StaticResource Primary}, Dark={StaticResource White}}" />
        <Setter Property="MaximumTrackColor" Value="{AppThemeBinding Light={StaticResource Gray200}, Dark={StaticResource Gray600}}" />
        <Setter Property="ThumbColor" Value="{AppThemeBinding Light={StaticResource Primary}, Dark={StaticResource White}}" />
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="MinimumTrackColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}"/>
                            <Setter Property="MaximumTrackColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}"/>
                            <Setter Property="ThumbColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}"/>
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="SwipeItem">
        <Setter Property="BackgroundColor" Value="{AppThemeBinding Light={StaticResource White}, Dark={StaticResource Black}}" />
    </Style>

    <Style TargetType="Switch">
        <Setter Property="OnColor" Value="{AppThemeBinding Light={StaticResource Primary}, Dark={StaticResource White}}" />
        <Setter Property="ThumbColor" Value="{StaticResource White}" />
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="OnColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                            <Setter Property="ThumbColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                    <VisualState x:Name="On">
                        <VisualState.Setters>
                            <Setter Property="OnColor" Value="{AppThemeBinding Light={StaticResource Secondary}, Dark={StaticResource Gray200}}" />
                            <Setter Property="ThumbColor" Value="{AppThemeBinding Light={StaticResource Primary}, Dark={StaticResource White}}" />
                        </VisualState.Setters>
                    </VisualState>
                    <VisualState x:Name="Off">
                        <VisualState.Setters>
                            <Setter Property="ThumbColor" Value="{AppThemeBinding Light={StaticResource Gray400}, Dark={StaticResource Gray500}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="TimePicker">
        <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray900}, Dark={StaticResource White}}" />
        <Setter Property="BackgroundColor" Value="Transparent"/>
        <Setter Property="FontFamily" Value="OpenSansRegular"/>
        <Setter Property="FontSize" Value="14"/>
        <Setter Property="MinimumHeightRequest" Value="44"/>
        <Setter Property="MinimumWidthRequest" Value="44"/>
        <Setter Property="VisualStateManager.VisualStateGroups">
            <VisualStateGroupList>
                <VisualStateGroup x:Name="CommonStates">
                    <VisualState x:Name="Normal" />
                    <VisualState x:Name="Disabled">
                        <VisualState.Setters>
                            <Setter Property="TextColor" Value="{AppThemeBinding Light={StaticResource Gray300}, Dark={StaticResource Gray600}}" />
                        </VisualState.Setters>
                    </VisualState>
                </VisualStateGroup>
            </VisualStateGroupList>
        </Setter>
    </Style>

    <Style TargetType="Page" ApplyToDerivedTypes="True">
        <Setter Property="Padding" Value="0"/>
        <Setter Property="BackgroundColor" Value="{AppThemeBinding Light={StaticResource White}, Dark={StaticResource OffBlack}}" />
    </Style>

    <Style TargetType="Shell" ApplyToDerivedTypes="True">
        <Setter Property="Shell.BackgroundColor" Value="{StaticResource AppText}" />
        <Setter Property="Shell.ForegroundColor" Value="{StaticResource AppPrimary}" />
        <Setter Property="Shell.TitleColor" Value="White" />
        <Setter Property="Shell.DisabledColor" Value="{StaticResource Gray500}" />
        <Setter Property="Shell.UnselectedColor" Value="{StaticResource Gray300}" />
        <Setter Property="Shell.NavBarHasShadow" Value="False" />
        <Setter Property="Shell.TabBarBackgroundColor" Value="{StaticResource AppText}" />
        <Setter Property="Shell.TabBarForegroundColor" Value="{StaticResource AppPrimary}" />
        <Setter Property="Shell.TabBarTitleColor" Value="{StaticResource AppPrimary}" />
        <Setter Property="Shell.TabBarUnselectedColor" Value="{StaticResource Gray300}" />
    </Style>

    <Style TargetType="NavigationPage">
        <Setter Property="BarBackgroundColor" Value="{AppThemeBinding Light={StaticResource White}, Dark={StaticResource OffBlack}}" />
        <Setter Property="BarTextColor" Value="{AppThemeBinding Light={StaticResource Gray200}, Dark={StaticResource White}}" />
        <Setter Property="IconColor" Value="{AppThemeBinding Light={StaticResource Gray200}, Dark={StaticResource White}}" />
    </Style>

    <Style TargetType="TabbedPage">
        <Setter Property="BarBackgroundColor" Value="{AppThemeBinding Light={StaticResource White}, Dark={StaticResource Gray950}}" />
        <Setter Property="BarTextColor" Value="{AppThemeBinding Light={StaticResource Magenta}, Dark={StaticResource White}}" />
        <Setter Property="UnselectedTabColor" Value="{AppThemeBinding Light={StaticResource Gray200}, Dark={StaticResource Gray950}}" />
        <Setter Property="SelectedTabColor" Value="{AppThemeBinding Light={StaticResource Gray950}, Dark={StaticResource Gray200}}" />
    </Style>

    <!-- Estilos personalizados del Taller Automotriz -->

    <Style x:Key="TituloStyle" TargetType="Label">
        <Setter Property="FontFamily" Value="Bahnschrift" />
        <Setter Property="FontSize" Value="28" />
        <Setter Property="CharacterSpacing" Value="0.2" />
        <Setter Property="TextColor" Value="{StaticResource AppText}" />
    </Style>

    <Style x:Key="SubtituloStyle" TargetType="Label">
        <Setter Property="FontSize" Value="14" />
        <Setter Property="TextColor" Value="{StaticResource AppMuted}" />
    </Style>

    <Style x:Key="EtiquetaStyle" TargetType="Label">
        <Setter Property="FontFamily" Value="Bahnschrift" />
        <Setter Property="FontSize" Value="12" />
        <Setter Property="CharacterSpacing" Value="0.6" />
        <Setter Property="TextColor" Value="{StaticResource AppMuted}" />
        <Setter Property="Margin" Value="0,8,0,2" />
    </Style>

    <Style x:Key="CampoStyle" TargetType="Entry">
        <Setter Property="BackgroundColor" Value="{StaticResource AppSurface}" />
        <Setter Property="TextColor" Value="{StaticResource AppText}" />
        <Setter Property="HeightRequest" Value="48" />
    </Style>

    <Style x:Key="BotonPrimarioStyle" TargetType="Button">
        <Setter Property="BackgroundColor" Value="{StaticResource AppPrimary}" />
        <Setter Property="TextColor" Value="{StaticResource AppText}" />
        <Setter Property="FontFamily" Value="Bahnschrift" />
        <Setter Property="CornerRadius" Value="6" />
        <Setter Property="HeightRequest" Value="52" />
        <Setter Property="FontAttributes" Value="Bold" />
        <Setter Property="Shadow">
            <Shadow Brush="{StaticResource AppPrimaryDark}" Offset="0,3" Radius="10" Opacity="0.35" />
        </Setter>
    </Style>

    <Style x:Key="BotonSecundarioStyle" TargetType="Button">
        <Setter Property="BackgroundColor" Value="Transparent" />
        <Setter Property="TextColor" Value="{StaticResource AppText}" />
        <Setter Property="FontFamily" Value="Bahnschrift" />
        <Setter Property="BorderColor" Value="{StaticResource AppText}" />
        <Setter Property="BorderWidth" Value="1.5" />
        <Setter Property="CornerRadius" Value="6" />
        <Setter Property="HeightRequest" Value="52" />
    </Style>

    <Style x:Key="TarjetaStyle" TargetType="Border">
        <Setter Property="BackgroundColor" Value="{StaticResource AppSurface}" />
        <Setter Property="Stroke" Value="#D7DBE0" />
        <Setter Property="Padding" Value="16" />
        <Setter Property="StrokeThickness" Value="1" />
        <Setter Property="StrokeShape" Value="RoundRectangle 6" />
    </Style>

    <!-- Placa estilo matrícula: fondo claro, borde marcado, tipografía condensada -->
    <Style x:Key="PlacaBadgeStyle" TargetType="Border">
        <Setter Property="BackgroundColor" Value="#F4F1E8" />
        <Setter Property="Stroke" Value="{StaticResource AppText}" />
        <Setter Property="StrokeThickness" Value="1.5" />
        <Setter Property="StrokeShape" Value="RoundRectangle 4" />
        <Setter Property="Padding" Value="10,4" />
        <Setter Property="HorizontalOptions" Value="Start" />
    </Style>

    <Style x:Key="PlacaTextStyle" TargetType="Label">
        <Setter Property="FontFamily" Value="Bahnschrift" />
        <Setter Property="FontAttributes" Value="Bold" />
        <Setter Property="FontSize" Value="15" />
        <Setter Property="CharacterSpacing" Value="1.2" />
        <Setter Property="TextColor" Value="{StaticResource AppText}" />
    </Style>

</ResourceDictionary>
'@
Set-Content -LiteralPath "Resources\Styles\Styles.xaml" -Value $content -Encoding UTF8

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
Set-Content -LiteralPath "Converters\EstadoColorConverter.cs" -Value $content -Encoding UTF8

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
                                    BackgroundColor="{Binding Estado, Converter={StaticResource EstadoColorConverter}, ConverterParameter=Bg}">
                                <Border.StrokeShape>
                                    <RoundRectangle CornerRadius="20" />
                                </Border.StrokeShape>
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
Set-Content -LiteralPath "Views\ListadoPage.xaml" -Value $content -Encoding UTF8

$content = @'
<?xml version="1.0" encoding="utf-8" ?>
<ContentPage xmlns="http://schemas.microsoft.com/dotnet/2021/maui"
             xmlns:x="http://schemas.microsoft.com/winfx/2009/xaml"
             x:Class="TallerAutomotrizApp.Views.LoginPage"
             Title="LoginPage"
             BackgroundColor="{StaticResource AppBackground}">

    <ScrollView>
        <VerticalStackLayout Spacing="0" VerticalOptions="Center">

            <!-- Franja superior tipo "panel de instrumentos" -->
            <VerticalStackLayout BackgroundColor="{StaticResource AppText}"
                                  Padding="28,40,28,48"
                                  Spacing="4">
                <Border BackgroundColor="{StaticResource AppPrimary}"
                        WidthRequest="64" HeightRequest="64"
                        HorizontalOptions="Center"
                        StrokeThickness="0">
                    <Border.StrokeShape>
                        <RoundRectangle CornerRadius="32" />
                    </Border.StrokeShape>
                    <Label Text="🔧" FontSize="30"
                           HorizontalOptions="Center" VerticalOptions="Center" />
                </Border>

                <Label Text="Taller Automotriz"
                       Style="{StaticResource TituloStyle}"
                       TextColor="White"
                       HorizontalOptions="Center"
                       Margin="0,16,0,0" />

                <Label Text="Ingresa tus credenciales para continuar"
                       FontSize="13"
                       TextColor="{StaticResource Gray300}"
                       HorizontalOptions="Center" />
            </VerticalStackLayout>

            <!-- Tarjeta de acceso -->
            <Border BackgroundColor="{StaticResource AppSurface}"
                    Margin="20,-24,20,20"
                    Padding="24,28"
                    StrokeThickness="0">
                <Border.StrokeShape>
                    <RoundRectangle CornerRadius="10" />
                </Border.StrokeShape>
                <Border.Shadow>
                    <Shadow Brush="{StaticResource AppText}" Offset="0,6" Radius="18" Opacity="0.15" />
                </Border.Shadow>

                <VerticalStackLayout Spacing="2">
                    <Label Text="USUARIO" Style="{StaticResource EtiquetaStyle}" Margin="0,0,0,2" />
                    <Border Style="{StaticResource TarjetaStyle}" Padding="8,0">
                        <Entry x:Name="TxtUsuario"
                               Placeholder="usuario@taller.com"
                               Keyboard="Email"
                               Style="{StaticResource CampoStyle}" />
                    </Border>

                    <Label Text="CONTRASEÑA" Style="{StaticResource EtiquetaStyle}" />
                    <Border Style="{StaticResource TarjetaStyle}" Padding="8,0">
                        <Entry x:Name="TxtClave"
                               Placeholder="••••••••"
                               IsPassword="True"
                               Style="{StaticResource CampoStyle}" />
                    </Border>

                    <Button Text="ENTRAR"
                            Style="{StaticResource BotonPrimarioStyle}"
                            Margin="0,24,0,0"
                            Clicked="OnEntrarClicked" />

                    <Label Text="¿Olvidaste tu contraseña?"
                           Style="{StaticResource SubtituloStyle}"
                           HorizontalOptions="Center"
                           Margin="0,16,0,0" />
                </VerticalStackLayout>
            </Border>

        </VerticalStackLayout>
    </ScrollView>
</ContentPage>
'@
Set-Content -LiteralPath "Views\LoginPage.xaml" -Value $content -Encoding UTF8

$content = @'
﻿namespace TallerAutomotrizApp.Views;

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
            await DisplayAlert("Datos requeridos", "Ingresa tu usuario y contraseña.", "Entendido");
            return;
        }

        if (usuario == UsuarioValido && clave == ClaveValida)
        {
            await Shell.Current.GoToAsync("principal");
        }
        else
        {
            await DisplayAlert("Credenciales incorrectas", "El usuario o la contraseña no son válidos.", "Reintentar");
        }
    }
}
'@
Set-Content -LiteralPath "Views\LoginPage.xaml.cs" -Value $content -Encoding UTF8

$content = @'
﻿<?xml version="1.0" encoding="utf-8" ?>
<ContentPage xmlns="http://schemas.microsoft.com/dotnet/2021/maui"
             xmlns:x="http://schemas.microsoft.com/winfx/2009/xaml"
             x:Class="TallerAutomotrizApp.Views.FormularioPage"
             Title="Nuevo vehículo"
             BackgroundColor="{StaticResource AppBackground}">

    <ScrollView>
        <VerticalStackLayout Padding="24" Spacing="4">

            <Label Text="Datos del vehículo" Style="{StaticResource TituloStyle}" FontSize="22" />
            <Label Text="Completa la información para registrarlo"
                   Style="{StaticResource SubtituloStyle}" Margin="0,0,0,12" />

            <Label Text="PLACA" Style="{StaticResource EtiquetaStyle}" />
            <Border Style="{StaticResource TarjetaStyle}" Padding="8,0">
                <Entry x:Name="EntryPlaca" Placeholder="Ej. A123456" Style="{StaticResource CampoStyle}" />
            </Border>

            <Grid ColumnDefinitions="*,*" ColumnSpacing="12">
                <VerticalStackLayout Grid.Column="0">
                    <Label Text="MARCA" Style="{StaticResource EtiquetaStyle}" />
                    <Border Style="{StaticResource TarjetaStyle}" Padding="8,0">
                        <Entry x:Name="EntryMarca" Placeholder="Toyota" Style="{StaticResource CampoStyle}" />
                    </Border>
                </VerticalStackLayout>
                <VerticalStackLayout Grid.Column="1">
                    <Label Text="MODELO" Style="{StaticResource EtiquetaStyle}" />
                    <Border Style="{StaticResource TarjetaStyle}" Padding="8,0">
                        <Entry x:Name="EntryModelo" Placeholder="Corolla" Style="{StaticResource CampoStyle}" />
                    </Border>
                </VerticalStackLayout>
            </Grid>

            <Grid ColumnDefinitions="*,*" ColumnSpacing="12">
                <VerticalStackLayout Grid.Column="0">
                    <Label Text="AÑO" Style="{StaticResource EtiquetaStyle}" />
                    <Border Style="{StaticResource TarjetaStyle}" Padding="8,0">
                        <Entry x:Name="EntryAnio" Placeholder="2020" Keyboard="Numeric" Style="{StaticResource CampoStyle}" />
                    </Border>
                </VerticalStackLayout>
                <VerticalStackLayout Grid.Column="1">
                    <Label Text="COLOR" Style="{StaticResource EtiquetaStyle}" />
                    <Border Style="{StaticResource TarjetaStyle}" Padding="8,0">
                        <Entry x:Name="EntryColor" Placeholder="Blanco" Style="{StaticResource CampoStyle}" />
                    </Border>
                </VerticalStackLayout>
            </Grid>

            <Label Text="CLIENTE (PROPIETARIO)" Style="{StaticResource EtiquetaStyle}" />
            <Border Style="{StaticResource TarjetaStyle}" Padding="8,0">
                <Entry x:Name="EntryCliente" Placeholder="Nombre completo" Style="{StaticResource CampoStyle}" />
            </Border>

            <Label Text="TELÉFONO" Style="{StaticResource EtiquetaStyle}" />
            <Border Style="{StaticResource TarjetaStyle}" Padding="8,0">
                <Entry x:Name="EntryTelefono" Placeholder="809-000-0000" Keyboard="Telephone" Style="{StaticResource CampoStyle}" />
            </Border>

            <Label Text="ESTADO" Style="{StaticResource EtiquetaStyle}" />
            <Border Style="{StaticResource TarjetaStyle}" Padding="4,0">
                <Picker x:Name="PickerEstado" Title="Selecciona el estado" TextColor="{StaticResource AppText}">
                    <Picker.Items>
                        <x:String>En taller</x:String>
                        <x:String>Listo</x:String>
                        <x:String>Entregado</x:String>
                    </Picker.Items>
                </Picker>
            </Border>

            <Button Text="GUARDAR"
                    Style="{StaticResource BotonPrimarioStyle}"
                    Margin="0,24,0,8"
                    Clicked="OnGuardarClicked" />
            <Button Text="CANCELAR"
                    Style="{StaticResource BotonSecundarioStyle}"
                    Clicked="OnCancelarClicked" />

        </VerticalStackLayout>
    </ScrollView>
</ContentPage>
    
'@
Set-Content -LiteralPath "Views\FormularioPage.xaml" -Value $content -Encoding UTF8

$content = @'
﻿using TallerAutomotrizApp.Models;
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

        await DisplayAlert("Guardado", "El vehículo se registró correctamente.", "OK");
        await Shell.Current.GoToAsync("..");
    }

    private async void OnCancelarClicked(object sender, EventArgs e)
    {
        await Shell.Current.GoToAsync("..");
    }
}
'@
Set-Content -LiteralPath "Views\FormularioPage.xaml.cs" -Value $content -Encoding UTF8

Write-Host "== Confirmando que los archivos se crearon ==" -ForegroundColor Cyan
if (-not (Test-Path "Resources\Styles\Colors.xaml")) { Write-Host "FALTA: Resources\Styles\Colors.xaml" -ForegroundColor Red }
if (-not (Test-Path "Resources\Styles\Styles.xaml")) { Write-Host "FALTA: Resources\Styles\Styles.xaml" -ForegroundColor Red }
if (-not (Test-Path "Converters\EstadoColorConverter.cs")) { Write-Host "FALTA: Converters\EstadoColorConverter.cs" -ForegroundColor Red }
if (-not (Test-Path "Views\ListadoPage.xaml")) { Write-Host "FALTA: Views\ListadoPage.xaml" -ForegroundColor Red }
if (-not (Test-Path "Views\LoginPage.xaml")) { Write-Host "FALTA: Views\LoginPage.xaml" -ForegroundColor Red }
if (-not (Test-Path "Views\LoginPage.xaml.cs")) { Write-Host "FALTA: Views\LoginPage.xaml.cs" -ForegroundColor Red }
if (-not (Test-Path "Views\FormularioPage.xaml")) { Write-Host "FALTA: Views\FormularioPage.xaml" -ForegroundColor Red }
if (-not (Test-Path "Views\FormularioPage.xaml.cs")) { Write-Host "FALTA: Views\FormularioPage.xaml.cs" -ForegroundColor Red }

Write-Host "== Haciendo commit y push de la rama enfoque-visual ==" -ForegroundColor Cyan
git add -A
$commitMsg = @"
Da un nuevo enfoque visual a la aplicacion (panel de instrumentos)

- Nueva paleta de colores propia del taller (Carbon / Ignition Amber /
  Steel Mist) en vez del azul generico de plantilla.
- Tipografia Bahnschrift para titulos y etiquetas.
- Botones, tarjetas y barra superior (Shell) con la nueva identidad.
- Login con franja superior tipo panel de instrumentos y tarjeta de
  acceso con sombra.
- Listado con placa en formato matricula y estado como pastilla de
  color (nuevo EstadoColorConverter).
- Corrige tildes y la eñe danadas (mojibake) en LoginPage y
  FormularioPage.

Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01SJY8gciNNqDkKv9jHHmUQ1
"@
git commit -m $commitMsg
git push -u origin $branchName

Write-Host "== Creando el Pull Request ==" -ForegroundColor Cyan
$prBody = @"
## Descripcion

Se le da un nuevo enfoque visual a la aplicacion, con una identidad propia
de "panel de instrumentos" de taller automotriz (en vez del azul generico
de plantilla), y se corrigen textos con tildes que se habian danado
(mojibake) en una entrega anterior.

### Cambios incluidos
- Nueva paleta de colores: grafito (Carbon), ambar de ignicion (Ignition
  Amber) y gris acero (Steel Mist), con colores propios para cada estado
  del vehiculo (En taller / Listo / Entregado / Pendiente).
- Tipografia del titulo y etiquetas con la fuente condensada Bahnschrift
  (incluida en Windows, no requiere empaquetar fuentes).
- Botones, tarjetas y barra superior (Shell) rediseñados con la nueva
  identidad visual.
- Pantalla de Login con una franja superior tipo panel de instrumentos y
  una tarjeta de acceso con sombra.
- Listado de vehiculos con la placa en formato "matricula" y el estado
  mostrado como una pastilla de color segun su valor (nuevo
  EstadoColorConverter).
- Se corrigen tildes y la eñe que se habian mostrado mal (mojibake) en
  los mensajes de la pantalla de login y del formulario de registro.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01SJY8gciNNqDkKv9jHHmUQ1

"@
gh pr create --repo $repo --base master --head $branchName --title "Nuevo enfoque visual: panel de instrumentos" --body $prBody

Write-Host "== LISTO ==" -ForegroundColor Green
Write-Host "Revisa el Pull Request que se creo arriba, y sigue las instrucciones para fusionarlo (merge) en GitHub." -ForegroundColor Green
