import React from 'react';
import {
  Image,
  Pressable,
  ScrollView,
  StyleSheet,
  Text,
  View,
} from 'react-native';
import { useApp } from '../store';
import { BAHAN_BY_MENU, MENUS } from '../data';
import { colors, radius, shadowSoft } from '../theme';
import { Header } from '../components/UI';
import { formatRupiah } from '../utils';
import { kategoriColor } from './HomeScreen';

export default function DetailKategoriScreen({ route }) {
  const { nav } = useApp();
  const kategori = route?.params?.kategori || 'Dll';
  const menus = MENUS.filter((m) => m.kategori_masakan === kategori);

  const pilihMenu = (menu) => {
    const bahan = (BAHAN_BY_MENU[menu.id_menu] || []).map((b) => b.nama_bahan);
    nav.navigate('Bahan', { items: [{ menu, bahan }] });
  };

  return (
    <View style={styles.screen}>
      <Header
        title="Detail Kategori Menu"
        subtitle={kategori}
        onBack={nav.goBack}
      />
      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.content}
        showsVerticalScrollIndicator={false}
      >
        {menus.length === 0 ? (
          <View style={styles.emptyCard}>
            <Text style={styles.emptyText}>Belum ada menu di kategori ini.</Text>
          </View>
        ) : (
          menus.map((menu) => (
            <Pressable
              key={menu.id_menu}
              onPress={() => pilihMenu(menu)}
              style={({ pressed }) => [
                styles.card,
                pressed && { opacity: 0.85 },
              ]}
            >
              <Image source={menu.image} style={styles.image} />
              <View style={styles.info}>
                <Text style={styles.name}>{menu.nama_masakan}</Text>
                <Text
                  style={[styles.kategori, { color: kategoriColor(menu.kategori) }]}
                >
                  {menu.kategori}
                </Text>
              </View>
              <View style={styles.right}>
                <Text style={styles.price}>{formatRupiah(menu.harga)}</Text>
                <Text style={styles.pick}>Pilih ›</Text>
              </View>
            </Pressable>
          ))
        )}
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
  emptyCard: {
    backgroundColor: colors.white,
    borderRadius: radius.md,
    padding: 24,
    borderWidth: 1,
    borderColor: colors.border,
  },
  emptyText: {
    textAlign: 'center',
    color: colors.textSoft,
    fontSize: 14,
  },
  card: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: colors.white,
    borderRadius: radius.md,
    padding: 12,
    marginBottom: 12,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowSoft,
  },
  image: {
    width: 54,
    height: 54,
    borderRadius: 14,
    backgroundColor: colors.tanLight,
  },
  info: {
    flex: 1,
    marginLeft: 12,
  },
  name: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.text,
  },
  kategori: {
    fontSize: 12,
    fontWeight: '600',
    marginTop: 3,
  },
  right: {
    alignItems: 'flex-end',
  },
  price: {
    fontSize: 14,
    fontWeight: '800',
    color: colors.brownDark,
  },
  pick: {
    fontSize: 12,
    color: colors.brown,
    fontWeight: '700',
    marginTop: 4,
  },
});
