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

export default function AddDataScreen() {
  const { nav, addAdminUser, showToast } = useApp();
  const [nama, setNama] = useState('');
  const [noTelp, setNoTelp] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');

  const submit = () => {
    if (!nama.trim() || !email.trim() || !noTelp.trim()) {
      showToast('Nama, No Tlp, dan Email wajib diisi.');
      return;
    }
    addAdminUser({
      nama: nama.trim(),
      email: email.trim(),
      no: noTelp.trim(),
    });
    showToast('Data berhasil ditambahkan.');
    nav.goBack();
  };

  return (
    <View style={styles.screen}>
      <Header
        title="Masukan Data"
        subtitle="Tambah pengguna baru (admin demo)"
        onBack={nav.goBack}
      />
      <KeyboardAvoidingView
        style={styles.flex}
        behavior={Platform.OS === 'ios' ? 'padding' : undefined}
      >
        <ScrollView
          contentContainerStyle={styles.content}
          keyboardShouldPersistTaps="handled"
        >
          <Field label="Nama :" value={nama} onChange={setNama} placeholder="Namaa.." />
          <Field
            label="No Tlp :"
            value={noTelp}
            onChange={setNoTelp}
            placeholder="Notlp.."
            keyboardType="phone-pad"
          />
          <Field
            label="Email :"
            value={email}
            onChange={setEmail}
            placeholder="Email.."
            keyboardType="email-address"
            autoCapitalize="none"
          />
          <Field
            label="Password :"
            value={password}
            onChange={setPassword}
            placeholder="Password.."
            secureTextEntry
          />
          <Btn title="Tambah" onPress={submit} style={{ marginTop: 8 }} />
        </ScrollView>
      </KeyboardAvoidingView>
    </View>
  );
}

function Field({ label, value, onChange, ...props }) {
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
  screen: { flex: 1, backgroundColor: colors.cream },
  flex: { flex: 1 },
  content: {
    padding: 20,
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
});
