import React, { useState } from 'react';
import {
  Image,
  KeyboardAvoidingView,
  Platform,
  Pressable,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  View,
} from 'react-native';
import { useApp } from '../store';
import { colors, radius, shadowCard } from '../theme';
import { Btn, CheckRow } from '../components/UI';

const logo = require('../../assets/images/logochef.png');

export default function LoginScreen() {
  const { nav, login, showToast } = useApp();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [isChef, setIsChef] = useState(false);
  const [showPassword, setShowPassword] = useState(false);

  const handleLogin = () => {
    if (!email.trim() || !password.trim()) {
      showToast('Please fill all form fields.');
      return;
    }
    const user = login({ email, password, isChef });
    nav.reset(user.role === 'Chef' ? 'ChefDashboard' : 'Home');
  };

  return (
    <KeyboardAvoidingView
      style={styles.flex}
      behavior={Platform.OS === 'ios' ? 'padding' : undefined}
    >
      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.content}
        keyboardShouldPersistTaps="handled"
      >
        <Image source={logo} style={styles.logo} resizeMode="contain" />
        <Text style={styles.title}>Dimasakin Chef</Text>
        <Text style={styles.subtitle}>Masuk untuk pesan masakan atau terima order</Text>

        <View style={styles.form}>
          <Text style={styles.label}>Email :</Text>
          <View style={styles.inputWrap}>
            <Text style={styles.inputIcon}>✉️</Text>
            <TextInput
              style={styles.input}
              value={email}
              onChangeText={setEmail}
              placeholder="nama@email.com"
              placeholderTextColor={colors.muted}
              autoCapitalize="none"
              keyboardType="email-address"
            />
          </View>

          <Text style={[styles.label, { marginTop: 14 }]}>Password :</Text>
          <View style={styles.inputWrap}>
            <Text style={styles.inputIcon}>🔒</Text>
            <TextInput
              style={styles.input}
              value={password}
              onChangeText={setPassword}
              placeholder="Password.."
              placeholderTextColor={colors.muted}
              secureTextEntry={!showPassword}
            />
            <Pressable onPress={() => setShowPassword((v) => !v)} hitSlop={8}>
              <Text style={styles.eye}>{showPassword ? '🙈' : '👁️'}</Text>
            </Pressable>
          </View>

          <Text style={styles.chefHint}>Klik Jika kamu Chef</Text>
          <CheckRow
            checked={isChef}
            onPress={() => setIsChef((v) => !v)}
            label="Chef"
            sublabel="Masuk sebagai chef dan lihat order masuk"
          />

          <Btn title="masuk" onPress={handleLogin} style={styles.loginBtn} />

          <View style={styles.demoBox}>
            <Text style={styles.demoTitle}>Demo offline (backend asli sudah mati)</Text>
            <Text style={styles.demoText}>
              Masukkan email & password apa saja.{'\n'}
              Centang Chef untuk membuka dashboard chef.
            </Text>
          </View>

          <View style={styles.links}>
            <Pressable
              onPress={() => nav.navigate('Register')}
              hitSlop={8}
              style={styles.linkRow}
            >
              <Text style={styles.linkMuted}>Belum punya akun? </Text>
              <Text style={styles.linkAccent}>Daftar</Text>
            </Pressable>
          </View>
          <Pressable
            onPress={() => nav.navigate('Admin')}
            hitSlop={8}
            style={styles.adminLink}
          >
            <Text style={styles.linkSmall}>Masuk sebagai Admin (demo) ›</Text>
          </Pressable>
        </View>
      </ScrollView>
    </KeyboardAvoidingView>
  );
}

const styles = StyleSheet.create({
  flex: { flex: 1, backgroundColor: colors.cream },
  content: {
    alignItems: 'center',
    paddingHorizontal: 24,
    paddingTop: 36,
    paddingBottom: 48,
  },
  logo: {
    width: 210,
    height: 210,
  },
  title: {
    fontSize: 26,
    fontWeight: '800',
    color: colors.brownDark,
    marginTop: 4,
  },
  subtitle: {
    fontSize: 14,
    color: colors.muted,
    marginTop: 6,
    textAlign: 'center',
  },
  form: {
    width: '100%',
    marginTop: 26,
  },
  label: {
    fontSize: 15,
    fontWeight: '600',
    color: colors.text,
    marginBottom: 7,
  },
  inputWrap: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: colors.white,
    borderRadius: radius.md,
    borderWidth: 1.5,
    borderColor: colors.border,
    paddingHorizontal: 14,
    ...shadowCard,
  },
  inputIcon: {
    fontSize: 16,
    marginRight: 10,
  },
  input: {
    flex: 1,
    paddingVertical: 13,
    fontSize: 15,
    color: colors.text,
  },
  eye: {
    fontSize: 16,
    paddingLeft: 8,
  },
  chefHint: {
    fontSize: 14,
    color: colors.textSoft,
    marginTop: 18,
  },
  loginBtn: {
    marginTop: 12,
    alignSelf: 'flex-start',
    minWidth: 140,
  },
  demoBox: {
    marginTop: 22,
    backgroundColor: colors.tanLight,
    borderRadius: radius.md,
    padding: 14,
    borderWidth: 1,
    borderColor: '#e7d3b5',
  },
  demoTitle: {
    fontSize: 13,
    fontWeight: '700',
    color: colors.brownDark,
    marginBottom: 4,
  },
  demoText: {
    fontSize: 13,
    color: colors.textSoft,
    lineHeight: 19,
  },
  links: {
    marginTop: 22,
    flexDirection: 'row',
    justifyContent: 'center',
  },
  linkMuted: {
    fontSize: 14,
    color: colors.textSoft,
  },
  linkRow: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  linkAccent: {
    fontSize: 14,
    color: colors.red,
    fontWeight: '700',
  },
  adminLink: {
    marginTop: 14,
    alignItems: 'center',
  },
  linkSmall: {
    fontSize: 13,
    color: colors.brown,
    fontWeight: '600',
  },
});
