#include "loadweather.h"

#include <QFile>
#include <QJsonDocument>
#include <QJsonObject>
#include <QDebug>

WeatherData::WeatherData(QObject *parent)
    : QObject(parent)
{
    connect(
        &m_process,
        &QProcess::finished,
        this,
        &WeatherData::onPythonFinished
        );
}

int WeatherData::temperature() const
{
    return m_temperature;
}

int WeatherData::feelsLike() const
{
    return m_feelsLike;
}

QString WeatherData::condition() const
{
    return m_condition;
}

void WeatherData::updateWeather()
{
#ifdef Q_OS_WIN
    QString python = "python";
#else
    QString python = "/Users/adityachakraborty/Desktop/Code/C++/Robotics/JarvisInterface/.venv/bin/python3";
#endif

    m_process.start(python, {"/Users/adityachakraborty/Desktop/Code/C++/Robotics/JarvisInterface/weather.py"});
}

void WeatherData::onPythonFinished(
    int,
    QProcess::ExitStatus
    )
{
    if (loadJson())
        emit weatherChanged();
}

bool WeatherData::loadJson()
{
    QFile file("/Users/adityachakraborty/Desktop/Code/C++/Robotics/JarvisInterface/weather.json");

    if (!file.open(QIODevice::ReadOnly))
    {
        qDebug() << "Failed to open weather.json";
        return false;
    }

    QJsonDocument doc =
        QJsonDocument::fromJson(file.readAll());

    if (!doc.isObject())
        return false;

    QJsonObject obj = doc.object();

    m_temperature = obj["temperature"].toInt();
    m_feelsLike = obj["feels_like"].toInt();
    m_condition = obj["condition"].toString();

    return true;
}