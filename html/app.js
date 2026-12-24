(function () {
  var box = document.getElementById('prompt');
  var keyEl = document.getElementById('key');
  var textEl = document.getElementById('text');

  // sits right of the radar, its bottom aligned with the radar's bottom
  function place(radar) {
    if (!radar) return;
    var vw = window.innerWidth;
    var vh = window.innerHeight;
    box.style.left = ((radar.left + radar.width) * vw + vw * 0.008) + 'px';
    box.style.bottom = (radar.bottom * vh + vh * 0.004) + 'px';
  }

  window.addEventListener('message', function (event) {
    var msg = event.data || {};

    if (msg.type === 'show') {
      var data = msg.data || {};
      keyEl.textContent = data.key || 'E';
      textEl.textContent = data.text || '';
      var hex = data.color ? parseInt(data.color.slice(1), 16) : null;
      var style = document.documentElement.style;
      if (hex === null) { style.removeProperty('--acc'); style.removeProperty('--acc-rgb'); }
      else { style.setProperty('--acc', data.color); style.setProperty('--acc-rgb', (hex >> 16) + ', ' + ((hex >> 8) & 255) + ', ' + (hex & 255)); }
      place(data.radar);
      box.classList.add('is-on');
    } else if (msg.type === 'hide') {
      box.classList.remove('is-on');
    } else if (msg.type === 'radar') {
      place(msg.data);
    }
  });

  // preview in a browser: open html/index.html#demo
  if (/demo/.test(location.hash)) {
    document.body.style.background = 'linear-gradient(#556, #223)';
    keyEl.textContent = 'E';
    textEl.textContent = 'Vorbeste cu dealerul';
    place({ left: 0.015, bottom: 0.03, width: 0.1406 });
    box.classList.add('is-on');
  }
})();
