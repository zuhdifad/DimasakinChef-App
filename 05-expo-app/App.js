import React, { useEffect } from 'react';
import { BackHandler, StyleSheet, Text, View } from 'react-native';
import { StatusBar } from 'expo-status-bar';
import { AppProvider, useApp } from './src/store';
import { colors } from './src/theme';

import SplashScreen from './src/screens/SplashScreen';
import LoginScreen from './src/screens/LoginScreen';
import RegisterScreen from './src/screens/RegisterScreen';
import HomeScreen from './src/screens/HomeScreen';
import BahanScreen from './src/screens/BahanScreen';
import ShowchefScreen from './src/screens/ShowchefScreen';
import ChefDashboardScreen from './src/screens/ChefDashboardScreen';
import JarakScreen from './src/screens/JarakScreen';
import KategoriScreen from './src/screens/KategoriScreen';
import DetailKategoriScreen from './src/screens/DetailKategoriScreen';
import AdminScreen from './src/screens/AdminScreen';
import AddDataScreen from './src/screens/AddDataScreen';
import DetailPesananScreen from './src/screens/DetailPesananScreen';

function Router() {
  const { nav, toast } = useApp();

  useEffect(() => {
    const sub = BackHandler.addEventListener('hardwareBackPress', () => {
      if (nav.stack.length > 1) {
        nav.goBack();
        return true;
      }
      return false;
    });
    return () => sub.remove();
  }, [nav]);

  const current = nav.stack[nav.stack.length - 1] || { name: 'Login', params: {} };

  let screen = <LoginScreen />;
  switch (current.name) {
    case 'Splash':
      screen = <SplashScreen />;
      break;
    case 'Login':
      screen = <LoginScreen />;
      break;
    case 'Register':
      screen = <RegisterScreen />;
      break;
    case 'Home':
      screen = <HomeScreen route={current} />;
      break;
    case 'Bahan':
      screen = <BahanScreen route={current} />;
      break;
    case 'Showchef':
      screen = <ShowchefScreen route={current} />;
      break;
    case 'ChefDashboard':
      screen = <ChefDashboardScreen />;
      break;
    case 'Jarak':
      screen = <JarakScreen />;
      break;
    case 'Kategori':
      screen = <KategoriScreen />;
      break;
    case 'DetailKategori':
      screen = <DetailKategoriScreen route={current} />;
      break;
    case 'Admin':
      screen = <AdminScreen />;
      break;
    case 'AddData':
      screen = <AddDataScreen />;
      break;
    case 'DetailPesanan':
      screen = <DetailPesananScreen route={current} />;
      break;
    default:
      screen = <LoginScreen />;
  }

  return (
    <View style={styles.root}>
      <StatusBar style="dark" />
      {screen}
      {toast ? (
        <View style={styles.toast} pointerEvents="none">
          <Text style={styles.toastText}>{toast}</Text>
        </View>
      ) : null}
    </View>
  );
}

export default function App() {
  return (
    <AppProvider>
      <Router />
    </AppProvider>
  );
}

const styles = StyleSheet.create({
  root: {
    flex: 1,
    backgroundColor: colors.cream,
  },
  toast: {
    position: 'absolute',
    left: 24,
    right: 24,
    bottom: 110,
    backgroundColor: 'rgba(47, 45, 42, 0.92)',
    paddingHorizontal: 16,
    paddingVertical: 11,
    borderRadius: 999,
    alignItems: 'center',
    zIndex: 999,
  },
  toastText: {
    color: colors.white,
    fontSize: 13,
    fontWeight: '600',
    textAlign: 'center',
  },
});
