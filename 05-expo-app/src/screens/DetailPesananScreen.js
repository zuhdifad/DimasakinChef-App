import React from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { useApp } from '../store';
import { STATUS } from '../data';
import { colors, radius, shadowSoft } from '../theme';
import { Header } from '../components/UI';
import { formatRupiah } from '../utils';
import { statusColor } from './HomeScreen';

export default function DetailPesananScreen({ route }) {
  const { nav, session, orders } = useApp();
  const filterCustomer = route?.params?.all ? null : session?.nama;
  const list = filterCustomer
    ? orders.filter((o) => o.nama_customer === filterCustomer)
    : orders;

  return (
    <View style={styles.screen}>
      <Header
        title="Detail Pesanan"
        subtitle={`${list.length} pesanan`}
        onBack={nav.goBack}
      />
      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.content}
        showsVerticalScrollIndicator={false}
      >
        {list.length === 0 ? (
          <View style={styles.emptyCard}>
            <Text style={styles.emptyText}>
              Belum ada pesanan. Pilih menu lalu Check Out.
            </Text>
          </View>
        ) : (
          list.map((order) => (
            <View key={order.id} style={styles.card}>
              <View style={styles.top}>
                <Text style={styles.menu}>{order.nama_masakan}</Text>
                <Text
                  style={[
                    styles.status,
                    { color: statusColor(order.status) },
                  ]}
                >
                  {order.status === STATUS.WAITING ? 'Order Masuk' : order.status}
                </Text>
              </View>
              <Text style={styles.row}>Customer : {order.nama_customer}</Text>
              <Text style={styles.row}>Chef : {order.chef}</Text>
              <Text style={styles.row}>Bahan : {order.bahan_makanan}</Text>
              <View style={styles.bottom}>
                <Text style={styles.date}>{order.tanggal}</Text>
                <Text style={styles.total}>{formatRupiah(order.total)}</Text>
              </View>
            </View>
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
    fontSize: 14,
    color: colors.textSoft,
    textAlign: 'center',
  },
  card: {
    backgroundColor: colors.white,
    borderRadius: radius.md,
    padding: 14,
    marginBottom: 12,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowSoft,
  },
  top: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 6,
  },
  menu: {
    flex: 1,
    fontSize: 15,
    fontWeight: '800',
    color: colors.text,
    marginRight: 8,
  },
  status: {
    fontSize: 12,
    fontWeight: '800',
  },
  row: {
    fontSize: 12,
    color: colors.textSoft,
    marginTop: 4,
    lineHeight: 18,
  },
  bottom: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginTop: 10,
  },
  date: {
    fontSize: 12,
    color: colors.muted,
  },
  total: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.brownDark,
  },
});
