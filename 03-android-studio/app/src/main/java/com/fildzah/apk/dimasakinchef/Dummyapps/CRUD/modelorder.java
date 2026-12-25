package com.fildzah.apk.dimasakinchef.Dummyapps.CRUD;

public class modelorder {
    String bahan;
    String chef;
    int id;
    String menu;
    String status;
    String tgl;
    int total;

    public modelorder(int i, String str, String str2, String str3, String str4, int i2, String str5) {
        this.id = i;
        this.total = i2;
        this.menu = str;
        this.bahan = str2;
        this.status = str3;
        this.chef = str4;
        this.tgl = str5;
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public int getTotal() {
        return this.total;
    }

    public void setTotal(int i) {
        this.total = i;
    }

    public String getMenu() {
        return this.menu;
    }

    public void setMenu(String str) {
        this.menu = str;
    }

    public String getBahan() {
        return this.bahan;
    }

    public void setBahan(String str) {
        this.bahan = str;
    }

    public String getStatus() {
        return this.status;
    }

    public void setStatus(String str) {
        this.status = str;
    }

    public String getChef() {
        return this.chef;
    }

    public void setChef(String str) {
        this.chef = str;
    }

    public String getTgl() {
        return this.tgl;
    }

    public void setTgl(String str) {
        this.tgl = str;
    }
}
