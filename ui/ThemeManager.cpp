#include <QStyle>
#include <QApplication>
#include <QStyleFactory>
#include <QPalette>

#include "ThemeManager.hpp"

ThemeManager *themeManager = new ThemeManager;

extern QString ReadFileText(const QString &path);

void ThemeManager::ApplyTheme(const QString &theme) {
    auto internal = [=] {
        if (this->system_style_name.isEmpty()) {
            this->system_style_name = qApp->style()->objectName();
        }
        // Always apply theme, even if same name (to fix palette issues)
        // if (this->current_theme == theme) {
        //     return;
        // }

        // Only QStyleFactory themes (Fusion, Windows, etc.)
        const auto &_style = QStyleFactory::create(theme);
        if (_style != nullptr) {
            // Apply style first
            qApp->setStyle(_style);
            // Then apply palette - this ensures theme is properly applied
            QPalette palette = _style->standardPalette();
            qApp->setPalette(palette);
            // Clear any existing stylesheet that might interfere
            qApp->setStyleSheet("");
        } else {
            // Default to Fusion if theme not found
            const auto &default_style = QStyleFactory::create("Fusion");
            if (default_style != nullptr) {
                qApp->setStyle(default_style);
                QPalette palette = default_style->standardPalette();
                qApp->setPalette(palette);
                qApp->setStyleSheet("");
            }
        }

        current_theme = theme;
    };
    internal();

    auto corgi_css = ReadFileText(":/corgi/corgi.css");
    qApp->setStyleSheet(qApp->styleSheet().append("\n").append(corgi_css));
}
