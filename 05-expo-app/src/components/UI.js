import React from 'react';
import {
  Platform,
  Pressable,
  StatusBar,
  StyleSheet,
  Text,
  TextInput as TextInputInner,
  View,
} from 'react-native';
import { colors, radius, shadowCard, shadowSoft } from '../theme';

export const topInset =
  Platform.select({
    ios: 56,
    android: (StatusBar.currentHeight || 24) + 10,
    default: 18,
  }) || 24;

export function Header({ title, subtitle, onBack, right }) {
  return (
    <View style={styles.header}>
      <View style={styles.headerRow}>
        {onBack ? (
          <Pressable onPress={onBack} hitSlop={12} style={styles.backBtn}>
            <Text style={styles.backText}>‹</Text>
          </Pressable>
        ) : null}
        <View style={styles.headerTextBox}>
          <Text style={styles.headerTitle}>{title}</Text>
          {subtitle ? <Text style={styles.headerSubtitle}>{subtitle}</Text> : null}
        </View>
        {right || null}
      </View>
    </View>
  );
}

export function Btn({ title, onPress, style, textStyle, variant = 'brown' }) {
  const bg =
    variant === 'amber'
      ? colors.amber
      : variant === 'outline'
      ? 'transparent'
      : colors.brown;
  const border = variant === 'outline' ? colors.brown : 'transparent';
  return (
    <Pressable
      onPress={onPress}
      style={({ pressed }) => [
        styles.btn,
        { backgroundColor: bg, borderColor: border, opacity: pressed ? 0.85 : 1 },
        style,
      ]}
    >
      <Text
        style={[
          styles.btnText,
          variant === 'outline' && { color: colors.brown },
          textStyle,
        ]}
      >
        {title}
      </Text>
    </Pressable>
  );
}

export function Card({ children, style }) {
  return <View style={[styles.card, style]}>{children}</View>;
}

export function Badge({ label, color = colors.brown }) {
  return (
    <View style={[styles.badge, { backgroundColor: `${color}1F`, borderColor: color }]}>
      <Text style={[styles.badgeText, { color }]}>{label}</Text>
    </View>
  );
}

export function Field({ label, style, ...props }) {
  return (
    <View style={{ marginBottom: 14 }}>
      {label ? <Text style={styles.fieldLabel}>{label}</Text> : null}
      <TextInputInner style={style} {...props} />
    </View>
  );
}

export function CheckRow({ checked, onPress, label, sublabel }) {
  return (
    <Pressable onPress={onPress} style={styles.checkRow}>
      <View style={[styles.checkBox, checked && styles.checkBoxOn]}>
        {checked ? <Text style={styles.checkMark}>✓</Text> : null}
      </View>
      <View style={{ flex: 1 }}>
        <Text style={styles.checkLabel}>{label}</Text>
        {sublabel ? <Text style={styles.checkSub}>{sublabel}</Text> : null}
      </View>
    </Pressable>
  );
}

const styles = StyleSheet.create({
  header: {
    backgroundColor: colors.tan,
    paddingTop: topInset,
    paddingHorizontal: 18,
    paddingBottom: 22,
    borderBottomLeftRadius: 30,
    borderBottomRightRadius: 30,
    ...shadowSoft,
  },
  headerRow: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  backBtn: {
    width: 34,
    height: 34,
    borderRadius: 17,
    backgroundColor: 'rgba(255,255,255,0.55)',
    alignItems: 'center',
    justifyContent: 'center',
    marginRight: 10,
  },
  backText: {
    fontSize: 26,
    lineHeight: 28,
    color: colors.brownDark,
    fontWeight: '700',
    marginTop: -2,
  },
  headerTextBox: { flex: 1 },
  headerTitle: {
    fontSize: 20,
    fontWeight: '800',
    color: colors.brownDark,
  },
  headerSubtitle: {
    fontSize: 13,
    color: colors.textSoft,
    marginTop: 3,
  },
  btn: {
    minHeight: 46,
    paddingHorizontal: 18,
    paddingVertical: 11,
    borderRadius: radius.lg,
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: 1.5,
  },
  btnText: {
    color: colors.white,
    fontSize: 15,
    fontWeight: '700',
  },
  card: {
    backgroundColor: colors.white,
    borderRadius: radius.md,
    padding: 14,
    borderWidth: 1,
    borderColor: colors.border,
    ...shadowSoft,
  },
  badge: {
    borderRadius: radius.pill,
    borderWidth: 1,
    paddingHorizontal: 9,
    paddingVertical: 3,
    alignSelf: 'flex-start',
  },
  badgeText: {
    fontSize: 11,
    fontWeight: '700',
  },
  fieldLabel: {
    fontSize: 14,
    fontWeight: '600',
    color: colors.text,
    marginBottom: 6,
  },
  checkRow: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingVertical: 10,
    paddingHorizontal: 4,
  },
  checkBox: {
    width: 24,
    height: 24,
    borderRadius: 7,
    borderWidth: 2,
    borderColor: colors.brown,
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: colors.white,
    marginRight: 12,
  },
  checkBoxOn: {
    backgroundColor: colors.brown,
  },
  checkMark: {
    color: colors.white,
    fontSize: 15,
    fontWeight: '800',
    lineHeight: 17,
  },
  checkLabel: {
    fontSize: 15,
    color: colors.text,
    fontWeight: '600',
  },
  checkSub: {
    fontSize: 12,
    color: colors.muted,
    marginTop: 2,
  },
});
