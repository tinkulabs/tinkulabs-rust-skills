# Patrones de Implementación en Iced 0.14

## 1. Estilos semánticos de botones y paneles (`theme.rs`)

```rust
use iced::widget::{button, container};
use iced::{Background, Border, Color};

pub fn primary_button(t: &SemanticPalette, status: button::Status, focused: bool) -> button::Style {
    let (bg, fg, border_color) = match status {
        button::Status::Hovered => (t.primary_hover, t.on_primary, Color::TRANSPARENT),
        button::Status::Pressed => (t.primary_pressed, t.on_primary, Color::TRANSPARENT),
        button::Status::Disabled => (t.raised, t.disabled, t.line),
        button::Status::Active => (t.primary, t.on_primary, Color::TRANSPARENT),
    };
    button::Style {
        background: Some(Background::Color(bg)),
        text_color: fg,
        border: Border {
            color: if focused { t.focus } else { border_color },
            width: if focused { 2.0 } else { 1.0 },
            radius: 8.0.into(),
        },
        ..button::Style::default()
    }
}

pub fn nav_tab(t: &SemanticPalette, active: bool, status: button::Status, focused: bool) -> button::Style {
    let (bg, fg) = if active {
        (Some(Background::Color(t.nav_active)), t.nav_active_ink)
    } else if matches!(status, button::Status::Hovered | button::Status::Pressed) {
        (Some(Background::Color(t.nav_hover)), t.ink)
    } else {
        (None, t.nav_ink)
    };
    button::Style {
        background: bg,
        text_color: fg,
        border: Border {
            color: if focused { t.focus } else { Color::TRANSPARENT },
            width: if focused { 2.0 } else { 0.0 },
            radius: 8.0.into(),
        },
        ..button::Style::default()
    }
}

pub fn ai_card(t: &SemanticPalette) -> container::Style {
    container::Style {
        background: Some(Background::Color(t.ai_surface)),
        text_color: Some(t.ink),
        border: Border { color: t.ai_border, width: 1.0, radius: 12.0.into() },
        ..container::Style::default()
    }
}
```

## 2. Iconos SVG locales sin asignaciones por frame (`icons.rs`)

Usa `LazyLock<svg::Handle>` + `svg::Style { color: Some(tint) }` en lugar de clonar strings en cada render:

```rust
use std::sync::LazyLock;
use iced::Color;
use iced::widget::svg;

static SPARKLES: LazyLock<svg::Handle> = LazyLock::new(|| {
    svg::Handle::from_memory(include_bytes!("../../../assets/icons/sparkles.svg").as_slice())
});

pub fn icon_svg(handle: &'static LazyLock<svg::Handle>, size: f32, tint: Color) -> svg::Svg<'static> {
    svg::Svg::new((**handle).clone())
        .width(size)
        .height(size)
        .style(move |_, _| svg::Style { color: Some(tint) })
}
```

## 3. Estructura de pantallas de productividad (PDF / Encoder / Stream)

- **Distribución típica:** `column![header_46px, toolbar_38px, row![sidebar_left, canvas_center, inspector_right]]`.
- **Estado vacío (Offline-first):** Contenedor centrado sobre `canvas` con borde punteado o `surface` (`12 px` radio), icono `24 px` en `icon`, título `16 px` en `ink`, subtítulo corto en `muted` y un único botón `primary` ("Elegir archivo").
- **Progreso local:** Muestra porcentaje/tiempo en fuente monoespaciada o tabular, estado claro en español y botón secundario "Cancelar" que aborte el `iced::task::Handle`.
- **Transiciones:** Si animas entrada de paneles (`220 ms`) o avisos (`180 ms`) con `Instant`, detén la suscripción al llegar a `1.0` para no consumir GPU en reposo y salta directo a `1.0` si el usuario prefiere reducir movimiento.
