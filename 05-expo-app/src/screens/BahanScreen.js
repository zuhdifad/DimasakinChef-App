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
import { colors, radius, shadowCard } from '../theme';
import { Btn, Header } from '../components/UI';
import { formatRupiah } from '../utils';
import { kategoriColor } from './HomeScreen';

export default function BahanScreen({ route }) {
  const { nav, cart, removeFromCart, showToast } = useApp();
  const paramItems = route?.params?.items || [];
  const isFromCart = paramItems.some((item) => item.key);
  const items = isFromCart
    ? cart.filter((ci) => paramItems.some((p) => p.key === ci.key))
    : paramItems;

  const handleRemove = (key) => {
    removeFromCart(key);
    showToast('Menu dihapus dari pesanan');
  };

  const handleMasak = () => {
    if (items.length === 0) {
      showToast('Belum ada menu yang dipilih.');
      return;
    }
    nav.navigate('Showchef', { items });
  };

  return (
    <View style={styles.screen}>
      <Header
        title="Menu makanan yang dipilih"
        subtitle="Periksa kembali bahan yang kamu punya"
        onBack={nav.goBack}
      />
      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.content}
        showsVerticalScrollIndicator={false}
      >
        <Text style={styles.hint}>Klik untuk memilih bahan di halaman menu</Text>

        {items.length === 0 ? (
          <View style={styles.emptyCard}>
            <Text style={styles.emptyText}>
              Keranjang kosong. Kembali ke Home dan pilih menu.
            </Text>
          </View>
        ) : (
          items.map((item, index) => {
            const namaBahan = item.bahan || [];
            return (
              <View key={item.key || `${item.menu.id_menu}_${index}`} style={styles.card}>
                <View style={styles.cardTop}>
                  <Image source={item.menu.image} style={styles.image} />
                  <View style={styles.info}>
                    <Text style={styles.menuName}>{item.menu.nama_masakan}</Text>
                    <Text
                      style={[
                        styles.kategori,
                        { color: kategoriColor(item.menu.kategori) },
                      ]}
                    >
                      {item.menu.kategori}
                    </Text>
                    <Text style={styles.price}>
                      {formatRupiah(item.menu.harga)}
                    </Text>
                  </View>
                  {item.key ? (
                    <Pressable
                      onPress={() => handleRemove(item.key)}
                      hitSlop={8}
                      style={styles.removeBtn}
                    >
                      <Text style={styles.removeText}>Hapus</Text>
                    </Pressable>
                  ) : null}
                </View>

                <Text style={styles.bahanLabel}>
                  {namaBahan.length === 0
                    ? 'Bahan : semua bahan tersedia di dapur chef'
                    : `Bahan : ${namaBahan.join(', ')}`}
                </Text>
              </View>
            );
          })
        )}

        <View style={styles.summaryCard}>
          <Text style={styles.summaryTitle}>Periksa Kembali, Anda memesan</Text>
          {items.map((item, index) => (
            <View key={`sum_${item.key || index}`} style={styles.summaryRow}>
              <Text style={styles.summaryMenu}>{item.menu.nama_masakan}</Text>
              <Text style={styles.summaryBahan}>
                {(item.bahan || []).join(', ') || 'Semua bahan'}
              </Text>
            </View>
          ))}
          <View style={styles.summaryTotalRow}>
            <Text style={styles.summaryTotalLabel}>Total</Text>
            <Text style={styles.summaryTotal}>
              {formatRupiah(items.reduce((s, i) => s + i.menu.harga, 0))}
            </Text>
          </View>
        </View>
      </ScrollView>

      <View style={styles.footer}>
        <Btn
          title="Masak"
          variant="amber"
          onPress={handleMasak}
          style={{ flex: 1 }}
        />
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.cream },
  flex: { flex: 1 },
  content: {
    padding: 16,
    paddingBottom: 30,
  },
  hint: {
    fontSize: 13,
    color: colors.muted,
    marginBottom: 10,
  },
  emptyCard: {
    backgroundColor: colors.white,
    borderRadius: radius.md,
    padding: 22,
    borderWidth: 1,
    borderColor: colors.border,
  },
  emptyText: {
    color: colors.textSoft,
    fontSize: 14,
    textAlign: 'center',
  },
  card: {
    backgroundColor: colors.white,
    borderRadius: radius.md,
    padding: 13,
    marginBottom: 12,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowCard,
  },
  cardTop: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  image: {
    width: 56,
    height: 56,
    borderRadius: 15,
    backgroundColor: colors.tanLight,
  },
  info: {
    flex: 1,
    marginLeft: 12,
  },
  menuName: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.text,
  },
  kategori: {
    fontSize: 12,
    fontWeight: '600',
    marginTop: 2,
  },
  price: {
    fontSize: 13,
    fontWeight: '800',
    color: colors.brownDark,
    marginTop: 3,
  },
  removeBtn: {
    paddingHorizontal: 9,
    paddingVertical: 5,
    borderRadius: radius.pill,
    backgroundColor: '#fdecec',
  },
  removeText: {
    fontSize: 11,
    fontWeight: '700',
    color: colors.red,
  },
  bahanLabel: {
    fontSize: 12,
    color: colors.textSoft,
    marginTop: 10,
    lineHeight: 18,
  },
  summaryCard: {
    backgroundColor: colors.tanLight,
    borderRadius: radius.md,
    padding: 15,
    borderWidth: 1,
    borderColor: '#e7d3b5',
    marginTop: 4,
  },
  summaryTitle: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.brownDark,
    marginBottom: 8,
  },
  summaryRow: {
    paddingVertical: 6,
    borderTopWidth: 1,
    borderTopColor: 'rgba(126, 82, 17, 0.12)',
  },
  summaryMenu: {
    fontSize: 14,
    fontWeight: '700',
    color: colors.text,
  },
  summaryBahan: {
    fontSize: 12,
    color: colors.textSoft,
    marginTop: 2,
  },
  summaryTotalRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginTop: 8,
    paddingTop: 10,
    borderTopWidth: 1,
    borderTopColor: 'rgba(126, 82, 17, 0.25)',
  },
  summaryTotalLabel: {
    fontSize: 14,
    fontWeight: '700',
    color: colors.text,
  },
  summaryTotal: {
    fontSize: 17,
    fontWeight: '800',
    color: colors.brownDark,
  },
  footer: {
    paddingHorizontal: 16,
    paddingTop: 10,
    paddingBottom: 22,
    backgroundColor: colors.cream,
    borderTopWidth: 1,
    borderTopColor: colors.border,
    flexDirection: 'row',
  },
});
