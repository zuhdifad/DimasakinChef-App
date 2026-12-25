import React, { useEffect } from 'react';
import {
  ActivityIndicator,
  Image,
  StyleSheet,
  Text,
  View,
} from 'react-native';
import { useApp } from '../store';
import { colors } from '../theme';

const splashLogo = require('../../assets/images/logochef.png');

export default function SplashScreen() {
  const { nav, session } = useApp();

  useEffect(() => {
    const timer = setTimeout(() => {
      if (!session) {
        nav.reset('Login');
      } else if (session.role === 'Chef') {
        nav.reset('ChefDashboard');
      } else {
        nav.reset('Home');
      }
    }, 2200);
    return () => clearTimeout(timer);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  return (
    <View style={styles.container}>
      <View style={styles.center}>
        <Image source={splashLogo} style={styles.logo} resizeMode="contain" />
        <Text style={styles.title}>Dimasakin Chef</Text>
        <Text style={styles.subtitle}>Masakan rumahan, dimasak oleh chef terdekat</Text>
        <ActivityIndicator size="large" color={colors.brown} style={styles.spinner} />
      </View>
      <Text style={styles.footer}>Offline demo • Expo Go</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: colors.tan,
    alignItems: 'center',
    justifyContent: 'center',
  },
  center: {
    alignItems: 'center',
    paddingHorizontal: 32,
  },
  logo: {
    width: 260,
    height: 260,
  },
  title: {
    fontSize: 28,
    fontWeight: '800',
    color: colors.brownDark,
    marginTop: 8,
  },
  subtitle: {
    fontSize: 14,
    color: colors.textSoft,
    textAlign: 'center',
    marginTop: 8,
  },
  spinner: {
    marginTop: 26,
  },
  footer: {
    position: 'absolute',
    bottom: 34,
    fontSize: 12,
    color: 'rgba(126, 82, 17, 0.65)',
  },
});
