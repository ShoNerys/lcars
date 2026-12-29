import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.Graphics;
import Toybox.Math;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.WatchUi;
import Toybox.Weather;

class LcarsView extends WatchUi.WatchFace {

    // Alle Koordinaten beziehen sich auf 454 x 454 und werden auf das Display skaliert.
    var mW = 454;
    var mSleep = false;
    var mAmoled = false;
    var mBg = null;
    var mTime = null;
    var mAod = null;
    var mNum = null;
    var mWeek = null;
    var mText = null;

    var mOrange = 0xFF9900;
    var mLilac = 0xCC99CC;
    var mBeige = 0xFFCC99;
    var mBlue = 0x9999FF;
    var mOff = 0x402A0A;

    var mDays = ["SONNTAG", "MONTAG", "DIENSTAG", "MITTWOCH", "DONNERSTAG", "FREITAG", "SAMSTAG"];

    // Index = Toybox.Weather.CONDITION_* (0 bis 53)
    var mWeather = [
        "KLAR", "HEITER", "WOLKIG", "REGEN", "SCHNEE", "WINDIG", "GEWITTER", "SCHNEEREGEN", "NEBEL", "DUNST",
        "HAGEL", "SCHAUER", "GEWITTER", "NIEDERSCHLAG", "LEICHT REGEN", "STARKREGEN", "LEICHT SCHNEE", "STARK SCHNEE", "SCHNEEREGEN", "SCHNEEREGEN",
        "BEDECKT", "SCHNEEREGEN", "HEITER", "HEITER", "SCHAUER", "SCHAUER", "STARKREGEN", "SCHAUER", "GEWITTER", "DUNST",
        "STAUB", "NIESELREGEN", "TORNADO", "RAUCH", "EIS", "SAND", "BÖEN", "SANDSTURM", "VULKANASCHE", "DUNST",
        "HEITER", "HURRIKAN", "TROPENSTURM", "SCHNEE", "SCHNEEREGEN", "REGEN", "SCHNEE", "SCHNEEREGEN", "SCHNEE", "EISREGEN",
        "GRAUPEL", "EISREGEN", "WOLKIG", "--"
    ];

    function initialize() {
        WatchFace.initialize();
    }

    function onLayout(dc) {
        mW = dc.getWidth();
        var settings = System.getDeviceSettings();
        if (settings has :requiresBurnInProtection) {
            mAmoled = settings.requiresBurnInProtection;
        }
        if (!mAmoled) {
            // Naechstliegende Farben der 64-Farben-Palette (Solar-Modelle)
            mOrange = 0xFFAA00;
            mLilac = 0xFFAAFF;
            mBeige = 0xFFFFAA;
            mBlue = 0xAAAAFF;
            mOff = 0x555555;
        }
        mBg = WatchUi.loadResource(Rez.Drawables.Background);
        mTime = WatchUi.loadResource(Rez.Fonts.Time);
        mAod = WatchUi.loadResource(Rez.Fonts.Aod);
        mNum = WatchUi.loadResource(Rez.Fonts.Num);
        mWeek = WatchUi.loadResource(Rez.Fonts.Week);
        mText = WatchUi.loadResource(Rez.Fonts.Text);
    }

    function onEnterSleep() {
        mSleep = true;
        WatchUi.requestUpdate();
    }

    function onExitSleep() {
        mSleep = false;
        WatchUi.requestUpdate();
    }

    function onUpdate(dc) {
        dc.setColor(0x000000, 0x000000);
        dc.clear();
        if (mSleep && mAmoled) {
            // Versatz pro Minute gegen Einbrennen
            var minute = System.getClockTime().min;
            self.drawClock(dc, mAod, 0x996000, 0x55558A, 0x80664D, (minute % 5) * 5 - 10, (minute % 7) * 5 - 15);
            return;
        }
        dc.drawBitmap(0, 0, mBg);
        self.drawClock(dc, mTime, mOrange, mBlue, mBeige, 0, 0);
        self.drawValues(dc);
    }

    // Skaliert einen Wert aus dem 454er-Entwurf
    function px(v) {
        return (v * mW / 454).toNumber();
    }

    function put(dc, x, y, font, color, text) {
        dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(self.px(x), self.px(y), font, text, Graphics.TEXT_JUSTIFY_LEFT);
    }

    function drawClock(dc, font, timeColor, weekColor, dateColor, dx, dy) {
        var clock = System.getClockTime();
        var hour = clock.hour;
        if (!System.getDeviceSettings().is24Hour) {
            hour = hour % 12;
            if (hour == 0) {
                hour = 12;
            }
        }
        self.put(dc, 112 + dx, 163 + dy, font, timeColor, hour.format("%02d"));
        self.put(dc, 274 + dx, 163 + dy, font, timeColor, clock.min.format("%02d"));
        // Doppelpunkt als zwei Quadrate
        dc.setColor(timeColor, Graphics.COLOR_TRANSPARENT);
        dc.fillRectangle(self.px(259 + dx), self.px(201 + dy), self.px(12), self.px(12));
        dc.fillRectangle(self.px(259 + dx), self.px(241 + dy), self.px(12), self.px(12));

        var today = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
        self.put(dc, 116 + dx, 46 + dy, mWeek, weekColor, mDays[today.day_of_week - 1]);
        self.put(dc, 116 + dx, 82 + dy, mNum, dateColor, today.day.format("%02d") + "." + today.month.format("%02d") + ".");
    }

    // Balken mit 10 Segmenten ab x = 142
    function drawBar(dc, y, filled, color) {
        for (var i = 0; i < 10; i += 1) {
            dc.setColor(i < filled ? color : mOff, Graphics.COLOR_TRANSPARENT);
            var x0 = self.px(142 + i * 29);
            var x1 = self.px(142 + i * 29 + 25);
            dc.fillRectangle(x0, self.px(y), x1 - x0, self.px(y + 18) - self.px(y));
        }
    }

    // Prozentwert in 0 bis 10 Segmente, angebrochene zaehlen voll
    function segments(value, total) {
        if (total <= 0) {
            return 0;
        }
        var n = Math.ceil(value * 10.0 / total).toNumber();
        return n > 10 ? 10 : n;
    }

    function drawValues(dc) {
        var battery = System.getSystemStats().battery;
        self.put(dc, 300, 82, mNum, mBeige, battery.format("%d") + "%");
        self.drawBar(dc, 128, self.segments(battery, 100), battery <= 20 ? 0xFF0000 : mOrange);

        var steps = 0;
        var goal = 0;
        var info = ActivityMonitor.getInfo();
        if (info.steps != null) {
            steps = info.steps;
        }
        if (info.stepGoal != null) {
            goal = info.stepGoal;
        }
        self.drawBar(dc, 308, self.segments(steps, goal), mBeige);
        self.put(dc, 130, 336, mNum, mBeige, steps.format("%d"));

        self.put(dc, 312, 336, mNum, mBeige, self.heartRate());

        var temperature = "--";
        var state = "--";
        var weather = Weather.getCurrentConditions();
        if (weather != null) {
            if (weather.temperature != null) {
                var t = weather.temperature;
                if (System.getDeviceSettings().temperatureUnits == System.UNIT_STATUTE) {
                    t = t * 9 / 5 + 32;
                }
                temperature = t.format("%d") + "°";
            }
            if (weather.condition != null && weather.condition >= 0 && weather.condition < mWeather.size()) {
                state = mWeather[weather.condition];
            }
        }
        self.put(dc, 130, 378, mNum, mBeige, temperature);
        self.put(dc, 200, 378, mText, mLilac, state);
    }

    // Aktueller Puls, sonst letzter gespeicherter Messwert
    function heartRate() {
        var activity = Activity.getActivityInfo();
        if (activity != null && activity.currentHeartRate != null) {
            return activity.currentHeartRate.format("%d");
        }
        var sample = ActivityMonitor.getHeartRateHistory(1, true).next();
        if (sample != null && sample.heartRate != null && sample.heartRate != ActivityMonitor.INVALID_HR_SAMPLE) {
            return sample.heartRate.format("%d");
        }
        return "--";
    }
}
