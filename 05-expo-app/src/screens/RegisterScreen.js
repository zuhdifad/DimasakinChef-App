import React, { useState } from 'react';
import {
  KeyboardAvoidingView,
  Platform,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  View,
} from 'react-native';
import { useApp } from '../store';
import { colors, radius, shadowCard } from '../theme';
import { Btn, Header } from '../components/UI';

export default function RegisterScreen() {
  const { nav, showToast } = useApp();
  const [nama, setNama] = useState('');
  const [email, setEmail] = useState('');
  const [noTelp, setNoTelp] = useState('');
  const [password, setPassword] = useState('');

  const submit = () => {
    if (!nama.trim() || !email.trim() || !noTelp.trim() || !password.trim()) {
      showToast('Lengkapi semua data pendaftaran.');
      return;
    }
    showToast('Akun berhasil dibuat (demo). Silakan masuk.');
    nav.goBack();
  };

  return (
    <View style={styles.flex}>
      <Header
        title="Daftar Akun"
        subtitle="Buat akun customer atau chef baru"
        onBack={nav.goBack}
      />
      <KeyboardAvoidingView
        style={styles.flex}
        behavior={Platform.OS === 'ios' ? 'padding' : undefined}
      >
        <ScrollView contentContainerStyle={styles.content} keyboardShouldPersistTaps="handled">
          <FormField label="Nama :" value={nama} onChange={setNama} placeholder="Nama lengkap" />
          <FormField
            label="Email :"
            value={email}
            onChange={setEmail}
            placeholder="nama@email.com"
            keyboardType="email-address"
            autoCapitalize="none"
          />
          <FormField
            label="No Tlp :"
            value={noTelp}
            onChange={setNoTelp}
            placeholder="08xxxxxxxxxx"
            keyboardType="phone-pad"
          />
          <FormField
            label="Password :"
            value={password}
            onChange={setPassword}
            placeholder="Password.."
            secureTextEntry
          />
          <Btn title="Daftar" onPress={submit} style={{ marginTop: 8 }} />
          <Text style={styles.note}>
            Pendaftaran disimpan lokal di perangkat untuk demo offline ini.
          </Text>
        </ScrollView>
      </KeyboardAvoidingView>
    </View>
  );
}

function FormField({ label, value, onChange, ...props }) {
  return (
    <View style={{ marginBottom: 14 }}>
      <Text style={styles.label}>{label}</Text>
      <TextInput
        style={styles.input}
        value={value}
        onChangeText={onChange}
        placeholderTextColor={colors.muted}
        {...props}
      />
    </View>
  );
}

const styles = StyleSheet.create({
  flex: { flex: 1, backgroundColor: colors.cream },
  content: {
    padding: 20,
    paddingTop: 24,
    paddingBottom: 48,
  },
  label: {
    fontSize: 15,
    fontWeight: '600',
    color: colors.text,
    marginBottom: 6,
  },
  input: {
    backgroundColor: colors.white,
    borderRadius: radius.md,
    borderWidth: 1.5,
    borderColor: colors.border,
    paddingHorizontal: 14,
    paddingVertical: 12,
    fontSize: 15,
    color: colors.text,
    ...shadowCard,
  },
  note: {
    marginTop: 16,
    fontSize: 12,
    color: colors.muted,
    textAlign: 'center',
  },
});
