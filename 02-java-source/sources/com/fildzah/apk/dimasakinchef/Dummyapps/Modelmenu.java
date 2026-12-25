package com.fildzah.apk.dimasakinchef.Dummyapps;

public class Modelmenu {
    int harga;
    String kategori;
    String menu;

    public Modelmenu(String str, String str2, int i) {
        this.menu = str;
        this.kategori = str2;
        this.harga = i;
    }

    public String getMenu() {
        return this.menu;
    }

    public void setMenu(String str) {
        this.menu = str;
    }

    public String getKategori() {
        return this.kategori;
    }

    public void setKategori(String str) {
        this.kategori = str;
    }

    public int getHarga() {
        return this.harga;
    }

    public void setHarga(int i) {
        this.harga = i;
    }
}
