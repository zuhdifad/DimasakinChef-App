import React, { useState } from 'react';
import {
  Image,
  Pressable,
  ScrollView,
  StyleSheet,
  Text,
  View,
} from 'react-native';
import { useApp } from '../store';
import { STATUS } from '../data';
import { colors, radius, shadowCard, shadowSoft } from '../theme';
import { Btn, topInset } from '../components/UI';
import { formatRupiah, formatNumber } from '../utils';
import { statusColor } from './HomeScreen';

const avatar = require('../../assets/images/userr.png');
const salad = require('../../assets/images/salad.png');

const FILTERS = [
  { label: 'Order Masuk', status: STATUS.WAITING },
  { label: 'Sedang Proses', status: STATUS.PROSES },
  { label: 'Selesai', status: STATUS.SELESAI },
  { label: 'Dibatalkan', status: STATUS.DIBATALKAN },
];

export default function ChefDashboardScreen() {
  const { nav, session, orders, updateOrderStatus, logout, showToast } = useApp();
  const [statusFilter, setStatusFilter] = useState(STATUS.WAITING);

  const filtered = orders.filter((o) => o.status === statusFilter);
  const saldo = orders
    .filter((o) => o.status === STATUS.SELESAI)
    .reduce((s, o) => s + o.total, 0);
  const todayCount = orders.filter(
    (o) => o.tanggal === 'Hari ini' || o.tanggal === 'Baru saja'
  ).length;
  const monthCount = orders.length;

  const handleLogout = () => {
    logout();
    nav.reset('Login');
  };

  const changeStatus = (order, status) => {
    updateOrderStatus(order.id, status);
    if (status === STATUS.PROSES) showToast('Pesanan diterima.');
    if (status === STATUS.SELESAI) showToast('Pesanan selesai.');
    if (status === STATUS.DIBATALKAN) showToast('Pesanan ditolak.');
  };

  return (
    <View style={styles.screen}>
      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
      >
        <View style={styles.hero}>
          <View style={styles.heroTop}>
            <Text style={styles.heroTag}>Dashboard</Text>
            <Pressable onPress={handleLogout} style={styles.logoutBtn} hitSlop={8}>
              <Text style={styles.logoutText}>⎋ Keluar</Text>
            </Pressable>
          </View>
          <View style={styles.greetingRow}>
            <Image source={avatar} style={styles.avatar} />
            <View style={{ marginLeft: 10 }}>
              <Text style={styles.hello}>Halo ,</Text>
              <Text style={styles.chefName}>{session?.nama || 'Chef'}</Text>
            </View>
          </View>
        </View>

        <View style={styles.statsRow}>
          <View style={styles.saldoCard}>
            <Text style={styles.saldoIcon}>💰</Text>
            <Text style={styles.saldoLabel}>Saldo Anda</Text>
            <Text style={styles.saldoValue}>{formatRupiah(saldo)}</Text>
          </View>
          <View style={styles.statCol}>
            <View style={styles.statCard}>
              <Text style={styles.statValue}>{todayCount}</Text>
              <Text style={styles.statLabel}>Total Order Hari ini</Text>
            </View>
            <View style={[styles.statCard, { marginTop: 10 }]}>
              <Text style={styles.statValue}>{monthCount}</Text>
              <Text style={styles.statLabel}>Total Order bulan ini</Text>
            </View>
          </View>
        </View>

        <View style={styles.shortcutRow}>
          <Btn
            title="Hitung Jarak"
            variant="outline"
            onPress={() => nav.navigate('Jarak')}
            style={{ flex: 1, marginRight: 10, minHeight: 42 }}
            textStyle={{ fontSize: 13 }}
          />
          <Btn
            title="Lihat Menu"
            variant="outline"
            onPress={() => nav.navigate('Kategori')}
            style={{ flex: 1, minHeight: 42 }}
            textStyle={{ fontSize: 13 }}
          />
        </View>

        <ScrollView
          horizontal
          showsHorizontalScrollIndicator={false}
          contentContainerStyle={styles.filterRow}
        >
          {FILTERS.map((f) => {
            const active = f.status === statusFilter;
            const count = orders.filter((o) => o.status === f.status).length;
            return (
              <Pressable
                key={f.status}
                onPress={() => setStatusFilter(f.status)}
                style={[
                  styles.filterBtn,
                  active && { backgroundColor: colors.brown, borderColor: colors.brown },
                ]}
              >
                <Text style={[styles.filterText, active && { color: colors.white }]}>
                  {f.label} ({count})
                </Text>
              </Pressable>
            );
          })}
        </ScrollView>

        <View style={styles.listSection}>
          {filtered.length === 0 ? (
            <View style={styles.emptyCard}>
              <Text style={styles.emptyIcon}>🍳</Text>
              <Text style={styles.emptyTitle}>Belum ada pesanan</Text>
              <Text style={styles.emptyText}>
                Pesanan dari customer akan muncul di tab ini.
              </Text>
            </View>
          ) : (
            filtered.map((order) => (
              <View key={order.id} style={styles.orderCard}>
                <View style={styles.orderTop}>
                  <Image source={salad} style={styles.orderImage} />
                  <View style={styles.orderInfo}>
                    <Text style={styles.orderMenu}>{order.nama_masakan}</Text>
                    <Text style={styles.orderCustomer}>
                      {order.nama_customer} • {order.tanggal}
                    </Text>
                  </View>
                  <View
                    style={[
                      styles.statusPill,
                      { backgroundColor: `${statusColor(order.status)}1F` },
                    ]}
                  >
                    <Text
                      style={{
                        color: statusColor(order.status),
                        fontSize: 11,
                        fontWeight: '700',
                      }}
                    >
                      {order.status === STATUS.WAITING ? 'Order Masuk' : order.status}
                    </Text>
                  </View>
                </View>

                <Text style={styles.orderBahan}>
                  Bahan : {order.bahan_makanan}
                </Text>

                <View style={styles.orderFooter}>
                  <Text style={styles.orderTotal}>{formatRupiah(order.total)}</Text>
                  <View style={styles.orderActions}>
                    {order.status === STATUS.WAITING ? (
                      <>
                        <Pressable
                          onPress={() => changeStatus(order, STATUS.DIBATALKAN)}
                          style={styles.rejectBtn}
                        >
                          <Text style={styles.rejectText}>Tolak</Text>
                        </Pressable>
                        <Pressable
                          onPress={() => changeStatus(order, STATUS.PROSES)}
                          style={styles.acceptBtn}
                        >
                          <Text style={styles.acceptText}>Pesanan diTerima</Text>
                        </Pressable>
                      </>
                    ) : null}
                    {order.status === STATUS.PROSES ? (
                      <Pressable
                        onPress={() => changeStatus(order, STATUS.SELESAI)}
                        style={styles.acceptBtn}
                      >
                        <Text style={styles.acceptText}>Selesai</Text>
                      </Pressable>
                    ) : null}
                  </View>
                </View>
              </View>
            ))
          )}
        </View>

        <Text style={styles.monthNote}>
          Total pendapatan tercatat: {formatRupiah(saldo)} • {formatNumber(monthCount)} order
        </Text>
      </ScrollView>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.cream },
  flex: { flex: 1 },
  scrollContent: {
    paddingBottom: 42,
  },
  hero: {
    backgroundColor: colors.tan,
    paddingTop: topInset,
    paddingHorizontal: 18,
    paddingBottom: 56,
    borderBottomLeftRadius: 30,
    borderBottomRightRadius: 30,
  },
  heroTop: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  heroTag: {
    fontSize: 14,
    fontWeight: '700',
    color: colors.textSoft,
  },
  logoutBtn: {
    backgroundColor: 'rgba(255,255,255,0.75)',
    paddingHorizontal: 12,
    paddingVertical: 7,
    borderRadius: radius.pill,
  },
  logoutText: {
    fontSize: 12,
    fontWeight: '700',
    color: colors.brownDark,
  },
  greetingRow: {
    flexDirection: 'row',
    alignItems: 'center',
    marginTop: 18,
  },
  avatar: {
    width: 56,
    height: 56,
    borderRadius: 28,
    backgroundColor: colors.white,
  },
  hello: {
    color: colors.white,
    fontSize: 14,
  },
  chefName: {
    color: colors.white,
    fontSize: 22,
    fontWeight: '800',
  },
  statsRow: {
    flexDirection: 'row',
    paddingHorizontal: 16,
    marginTop: -36,
  },
  saldoCard: {
    flex: 1,
    backgroundColor: colors.white,
    borderRadius: radius.lg,
    padding: 16,
    justifyContent: 'center',
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowCard,
  },
  saldoIcon: {
    fontSize: 30,
  },
  saldoLabel: {
    fontSize: 13,
    color: colors.textSoft,
    marginTop: 10,
  },
  saldoValue: {
    fontSize: 18,
    fontWeight: '800',
    color: colors.brownDark,
    marginTop: 4,
  },
  statCol: {
    flex: 1,
    marginLeft: 10,
  },
  statCard: {
    backgroundColor: colors.white,
    borderRadius: radius.md,
    paddingVertical: 12,
    alignItems: 'center',
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowSoft,
  },
  statValue: {
    fontSize: 20,
    fontWeight: '800',
    color: colors.brownDark,
  },
  statLabel: {
    fontSize: 11,
    color: colors.textSoft,
    marginTop: 2,
    textAlign: 'center',
    paddingHorizontal: 6,
  },
  shortcutRow: {
    flexDirection: 'row',
    paddingHorizontal: 16,
    marginTop: 14,
  },
  filterRow: {
    paddingHorizontal: 12,
    paddingVertical: 14,
  },
  filterBtn: {
    paddingHorizontal: 14,
    paddingVertical: 9,
    borderRadius: radius.pill,
    borderWidth: 1.5,
    borderColor: colors.border,
    backgroundColor: colors.white,
    marginHorizontal: 4,
  },
  filterText: {
    fontSize: 13,
    fontWeight: '700',
    color: colors.textSoft,
  },
  listSection: {
    paddingHorizontal: 14,
  },
  emptyCard: {
    backgroundColor: colors.white,
    borderRadius: radius.lg,
    padding: 28,
    alignItems: 'center',
    borderWidth: 1,
    borderColor: colors.border,
  },
  emptyIcon: {
    fontSize: 40,
  },
  emptyTitle: {
    fontSize: 16,
    fontWeight: '800',
    color: colors.text,
    marginTop: 8,
  },
  emptyText: {
    fontSize: 13,
    color: colors.textSoft,
    marginTop: 4,
    textAlign: 'center',
  },
  orderCard: {
    backgroundColor: colors.white,
    borderRadius: radius.lg,
    padding: 14,
    marginBottom: 12,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowCard,
  },
  orderTop: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  orderImage: {
    width: 46,
    height: 46,
    borderRadius: 23,
    backgroundColor: colors.tanLight,
  },
  orderInfo: {
    flex: 1,
    marginLeft: 10,
  },
  orderMenu: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.text,
  },
  orderCustomer: {
    fontSize: 12,
    color: colors.textSoft,
    marginTop: 2,
  },
  statusPill: {
    paddingHorizontal: 8,
    paddingVertical: 3,
    borderRadius: radius.pill,
  },
  orderBahan: {
    fontSize: 12,
    color: colors.textSoft,
    lineHeight: 18,
    marginTop: 10,
  },
  orderFooter: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginTop: 12,
  },
  orderTotal: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.brownDark,
  },
  orderActions: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  rejectBtn: {
    paddingHorizontal: 12,
    paddingVertical: 8,
    borderRadius: radius.pill,
    backgroundColor: '#fdecec',
    marginRight: 8,
  },
  rejectText: {
    fontSize: 12,
    fontWeight: '700',
    color: colors.red,
  },
  acceptBtn: {
    paddingHorizontal: 13,
    paddingVertical: 8,
    borderRadius: radius.pill,
    backgroundColor: colors.brown,
  },
  acceptText: {
    fontSize: 12,
    fontWeight: '700',
    color: colors.white,
  },
  monthNote: {
    fontSize: 12,
    color: colors.muted,
    textAlign: 'center',
    marginTop: 8,
    paddingHorizontal: 20,
  },
});
