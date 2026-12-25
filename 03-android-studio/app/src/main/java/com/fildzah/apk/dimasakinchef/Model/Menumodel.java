package com.fildzah.apk.dimasakinchef.Model;

public class Menumodel {
    String bahan;
    boolean checkbox;
    int harga;
    String id;
    String id_bahan;
    String id_menu;
    String kategori;
    String menu;
    String nama_bahan;

    public Menumodel(String str, String str2, String str3, String str4, String str5) {
        this.id = str;
        this.menu = str2;
        this.id_menu = str3;
        this.nama_bahan = str4;
        this.bahan = str5;
    }

    public Menumodel() {
    }

    public int getHarga() {
        return this.harga;
    }

    public void setHarga(int i) {
        this.harga = i;
    }

    public String getId_bahan() {
        return this.id_bahan;
    }

    public void setId_bahan(String str) {
        this.id_bahan = str;
    }

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
    }

    public String getMenu() {
        return this.menu;
    }

    public void setMenu(String str) {
        this.menu = str;
    }

    public String getId_menu() {
        return this.id_menu;
    }

    public void setId_menu(String str) {
        this.id_menu = str;
    }

    public String getNama_bahan() {
        return this.nama_bahan;
    }

    public void setNama_bahan(String str) {
        this.nama_bahan = str;
    }

    public String getBahan() {
        return this.bahan;
    }

    public void setBahan(String str) {
        this.bahan = str;
    }

    public String getKategori() {
        return this.kategori;
    }

    public void setKategori(String str) {
        this.kategori = str;
    }

    public boolean isCheckbox() {
        return this.checkbox;
    }

    public void setCheckbox(boolean z) {
        this.checkbox = z;
    }
}
