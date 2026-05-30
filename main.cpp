#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

#include "loadweather.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    WeatherData weather;

    QQmlApplicationEngine engine;

    engine.rootContext()->setContextProperty(
        "weatherData",
        &weather
        );

    engine.load(QUrl("qrc:/Main.qml"));

    weather.updateWeather();

    return app.exec();
}