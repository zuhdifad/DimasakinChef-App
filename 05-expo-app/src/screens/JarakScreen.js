import React, { useState } from 'react';
import {
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  View,
} from 'react-native';
import { useApp } from '../store';
import { USER_LOCATION } from '../data';
import { colors, radius, shadowCard } from '../theme';
import { Btn, Header } from '../components/UI';
import { distanceMeters, formatKm, formatMeters } from '../utils';

export default function JarakScreen() {
  const { nav, showToast } = useApp();
  const [latitude, setLatitude] = useState('-6.23827');
  const [longitude, setLongitude] = useState('106.97557');
  const [result, setResult] = useState(null);

  const hitung = () => {
    const lat = parseFloat(latitude.replace(',', '.'));
    const lng = parseFloat(longitude.replace(',', '.'));
    if (Number.isNaN(lat) || Number.isNaN(lng)) {
      showToast('Masukkan latitude & longitude yang valid.');
      return;
    }
    const meters = distanceMeters(
      lat,
      lng,
      USER_LOCATION.latitude,
      USER_LOCATION.longitude
    );
    setResult({ meters });
  };

  return (
    <View style={styles.screen}>
      <Header
        title="Hitung Jarak"
        subtitle="Jarak antara lokasi kamu dan lokasi tujuan (chef)"
        onBack={nav.goBack}
      />
      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.content}
        keyboardShouldPersistTaps="handled"
        showsVerticalScrollIndicator={false}
      >
        <View style={styles.card}>
          <Text style={styles.sectionLabel}>LOKASI TUJUAN</Text>
          <Text style={styles.fieldLabel}>Latitude</Text>
          <TextInput
            style={styles.input}
            value={latitude}
            onChangeText={setLatitude}
            keyboardType="numbers-and-punctuation"
            placeholder="-6.23827"
            placeholderTextColor={colors.muted}
          />
          <Text style={[styles.fieldLabel, { marginTop: 12 }]}>Longitude</Text>
          <TextInput
            style={styles.input}
            value={longitude}
            onChangeText={setLongitude}
            keyboardType="numbers-and-punctuation"
            placeholder="106.97557"
            placeholderTextColor={colors.muted}
          />
        </View>

        <View style={styles.card}>
          <Text style={styles.sectionLabel}>LOKASI SAYA</Text>
          <Text style={styles.coord}>
            {USER_LOCATION.latitude}, {USER_LOCATION.longitude}
          </Text>
          <Text style={styles.areaNote}>Area demo: {USER_LOCATION.area}</Text>
        </View>

        <Btn title="HITUNG JARAK" variant="brown" onPress={hitung} />

        <View style={styles.resultCard}>
          <Text style={styles.resultLabel}>Hasil</Text>
          <Text style={styles.resultValue}>
            {result ? formatMeters(result.meters) : 'X meter'}
          </Text>
          {result ? (
            <Text style={styles.resultSub}>
              ≈ {formatKm(result.meters)} • dihitung dengan rumus haversine asli
            </Text>
          ) : (
            <Text style={styles.resultSub}>
              Tekan HITUNG JARAK untuk melihat hasilnya
            </Text>
          )}
        </View>
      </ScrollView>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.cream },
  flex: { flex: 1 },
  content: {
    padding: 16,
    paddingBottom: 40,
  },
  card: {
    backgroundColor: colors.white,
    borderRadius: radius.lg,
    padding: 16,
    marginBottom: 14,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowCard,
  },
  sectionLabel: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.brownDark,
    textAlign: 'center',
    marginBottom: 12,
  },
  fieldLabel: {
    fontSize: 13,
    color: colors.textSoft,
    marginBottom: 5,
  },
  input: {
    backgroundColor: colors.cream,
    borderRadius: radius.md,
    borderWidth: 1.5,
    borderColor: colors.border,
    paddingHorizontal: 14,
    paddingVertical: 11,
    fontSize: 15,
    color: colors.text,
  },
  coord: {
    fontSize: 18,
    fontWeight: '800',
    color: colors.text,
    textAlign: 'center',
  },
  areaNote: {
    fontSize: 12,
    color: colors.muted,
    textAlign: 'center',
    marginTop: 4,
  },
  resultCard: {
    backgroundColor: colors.tanLight,
    borderRadius: radius.lg,
    padding: 20,
    marginTop: 16,
    borderWidth: 1,
    borderColor: '#e7d3b5',
    alignItems: 'center',
  },
  resultLabel: {
    fontSize: 13,
    color: colors.textSoft,
  },
  resultValue: {
    fontSize: 24,
    fontWeight: '800',
    color: colors.brownDark,
    marginTop: 4,
  },
  resultSub: {
    fontSize: 12,
    color: colors.textSoft,
    marginTop: 6,
    textAlign: 'center',
  },
});
