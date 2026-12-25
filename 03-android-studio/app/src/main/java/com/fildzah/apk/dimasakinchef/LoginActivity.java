package com.fildzah.apk.dimasakinchef;

import android.app.ProgressDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.AsyncTask;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import com.fildzah.apk.dimasakinchef.Chef.Dashboardchef;
import com.fildzah.apk.dimasakinchef.Service.HttpParse;
import java.util.HashMap;

public class LoginActivity extends AppCompatActivity {
    private static final String TAG = "LoginActivity";
    public static final String TAG_ID = "id";
    private static final String TAG_MESSAGE = "message";
    private static final String TAG_SUCCESS = "success";
    public static final String TAG_USERNAME = "nama";
    public static final String UserEmail = "";
    public static final String my_shared_preferences = "my_shared_preferences";
    public static final String session_status = "session_status";
    Boolean CheckEditText;
    EditText Email;
    String EmailHolder;
    String HttpURL = "http://172.16.8.197/dimasakin_chef/login.php";
    String HttpURLchef = "http://172.16.8.197/dimasakin_chef/loginchef.php";
    Button LogIn;
    EditText Password;
    String PasswordHolder;
    CheckBox alert;
    String finalResult;
    HashMap<String, String> hashMap = new HashMap<>();
    HttpParse httpParse = new HttpParse();
    String id;
    private SharedPreferences.Editor loginPrefsEditor;
    ProgressDialog progressDialog;
    Boolean session = false;
    SharedPreferences shared;
    SharedPreferences sharedpreferences;
    int success;
    String tag_json_obj = "json_obj_req";
    String username;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_login);
        this.Email = (EditText) findViewById(R.id.email);
        this.Password = (EditText) findViewById(R.id.password);
        this.LogIn = (Button) findViewById(R.id.Login);
        this.alert = (CheckBox) findViewById(R.id.chefalret);
        if (this.session.booleanValue()) {
            Intent intent = new Intent(this, fragment.class);
            intent.putExtra(TAG_ID, this.id);
            intent.putExtra("nama", this.username);
            finish();
            startActivity(intent);
        }
        SharedPreferences sharedPreferences = getSharedPreferences("CurrentUser", 0);
        this.sharedpreferences = sharedPreferences;
        if (sharedPreferences.getString("nama", (String) null) != null) {
            startActivity(new Intent(this, fragment.class));
        }
        this.session = Boolean.valueOf(this.sharedpreferences.getBoolean(session_status, false));
        this.loginPrefsEditor = this.sharedpreferences.edit();
        this.LogIn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                LoginActivity.this.CheckEditTextIsEmptyOrNot();
                if (LoginActivity.this.alert.isChecked()) {
                    LoginActivity loginActivity = LoginActivity.this;
                    loginActivity.ChefLoginFunction(loginActivity.EmailHolder, LoginActivity.this.PasswordHolder);
                } else if (!LoginActivity.this.CheckEditText.booleanValue() || LoginActivity.this.alert.isChecked()) {
                    Toast.makeText(LoginActivity.this, "Please fill all form fields.", 1).show();
                } else {
                    LoginActivity loginActivity2 = LoginActivity.this;
                    loginActivity2.UserLoginFunction(loginActivity2.EmailHolder, LoginActivity.this.PasswordHolder);
                }
            }
        });
    }

    public void CheckEditTextIsEmptyOrNot() {
        this.EmailHolder = this.Email.getText().toString();
        this.PasswordHolder = this.Password.getText().toString();
        if (TextUtils.isEmpty(this.EmailHolder) || TextUtils.isEmpty(this.PasswordHolder)) {
            this.CheckEditText = false;
        } else {
            this.CheckEditText = true;
        }
    }

    /* access modifiers changed from: private */
    public void ChefLoginFunction(final String str, String str2) {
        new AsyncTask<String, Void, String>() {
            /* access modifiers changed from: protected */
            public void onPreExecute() {
                super.onPreExecute();
                LoginActivity loginActivity = LoginActivity.this;
                loginActivity.progressDialog = ProgressDialog.show(loginActivity, "Loading Data", (CharSequence) null, true, true);
            }

            /* access modifiers changed from: protected */
            public void onPostExecute(String str) {
                super.onPostExecute(str);
                LoginActivity.this.progressDialog.dismiss();
                if (str.equalsIgnoreCase("Data Matched")) {
                    LoginActivity.this.finish();
                    SharedPreferences.Editor edit = LoginActivity.this.sharedpreferences.edit();
                    edit.putBoolean(LoginActivity.session_status, true);
                    edit.putString(LoginActivity.TAG_ID, LoginActivity.this.id);
                    edit.putString("nama", str);
                    edit.putString("role", "Chef");
                    edit.commit();
                    Intent intent = new Intent(LoginActivity.this, Dashboardchef.class);
                    intent.putExtra(LoginActivity.TAG_ID, LoginActivity.this.id);
                    intent.putExtra("nama", str);
                    intent.putExtra("role", "Chef");
                    LoginActivity.this.finish();
                    LoginActivity.this.startActivity(intent);
                    return;
                }
                Toast.makeText(LoginActivity.this, "Anda Bukan Chef atau Email dan Password Anda Salah", 1).show();
            }

            /* access modifiers changed from: protected */
            public String doInBackground(String... strArr) {
                LoginActivity.this.hashMap.put("nama", strArr[0]);
                LoginActivity.this.hashMap.put("password", strArr[1]);
                LoginActivity loginActivity = LoginActivity.this;
                loginActivity.finalResult = loginActivity.httpParse.postRequest(LoginActivity.this.hashMap, LoginActivity.this.HttpURLchef);
                return LoginActivity.this.finalResult;
            }
        }.execute(new String[]{str, str2});
    }

    public void UserLoginFunction(final String str, String str2) {
        new AsyncTask<String, Void, String>() {
            /* access modifiers changed from: protected */
            public void onPreExecute() {
                super.onPreExecute();
                LoginActivity loginActivity = LoginActivity.this;
                loginActivity.progressDialog = ProgressDialog.show(loginActivity, "Loading Data", (CharSequence) null, true, true);
            }

            /* access modifiers changed from: protected */
            public void onPostExecute(String str) {
                super.onPostExecute(str);
                LoginActivity.this.progressDialog.dismiss();
                if (str.equalsIgnoreCase("Data Matched")) {
                    LoginActivity.this.finish();
                    SharedPreferences.Editor edit = LoginActivity.this.sharedpreferences.edit();
                    edit.putBoolean(LoginActivity.session_status, true);
                    edit.putString(LoginActivity.TAG_ID, LoginActivity.this.id);
                    edit.putString("nama", str);
                    edit.commit();
                    Intent intent = new Intent(LoginActivity.this, fragment.class);
                    intent.putExtra(LoginActivity.TAG_ID, LoginActivity.this.id);
                    intent.putExtra("nama", str);
                    LoginActivity.this.finish();
                    LoginActivity.this.startActivity(intent);
                    return;
                }
                Toast.makeText(LoginActivity.this, str, 1).show();
            }

            /* access modifiers changed from: protected */
            public String doInBackground(String... strArr) {
                LoginActivity.this.hashMap.put("nama", strArr[0]);
                LoginActivity.this.hashMap.put("password", strArr[1]);
                LoginActivity loginActivity = LoginActivity.this;
                loginActivity.finalResult = loginActivity.httpParse.postRequest(LoginActivity.this.hashMap, LoginActivity.this.HttpURL);
                return LoginActivity.this.finalResult;
            }
        }.execute(new String[]{str, str2});
    }
}
