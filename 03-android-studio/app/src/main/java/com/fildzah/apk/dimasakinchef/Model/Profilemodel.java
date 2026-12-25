package com.fildzah.apk.dimasakinchef.Model;

public class Profilemodel {
    String alamat;
    String email;
    String foto;
    String id_area;
    String id_chef;
    String jarak;
    String jk;
    String latitude;
    String longitude;
    String nama;
    String no_telp;
    String password;

    public Profilemodel() {
    }

    public Profilemodel(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11) {
        this.id_chef = str;
        this.nama = str2;
        this.email = str3;
        this.no_telp = str4;
        this.password = str5;
        this.foto = str6;
        this.jk = str7;
        this.longitude = str8;
        this.latitude = str9;
        this.alamat = str10;
        this.id_area = str11;
    }

    public String getJarak() {
        return this.jarak;
    }

    public void setJarak(String str) {
        this.jarak = str;
    }

    public String getId_chef() {
        return this.id_chef;
    }

    public void setId_chef(String str) {
        this.id_chef = str;
    }

    public String getNama() {
        return this.nama;
    }

    public void setNama(String str) {
        this.nama = str;
    }

    public String getEmail() {
        return this.email;
    }

    public void setEmail(String str) {
        this.email = str;
    }

    public String getNo_telp() {
        return this.no_telp;
    }

    public void setNo_telp(String str) {
        this.no_telp = str;
    }

    public String getPassword() {
        return this.password;
    }

    public void setPassword(String str) {
        this.password = str;
    }

    public String getFoto() {
        return this.foto;
    }

    public void setFoto(String str) {
        this.foto = str;
    }

    public String getJk() {
        return this.jk;
    }

    public void setJk(String str) {
        this.jk = str;
    }

    public String getLongitude() {
        return this.longitude;
    }

    public void setLongitude(String str) {
        this.longitude = str;
    }

    public String getLatitude() {
        return this.latitude;
    }

    public void setLatitude(String str) {
        this.latitude = str;
    }

    public String getAlamat() {
        return this.alamat;
    }

    public void setAlamat(String str) {
        this.alamat = str;
    }

    public String getId_area() {
        return this.id_area;
    }

    public void setId_area(String str) {
        this.id_area = str;
    }
}
