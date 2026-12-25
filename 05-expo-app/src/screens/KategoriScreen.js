import React from 'react';
import { Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { useApp } from '../store';
import { KATEGORI, MENUS } from '../data';
import { colors, radius, shadowSoft } from '../theme';
import { Header } from '../components/UI';

const icons = {
  'Sayur Bening': '🥬',
  Tumis: '🍳',
  Santan: '🥥',
  Goreng: '🍗',
  Daging: '🥩',
  Pedas: '🌶️',
  Dll: '🍽️',
};

export default function KategoriScreen() {
  const { nav } = useApp();

  return (
    <View style={styles.screen}>
      <Header
        title="Pilih Kategori Menu"
        subtitle="Temukan masakan sesuai selera"
        onBack={nav.goBack}
      />
      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.content}
        showsVerticalScrollIndicator={false}
      >
        {KATEGORI.map((kategori) => {
          const count = MENUS.filter((m) => m.kategori_masakan === kategori).length;
          return (
            <Pressable
              key={kategori}
              onPress={() => nav.navigate('DetailKategori', { kategori })}
              style={({ pressed }) => [
                styles.item,
                pressed && { opacity: 0.85 },
              ]}
            >
              <Text style={styles.icon}>{icons[kategori] || '🍲'}</Text>
              <View style={styles.itemText}>
                <Text style={styles.itemTitle}>{kategori}</Text>
                <Text style={styles.itemSub}>{count} menu tersedia</Text>
              </View>
              <Text style={styles.chevron}>›</Text>
            </Pressable>
          );
        })}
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
  item: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: colors.white,
    borderRadius: radius.md,
    paddingHorizontal: 16,
    paddingVertical: 16,
    marginBottom: 12,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowSoft,
  },
  icon: {
    fontSize: 26,
    marginRight: 14,
  },
  itemText: { flex: 1 },
  itemTitle: {
    fontSize: 17,
    fontWeight: '800',
    color: colors.text,
  },
  itemSub: {
    fontSize: 12,
    color: colors.muted,
    marginTop: 2,
  },
  chevron: {
    fontSize: 26,
    color: colors.brown,
    fontWeight: '700',
  },
});
