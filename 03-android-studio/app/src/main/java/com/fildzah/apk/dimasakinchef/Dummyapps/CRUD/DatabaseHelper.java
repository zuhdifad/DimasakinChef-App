package com.fildzah.apk.dimasakinchef.Dummyapps.CRUD;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import java.util.ArrayList;
import java.util.List;

public class DatabaseHelper extends SQLiteOpenHelper {
    private static final String DBNAME = "db_peserta";
    private static final String TABLENAME = "Menupesanan";
    private static final int VERSION = 2;
    private static String colBahan = "bahan";
    private static String colChef = "chef";
    private static String colID = "id";
    private static String colNama = "menu";
    private static String colStatus = "status";
    private static String coltotl = "total";

    public DatabaseHelper(Context context) {
        super(context, DBNAME, (SQLiteDatabase.CursorFactory) null, 2);
    }

    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        sQLiteDatabase.execSQL("CREATE TABLE Menupesanan (" + colID + " INTEGER PRIMARY KEY AUTOINCREMENT, " + colNama + " TEXT," + colBahan + " TEXT," + colStatus + " TEXT," + colChef + " TEXT," + coltotl + " TEXT)");
    }

    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        sQLiteDatabase.execSQL("DROP TABLE IF EXISTS Menupesanan");
        onCreate(sQLiteDatabase);
    }

    public void insertData(String str, String str2, String str3, String str4, int i) {
        getWritableDatabase().execSQL("INSERT INTO Menupesanan (" + colNama + "," + colBahan + "," + colStatus + "," + colChef + "," + coltotl + ") VALUES ('" + str + "', '" + str2 + "', '" + str3 + "','" + str4 + "','" + i + "')");
    }

    public void updateData(int i, int i2, String str, String str2, String str3, String str4) {
        getWritableDatabase().execSQL("UPDATE Menupesanan SET " + coltotl + "= '" + i2 + "'," + colNama + "= '" + str + "', " + colBahan + "= '" + str2 + "', " + colStatus + "= '" + str3 + "'," + colChef + "= '" + str4 + "' WHERE " + colID + " =" + i);
    }

    public void deleteAll() {
        getWritableDatabase().execSQL("DELETE FROM Menupesanan");
    }

    public void deleteData(int i) {
        getWritableDatabase().execSQL("DELETE FROM Menupesanan WHERE id=" + i);
    }

    public modelpesan getData(int i) {
        Cursor rawQuery = getWritableDatabase().rawQuery("SELECT * FROM Menupesanan WHERE id=" + String.valueOf(i), (String[]) null);
        if (rawQuery.moveToFirst()) {
            return new modelpesan(Integer.parseInt(rawQuery.getString(rawQuery.getColumnIndex(colID))), rawQuery.getString(rawQuery.getColumnIndex(colNama)), rawQuery.getString(rawQuery.getColumnIndex(colBahan)), rawQuery.getString(rawQuery.getColumnIndex(colStatus)), rawQuery.getString(rawQuery.getColumnIndex(colChef)), Integer.parseInt(rawQuery.getString(rawQuery.getColumnIndex(coltotl))));
        }
        return null;
    }

    public List<modelpesan> getAll() {
        ArrayList arrayList = new ArrayList();
        Cursor rawQuery = getWritableDatabase().rawQuery("SELECT * FROM Menupesanan", (String[]) null);
        if (rawQuery.moveToFirst()) {
            do {
                arrayList.add(new modelpesan(Integer.parseInt(rawQuery.getString(rawQuery.getColumnIndex(colID))), rawQuery.getString(rawQuery.getColumnIndex(colNama)), rawQuery.getString(rawQuery.getColumnIndex(colBahan)), rawQuery.getString(rawQuery.getColumnIndex(colStatus)), rawQuery.getString(rawQuery.getColumnIndex(colChef)), Integer.parseInt(rawQuery.getString(rawQuery.getColumnIndex(coltotl)))));
            } while (rawQuery.moveToNext());
        }
        return arrayList;
    }
}
