/* The hero: a small simulation of Dayshade, drawn live in the browser. No pictures, no video.
   The wallpaper is the app's own mesh gradient: the 3x3 scheme colours from Sources/Palette.swift,
   mixed in OKLab and picked by the sun's height like paletteForSun, deepened for dark mode like
   Lab.deepened. One 22 second loop: the desktop fills up, the day goes by, the menu hides the
   desktop icons, Settings opens and closes. Reduced motion gets one still frame. The loop pauses
   when the hero is off screen or the tab is hidden. */
(function () {
  'use strict';

  var screen = document.querySelector('.screen');
  var canvas = screen && screen.querySelector('.wall canvas');
  if (!canvas || !canvas.getContext) return;
  var ctx = canvas.getContext('2d');

  /* ---------- Colour: sRGB <-> OKLab, as in Palette.swift ---------- */

  function toLinear(c) { return c <= 0.04045 ? c / 12.92 : Math.pow((c + 0.055) / 1.055, 2.4); }
  function hexLab(hex) {
    var r = toLinear((hex >> 16 & 255) / 255), g = toLinear((hex >> 8 & 255) / 255), b = toLinear((hex & 255) / 255);
    var l = Math.cbrt(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b);
    var m = Math.cbrt(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b);
    var s = Math.cbrt(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b);
    return [0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s,
            1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s,
            0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s];
  }
  // OKLab to 0...255 sRGB, with a lookup table for the gamma curve (it runs for every pixel).
  var GAMMA = new Uint8ClampedArray(4097);
  for (var i = 0; i <= 4096; i++) {
    var v = i / 4096;
    GAMMA[i] = Math.round(255 * (v <= 0.0031308 ? v * 12.92 : 1.055 * Math.pow(v, 1 / 2.4) - 0.055));
  }
  function gamma(c) { return GAMMA[c <= 0 ? 0 : c >= 1 ? 4096 : (c * 4096) | 0]; }
  function labRGB(L, a, b, out, o) {
    var l = L + 0.3963377774 * a + 0.2158037573 * b;
    var m = L - 0.1055613458 * a - 0.0638541728 * b;
    var s = L - 0.0894841775 * a - 1.2914855480 * b;
    l = l * l * l; m = m * m * m; s = s * s * s;
    out[o] = gamma(4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s);
    out[o + 1] = gamma(-1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s);
    out[o + 2] = gamma(-0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s);
  }
  function mix(x, y, t) { return [x[0] + (y[0] - x[0]) * t, x[1] + (y[1] - x[1]) * t, x[2] + (y[2] - x[2]) * t]; }
  function mixPalette(x, y, t) { return x.map(function (c, k) { return mix(c, y[k], t); }); }

  // Lab.deepened(night:): the jewel-toned dark mode version of a colour.
  function deepened(c, night) {
    var hue = Math.atan2(c[2], c[1]) * 180 / Math.PI;
    if (hue < 0) hue += 360;
    var chroma = Math.sqrt(c[1] * c[1] + c[2] * c[2]);
    if (hue >= 20 && hue < 135) hue = (hue - 20) * 0.15;
    else if (hue >= 135 && hue < 175) hue = 175 + (hue - 135) * 0.1;
    var ch = Math.min(chroma * (1.15 - 0.2 * night), 0.17), h = hue * Math.PI / 180;
    return [0.22 + c[0] * 0.30 - 0.07 * night, ch * Math.cos(h), ch * Math.sin(h)];
  }

  // The seven schemes, 3x3 each, row by row from the top left (Palette.swift).
  var P = {
    midday:    [0x00CABF, 0x0EB6D6, 0x1894E9, 0x49F2C7, 0xAAE6DA, 0x8F88F1, 0xA1FCFE, 0xBBA0FB, 0xBD5EFA],
    morning:   [0x5BAEFF, 0x9D98FE, 0xAE8EFF, 0x98EAED, 0xF2B6CC, 0xAD91FC, 0x4DFCFA, 0x9ED7F1, 0x7F8DFE],
    afternoon: [0x79FCFD, 0x76F8FD, 0x64BBFC, 0x68B9E7, 0x64B1E5, 0x63CFF9, 0x5C97DB, 0x62DBEA, 0x6BFBFC],
    golden:    [0x46EFBC, 0x62C7D8, 0x4487FE, 0xABDF96, 0xE8B4CE, 0xD29CE7, 0xF0D450, 0xF7C179, 0xFC909C],
    dusk:      [0x497CD7, 0x855BD2, 0xBA5CD6, 0x1FC5D5, 0x74B6CB, 0xFFAEC2, 0x00FACE, 0xA7F3AC, 0xFEF582],
    dawn:      [0x6E7FE0, 0x9A8CF0, 0xC49AF0, 0x7FC8E8, 0xEFA8C8, 0xF7A8C0, 0x8FE6DA, 0xFCCB9A, 0xFDB38C],
    night:     [0x3D52B8, 0x5E44B8, 0x8E4CC0, 0x2590B5, 0x4D68C0, 0xB05AA8, 0x14B5A5, 0x3F8FC0, 0x6656C0]
  };
  Object.keys(P).forEach(function (k) { P[k] = P[k].map(hexLab); });

  /* ---------- The sun: a spring day in Brussels ---------- */

  var LAT = 50.85 * Math.PI / 180, DEC = 5 * Math.PI / 180, NOON = 12 + 50 / 60;
  function elevation(hour) {
    var H = (hour - NOON) * 15 * Math.PI / 180;
    return Math.asin(Math.sin(LAT) * Math.sin(DEC) + Math.cos(LAT) * Math.cos(DEC) * Math.cos(H)) * 180 / Math.PI;
  }
  var MAXE = elevation(NOON);
  var HALFDAY = Math.acos((Math.sin(-0.833 * Math.PI / 180) - Math.sin(LAT) * Math.sin(DEC)) /
                          (Math.cos(LAT) * Math.cos(DEC))) * 180 / Math.PI / 15;
  function smooth(x) { var t = Math.max(0, Math.min(1, x)); return t * t * (3 - 2 * t); }

  // paletteForSun from Palette.swift: the palette and how "night" it is.
  function paletteAt(hour) {
    hour = ((hour % 24) + 24) % 24;
    var e = elevation(hour), rising = hour < NOON;
    if (e <= -12) return [P.night, 1];
    var night = smooth((-e - 2) / 10);
    if (rising) {
      if (e < -4) return [mixPalette(P.night, P.dawn, smooth((e + 12) / 8)), night];
      if (e < 6) return [mixPalette(P.dawn, P.morning, smooth((e + 4) / 10)), night];
      var top = Math.max(MAXE * 0.85, 7);
      return [mixPalette(P.morning, P.midday, smooth((e - 6) / (top - 6))), 0];
    }
    if (e < -2) return [mixPalette(P.night, P.dusk, smooth((e + 12) / 10)), night];
    if (e < 8) return [mixPalette(P.dusk, P.golden, smooth((e + 2) / 10)), night];
    var top2 = Math.max(MAXE * 0.85, 9), f = Math.max(0, Math.min(1, (e - 8) / (top2 - 8)));
    if (f < 0.5) return [mixPalette(P.golden, P.afternoon, smooth(f * 2)), 0];
    return [mixPalette(P.afternoon, P.midday, smooth((f - 0.5) * 2)), 0];
  }

  // meshColors: dark mode mixes in the deepened colours (depth and vibrance at their defaults).
  function finish(palette, night, dark) {
    return palette.map(function (c) { return dark ? mix(c, deepened(c, night), dark) : c; });
  }

  /* ---------- The mesh: 3x3 points, smooth colours ---------- */

  // The mesh points of WallpaperView.meshPoints at one moment; they hold still here.
  var PTS = [[0, 0], [0.5, 0], [1, 0], [0, 0.668], [0.655, 0.65], [1, 0.7], [0, 1], [0.302, 1], [1, 1]];

  // Catmull-Rom weights over three nodes for s in 0...2; the ghost nodes beyond each end are
  // extended in a straight line (node -1 = 2*n0 - n1, node 3 = 2*n2 - n1) and folded back in.
  function weights(s) {
    var seg = s >= 1 ? 1 : 0, f = s - seg, f2 = f * f, f3 = f2 * f;
    var a = -0.5 * f3 + f2 - 0.5 * f, b = 1.5 * f3 - 2.5 * f2 + 1, c = -1.5 * f3 + 2 * f2 + 0.5 * f, d = 0.5 * f3 - 0.5 * f2;
    var n = [0, 0, 0, 0, 0]; // node k at index k + 1, for nodes -1...3
    n[seg] += a; n[seg + 1] += b; n[seg + 2] += c; n[seg + 3] += d;
    return [n[1] + 2 * n[0], n[2] - n[0] - n[4], n[3] + 2 * n[4]];
  }

  var W = 0, H = 0, WEIGHTS = null, IMG = null;
  function mapPoint(u, v) { // mesh parameters (0...2 each) to a position on the screen
    var wu = weights(u), wv = weights(v), x = 0, y = 0;
    for (var j = 0; j < 3; j++) for (var i = 0; i < 3; i++) {
      var w = wu[i] * wv[j], p = PTS[j * 3 + i]; x += w * p[0]; y += w * p[1];
    }
    return [x, y];
  }
  function prepare(w, h) {
    W = canvas.width = w; H = canvas.height = h;
    WEIGHTS = new Float32Array(w * h * 9);
    IMG = ctx.createImageData(w, h);
    for (var y = 0; y < h; y++) for (var x = 0; x < w; x++) {
      var px = (x + 0.5) / w, py = (y + 0.5) / h, u = px * 2, v = py * 2;
      for (var it = 0; it < 12; it++) { // invert the mesh: which parameters land on this pixel
        var q = mapPoint(u, v);
        u = Math.max(0, Math.min(2, u + (px - q[0]) * 2));
        v = Math.max(0, Math.min(2, v + (py - q[1]) * 2));
      }
      var wu = weights(u), wv = weights(v), o = (y * w + x) * 9;
      for (var j = 0; j < 3; j++) for (var i = 0; i < 3; i++) WEIGHTS[o + j * 3 + i] = wu[i] * wv[j];
      IMG.data[(y * w + x) * 4 + 3] = 255;
    }
  }
  function paint(colors) {
    var d = IMG.data, n = W * H;
    for (var p = 0; p < n; p++) {
      var o = p * 9, L = 0, A = 0, B = 0;
      for (var k = 0; k < 9; k++) { var w = WEIGHTS[o + k], c = colors[k]; L += w * c[0]; A += w * c[1]; B += w * c[2]; }
      labRGB(L, A, B, d, p * 4);
    }
    ctx.putImageData(IMG, 0, 0);
  }

  /* ---------- The scenes ---------- */

  var dark = window.matchMedia('(prefers-color-scheme: dark)');
  var still = window.matchMedia('(prefers-reduced-motion: reduce)');
  function baseHour() { return dark.matches ? 21.5 : 12.5; } // the same hours as the menu bar mock-up

  var LOOP = 22;
  // Seconds into the loop. Every scene is a pure function of this, so pausing anywhere is safe.
  var T = {
    iconsIn: [0.8, 1.8],      // the desktop fills up
    day: [2.0, 13.0],         // the day goes by
    menuOpen: 13.5, hover: 14.1, menuClose: 15.0,
    iconsOut: [15.1, 16.1],   // Hide Desktop Icons
    settingsIn: [16.6, 17.3], settingsOut: [20.4, 21.0]
  };
  function ramp(t, a, b) { return smooth((t - a) / (b - a)); }

  var clockEl = screen.querySelector('.mb-clock');
  var icons = screen.querySelector('.desk');
  var menu = screen.querySelector('.ds-menu');
  var hide = screen.querySelector('.ds-hide');
  var sunLine = screen.querySelector('.ds-sun');
  var settings = screen.querySelector('.ds-settings');
  var sunIcon = screen.querySelector('.mb-dayshade');

  function hhmm(h) {
    h = ((h % 24) + 24) % 24;
    var m = Math.round(h * 60) % 1440;
    return Math.floor(m / 60) + ':' + ('0' + m % 60).slice(-2);
  }
  // Progress through the day, easing in and out over the first and last 15 percent.
  function dayProgress(t) {
    var x = Math.max(0, Math.min(1, (t - T.day[0]) / (T.day[1] - T.day[0]))), r = 0.15, v = 1 / (1 - r);
    if (x < r) return v * x * x / (2 * r);
    if (x > 1 - r) return 1 - v * (1 - x) * (1 - x) / (2 * r);
    return v * (x - r / 2);
  }
  // The clock does not run at an even pace: it slows down where the colours change most (dawn and
  // dusk) and hurries through the steady hours, so the wallpaper shades at an even, calm rate.
  var DAYMAP = null;
  function buildDayMap() {
    var steps = 480, d = dark.matches ? 1 : 0, prev = null, len = [0], total = 0, h, k;
    for (k = 0; k <= steps; k++) {
      h = baseHour() + 24 * k / steps;
      var pal = paletteAt(h), cols = finish(pal[0], pal[1], d);
      if (prev) {
        var step = 0;
        for (var n = 0; n < 9; n++) step += Math.hypot(cols[n][0] - prev[n][0], cols[n][1] - prev[n][1], cols[n][2] - prev[n][2]);
        len.push(step);
      }
      prev = cols;
    }
    var mean = len.reduce(function (a, b) { return a + b; }, 0) / steps;
    var acc = [0];
    for (k = 1; k <= steps; k++) { total += len[k] + mean * 0.35; acc.push(total); }
    DAYMAP = acc.map(function (a) { return a / total; });
  }
  function hourAt(t) {
    var p = dayProgress(t), lo = 0, hi = DAYMAP.length - 1;
    if (p <= 0) return baseHour();
    while (hi - lo > 1) { var mid = (lo + hi) >> 1; if (DAYMAP[mid] < p) lo = mid; else hi = mid; }
    var f = (p - DAYMAP[lo]) / Math.max(1e-9, DAYMAP[hi] - DAYMAP[lo]);
    return baseHour() + 24 * (lo + f) / (DAYMAP.length - 1);
  }

  var lastHour = null, lastClock = 0, lastClockText = '';
  function render(t, force) {
    var hour = hourAt(t);
    if (force || hour !== lastHour) {
      var pal = paletteAt(hour);
      paint(finish(pal[0], pal[1], dark.matches ? 1 : 0));
      lastHour = hour;
    }
    // The clock: at most three changes a second, and whole quarter hours while the day runs.
    var now = performance.now();
    var shown = (t > T.day[0] && t < T.day[1]) ? Math.round(hour * 4) / 4 : hour;
    var text = 'Mon ' + hhmm(shown);
    if (text !== lastClockText && (force || now - lastClock > 330 || t >= T.day[1])) {
      clockEl.textContent = text; lastClockText = text; lastClock = now;
    }
    icons.style.opacity = (ramp(t, T.iconsIn[0], T.iconsIn[1]) * (1 - ramp(t, T.iconsOut[0], T.iconsOut[1]))).toFixed(3);
    var open = t >= T.menuOpen && t < T.menuClose + 0.2;
    if (open && !screen.classList.contains('menu-open')) placeMenu();
    menu.style.opacity = open ? (t < T.menuOpen + 0.15 ? (t - T.menuOpen) / 0.15 : t > T.menuClose ? 1 - (t - T.menuClose) / 0.2 : 1).toFixed(3) : '0';
    menu.style.visibility = open ? 'visible' : 'hidden';
    screen.classList.toggle('menu-open', open);
    hide.classList.toggle('on', t >= T.hover && t < T.menuClose);
    var s = ramp(t, T.settingsIn[0], T.settingsIn[1]) * (1 - ramp(t, T.settingsOut[0], T.settingsOut[1]));
    settings.style.opacity = s.toFixed(3);
    settings.style.visibility = s > 0 ? 'visible' : 'hidden';
    settings.style.transform = 'translate(-50%, -50%) scale(' + (0.97 + 0.03 * s).toFixed(4) + ')';
  }

  function updateSunLine(hour) {
    var e = Math.round(elevation(hour));
    sunLine.textContent = 'Sun at ' + e + '° · rise ' + hhmm(NOON - HALFDAY) + ', set ' + hhmm(NOON + HALFDAY);
  }

  // The status menu hangs from the Dayshade icon, kept inside the screen like a real menu.
  function placeMenu() {
    var box = screen.getBoundingClientRect(), icon = sunIcon.getBoundingClientRect();
    var left = icon.left - box.left - 8;
    left = Math.max(6, Math.min(left, box.width - menu.offsetWidth - 6));
    menu.style.left = left + 'px';
  }

  /* ---------- Scheme swatches in Settings, painted with the same mesh ---------- */

  function paintSwatches() {
    screen.querySelectorAll('.ds-swatch canvas').forEach(function (c) {
      var name = c.getAttribute('data-scheme'), g = c.getContext('2d');
      var w = c.width, h = c.height, img = g.createImageData(w, h);
      var cols = name === 'cycle'
        ? null
        : finish(P[name], name === 'night' ? 1 : 0, dark.matches ? 1 : 0);
      for (var y = 0; y < h; y++) for (var x = 0; x < w; x++) {
        var o = (y * w + x) * 4, L = 0, A = 0, B = 0;
        if (cols) {
          var wu = weights(x / (w - 1) * 2), wv = weights(y / (h - 1) * 2);
          for (var j = 0; j < 3; j++) for (var i = 0; i < 3; i++) {
            var wt = wu[i] * wv[j], cc = cols[j * 3 + i]; L += wt * cc[0]; A += wt * cc[1]; B += wt * cc[2];
          }
        } else { // Day cycle: the day from left to right
          var pal = paletteAt(5 + 18 * x / (w - 1)), cc2 = finish(pal[0], pal[1], dark.matches ? 1 : 0)[4];
          L = cc2[0]; A = cc2[1]; B = cc2[2];
        }
        labRGB(L, A, B, img.data, o); img.data[o + 3] = 255;
      }
      g.putImageData(img, 0, 0);
    });
  }

  /* ---------- Playing, pausing, still ---------- */

  var elapsed = 0, startedAt = 0, raf = 0, onScreen = false, ready = false;
  var pauseButton = screen.querySelector('.screen-pause'), userPaused = false;

  function loopTime() { return ((elapsed + (raf ? (performance.now() - startedAt) / 1000 : 0)) % LOOP); }
  function frame() {
    raf = requestAnimationFrame(frame);
    render(loopTime());
  }
  function shouldPlay() { return ready && onScreen && !document.hidden && !still.matches && !userPaused; }
  function update() {
    if (shouldPlay() && !raf) { startedAt = performance.now(); raf = requestAnimationFrame(frame); }
    else if (!shouldPlay() && raf) {
      elapsed += (performance.now() - startedAt) / 1000;
      cancelAnimationFrame(raf); raf = 0;
    }
    screen.classList.toggle('is-playing', !!raf);
  }
  function reset() {
    // A fresh start: the still frame, the same moment the loop begins and ends with.
    if (raf) { cancelAnimationFrame(raf); raf = 0; }
    elapsed = 0;
    buildDayMap();
    updateSunLine(baseHour() + 0.1);
    paintSwatches();
    render(0, true);
    screen.classList.toggle('is-animated', !still.matches);
    update();
  }

  // About 120 pixels wide is plenty for colours this soft; the browser smooths the scale-up.
  prepare(120, 78);
  placeMenu();
  ready = true;
  reset();

  if ('IntersectionObserver' in window) {
    new IntersectionObserver(function (entries) {
      onScreen = entries[entries.length - 1].isIntersecting; update();
    }).observe(screen);
  } else { onScreen = true; update(); }
  document.addEventListener('visibilitychange', update);
  window.addEventListener('resize', placeMenu);
  [dark, still].forEach(function (q) {
    if (q.addEventListener) q.addEventListener('change', reset); else q.addListener(reset);
  });
  if (pauseButton) pauseButton.addEventListener('click', function () {
    userPaused = !userPaused;
    pauseButton.setAttribute('aria-pressed', String(userPaused));
    pauseButton.setAttribute('aria-label', userPaused ? 'Play the animation' : 'Pause the animation');
    update();
  });
})();
