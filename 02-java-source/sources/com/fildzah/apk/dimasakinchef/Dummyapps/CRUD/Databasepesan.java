package com.fildzah.apk.dimasakinchef.Dummyapps.CRUD;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import java.util.ArrayList;
import java.util.List;

public class Databasepesan extends SQLiteOpenHelper {
    private static final String DBNAME = "db_pesan";
    private static final String TABLENAME = "Menu";
    private static final int VERSION = 2;
    private static String colBahan = "bahan";
    private static String colID = "id";
    private static String colNama = "menu";
    private static String colStatus = "status";
    private static String colqty = "qty";
    private static String coltgl = "tgl";
    private static String coltotl = "total";

    public Databasepesan(Context context) {
        super(context, DBNAME, (SQLiteDatabase.CursorFactory) null, 2);
    }

    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        sQLiteDatabase.execSQL("CREATE TABLE Menu (" + colID + " INTEGER PRIMARY KEY AUTOINCREMENT, " + colNama + " TEXT," + colBahan + " TEXT," + colStatus + " TEXT," + colqty + " TEXT," + coltotl + " TEXT," + coltgl + " TEXT)");
    }

    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        sQLiteDatabase.execSQL("DROP TABLE IF EXISTS Menu");
        onCreate(sQLiteDatabase);
    }

    public void insertData(String str, String str2, String str3, String str4, int i, String str5) {
        getWritableDatabase().execSQL("INSERT INTO Menu (" + colNama + "," + colBahan + "," + colStatus + "," + colqty + "," + coltotl + "," + coltgl + ") VALUES ('" + str + "', '" + str2 + "', '" + str3 + "','" + str4 + "','" + i + "','" + str5 + "')");
    }

    public void updateData(int i, String str, String str2, String str3, String str4) {
        getWritableDatabase().execSQL("UPDATE Menu SET " + colNama + "= '" + str + "', " + colBahan + "= '" + str2 + "', " + colStatus + "= '" + str3 + "'," + colqty + "= '" + str4 + "' WHERE " + colID + " =" + i);
    }

    public void deleteAll() {
        getWritableDatabase().execSQL("DELETE FROM Menu");
    }

    public void deleteData(int i) {
        getWritableDatabase().execSQL("DELETE FROM Menu WHERE id=" + i);
    }

    public modelorder getData(int i) {
        Cursor rawQuery = getWritableDatabase().rawQuery("SELECT * FROM Menu WHERE id=" + String.valueOf(i), (String[]) null);
        if (rawQuery.moveToFirst()) {
            return new modelorder(Integer.parseInt(rawQuery.getString(rawQuery.getColumnIndex(colID))), rawQuery.getString(rawQuery.getColumnIndex(colNama)), rawQuery.getString(rawQuery.getColumnIndex(colBahan)), rawQuery.getString(rawQuery.getColumnIndex(colStatus)), rawQuery.getString(rawQuery.getColumnIndex(colqty)), Integer.parseInt(rawQuery.getString(rawQuery.getColumnIndex(coltotl))), rawQuery.getString(rawQuery.getColumnIndex(coltgl)));
        }
        return null;
    }

    public List<modelorder> getAll() {
        ArrayList arrayList = new ArrayList();
        Cursor rawQuery = getWritableDatabase().rawQuery("SELECT * FROM Menu", (String[]) null);
        if (rawQuery.moveToFirst()) {
            do {
                arrayList.add(new modelorder(Integer.parseInt(rawQuery.getString(rawQuery.getColumnIndex(colID))), rawQuery.getString(rawQuery.getColumnIndex(colNama)), rawQuery.getString(rawQuery.getColumnIndex(colBahan)), rawQuery.getString(rawQuery.getColumnIndex(colStatus)), rawQuery.getString(rawQuery.getColumnIndex(colqty)), Integer.parseInt(rawQuery.getString(rawQuery.getColumnIndex(coltotl))), rawQuery.getString(rawQuery.getColumnIndex(coltgl))));
            } while (rawQuery.moveToNext());
        }
        return arrayList;
    }
}
