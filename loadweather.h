#ifndef LOADWEATHER_H
#define LOADWEATHER_H

#include <QObject>
#include <QProcess>

class WeatherData : public QObject
{
    Q_OBJECT

    Q_PROPERTY(int temperature READ temperature NOTIFY weatherChanged)
    Q_PROPERTY(int feelsLike READ feelsLike NOTIFY weatherChanged)
    Q_PROPERTY(QString condition READ condition NOTIFY weatherChanged)

public:
    explicit WeatherData(QObject *parent = nullptr);

    Q_INVOKABLE void updateWeather();

    int temperature() const;
    int feelsLike() const;
    QString condition() const;

signals:
    void weatherChanged();

private slots:
    void onPythonFinished(int exitCode, QProcess::ExitStatus exitStatus);

private:
    bool loadJson();

    int m_temperature = 0;
    int m_feelsLike = 0;
    QString m_condition;

    QProcess m_process;
};
#endif // LOADWEATHER_H
