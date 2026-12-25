import React from 'react';
import {
  Pressable,
  ScrollView,
  StyleSheet,
  Text,
  View,
} from 'react-native';
import { useApp } from '../store';
import { colors, radius, shadowCard, shadowSoft } from '../theme';
import { Header } from '../components/UI';

export default function AdminScreen() {
  const { nav, adminUsers } = useApp();

  return (
    <View style={styles.screen}>
      <Header
        title="Data Pengguna"
        subtitle={`Admin • ${adminUsers.length} akun terdaftar`}
        onBack={nav.goBack}
      />
      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.content}
        showsVerticalScrollIndicator={false}
      >
        {adminUsers.map((user) => (
          <View key={user.id} style={styles.card}>
            <View style={styles.avatar}>
              <Text style={styles.avatarText}>
                {(user.nama || '?').charAt(0).toUpperCase()}
              </Text>
            </View>
            <View style={styles.info}>
              <Text style={styles.nama}>{user.nama}</Text>
              <Text style={styles.detail}>✉️ {user.email}</Text>
              <Text style={styles.detail}>📞 {user.no}</Text>
            </View>
          </View>
        ))}
        <Text style={styles.note}>
          Tekan tombol + untuk menambah data pengguna (offline demo).
        </Text>
      </ScrollView>

      <Pressable onPress={() => nav.navigate('AddData')} style={styles.fab}>
        <Text style={styles.fabText}>+</Text>
      </Pressable>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.cream },
  flex: { flex: 1 },
  content: {
    padding: 16,
    paddingBottom: 110,
  },
  card: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: colors.white,
    borderRadius: radius.lg,
    padding: 14,
    marginBottom: 12,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowSoft,
  },
  avatar: {
    width: 46,
    height: 46,
    borderRadius: 23,
    backgroundColor: colors.tan,
    alignItems: 'center',
    justifyContent: 'center',
  },
  avatarText: {
    fontSize: 18,
    fontWeight: '800',
    color: colors.brownDark,
  },
  info: {
    flex: 1,
    marginLeft: 12,
  },
  nama: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.text,
    marginBottom: 2,
  },
  detail: {
    fontSize: 12,
    color: colors.textSoft,
    marginTop: 2,
  },
  note: {
    fontSize: 12,
    color: colors.muted,
    textAlign: 'center',
    marginTop: 6,
  },
  fab: {
    position: 'absolute',
    right: 22,
    bottom: 28,
    width: 58,
    height: 58,
    borderRadius: 29,
    backgroundColor: colors.brown,
    alignItems: 'center',
    justifyContent: 'center',
    ...shadowCard,
  },
  fabText: {
    color: colors.white,
    fontSize: 32,
    fontWeight: '700',
    lineHeight: 34,
    marginTop: -2,
  },
});
