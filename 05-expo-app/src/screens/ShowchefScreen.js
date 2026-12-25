import React, { useMemo, useState } from 'react';
import {
  Alert,
  Image,
  Linking,
  Pressable,
  ScrollView,
  StyleSheet,
  Text,
  View,
} from 'react-native';
import { useApp } from '../store';
import { AREAS, CHEFS, USER_LOCATION } from '../data';
import { colors, radius, shadowCard, shadowSoft } from '../theme';
import { Header } from '../components/UI';
import { distanceMeters, formatKm } from '../utils';

const chefPhoto = require('../../assets/images/cooking.png');

export default function ShowchefScreen({ route }) {
  const { nav, session, placeOrder, clearCart, showToast } = useApp();
  const items = route?.params?.items || [];
  const [area, setArea] = useState('Semua Area');
  const [dropdownOpen, setDropdownOpen] = useState(false);

  const chefs = useMemo(() => {
    return CHEFS.filter((c) => area === 'Semua Area' || c.area === area)
      .map((chef) => ({
        ...chef,
        jarakMeters: distanceMeters(
          USER_LOCATION.latitude,
          USER_LOCATION.longitude,
          chef.latitude,
          chef.longitude
        ),
      }))
      .sort((a, b) => a.jarakMeters - b.jarakMeters);
  }, [area]);

  const orderChef = (chef) => {
    if (items.length === 0) {
      showToast('Belum ada menu yang dipilih.');
      return;
    }
    const nama_masakan = items.map((i) => i.menu.nama_masakan).join(', ');
    const bahan_makanan = items
      .map((i) =>
        i.bahan && i.bahan.length
          ? `${i.menu.nama_masakan}: ${i.bahan.join(', ')}`
          : `${i.menu.nama_masakan}: semua bahan`
      )
      .join('; ');
    const total = items.reduce((s, i) => s + i.menu.harga, 0);

    placeOrder({ chef, nama_masakan, bahan_makanan, total });
    clearCart();

    const customer = session?.nama || 'Customer';
    const judul = `Haloo saya *${customer}* dari DimasakinChef ingin dimasakin ~ ${nama_masakan} ~ berikut bahan yang saya punya = ${bahan_makanan}`;
    const phone = `62${(chef.no_telp || '').replace(/^0/, '')}`;
    const waUrl = `https://api.whatsapp.com/send?phone=${phone}&text=${encodeURIComponent(judul)}`;

    Alert.alert(
      'Pesanan Terkirim',
      `Pesanan ${nama_masakan} masuk ke dapur ${chef.nama}.`,
      [
        {
          text: 'Lihat Pesanan',
          onPress: () => nav.reset('Home', { tab: 'activity' }),
        },
        {
          text: 'Buka WhatsApp',
          onPress: () => {
            Linking.openURL(waUrl).catch(() => {
              showToast('Tidak bisa membuka WhatsApp di perangkat ini.');
            });
            nav.reset('Home', { tab: 'activity' });
          },
        },
      ],
      { cancelable: false }
    );
  };

  return (
    <View style={styles.screen}>
      <Header
        title="Daftar Chef"
        subtitle={`Lokasi kamu: ${USER_LOCATION.area} (${USER_LOCATION.latitude}, ${USER_LOCATION.longitude})`}
        onBack={nav.goBack}
      />

      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.content}
        showsVerticalScrollIndicator={false}
      >
        <Text style={styles.label}>Area :</Text>
        <Pressable
          style={styles.select}
          onPress={() => setDropdownOpen((v) => !v)}
        >
          <Text style={styles.selectText}>{area}</Text>
          <Text style={styles.selectArrow}>{dropdownOpen ? '▴' : '▾'}</Text>
        </Pressable>

        {dropdownOpen ? (
          <View style={styles.dropdown}>
            <ScrollView nestedScrollEnabled style={{ maxHeight: 230 }}>
              {AREAS.map((item) => (
                <Pressable
                  key={item}
                  style={[
                    styles.dropdownItem,
                    item === area && styles.dropdownItemActive,
                  ]}
                  onPress={() => {
                    setArea(item);
                    setDropdownOpen(false);
                  }}
                >
                  <Text
                    style={[
                      styles.dropdownText,
                      item === area && styles.dropdownTextActive,
                    ]}
                  >
                    {item}
                  </Text>
                </Pressable>
              ))}
            </ScrollView>
          </View>
        ) : null}

        <Text style={styles.count}>
          {chefs.length} chef tersedia • urut dari yang terdekat
        </Text>

        {chefs.map((chef) => (
          <Pressable
            key={chef.id_chef}
            onPress={() => orderChef(chef)}
            style={({ pressed }) => [
              styles.chefCard,
              pressed && { opacity: 0.88 },
            ]}
          >
            <View style={styles.avatarWrap}>
              <Image source={chefPhoto} style={styles.avatar} />
            </View>
            <View style={styles.chefInfo}>
              <Text style={styles.chefName}>{chef.nama}</Text>
              <Text style={styles.chefLine}>📞 {chef.no_telp}</Text>
              <Text style={styles.chefLine}>📍 {chef.alamat}</Text>
            </View>
            <View style={styles.chefRight}>
              <Text style={styles.jarak}>Jarak : {formatKm(chef.jarakMeters)}</Text>
              <Text style={styles.pilih}>Pilih ›</Text>
            </View>
          </Pressable>
        ))}

        <Text style={styles.tip}>
          Ketuk kartu chef untuk mengirim pesanan. Pesanan akan langsung muncul
          di dashboard chef.
        </Text>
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
  label: {
    fontSize: 14,
    fontWeight: '700',
    color: colors.text,
    marginBottom: 6,
  },
  select: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: colors.white,
    borderRadius: radius.md,
    borderWidth: 1.5,
    borderColor: colors.border,
    paddingHorizontal: 14,
    paddingVertical: 12,
    ...shadowSoft,
  },
  selectText: {
    fontSize: 15,
    fontWeight: '600',
    color: colors.text,
  },
  selectArrow: {
    fontSize: 16,
    color: colors.brown,
  },
  dropdown: {
    backgroundColor: colors.white,
    borderRadius: radius.md,
    borderWidth: 1,
    borderColor: colors.border,
    marginTop: 6,
    paddingVertical: 4,
    ...shadowCard,
  },
  dropdownItem: {
    paddingHorizontal: 14,
    paddingVertical: 11,
  },
  dropdownItemActive: {
    backgroundColor: colors.tanLight,
  },
  dropdownText: {
    fontSize: 14,
    color: colors.text,
  },
  dropdownTextActive: {
    fontWeight: '800',
    color: colors.brownDark,
  },
  count: {
    fontSize: 12,
    color: colors.muted,
    marginTop: 14,
    marginBottom: 8,
  },
  chefCard: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: colors.white,
    borderRadius: radius.lg,
    padding: 13,
    marginBottom: 12,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowCard,
  },
  avatarWrap: {
    width: 54,
    height: 54,
    borderRadius: 27,
    backgroundColor: '#e3f0fb',
    alignItems: 'center',
    justifyContent: 'center',
  },
  avatar: {
    width: 36,
    height: 36,
    borderRadius: 18,
  },
  chefInfo: {
    flex: 1,
    marginLeft: 12,
  },
  chefName: {
    fontSize: 16,
    fontWeight: '800',
    color: colors.text,
  },
  chefLine: {
    fontSize: 12,
    color: colors.textSoft,
    marginTop: 3,
  },
  chefRight: {
    alignItems: 'flex-end',
    marginLeft: 6,
  },
  jarak: {
    fontSize: 12,
    fontWeight: '800',
    color: colors.blue,
  },
  pilih: {
    fontSize: 12,
    fontWeight: '700',
    color: colors.brown,
    marginTop: 6,
  },
  tip: {
    fontSize: 12,
    color: colors.muted,
    textAlign: 'center',
    marginTop: 8,
    lineHeight: 18,
  },
});
