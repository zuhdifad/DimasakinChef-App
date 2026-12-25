package com.fildzah.apk.dimasakinchef.Model;

public class Modelpesanan {
    String bahan_makanan;
    String id;
    String nama_chef;
    String nama_customer;
    String nama_masakan;
    String status;

    public Modelpesanan(String str, String str2, String str3, String str4, String str5, String str6) {
        this.id = str;
        this.nama_masakan = str2;
        this.bahan_makanan = str3;
        this.nama_customer = str4;
        this.nama_chef = str5;
        this.status = str6;
    }

    public Modelpesanan() {
    }

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
    }

    public String getNama_masakan() {
        return this.nama_masakan;
    }

    public void setNama_masakan(String str) {
        this.nama_masakan = str;
    }

    public String getBahan_makanan() {
        return this.bahan_makanan;
    }

    public void setBahan_makanan(String str) {
        this.bahan_makanan = str;
    }

    public String getNama_customer() {
        return this.nama_customer;
    }

    public void setNama_customer(String str) {
        this.nama_customer = str;
    }

    public String getNama_chef() {
        return this.nama_chef;
    }

    public void setNama_chef(String str) {
        this.nama_chef = str;
    }

    public String getStatus() {
        return this.status;
    }

    public void setStatus(String str) {
        this.status = str;
    }
}
