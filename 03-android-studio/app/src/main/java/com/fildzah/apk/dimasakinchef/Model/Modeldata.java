package com.fildzah.apk.dimasakinchef.Model;

public class Modeldata {
    String email;
    String id;
    String nama;
    String no;
    String password;

    public Modeldata(String str, String str2, String str3) {
        this.nama = str;
        this.email = str2;
        this.no = str3;
    }

    public Modeldata() {
    }

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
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

    public String getNo() {
        return this.no;
    }

    public void setNo(String str) {
        this.no = str;
    }
}
