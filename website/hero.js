/* Dayshade, simulated in the browser: no pictures, no video.
   The wallpaper is the app's own mesh gradient: the 3x3 scheme colours from Sources/Palette.swift,
   mixed in OKLab and picked by the sun's height like paletteForSun, deepened for dark mode like
   Lab.deepened, on drifting mesh points like WallpaperView.

   - The hero (.hero-screen) is just Dayshade running: the wallpaper slowly shades through a whole
     day in 90 seconds while the mesh drifts, without a loop or a cut.
   - The demo (.demo-screen, in "The moment everyone knows") plays Hide Desktop Icons in a quiet
     14 second loop, only while it is on screen.

   Reduced motion gets one still frame of each. Both pause when off screen, when the tab is hidden,
   or with their pause button. */
(function () {
  'use strict';

  var hero = document.querySelector('.hero-screen');
  var demo = document.querySelector('.demo-screen');
  var probe = document.createElement('canvas');
  if (!probe.getContext || !probe.getContext('2d')) return;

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

  // paletteForSun from Palette.swift: the two palettes to blend, how far, and how "night" it is.
  function paletteAt(hour) {
    hour = ((hour % 24) + 24) % 24;
    var e = elevation(hour), rising = hour < NOON;
    if (e <= -12) return [P.night, P.night, 0, 1];
    var night = smooth((-e - 2) / 10);
    if (rising) {
      if (e < -4) return [P.night, P.dawn, smooth((e + 12) / 8), night];
      if (e < 6) return [P.dawn, P.morning, smooth((e + 4) / 10), night];
      var top = Math.max(MAXE * 0.85, 7);
      return [P.morning, P.midday, smooth((e - 6) / (top - 6)), 0];
    }
    if (e < -2) return [P.night, P.dusk, smooth((e + 12) / 10), night];
    if (e < 8) return [P.dusk, P.golden, smooth((e + 2) / 10), night];
    var top2 = Math.max(MAXE * 0.85, 9), f = Math.max(0, Math.min(1, (e - 8) / (top2 - 8)));
    if (f < 0.5) return [P.golden, P.afternoon, smooth(f * 2), 0];
    return [P.afternoon, P.midday, smooth((f - 0.5) * 2), 0];
  }

  // meshColors: dark mode mixes in the deepened colours (depth and vibrance at their defaults).
  function finish(palette, night, dark) {
    return palette.map(function (c) { return dark ? mix(c, deepened(c, night), dark) : c; });
  }

  /* ---------- The mesh: 3x3 drifting points, smooth colours ---------- */

  // Catmull-Rom weights over three nodes for s in 0...2, written into out. The ghost nodes beyond
  // each end are extended in a straight line (node -1 = 2*n0 - n1, node 3 = 2*n2 - n1) and folded back.
  function weights(s, out) {
    var seg = s >= 1 ? 1 : 0, f = s - seg, f2 = f * f, f3 = f2 * f;
    var a = -0.5 * f3 + f2 - 0.5 * f, b = 1.5 * f3 - 2.5 * f2 + 1, c = -1.5 * f3 + 2 * f2 + 0.5 * f, d = 0.5 * f3 - 0.5 * f2;
    if (seg === 0) { out[0] = b + 2 * a; out[1] = c - a; out[2] = d; }
    else { out[0] = a; out[1] = b - d; out[2] = c + 2 * d; }
  }

  // WallpaperView.meshPoints: edge midpoints slide along their edge, the centre wanders.
  function meshPoints(t) {
    return [0, 0, 0.5 + 0.20 * Math.sin(t / 53), 0, 1, 0,
            0, 0.5 + 0.20 * Math.sin(t / 67 + 1), 0.5 + 0.17 * Math.sin(t / 41 + 2), 0.5 + 0.15 * Math.cos(t / 59), 1, 0.5 + 0.20 * Math.cos(t / 71),
            0, 1, 0.5 + 0.20 * Math.cos(t / 47 + 3), 1, 1, 1];
  }
  // WallpaperView.meshColors: the outer ring of colours sways back and forth around the edge.
  var RING = [0, 1, 2, 5, 8, 7, 6, 3];
  function swayed(cols, t) {
    var shift = 1.4 * Math.sin(2 * Math.PI * t / 720), out = cols.slice();
    for (var i = 0; i < 8; i++) {
      var pos = i + shift + 8, a = Math.floor(pos), f = pos - a;
      out[RING[i]] = mix(cols[RING[a % 8]], cols[RING[(a + 1) % 8]], f);
    }
    return out;
  }

  var WU = new Float64Array(3), WV = new Float64Array(3);
  function Mesh(canvas) {
    var w = canvas.width, h = canvas.height;
    this.ctx = canvas.getContext('2d'); this.w = w; this.h = h;
    this.img = this.ctx.createImageData(w, h);
    for (var p = 0; p < w * h; p++) this.img.data[p * 4 + 3] = 255;
  }
  // The quadratic through (0, a), (m, b), (1, c): where the middle mesh line crosses, smoothly.
  function through(t, a, m, b, c) {
    var l0 = (t - m) * (t - 1) / m, l1 = t * (t - 1) / (m * (m - 1)), l2 = t * (t - m) / (1 - m);
    return Math.max(0.12, Math.min(0.88, a * l0 + b * l1 + c * l2));
  }
  // Position (0...1) to mesh parameter (0...2), with the middle line at mid: a smooth power curve
  // that is one-to-one, so the picture can never fold over or jump.
  function toParam(x, mid) { return 2 * Math.pow(x, Math.log(0.5) / Math.log(mid)); }

  // Paints one frame. The middle row and column of mesh points bend the colour grid: each pixel
  // finds its place in the grid from where those curved middle lines run at its height and width.
  Mesh.prototype.paint = function (pts, cols) {
    var w = this.w, h = this.h, d = this.img.data, cx = pts[8], cy = pts[9], i, j;
    for (var y = 0; y < h; y++) {
      var py = (y + 0.5) / h, midX = through(py, pts[2], cy, cx, pts[14]);
      for (var x = 0; x < w; x++) {
        var px = (x + 0.5) / w, midY = through(px, pts[7], cx, cy, pts[11]);
        weights(toParam(px, midX), WU); weights(toParam(py, midY), WV);
        var L = 0, A = 0, B = 0;
        for (j = 0; j < 3; j++) for (i = 0; i < 3; i++) {
          var wt = WU[i] * WV[j], c = cols[j * 3 + i]; L += wt * c[0]; A += wt * c[1]; B += wt * c[2];
        }
        labRGB(L, A, B, d, (y * w + x) * 4);
      }
    }
    this.ctx.putImageData(this.img, 0, 0);
  };

  /* ---------- Time of day ---------- */

  var dark = window.matchMedia('(prefers-color-scheme: dark)');
  var still = window.matchMedia('(prefers-reduced-motion: reduce)');
  function baseHour() { return dark.matches ? 21.5 : 12.5; } // the hours the menu bar clock shows

  // The simulated clock does not run at an even pace: it slows where the colours change most (dawn
  // and dusk) and hurries through steady hours, so the wallpaper shades at one calm, even rate.
  var DAYMAP = null;
  function buildDayMap() {
    var steps = 960, prev = null, len = [0], k;
    for (k = 0; k <= steps; k++) {
      var cols = colorsAt(baseHour() + 24 * k / steps, 0);
      if (prev) {
        var step = 0;
        for (var n = 0; n < 9; n++) step += Math.hypot(cols[n][0] - prev[n][0], cols[n][1] - prev[n][1], cols[n][2] - prev[n][2]);
        len.push(step);
      }
      prev = cols;
    }
    var mean = len.reduce(function (a, b) { return a + b; }, 0) / steps, acc = [0], total = 0;
    for (k = 1; k <= steps; k++) { total += len[k] + mean * 0.35; acc.push(total); }
    DAYMAP = acc.map(function (a) { return a / total; });
  }
  function hourAt(p) { // p: 0...1 through the day, starting at the base hour
    var lo = 0, hi = DAYMAP.length - 1;
    p -= Math.floor(p);
    while (hi - lo > 1) { var mid = (lo + hi) >> 1; if (DAYMAP[mid] < p) lo = mid; else hi = mid; }
    var f = (p - DAYMAP[lo]) / Math.max(1e-9, DAYMAP[hi] - DAYMAP[lo]);
    return baseHour() + 24 * (lo + f) / (DAYMAP.length - 1);
  }
  // Each scheme is deepened for dark mode before the blend (the app deepens the blend): deepening
  // moves hues in steps, and a blend crossing a step would jump; blending afterwards stays smooth.
  function colorsAt(hour, t) {
    var pal = paletteAt(hour), d = dark.matches ? 1 : 0;
    return swayed(mixPalette(finish(pal[0], pal[3], d), finish(pal[1], pal[3], d), pal[2]), t);
  }
  function smooth01(t, a, b) { return smooth((t - a) / (b - a)); }

  /* ---------- Playing and pausing ---------- */

  // Runs render(seconds) on animation frames (at most 30 a second) while the figure is on screen,
  // the tab is visible, motion is allowed and the pause button is not pressed. Time stands still
  // in between, so it carries on where it left off.
  function Player(fig, render, threshold) {
    var elapsed = 0, startedAt = 0, raf = 0, last = 0, onScreen = false, userPaused = false;
    var button = fig.querySelector('.screen-pause');
    function now() { return elapsed + (raf ? (performance.now() - startedAt) / 1000 : 0); }
    function frame(ts) {
      raf = requestAnimationFrame(frame);
      if (ts - last < 32) return;
      last = ts;
      render(now());
    }
    function play() { return onScreen && !document.hidden && !still.matches && !userPaused; }
    function update() {
      if (play() && !raf) { startedAt = performance.now(); last = 0; raf = requestAnimationFrame(frame); }
      else if (!play() && raf) { elapsed += (performance.now() - startedAt) / 1000; cancelAnimationFrame(raf); raf = 0; }
      fig.classList.toggle('is-playing', !!raf);
    }
    this.update = update;
    this.reset = function () {
      if (raf) { cancelAnimationFrame(raf); raf = 0; }
      elapsed = 0;
      fig.classList.toggle('is-animated', !still.matches);
      update();
    };
    if ('IntersectionObserver' in window) {
      new IntersectionObserver(function (entries) {
        onScreen = entries[entries.length - 1].isIntersecting; update();
      }, { threshold: threshold }).observe(fig);
    } else onScreen = true;
    document.addEventListener('visibilitychange', update);
    if (button) button.addEventListener('click', function () {
      userPaused = !userPaused;
      button.setAttribute('aria-pressed', String(userPaused));
      button.setAttribute('aria-label', button.getAttribute(userPaused ? 'data-play' : 'data-pause'));
      update();
    });
  }

  var players = [];

  /* ---------- The hero: Dayshade running ---------- */

  if (hero) (function () {
    var mesh = new Mesh(hero.querySelector('.wall canvas'));
    var DAY = 90, MOTION = 3; // a whole day in 90 s; the mesh drifts three times as fast as the app's default
    function render(s) { mesh.paint(meshPoints(s * MOTION), colorsAt(hourAt(s / DAY), s * MOTION)); }
    var player = new Player(hero, render, 0);
    players.push(function () { render(0); player.reset(); });
  })();

  /* ---------- The demo: Hide Desktop Icons ---------- */

  if (demo) (function () {
    var mesh = new Mesh(demo.querySelector('.wall canvas'));
    var icons = demo.querySelector('.desk'), menu = demo.querySelector('.ds-menu');
    var hide = demo.querySelector('.ds-hide'), sunIcon = demo.querySelector('.mb-dayshade');
    var LOOP = 14;
    var T = { menuOpen: 2.5, hover: 3.2, menuClose: 4.2, iconsOut: [4.3, 5.3], iconsIn: [11, 12] };

    function placeMenu() {
      var box = demo.getBoundingClientRect(), icon = sunIcon.getBoundingClientRect();
      var left = Math.max(6, Math.min(icon.left - box.left - 8, box.width - menu.offsetWidth - 6));
      menu.style.left = left + 'px'; menu.style.right = 'auto';
    }
    function render(s) {
      var t = s % LOOP;
      var open = t >= T.menuOpen && t < T.menuClose + 0.2;
      if (open && !demo.classList.contains('menu-open')) placeMenu();
      demo.classList.toggle('menu-open', open);
      menu.style.visibility = open ? 'visible' : 'hidden';
      menu.style.opacity = open ? Math.min(1, (t - T.menuOpen) / 0.15, 1 - (t - T.menuClose) / 0.2).toFixed(3) : '0';
      hide.classList.toggle('on', t >= T.hover && t < T.menuClose);
      icons.style.opacity = (1 - smooth01(t, T.iconsOut[0], T.iconsOut[1]) + smooth01(t, T.iconsIn[0], T.iconsIn[1])).toFixed(3);
    }
    function stillFrame() { // the moment the menu is open, as the CSS has it without JavaScript
      ['visibility', 'opacity'].forEach(function (k) { menu.style[k] = ''; icons.style[k] = ''; });
      hide.classList.add('on'); demo.classList.add('menu-open'); placeMenu();
    }
    demo.querySelector('.ds-sun').textContent = (function (h) {
      function hhmm(x) { var m = Math.round(x * 60); return Math.floor(m / 60) + ':' + ('0' + m % 60).slice(-2); }
      return 'Sun at ' + Math.round(elevation(h)) + '° · rise ' + hhmm(NOON - HALFDAY) + ', set ' + hhmm(NOON + HALFDAY);
    })(baseHour());
    var player = new Player(demo, render, 0.4);
    window.addEventListener('resize', function () { if (demo.classList.contains('menu-open')) placeMenu(); });
    players.push(function () {
      mesh.paint(meshPoints(0), colorsAt(baseHour(), 0));
      if (still.matches) stillFrame(); else render(0);
      player.reset();
    });
  })();

  function resetAll() { buildDayMap(); players.forEach(function (f) { f(); }); }
  resetAll();
  [dark, still].forEach(function (q) {
    if (q.addEventListener) q.addEventListener('change', resetAll); else q.addListener(resetAll);
  });
})();
