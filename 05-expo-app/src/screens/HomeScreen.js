import React, { useEffect, useState } from 'react';
import {
  Image,
  Modal,
  Pressable,
  ScrollView,
  StyleSheet,
  Text,
  View,
} from 'react-native';
import { useApp } from '../store';
import {
  BAHAN_BY_MENU,
  MENUS,
  STATUS,
  USER_LOCATION,
} from '../data';
import { colors, radius, shadowCard, shadowSoft } from '../theme';
import { Btn, CheckRow, topInset } from '../components/UI';
import { formatRupiah } from '../utils';

const banners = [
  { image: require('../../assets/images/ayamasammanis.jpeg'), label: 'Referensi makanan 1' },
  { image: require('../../assets/images/sayurasam.jpeg'), label: 'Referensi makanan 2' },
  { image: require('../../assets/images/sotoayam.png'), label: 'Referensi makanan 3' },
  { image: require('../../assets/images/sayursop.jpeg'), label: 'Referensi makanan 4' },
];

const quickDishes = [
  { nama: 'Ayam asam manis', image: require('../../assets/images/ayamasammanis.jpeg') },
  { nama: 'Sayur Asem', image: require('../../assets/images/sayurasam.jpeg') },
  { nama: 'Soto Ayam', image: require('../../assets/images/sotoayam.png') },
  { nama: 'Sayur Sop', image: require('../../assets/images/sayursop.jpeg') },
];

const userAvatar = require('../../assets/images/userr.png');

const TABS = [
  { key: 'home', icon: '🏠', label: 'Home' },
  { key: 'activity', icon: '🧾', label: 'Activity' },
  { key: 'about', icon: 'ℹ️', label: 'About Us' },
  { key: 'profile', icon: '👤', label: 'Profile' },
];

export function kategoriColor(kategori) {
  if (kategori === 'Easy Food') return '#1e40ff';
  if (kategori === 'Medium Food') return colors.orange;
  if (kategori === 'Expert Food') return '#111111';
  return colors.brown;
}

export function statusColor(status) {
  if (status === STATUS.WAITING) return colors.orange;
  if (status === STATUS.PROSES) return colors.blue;
  if (status === STATUS.SELESAI) return colors.green;
  if (status === STATUS.DIBATALKAN) return colors.red;
  return colors.brown;
}

export default function HomeScreen({ route }) {
  const {
    nav,
    session,
    cart,
    addToCart,
    removeFromCart,
    orders,
    logout,
    showToast,
  } = useApp();
  const [tab, setTab] = useState(route?.params?.tab || 'home');
  const [bannerIndex, setBannerIndex] = useState(0);
  const [pickerMenu, setPickerMenu] = useState(null);
  const [selectedBahan, setSelectedBahan] = useState([]);

  useEffect(() => {
    if (tab !== 'home') return undefined;
    const timer = setInterval(() => {
      setBannerIndex((i) => (i + 1) % banners.length);
    }, 3500);
    return () => clearInterval(timer);
  }, [tab]);

  const total = cart.reduce((sum, item) => sum + item.menu.harga, 0);

  const openPicker = (menu) => {
    const list = BAHAN_BY_MENU[menu.id_menu] || [];
    setSelectedBahan(
      list.filter((b) => b.bahan === 'bahan dasar').map((b) => b.nama_bahan)
    );
    setPickerMenu(menu);
  };

  const closePicker = () => setPickerMenu(null);

  const toggleBahan = (nama) => {
    setSelectedBahan((prev) =>
      prev.includes(nama) ? prev.filter((n) => n !== nama) : [...prev, nama]
    );
  };

  const confirmAdd = () => {
    addToCart(pickerMenu, selectedBahan);
    showToast(`${pickerMenu.nama_masakan} masuk keranjang`);
    closePicker();
  };

  const handleCheckout = () => {
    if (cart.length === 0) {
      showToast('Keranjang masih kosong. Pilih menu dulu ya.');
      return;
    }
    nav.navigate('Bahan', { items: cart });
  };

  const handleLogout = () => {
    logout();
    nav.reset('Login');
  };

  const myOrders = orders.filter((o) => o.nama_customer === session?.nama);

  return (
    <View style={styles.screen}>
      {tab === 'home' ? (
        <ScrollView
          style={styles.flex}
          contentContainerStyle={styles.scrollContent}
          showsVerticalScrollIndicator={false}
        >
          <View style={styles.hero}>
            <Image
              source={banners[bannerIndex].image}
              style={styles.heroImage}
              resizeMode="cover"
            />
            <View style={styles.heroOverlay} />
            <View style={styles.heroTop}>
              <Text style={styles.heroTag}>{banners[bannerIndex].label}</Text>
              <Pressable onPress={handleLogout} style={styles.logoutBtn} hitSlop={8}>
                <Text style={styles.logoutText}>⎋ Keluar</Text>
              </Pressable>
            </View>
            <View style={styles.heroText}>
              <Text style={styles.heroTitle}>Menu , {session?.nama || 'Tamu'}</Text>
              <Text style={styles.heroSub}>Pilih menu sesuai keinginan mu</Text>
            </View>
          </View>

          <ScrollView
            horizontal
            showsHorizontalScrollIndicator={false}
            contentContainerStyle={styles.quickRow}
          >
            {quickDishes.map((dish) => (
              <View key={dish.nama} style={styles.quickCard}>
                <Image source={dish.image} style={styles.quickImage} />
                <Text style={styles.quickText} numberOfLines={2}>
                  {dish.nama}
                </Text>
              </View>
            ))}
          </ScrollView>

          <View style={styles.menuHeader}>
            <Text style={styles.sectionTitle}>Menu Masakan</Text>
            <Pressable
              onPress={() => nav.navigate('Kategori')}
              style={styles.kategoriBtn}
              hitSlop={6}
            >
              <Text style={styles.kategoriBtnText}>Pilih Kategori ›</Text>
            </Pressable>
          </View>

          <View style={styles.menuList}>
            {MENUS.map((menu) => (
              <Pressable
                key={menu.id_menu}
                onPress={() => openPicker(menu)}
                style={({ pressed }) => [
                  styles.menuItem,
                  pressed && { opacity: 0.85 },
                ]}
              >
                <Image source={menu.image} style={styles.menuImage} />
                <View style={styles.menuInfo}>
                  <Text style={styles.menuName}>{menu.nama_masakan}</Text>
                  <Text
                    style={[
                      styles.menuKategori,
                      { color: kategoriColor(menu.kategori) },
                    ]}
                  >
                    {menu.kategori}
                  </Text>
                </View>
                <View style={styles.menuRight}>
                  <Text style={styles.menuPrice}>{formatRupiah(menu.harga)}</Text>
                  <Text style={styles.menuAdd}>+ bahan</Text>
                </View>
              </Pressable>
            ))}
          </View>
        </ScrollView>
      ) : (
        <View style={styles.flex}>
          <View style={styles.tabHeader}>
            <View>
              <Text style={styles.tabHeaderTitle}>
                {tab === 'activity'
                  ? 'Aktivitas'
                  : tab === 'about'
                  ? 'Tentang Aplikasi'
                  : 'Profil Saya'}
              </Text>
              <Text style={styles.tabHeaderSub}>
                Halo, {session?.nama || 'Tamu'}
              </Text>
            </View>
            <Pressable onPress={handleLogout} style={styles.logoutBtnLight}>
              <Text style={styles.logoutTextLight}>⎋ Keluar</Text>
            </Pressable>
          </View>

          <ScrollView
            style={styles.flex}
            contentContainerStyle={styles.tabContent}
            showsVerticalScrollIndicator={false}
          >
            {tab === 'activity' ? (
              <ActivityTab
                orders={myOrders}
                onExplore={() => setTab('home')}
                nav={nav}
              />
            ) : null}
            {tab === 'about' ? <AboutTab nav={nav} /> : null}
            {tab === 'profile' ? (
              <ProfileTab
                session={session}
                onLogout={handleLogout}
                nav={nav}
              />
            ) : null}
          </ScrollView>
        </View>
      )}

      {tab === 'home' ? (
        <View style={styles.checkoutBar}>
          <View style={styles.cartInfo}>
            <Text style={styles.cartCount}>🛒 {cart.length}</Text>
            <Text style={styles.cartTotal}>{formatRupiah(total)}</Text>
          </View>
          <Pressable onPress={handleCheckout} style={styles.checkoutBtn}>
            <Text style={styles.checkoutText}>Check Out</Text>
          </Pressable>
        </View>
      ) : null}

      <View style={styles.bottomNav}>
        {TABS.map((item) => {
          const active = tab === item.key;
          return (
            <Pressable
              key={item.key}
              style={styles.tabItem}
              onPress={() => setTab(item.key)}
            >
              <Text style={[styles.tabIcon, !active && { opacity: 0.55 }]}>
                {item.icon}
              </Text>
              <Text style={[styles.tabLabel, active && styles.tabLabelActive]}>
                {item.label}
              </Text>
            </Pressable>
          );
        })}
      </View>

      <Modal
        visible={!!pickerMenu}
        transparent
        animationType="fade"
        onRequestClose={closePicker}
      >
        <View style={styles.modalBackdrop}>
          <View style={styles.modalCard}>
            <Text style={styles.modalTitle}>
              Klik Bahan yang ada di rumah mu
            </Text>
            {pickerMenu ? (
              <Text style={styles.modalSubtitle}>
                {pickerMenu.nama_masakan} • {formatRupiah(pickerMenu.harga)}
              </Text>
            ) : null}
            <ScrollView style={styles.modalList} showsVerticalScrollIndicator={false}>
              {(BAHAN_BY_MENU[pickerMenu?.id_menu] || []).map((bahan) => (
                <CheckRow
                  key={bahan.nama_bahan}
                  checked={selectedBahan.includes(bahan.nama_bahan)}
                  onPress={() => toggleBahan(bahan.nama_bahan)}
                  label={bahan.nama_bahan}
                  sublabel={bahan.bahan}
                />
              ))}
            </ScrollView>
            <View style={styles.modalActions}>
              <Btn
                title="Batal"
                variant="outline"
                onPress={closePicker}
                style={{ flex: 1, marginRight: 10 }}
              />
              <Btn
                title="Masukan Ke Keranjang"
                variant="amber"
                onPress={confirmAdd}
                style={{ flex: 1.6 }}
                textStyle={{ fontSize: 13 }}
              />
            </View>
          </View>
        </View>
      </Modal>
    </View>
  );
}

function ActivityTab({ orders, onExplore, nav }) {
  if (orders.length === 0) {
    return (
      <View style={styles.emptyBox}>
        <Text style={styles.emptyIcon}>🍽️</Text>
        <Text style={styles.emptyTitle}>Belum ada pesanan</Text>
        <Text style={styles.emptyText}>
          Pilih menu di Home, klik Check Out, lalu pilih chef terdekat.
        </Text>
        <Btn title="Lihat Menu" onPress={onExplore} style={{ marginTop: 16 }} />
      </View>
    );
  }
  return (
    <View>
      <Text style={styles.tabSectionTitle}>Detail Pesanan Saya</Text>
      {orders.map((order) => (
        <View key={order.id} style={styles.orderCard}>
          <View style={styles.orderTop}>
            <Text style={styles.orderMenu}>{order.nama_masakan}</Text>
            <View
              style={[
                styles.statusPill,
                { backgroundColor: `${statusColor(order.status)}1F` },
              ]}
            >
              <Text style={{ color: statusColor(order.status), fontSize: 11, fontWeight: '700' }}>
                {order.status === STATUS.WAITING ? 'Order Masuk' : order.status}
              </Text>
            </View>
          </View>
          <Text style={styles.orderMeta}>Chef : {order.chef}</Text>
          <Text style={styles.orderMeta}>Bahan : {order.bahan_makanan}</Text>
          <View style={styles.orderBottom}>
            <Text style={styles.orderDate}>{order.tanggal}</Text>
            <Text style={styles.orderTotal}>{formatRupiah(order.total)}</Text>
          </View>
        </View>
      ))}
      <Pressable onPress={() => nav.navigate('Jarak')} style={styles.linkRow}>
        <Text style={styles.linkText}>Buka Hitung Jarak Chef ›</Text>
      </Pressable>
    </View>
  );
}

function AboutTab({ nav }) {
  return (
    <View>
      <View style={styles.aboutCard}>
        <Text style={styles.aboutTitle}>Dimasakin Chef V2</Text>
        <Text style={styles.aboutText}>
          Aplikasi marketplace masakan rumahan: customer memilih menu dan bahan
          yang dimiliki, lalu chef terdekat memasakkannya. Dibangun ulang sebagai
          demo offline di Expo Go dari APK Android aslinya.
        </Text>
        <View style={styles.aboutRow}>
          <Text style={styles.aboutBullet}>•</Text>
          <Text style={styles.aboutText}>
            Role customer: pilih menu, keranjang, pilih chef.
          </Text>
        </View>
        <View style={styles.aboutRow}>
          <Text style={styles.aboutBullet}>•</Text>
          <Text style={styles.aboutText}>
            Role chef: dashboard order masuk, proses, selesai, saldo.
          </Text>
        </View>
        <View style={styles.aboutRow}>
          <Text style={styles.aboutBullet}>•</Text>
          <Text style={styles.aboutText}>
            Jarak chef dihitung dengan rumus haversine asli aplikasi.
          </Text>
        </View>
      </View>
      <View style={styles.aboutLinks}>
        <Btn
          title="Pilih Kategori Menu"
          variant="outline"
          onPress={() => nav.navigate('Kategori')}
          style={{ marginBottom: 10 }}
        />
        <Btn
          title="Hitung Jarak Chef"
          variant="outline"
          onPress={() => nav.navigate('Jarak')}
          style={{ marginBottom: 10 }}
        />
        <Btn
          title="Data Admin (demo)"
          variant="outline"
          onPress={() => nav.navigate('Admin')}
        />
      </View>
    </View>
  );
}

function ProfileTab({ session, onLogout, nav }) {
  return (
    <View>
      <View style={styles.profileCard}>
        <Image source={userAvatar} style={styles.profileAvatar} />
        <Text style={styles.profileName}>{session?.nama || 'Tamu'}</Text>
        <Text style={styles.profileRole}>{session?.role || 'Customer'}</Text>
        <View style={styles.profileInfoRow}>
          <Text style={styles.profileLabel}>Email</Text>
          <Text style={styles.profileValue}>{session?.email || '-'}</Text>
        </View>
        <View style={styles.profileInfoRow}>
          <Text style={styles.profileLabel}>Area</Text>
          <Text style={styles.profileValue}>{USER_LOCATION.area}</Text>
        </View>
        <View style={styles.profileInfoRow}>
          <Text style={styles.profileLabel}>Lokasi demo</Text>
          <Text style={styles.profileValue}>
            {USER_LOCATION.latitude}, {USER_LOCATION.longitude}
          </Text>
        </View>
      </View>
      <Btn
        title="Hitung Jarak ke Chef"
        variant="outline"
        onPress={() => nav.navigate('Jarak')}
        style={{ marginTop: 14, marginBottom: 10 }}
      />
      <Btn title="Keluar" onPress={onLogout} />
    </View>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: colors.cream,
  },
  flex: { flex: 1 },
  scrollContent: {
    paddingBottom: 150,
  },
  hero: {
    height: 250,
    backgroundColor: colors.tan,
    borderBottomLeftRadius: 26,
    borderBottomRightRadius: 26,
    overflow: 'hidden',
  },
  heroImage: {
    ...StyleSheet.absoluteFillObject,
    width: '100%',
    height: '100%',
  },
  heroOverlay: {
    ...StyleSheet.absoluteFillObject,
    backgroundColor: 'rgba(55, 36, 12, 0.45)',
  },
  heroTop: {
    paddingTop: topInset,
    paddingHorizontal: 16,
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  heroTag: {
    color: colors.white,
    fontSize: 12,
    fontWeight: '700',
    backgroundColor: 'rgba(0,0,0,0.35)',
    paddingHorizontal: 10,
    paddingVertical: 4,
    borderRadius: radius.pill,
    overflow: 'hidden',
  },
  logoutBtn: {
    backgroundColor: 'rgba(255,255,255,0.9)',
    paddingHorizontal: 12,
    paddingVertical: 7,
    borderRadius: radius.pill,
  },
  logoutText: {
    color: colors.brownDark,
    fontSize: 12,
    fontWeight: '700',
  },
  heroText: {
    position: 'absolute',
    left: 0,
    right: 0,
    bottom: 32,
    paddingHorizontal: 18,
  },
  heroTitle: {
    color: colors.white,
    fontSize: 28,
    fontWeight: '800',
  },
  heroSub: {
    color: '#f4debc',
    fontSize: 14,
    marginTop: 4,
  },
  quickRow: {
    paddingHorizontal: 12,
    paddingTop: 14,
    marginTop: -26,
  },
  quickCard: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: colors.white,
    borderRadius: radius.md,
    padding: 9,
    marginHorizontal: 4,
    width: 172,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowCard,
  },
  quickImage: {
    width: 42,
    height: 42,
    borderRadius: 21,
  },
  quickText: {
    flex: 1,
    marginLeft: 8,
    fontSize: 13,
    fontWeight: '600',
    color: colors.text,
  },
  menuHeader: {
    marginTop: 22,
    marginBottom: 10,
    paddingHorizontal: 16,
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  sectionTitle: {
    fontSize: 17,
    fontWeight: '800',
    color: colors.text,
  },
  kategoriBtn: {
    backgroundColor: colors.tanLight,
    paddingHorizontal: 12,
    paddingVertical: 7,
    borderRadius: radius.pill,
  },
  kategoriBtnText: {
    fontSize: 12,
    fontWeight: '700',
    color: colors.brownDark,
  },
  menuList: {
    paddingHorizontal: 12,
  },
  menuItem: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: colors.white,
    borderRadius: radius.md,
    padding: 11,
    marginBottom: 10,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowSoft,
  },
  menuImage: {
    width: 50,
    height: 50,
    borderRadius: 14,
    backgroundColor: colors.tanLight,
  },
  menuInfo: {
    flex: 1,
    marginLeft: 12,
  },
  menuName: {
    fontSize: 15,
    fontWeight: '700',
    color: colors.text,
  },
  menuKategori: {
    fontSize: 12,
    fontWeight: '600',
    marginTop: 3,
  },
  menuRight: {
    alignItems: 'flex-end',
  },
  menuPrice: {
    fontSize: 14,
    fontWeight: '800',
    color: colors.brownDark,
  },
  menuAdd: {
    fontSize: 11,
    color: colors.muted,
    marginTop: 3,
  },
  checkoutBar: {
    position: 'absolute',
    left: 0,
    right: 0,
    bottom: 64,
    height: 62,
    backgroundColor: colors.white,
    borderTopWidth: 1,
    borderTopColor: colors.border,
    flexDirection: 'row',
    alignItems: 'center',
    paddingLeft: 16,
    ...shadowCard,
  },
  cartInfo: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
  },
  cartCount: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.red,
    marginRight: 14,
  },
  cartTotal: {
    fontSize: 16,
    fontWeight: '800',
    color: colors.amber,
  },
  checkoutBtn: {
    width: 108,
    alignSelf: 'stretch',
    backgroundColor: colors.amber,
    alignItems: 'center',
    justifyContent: 'center',
  },
  checkoutText: {
    color: colors.white,
    fontSize: 14,
    fontWeight: '800',
  },
  bottomNav: {
    position: 'absolute',
    left: 0,
    right: 0,
    bottom: 0,
    height: 64,
    backgroundColor: colors.white,
    borderTopWidth: 1,
    borderTopColor: colors.border,
    flexDirection: 'row',
  },
  tabItem: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    paddingBottom: 4,
  },
  tabIcon: {
    fontSize: 18,
  },
  tabLabel: {
    fontSize: 11,
    color: '#9a9a9a',
    marginTop: 2,
    fontWeight: '600',
  },
  tabLabelActive: {
    color: colors.brownDark,
    fontWeight: '800',
  },
  modalBackdrop: {
    flex: 1,
    backgroundColor: 'rgba(0,0,0,0.45)',
    justifyContent: 'center',
    padding: 18,
  },
  modalCard: {
    backgroundColor: colors.white,
    borderRadius: radius.lg,
    padding: 18,
    maxHeight: '80%',
    ...shadowCard,
  },
  modalTitle: {
    fontSize: 17,
    fontWeight: '800',
    color: colors.text,
  },
  modalSubtitle: {
    fontSize: 13,
    color: colors.muted,
    marginTop: 4,
    marginBottom: 8,
  },
  modalList: {
    marginVertical: 6,
  },
  modalActions: {
    flexDirection: 'row',
    marginTop: 12,
  },
  tabHeader: {
    paddingTop: topInset + 6,
    paddingHorizontal: 18,
    paddingBottom: 16,
    backgroundColor: colors.tan,
    borderBottomLeftRadius: 26,
    borderBottomRightRadius: 26,
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  tabHeaderTitle: {
    fontSize: 21,
    fontWeight: '800',
    color: colors.brownDark,
  },
  tabHeaderSub: {
    fontSize: 13,
    color: colors.textSoft,
    marginTop: 2,
  },
  logoutBtnLight: {
    backgroundColor: 'rgba(255,255,255,0.7)',
    paddingHorizontal: 12,
    paddingVertical: 7,
    borderRadius: radius.pill,
  },
  logoutTextLight: {
    color: colors.brownDark,
    fontSize: 12,
    fontWeight: '700',
  },
  tabContent: {
    padding: 16,
    paddingBottom: 100,
  },
  tabSectionTitle: {
    fontSize: 16,
    fontWeight: '800',
    color: colors.text,
    marginBottom: 10,
  },
  emptyBox: {
    alignItems: 'center',
    backgroundColor: colors.white,
    borderRadius: radius.lg,
    padding: 28,
    borderWidth: 1,
    borderColor: colors.border,
  },
  emptyIcon: {
    fontSize: 44,
  },
  emptyTitle: {
    fontSize: 17,
    fontWeight: '800',
    color: colors.text,
    marginTop: 10,
  },
  emptyText: {
    fontSize: 13,
    color: colors.textSoft,
    textAlign: 'center',
    marginTop: 6,
    lineHeight: 19,
  },
  orderCard: {
    backgroundColor: colors.white,
    borderRadius: radius.md,
    padding: 14,
    marginBottom: 12,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowSoft,
  },
  orderTop: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  orderMenu: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.text,
    flex: 1,
    marginRight: 8,
  },
  statusPill: {
    paddingHorizontal: 9,
    paddingVertical: 3,
    borderRadius: radius.pill,
  },
  orderMeta: {
    fontSize: 12,
    color: colors.textSoft,
    marginTop: 6,
    lineHeight: 18,
  },
  orderBottom: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginTop: 10,
  },
  orderDate: {
    fontSize: 12,
    color: colors.muted,
  },
  orderTotal: {
    fontSize: 15,
    fontWeight: '800',
    color: colors.brownDark,
  },
  linkRow: {
    marginTop: 6,
    alignItems: 'center',
    paddingVertical: 10,
  },
  linkText: {
    color: colors.brown,
    fontSize: 13,
    fontWeight: '700',
  },
  aboutCard: {
    backgroundColor: colors.white,
    borderRadius: radius.lg,
    padding: 18,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowSoft,
  },
  aboutTitle: {
    fontSize: 18,
    fontWeight: '800',
    color: colors.brownDark,
    marginBottom: 8,
  },
  aboutText: {
    fontSize: 14,
    color: colors.textSoft,
    lineHeight: 21,
  },
  aboutRow: {
    flexDirection: 'row',
    marginTop: 8,
  },
  aboutBullet: {
    color: colors.brown,
    fontWeight: '800',
    marginRight: 8,
  },
  aboutLinks: {
    marginTop: 16,
  },
  profileCard: {
    alignItems: 'center',
    backgroundColor: colors.white,
    borderRadius: radius.lg,
    padding: 22,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowSoft,
  },
  profileAvatar: {
    width: 84,
    height: 84,
    borderRadius: 42,
    backgroundColor: colors.tanLight,
  },
  profileName: {
    fontSize: 20,
    fontWeight: '800',
    color: colors.text,
    marginTop: 10,
  },
  profileRole: {
    fontSize: 13,
    color: colors.brown,
    fontWeight: '700',
    marginTop: 3,
    marginBottom: 10,
  },
  profileInfoRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignSelf: 'stretch',
    paddingVertical: 9,
    borderTopWidth: 1,
    borderTopColor: colors.border,
  },
  profileLabel: {
    fontSize: 13,
    color: colors.muted,
  },
  profileValue: {
    fontSize: 13,
    fontWeight: '700',
    color: colors.text,
  },
});
