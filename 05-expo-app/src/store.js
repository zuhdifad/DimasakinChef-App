import React, {
  createContext,
  useCallback,
  useContext,
  useMemo,
  useRef,
  useState,
} from 'react';
import { SEED_ADMIN, SEED_ORDERS, STATUS } from './data';

const AppContext = createContext(null);

export function AppProvider({ children }) {
  const [stack, setStack] = useState([{ name: 'Splash', params: {} }]);
  const [session, setSession] = useState(null);
  const [orders, setOrders] = useState(SEED_ORDERS);
  const [cart, setCart] = useState([]);
  const [adminUsers, setAdminUsers] = useState(SEED_ADMIN);
  const [toast, setToast] = useState(null);
  const toastTimer = useRef(null);

  const showToast = useCallback((message) => {
    setToast(message);
    if (toastTimer.current) {
      clearTimeout(toastTimer.current);
    }
    toastTimer.current = setTimeout(() => setToast(null), 2200);
  }, []);

  const navigate = useCallback((name, params = {}) => {
    setStack((prev) => [...prev, { name, params }]);
  }, []);

  const replace = useCallback((name, params = {}) => {
    setStack((prev) => [...prev.slice(0, -1), { name, params }]);
  }, []);

  const reset = useCallback((name, params = {}) => {
    setStack([{ name, params }]);
  }, []);

  const goBack = useCallback(() => {
    setStack((prev) => (prev.length > 1 ? prev.slice(0, -1) : prev));
  }, []);

  const nav = useMemo(
    () => ({ stack, navigate, replace, reset, goBack }),
    [stack, navigate, replace, reset, goBack]
  );

  const login = useCallback(({ email, password, isChef }) => {
    const trimmed = (email || '').trim();
    const nama = trimmed.includes('@') ? trimmed.split('@')[0] : trimmed;
    const user = {
      id: `u_${Date.now()}`,
      nama: nama || (isChef ? 'Chef' : 'Customer'),
      email: trimmed,
      role: isChef ? 'Chef' : 'Customer',
    };
    setSession(user);
    return user;
  }, []);

  const logout = useCallback(() => {
    setSession(null);
  }, []);

  const addToCart = useCallback((menu, bahanList) => {
    setCart((prev) => [
      ...prev,
      {
        key: `${menu.id_menu}_${Date.now()}_${Math.floor(Math.random() * 1000)}`,
        menu,
        bahan: bahanList,
      },
    ]);
  }, []);

  const removeFromCart = useCallback((key) => {
    setCart((prev) => prev.filter((item) => item.key !== key));
  }, []);

  const clearCart = useCallback(() => {
    setCart([]);
  }, []);

  const placeOrder = useCallback(({ chef, nama_masakan, bahan_makanan, total }) => {
    const order = {
      id: `o_${Date.now()}`,
      nama_masakan,
      bahan_makanan,
      nama_customer: session?.nama || 'Customer',
      chef: chef?.nama || 'Chef',
      chefPhone: chef?.no_telp || '',
      total: total || 0,
      status: STATUS.WAITING,
      tanggal: 'Baru saja',
    };
    setOrders((prev) => [order, ...prev]);
    return order;
  }, [session]);

  const updateOrderStatus = useCallback((id, status) => {
    setOrders((prev) =>
      prev.map((order) => (order.id === id ? { ...order, status } : order))
    );
  }, []);

  const addAdminUser = useCallback((user) => {
    setAdminUsers((prev) => [
      ...prev,
      { ...user, id: `u_${Date.now()}` },
    ]);
  }, []);

  const value = useMemo(
    () => ({
      nav,
      session,
      login,
      logout,
      orders,
      placeOrder,
      updateOrderStatus,
      cart,
      addToCart,
      removeFromCart,
      clearCart,
      adminUsers,
      addAdminUser,
      toast,
      showToast,
    }),
    [
      nav,
      session,
      login,
      logout,
      orders,
      placeOrder,
      updateOrderStatus,
      cart,
      addToCart,
      removeFromCart,
      clearCart,
      adminUsers,
      addAdminUser,
      toast,
      showToast,
    ]
  );

  return <AppContext.Provider value={value}>{children}</AppContext.Provider>;
}

export function useApp() {
  const ctx = useContext(AppContext);
  if (!ctx) {
    throw new Error('useApp must be used inside AppProvider');
  }
  return ctx;
}
