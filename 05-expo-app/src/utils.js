// Same haversine implementation used by the original app (Chef.JarakActivity / Showchef).
export function distanceMeters(lat1, lon1, lat2, lon2) {
  const rad = Math.PI / 180;
  const R = 6371000;
  const dLat = (lat2 - lat1) * rad;
  const dLon = (lon2 - lon1) * rad;
  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(lat1 * rad) * Math.cos(lat2 * rad) * Math.sin(dLon / 2) * Math.sin(dLon / 2);
  return R * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
}

export function round(value, digits = 2) {
  const factor = Math.pow(10, digits);
  return Math.round(value * factor) / factor;
}

export function formatKm(meters) {
  return `${round(meters / 1000, 2).toFixed(2)} KM`;
}

export function formatMeters(meters) {
  return `${round(meters, 2)} meter`;
}

export function formatRupiah(value) {
  const n = Math.round(value || 0);
  return `Rp.${n.toString().replace(/\B(?=(\d{3})+(?!\d))/g, '.')}`;
}

export function formatNumber(value) {
  return Math.round(value || 0).toString().replace(/\B(?=(\d{3})+(?!\d))/g, '.');
}
