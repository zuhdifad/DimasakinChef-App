package com.fildzah.apk.dimasakinchef.Dummyapps.CRUD;

public class modelpesan {
    String bahan;
    String chef;
    int id;
    String menu;
    String status;
    int total;

    public modelpesan(int i, String str, String str2, String str3, String str4, int i2) {
        this.id = i;
        this.menu = str;
        this.bahan = str2;
        this.status = str3;
        this.chef = str4;
        this.total = i2;
    }

    public modelpesan() {
    }

    public int getTotal() {
        return this.total;
    }

    public void setTotal(int i) {
        this.total = i;
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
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
}
