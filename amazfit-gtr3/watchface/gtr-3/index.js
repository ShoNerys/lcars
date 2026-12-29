// Zifferblatt im LCARS-Stil, Amazfit GTR 3 (454 x 454), Zepp OS 1.0
// hmUI ist auf der Uhr global vorhanden, kein Import noetig.

const img = (path) => 'images/' + path + '.png'

const series = (dir, from, to) => {
  const list = []
  for (let i = from; i <= to; i++) list.push(img(dir + '/' + i))
  return list
}

WatchFace({
  initView() {
    const NORMAL = hmUI.show_level.ONLY_NORMAL
    const AOD = hmUI.show_level.ONAL_AOD // Schreibweise laut API
    // Wie im offiziellen Beispiel. Bleibt der Wettertext leer oder falsch: WEATHER_CURRENT eintragen.
    const WEATHER_STATE = hmUI.data_type.WEATHER
    const num = series('num', 0, 9)

    const picture = (x, y, src, level) =>
      hmUI.createWidget(hmUI.widget.IMG, { x, y, src: img(src), show_level: level })

    // Zahlenwert, den das System selbst aktualisiert
    const value = (x, y, w, type, extra) =>
      hmUI.createWidget(
        hmUI.widget.TEXT_IMG,
        Object.assign(
          {
            x,
            y,
            w,
            type,
            font_array: num,
            h_space: 0,
            align_h: hmUI.align.LEFT,
            invalid_image: img('num/none'),
            show_level: NORMAL,
          },
          extra,
        ),
      )

    const unit = (path) => ({ unit_sc: img(path), unit_tc: img(path), unit_en: img(path) })

    const level = (x, y, images, type) =>
      hmUI.createWidget(hmUI.widget.IMG_LEVEL, {
        x,
        y,
        image_array: images,
        image_length: images.length,
        type,
        show_level: NORMAL,
      })

    // Uhrzeit, Wochentag und Datum gibt es normal und gedimmt (Always-on)
    const clock = (digits, dateDigits, weekDir, show) => {
      const time = series(digits, 0, 9)
      const date = series(dateDigits, 0, 9)
      const week = series(weekDir, 1, 7) // 1 = Montag

      hmUI.createWidget(hmUI.widget.IMG_TIME, {
        hour_zero: 1,
        hour_startX: 112,
        hour_startY: 163,
        hour_array: time,
        hour_space: 0,
        minute_zero: 1,
        minute_startX: 274,
        minute_startY: 163,
        minute_array: time,
        minute_space: 0,
        show_level: show,
      })
      picture(255, 163, digits + '/colon', show)

      hmUI.createWidget(hmUI.widget.IMG_WEEK, {
        x: 116,
        y: 46,
        week_en: week,
        week_sc: week,
        week_tc: week,
        show_level: show,
      })

      hmUI.createWidget(hmUI.widget.IMG_DATE, {
        day_startX: 116,
        day_startY: 82,
        day_align: hmUI.align.LEFT,
        day_space: 0,
        day_zero: 1,
        day_follow: 0,
        day_en_array: date,
        day_sc_array: date,
        day_tc_array: date,
        month_startX: 161,
        month_startY: 82,
        month_align: hmUI.align.LEFT,
        month_space: 0,
        month_zero: 1,
        month_follow: 0,
        month_en_array: date,
        month_sc_array: date,
        month_tc_array: date,
        show_level: show,
      })
      picture(152, 82, dateDigits + '/dot', show)
      picture(197, 82, dateDigits + '/dot', show)
    }

    picture(0, 0, 'bg', NORMAL)

    clock('time', 'date', 'week', NORMAL)
    clock('aod', 'dateaod', 'weekaod', AOD)

    // Akku: Prozent oben rechts, oberer Balken als Anzeige
    value(300, 82, 92, hmUI.data_type.BATTERY, unit('num/pct'))
    level(142, 128, series('batt', 1, 10), hmUI.data_type.BATTERY)

    // Schritte: Zahl unten, unterer Balken als Anteil am Tagesziel
    level(142, 308, series('step', 1, 10), hmUI.data_type.STEP)
    value(130, 336, 96, hmUI.data_type.STEP)

    // Puls
    value(320, 336, 56, hmUI.data_type.HEART)

    // Wetter: Temperatur und Zustand als Text
    value(130, 378, 72, hmUI.data_type.WEATHER_CURRENT, Object.assign({ negative_image: img('num/minus') }, unit('num/deg')))
    level(204, 378, series('weather', 0, 28), WEATHER_STATE)
  },

  onInit() {},

  build() {
    this.initView()
  },

  onDestroy() {},
})
